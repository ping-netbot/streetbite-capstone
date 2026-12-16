package com.streetbite.automation.pages;

import com.streetbite.automation.base.BaseTest;

import io.appium.java_client.AppiumBy;

/** Actions that belong to the home screen. */
public class HomePage {

    private final BaseTest test;

    public HomePage(BaseTest test) {
        this.test = test;
    }

    public HomePage waitUntilVisible() {
        test.waitForText("Hot offers");
        return this;
    }

    /** Scrolls the meal grid by swiping up twice, then back to the top. */
    public void scrollMealGrid() {
        for (int swipe = 0; swipe < 2; swipe++) {
            test.driver.findElement(AppiumBy.androidUIAutomator(
                    "new UiScrollable(new UiSelector().scrollable(true))"
                            + ".scrollForward()"));
        }
    }

    public boolean isMealGridVisible() {
        return test.isVisible("Popular meals");
    }

    public void addFirstMealToCart() {
        test.driver.findElements(AppiumBy.androidUIAutomator(
                "new UiSelector().description(\"Add to cart\")")).get(0).click();
    }

    public boolean isSnackBarVisible() {
        return test.isVisible("added to your cart");
    }
}
