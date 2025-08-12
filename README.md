# SauceDemoRobot Automation Suite

##  Overview
This project automates functional testing of the [SauceDemo](https://www.saucedemo.com/) web application using **Robot Framework** and **SeleniumLibrary**.
It validates login flows, cart operations, and checkout summaries with modular keywords and centralized test data. 
Screenshots are captured for visual traceability, and HTML reports are generated for each test run.

##  Project Structure

        SauceDemoRobot
           |_ resources
                  |_ sauce_keywords.robot
                  |_ Test_data.robot

           |_ tests
                  |_login_test.robot

           |_ Screenshots


##  Setup Instructions

### Prerequisites
- Python 3.8+
- Robot Framework
- SeleniumLibrary
- ChromeDriver (compatible with installed Chrome)

### Install Dependencies
```bash
    pip install robotframework
    pip install robotframework-seleniumlibrary

### Run Tests
```bash
robot tests/login_test.robot

### Test results

Test results will be generated in the tests/ folder:
- report.html – Summary of test execution
- log.html – Detailed logs
- output.xml – Machine-readable results

**Test Coverage**
| Test Case                                           | Description                                           | 
| Valid Login Redirects to Product Page               | Verifies successful login and product page visibility | 
| Invalid Login Attempt                               | Validates error message for incorrect credentials     | 
| Add Single Product to Cart and Validate             | Adds one product and verifies cart contents           | 
| Add Multiple Products and Validate Checkout Summary | Adds multiple products, fills checkout form, and validates summary | 

**Variables Used**
Defined in resources/Test_data.robot:
| Variable                          | Value                          | 
| ${BASE_URL}                       | https://www.saucedemo.com/     | 
| ${VALID_USER} / ${VALID_PASS}     | standard_user / secret_sauce   | 
| ${INVALID_USER} / ${INVALID_PASS} | fake_user / fake_pass          | 
| @{PRODUCT_NAMES}                  | Sauce Labs Backpack, Sauce Labs Bike Light, Sauce Labs Bolt T-Shirt | 
| @{firstname} / @{lastname}        | firstnameuser1 / lastnameuser1 | 
| ${postal_code}                    | 600100                         | 

**Screenshots**
Screenshots are automatically captured at key validation points and stored in the Screenshots/ folder. Examples include:
- Home_page_before_log_in.png
- After_successful_log_in.png
- Unsuccessful_login_fake_user.png
- cart_validation_Sauce Labs Backpack.png
- checkout_summary_validation.png
- Added_single_product_item_listed_in_the_cart.png
- checkout_summary_validation_for_single_product_to_the_cart.png
- checkout_summary_validation_for_multiple_products_to_the_cart.png
- Report.png
- Report_with_test_details.png
- Validate_Checkout_Page_Title_for_multiple_products_added.png
- Verified_multiple_products_listed_in_the_cart.png













