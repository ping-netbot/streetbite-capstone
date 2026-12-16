package com.streetbite.automation.tests;

import com.streetbite.automation.base.BaseTest;
import com.streetbite.automation.pages.LoginPage;
import com.streetbite.automation.utils.ConfigReader;

import org.testng.Assert;
import org.testng.annotations.Test;

/**
 * The three required login scenarios: valid login, invalid credentials and empty
 * fields. Each test asserts on what the user sees, not on the absence of a crash.
 */
public class LoginTests extends BaseTest {

    @Test(description = "Valid credentials open the home screen", priority = 1)
    public void validLogin() {
        LoginPage login = new LoginPage(this).waitUntilVisible();
        login.login(ConfigReader.get("valid.email"), ConfigReader.get("valid.password"));

        waitForText("Hot offers");
        Assert.assertTrue(isVisible("Hot offers"), "Home screen did not open after a valid login");
        captureScreenshot("login-valid");
    }

    @Test(description = "Wrong password keeps the user on login with a message", priority = 2)
    public void invalidCredentials() {
        LoginPage login = new LoginPage(this).waitUntilVisible();
        login.login(ConfigReader.get("valid.email"), ConfigReader.get("invalid.password"));

        Assert.assertTrue(login.isCredentialErrorVisible(),
                "No credential error was shown for a wrong password");
        Assert.assertTrue(isVisible("Log in"), "The user left the login screen");
        captureScreenshot("login-invalid-credentials");
    }

    @Test(description = "Empty fields show both validation messages", priority = 3)
    public void emptyFields() {
        LoginPage login = new LoginPage(this).waitUntilVisible();
        login.submit();

        Assert.assertTrue(login.isEmailErrorVisible(), "Missing email validation message");
        Assert.assertTrue(login.isPasswordErrorVisible(), "Missing password validation message");
        captureScreenshot("login-empty-fields");
    }
}
