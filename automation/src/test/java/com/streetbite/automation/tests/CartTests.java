package com.streetbite.automation.tests;

import com.streetbite.automation.base.BaseTest;
import com.streetbite.automation.pages.HomePage;
import com.streetbite.automation.pages.LoginPage;
import com.streetbite.automation.utils.ConfigReader;

import org.testng.Assert;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.Test;

/** Adding a meal shows the confirmation SnackBar. */
public class CartTests extends BaseTest {

    private HomePage home;

    @BeforeMethod(alwaysRun = true)
    public void signIn() {
        LoginPage login = new LoginPage(this).waitUntilVisible();
        login.login(ConfigReader.get("valid.email"), ConfigReader.get("valid.password"));
        home = new HomePage(this).waitUntilVisible();
    }

    @Test(description = "Adding a meal from the grid shows the cart SnackBar")
    public void addMealShowsSnackBar() {
        home.addFirstMealToCart();

        Assert.assertTrue(home.isSnackBarVisible(), "The add-to-cart SnackBar did not appear");
        captureScreenshot("cart-snackbar");
    }
}
