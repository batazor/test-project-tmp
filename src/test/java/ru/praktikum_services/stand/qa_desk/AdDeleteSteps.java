package ru.praktikum_services.stand.qa_desk;

import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import org.junit.jupiter.api.Assertions;
import ru.praktikum_services.stand.qa_desk.api.DataGenerator;

public class AdDeleteSteps {

    private final TestContext context;
    private final DataGenerator dataGenerator;

    public AdDeleteSteps(TestContext context) {
        this.context = context;
        this.dataGenerator = new DataGenerator();
    }

    @When("User goes to profile with ads")
    public void goToProfile() {
        context.homePageAfterLogin.clickProfileButton();
        context.profilePage.hasAds();
    }

    @Then("Delete button is available")
    public void deleteButtonAvailable() {
        Assertions.assertTrue(context.profilePage.hasDeleteButton());
    }

}
