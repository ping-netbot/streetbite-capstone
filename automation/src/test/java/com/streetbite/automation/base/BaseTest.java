package com.streetbite.automation.base;

import com.streetbite.automation.utils.ConfigReader;

import java.io.File;
import java.io.IOException;
import java.net.URL;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.WebElement;
import org.testng.ITestResult;
import org.testng.annotations.AfterMethod;
import org.testng.annotations.BeforeMethod;

import io.appium.java_client.android.AndroidDriver;
import io.appium.java_client.android.options.UiAutomator2Options;

/**
 * Shared driver setup for every StreetBite automation class.
 *
 * Every test class extends this and never builds a driver of its own, so the
 * capabilities, the waits, the screenshot policy and the teardown exist once.
 */
public abstract class BaseTest {

    protected AndroidDriver driver;

    private static final String SCREENSHOT_DIR = "screenshots";

    @BeforeMethod(alwaysRun = true)
    public void setUp() throws Exception {
        UiAutomator2Options options = new UiAutomator2Options()
                .setPlatformName(ConfigReader.get("platform.name"))
                .setDeviceName(ConfigReader.get("device.name"))
                .setAutomationName(ConfigReader.get("automation.name"))
                .setAppPackage(ConfigReader.get("app.package"))
                .setAppActivity(ConfigReader.get("app.activity"))
                .setNoReset(ConfigReader.getBoolean("no.reset"))
                .setNewCommandTimeout(Duration.ofSeconds(120));

        String appPath = ConfigReader.get("app.path");
        if (appPath != null && !appPath.isEmpty()) {
            options.setApp(appPath);
        }

        driver = new AndroidDriver(new URL(ConfigReader.get("appium.server.url")), options);
        driver.manage().timeouts()
                .implicitlyWait(Duration.ofSeconds(ConfigReader.getInt("implicit.wait.seconds")));
    }

    @AfterMethod(alwaysRun = true)
    public void tearDown(ITestResult result) {
        if (result.getStatus() == ITestResult.FAILURE) {
            captureScreenshot(result.getName() + "-failed");
        }
        if (driver != null) {
            driver.quit();
        }
    }

    /** Finds a Flutter widget by its visible text or its accessibility label. */
    protected By byText(String text) {
        return By.xpath("//*[@text=\"" + text + "\" or @content-desc=\"" + text + "\"]");
    }

    protected WebElement find(String text) {
        return driver.findElement(byText(text));
    }

    protected boolean isVisible(String text) {
        return !driver.findElements(byText(text)).isEmpty();
    }

    protected void waitForText(String text) {
        long deadline = System.currentTimeMillis()
                + ConfigReader.getInt("implicit.wait.seconds") * 1000L;
        while (System.currentTimeMillis() < deadline) {
            if (isVisible(text)) {
                return;
            }
        }
        throw new IllegalStateException("Text never appeared: " + text);
    }

    protected void tap(String text) {
        find(text).click();
    }

    protected void typeInto(String hint, String value) {
        WebElement field = driver.findElement(
                By.xpath("//android.widget.EditText[contains(@text,\"" + hint + "\")]"));
        field.click();
        field.sendKeys(value);
    }

    protected void captureScreenshot(String name) {
        try {
            File source = ((TakesScreenshot) driver).getScreenshotAs(OutputType.FILE);
            Path target = Paths.get(SCREENSHOT_DIR, name + ".png");
            Files.createDirectories(target.getParent());
            Files.copy(source.toPath(), target, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException error) {
            System.out.println("Screenshot failed: " + error.getMessage());
        }
    }
}
