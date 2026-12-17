package com.streetbite.automation.pages;

import com.streetbite.automation.base.BaseTest;

/**
 * Actions and assertions that belong to the login screen.
 *
 * Feature-specific page objects keep the tests readable and mean a label change
 * is a one-line edit here instead of an edit in every test.
 */
public class LoginPage {

    private final BaseTest test;

    public LoginPage(BaseTest test) {
        this.test = test;
    }

    public LoginPage waitUntilVisible() {
        test.waitForText("Log in");
        return this;
    }

    public void enterEmail(String email) {
        test.typeInto("Email", email);
    }

    public void enterPassword(String password) {
        test.typeInto("Password", password);
    }

    public void submit() {
        test.tap("Log in");
    }

    public void login(String email, String password) {
        enterEmail(email);
        enterPassword(password);
        submit();
    }

    public boolean isEmailErrorVisible() {
        return test.isVisible("Enter your email");
    }

    public boolean isPasswordErrorVisible() {
        return test.isVisible("Enter your password");
    }

    public boolean isCredentialErrorVisible() {
        return test.isVisible("Incorrect password. Please try again.")
                || test.isVisible("No account was found with this email.");
    }
}
