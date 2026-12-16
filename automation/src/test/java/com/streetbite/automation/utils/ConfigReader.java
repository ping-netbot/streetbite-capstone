package com.streetbite.automation.utils;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

/**
 * Reads src/test/resources/config.properties once and exposes the values.
 * A system property (-Dkey=value) always wins, so the same suite runs against an
 * emulator or a physical device without editing a file.
 */
public final class ConfigReader {

    private static final Properties PROPERTIES = new Properties();

    static {
        try (InputStream stream = ConfigReader.class
                .getClassLoader()
                .getResourceAsStream("config.properties")) {
            if (stream != null) {
                PROPERTIES.load(stream);
            }
        } catch (IOException error) {
            throw new IllegalStateException("config.properties could not be read", error);
        }
    }

    private ConfigReader() {
    }

    public static String get(String key) {
        return System.getProperty(key, PROPERTIES.getProperty(key, ""));
    }

    public static int getInt(String key) {
        return Integer.parseInt(get(key));
    }

    public static boolean getBoolean(String key) {
        return Boolean.parseBoolean(get(key));
    }
}
