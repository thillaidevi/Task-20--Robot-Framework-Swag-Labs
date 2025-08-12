*** Settings ***
Library    String
Documentation     This suite validates core functionalities of the SauceDemo app:
...               - Login with valid and invalid credentials
...               - Adding single and multiple products to cart
...               - Verifying cart and checkout summaries
...               - Screenshots captured for visual traceability

Resource    ../resources/sauce_keywords.robot
Resource    ../resources/Test_data.robot

*** Test Cases ***
Valid Login Redirects to Product Page
    [Documentation]    Verifies that a valid login redirects the user to the product page and displays the correct title.
    Open Login Page
    Login With Credentials    ${VALID_USER}    ${VALID_PASS}
    Handle Unexpected Alert     # Handles any unexpected alert popups for change password
    Verify Product Page    # Asserts product page is visible post-login
    Title Should Be    Swag Labs
    Close Browser

Invalid Login Attempt
    [Documentation]    Attempts login with invalid credentials and verifies that the correct error message is displayed.
    Open Login Page
    Handle Unexpected Alert    # Ensures alert doesn’t block login
    Verify Error Message On Invalid Login    ${INVALID_USER}    ${INVALID_PASS}     # Validates error message
    Capture Page Screenshot    Unsuccessful_login_${INVALID_USER}_${INVALID_PASS}.png    # Captures screenshot
    Close Browser    # Ends session


Add Single Product to Cart and Validate
    [Documentation]    Logs in, adds a single product to the cart using its ID, and verifies that the product appears in the cart.
    Open Login Page
    Login With Credentials    ${VALID_USER}    ${VALID_PASS}
    Handle Unexpected Alert
    Add Product To Cart
    Validate Product And Quantity In Cart    Sauce Labs Backpack    1      # Verifies product and quantity in cart
    Capture Page Screenshot    checkout_summary_validation_for_single_product_to_the_cart.png    # Captures screenshot
    Close Browser


Add Multiple Products and Validate Checkout Summary
    [Documentation]    Logs in, adds multiple products to cart, proceeds to checkout, and verifies items and quantities.
    Open Login Page
    Login With Credentials    ${VALID_USER}    ${VALID_PASS}
    Handle Unexpected Alert     # Handles any alert post-login
    Title Should Be    Swag Labs    # Verifies correct page title
    Add Products To Cart    # Adds multiple products to cart

    # Validates product name and quantity
    Validate Products In Checkout Summary    Sauce Labs Backpack    1
    Validate Products In Checkout Summary    Sauce Labs Bike Light    1
    Validate Products In Checkout Summary    Sauce Labs Bolt T-Shirt    1

    # Proceeds to checkout
    Click Button    xpath://button[@data-test='checkout']

    # Fills user details
    Fill Checkout Information    ${first_name}    ${last_name}    ${postal_code}

    Click Button    xpath://button[@id='finish']    # Completes purchase

    Capture Page Screenshot    checkout_summary_validation_for_multiple_products_to_the_cart.png
    Close Browser

