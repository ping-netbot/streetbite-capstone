import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/app_constants.dart';
import '../../../core/errors/app_error_type.dart';
import '../../../core/routing/route_names.dart';
import '../../../core/services/biometric_service.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/price_formatter.dart';
import '../../../domain/entities/app_user.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/entities/order.dart';
import '../../../domain/usecases/update_profile_photo_usecase.dart';
import '../../../domain/usecases/watch_orders_usecase.dart';
import '../../../domain/usecases/watch_profile_usecase.dart';
import '../../../injection.dart';
import '../../blocs/auth/auth_cubit.dart';
import '../../blocs/favourites/favourites_cubit.dart';
import '../../blocs/favourites/favourites_state.dart';
import '../../blocs/orders/orders_cubit.dart';
import '../../blocs/orders/orders_state.dart';
import '../../blocs/profile/profile_cubit.dart';
import '../../blocs/profile/profile_state.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/info_row.dart';
import '../../widgets/language_toggle_button.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/theme_toggle_button.dart';

/// Profile behind the biometric gate.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _imagePicker = ImagePicker();
  bool? _unlocked;
  bool _biometricUnavailable = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _unlock());
  }

  Future<void> _unlock() async {
    final BiometricService biometric = getIt<BiometricService>();
    final bool available = await biometric.isAvailable();
    if (!mounted) {
      return;
    }
    if (!available) {
      setState(() {
        _unlocked = true;
        _biometricUnavailable = true;
      });
      return;
    }
    final bool passed = await biometric.authenticate(
      reason: context.l10n.biometricReason,
    );
    if (!mounted) {
      return;
    }
    setState(() => _unlocked = passed);
  }

  String get _uid => context.read<AuthCubit>().state.user?.uid ?? '';

  Future<void> _pickPhoto(BuildContext context, String uid) async {
    final XFile? file = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 480,
      imageQuality: 70,
    );
    if (file == null) {
      return;
    }
    final Uint8List bytes = await file.readAsBytes();
    if (!mounted) {
      return;
    }
    final bool saved = await context.read<ProfileCubit>().updatePhoto(
      uid,
      bytes,
    );
    if (!mounted) {
      return;
    }
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          saved ? context.l10n.photoUpdated : context.l10n.photoUpdateFailed,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String uid = _uid;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.profile),
        actions: const <Widget>[LanguageToggleButton(), ThemeToggleButton()],
      ),
      body: _buildGate(context, uid),
    );
  }

  Widget _buildGate(BuildContext context, String uid) {
    if (_unlocked == null) {
      return const LoadingView();
    }
    if (_unlocked == false) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.screenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                Icons.fingerprint_rounded,
                size: 72,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(context.l10n.biometricTitle),
              const SizedBox(height: 6),
              Text(context.l10n.biometricFailed),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _unlock,
                child: Text(context.l10n.retry),
              ),
            ],
          ),
        ),
      );
    }
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<ProfileCubit>(
          create: (_) => ProfileCubit(
            watchProfile: getIt<WatchProfileUseCase>(),
            updatePhoto: getIt<UpdateProfilePhotoUseCase>(),
            deviceInfo: getIt(),
          )..load(uid),
        ),
        BlocProvider<OrdersCubit>(
          create: (_) =>
              OrdersCubit(watchOrders: getIt<WatchOrdersUseCase>())..start(uid),
        ),
      ],
      child: _buildContent(context, uid),
    );
  }

  Widget _buildContent(BuildContext context, String uid) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (BuildContext context, ProfileState state) {
        return ListView(
          padding: const EdgeInsets.all(AppConstants.screenPadding),
          children: <Widget>[
            if (_biometricUnavailable)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  context.l10n.biometricUnavailable,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            _buildHeader(context, state.user, uid, state),
            const SizedBox(height: 14),
            _buildDeviceCard(context, state),
            const SizedBox(height: 14),
            _buildTabs(context),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () => _signOut(context),
              icon: const Icon(Icons.logout_rounded),
              label: Text(context.l10n.logout),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader(
    BuildContext context,
    AppUser? user,
    String uid,
    ProfileState state,
  ) {
    final ThemeData theme = Theme.of(context);
    final String name = (user?.displayName ?? '').trim();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                _buildAvatar(context, user),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        name.isEmpty ? context.l10n.guestUser : name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        (user?.email ?? '').isEmpty
                            ? context.l10n.continueAsGuest
                            : user!.email,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (state.isSavingPhoto)
                  const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: () => _pickPhoto(context, uid),
              icon: const Icon(Icons.photo_camera_outlined, size: 18),
              label: Text(context.l10n.changePhoto),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context, AppUser? user) {
    final ThemeData theme = Theme.of(context);
    final String? photo = user?.photoBase64;
    if (photo != null && photo.isNotEmpty) {
      try {
        return CircleAvatar(
          radius: 32,
          backgroundImage: MemoryImage(base64Decode(photo)),
        );
      } on FormatException {
        // Fall through to the initials avatar.
      }
    }
    return CircleAvatar(
      radius: 32,
      backgroundColor: theme.colorScheme.primary,
      child: Text(
        user?.initials ?? '?',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildDeviceCard(BuildContext context, ProfileState state) {
    final Map<String, String> info = state.deviceInfo;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              context.l10n.deviceDetails,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            if (info.isEmpty)
              Text(context.l10n.noDeviceInfo)
            else
              ...info.entries.map(
                (MapEntry<String, String> entry) => InfoRow(
                  label: entry.key,
                  value: entry.value,
                  icon: Icons.memory_rounded,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
          child: Column(
            children: <Widget>[
              TabBar(
                tabs: <Widget>[
                  Tab(text: context.l10n.favourites),
                  Tab(text: context.l10n.orders),
                ],
              ),
              SizedBox(
                height: 320,
                child: TabBarView(
                  children: <Widget>[
                    _buildFavourites(context),
                    _buildOrders(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFavourites(BuildContext context) {
    return BlocBuilder<FavouritesCubit, FavouritesState>(
      builder: (BuildContext context, FavouritesState state) {
        if (state.meals.isEmpty) {
          return EmptyState(
            title: context.l10n.noFavourites,
            icon: Icons.favorite_border_rounded,
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: state.meals.length,
          separatorBuilder: (BuildContext context, int index) =>
              const Divider(height: 1),
          itemBuilder: (BuildContext context, int index) {
            final Meal meal = state.meals[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(meal.thumbnailUrl),
              ),
              title: Text(meal.name),
              subtitle: Text(meal.category),
            );
          },
        );
      },
    );
  }

  Widget _buildOrders(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (BuildContext context, OrdersState state) {
        if (state.status == OrdersStatus.failure &&
            state.errorType == AppErrorType.firebaseNotConfigured) {
          return EmptyState(
            title: context.l10n.noOrders,
            subtitle: context.l10n.errorFirebaseNotConfigured,
            icon: Icons.receipt_long_outlined,
          );
        }
        if (state.orders.isEmpty) {
          return EmptyState(
            title: context.l10n.noOrders,
            icon: Icons.receipt_long_outlined,
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: state.orders.length,
          itemBuilder: (BuildContext context, int index) =>
              _buildOrderCard(context, state.orders[index]),
        );
      },
    );
  }

  Widget _buildOrderCard(BuildContext context, Order order) {
    final ThemeData theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  context.l10n.orderNumber(order.id),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  formatPrice(context.l10n, order.total),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              context.l10n.cartItemCount(order.itemCount),
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 2),
            Text(
              order.paymentMethodId == 'cash'
                  ? context.l10n.cashOnDelivery
                  : context.l10n.cardPayment,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _signOut(BuildContext context) async {
    await context.read<AuthCubit>().signOut();
    if (!mounted) {
      return;
    }
    await Navigator.of(context).pushNamedAndRemoveUntil(
      RouteNames.login,
      (Route<dynamic> route) => false,
    );
  }
}
