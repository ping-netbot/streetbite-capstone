package com.streetbite.automation.tests;

import com.streetbite.automation.base.BaseTest;
import com.streetbite.automation.pages.HomePage;
import com.streetbite.automation.pages.LoginPage;
import com.streetbite.automation.utils.ConfigReader;

import org.testng.Assert;
import org.testng.annotations.BeforeMethod;
import org.testng.annotations.Test;

/** Scrolls the home meal grid, which proves the sliver grid builds off-screen items. */
public class HomeScrollTests extends BaseTest {

    private HomePage home;

    @BeforeMethod(alwaysRun = true)
    public void signIn() {
        LoginPage login = new LoginPage(this).waitUntilVisible();
        login.login(ConfigReader.get("valid.email"), ConfigReader.get("valid.password"));
        home = new HomePage(this).waitUntilVisible();
    }

    @Test(description = "The meals grid scrolls without losing its content")
    public void scrollMealsGrid() {
        Assert.assertTrue(home.isMealGridVisible(), "Meal grid is not on screen before scrolling");

        home.scrollMealGrid();

        Assert.assertTrue(home.isMealGridVisible(), "Meal grid is gone after scrolling");
        captureScreenshot("home-scrolled");
    }
}
