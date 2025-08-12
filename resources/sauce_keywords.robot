*** Settings ***
Library    SeleniumLibrary
Library    BuiltIn
Resource    ../resources/Test_data.robot  # Centralized variables


*** Keywords ***

# Opens the login page and captures a screenshot
Open Login Page
    Open Browser    ${BASE_URL}    chrome
    Maximize Browser Window
    Capture Page Screenshot    Home_page_before_log_in.png


# Logs in using valid credentials and handles unexpected alerts
Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text    id:user-name    ${username}
    Input Text    id:password     ${password}
    Click Button    id:login-button
    Handle Unexpected Alert
    Title Should Be    Swag Labs


# Handles unexpected alerts gracefully
Handle Unexpected Alert
    ${alert_present}=    Run Keyword And Return Status    Alert Should Be Present
    IF    ${alert_present}
        ${alert_text}=    Get Alert Message
        Log    Alert detected: ${alert_text}
        Accept Alert
        Sleep    1s
    END


# Verifies successful login and product page visibility
Verify Product Page
    Title Should Be    Swag Labs
    Capture Page Screenshot    After_successful_log_in.png
    Element Should Be Visible    xpath://div[@class="inventory_list"]


#  Adds a single product and navigates to cart
Add Product To Cart
    Handle Unexpected Alert
    Title Should Be    Swag Labs
    Click Button    xpath://button[@id='add-to-cart-sauce-labs-backpack']
    Click Link    xpath://a[@class='shopping_cart_link']

    Wait Until Page Contains Element    xpath=//span[@class='title']    timeout=20s
    Page Should Contain Element    xpath=//span[@class='title' and normalize-space()='Your Cart']


# Validates product name and quantity in cart
Validate Product And Quantity In Cart
    [Arguments]    ${product_name}    ${expected_quantity}

    # Validate product_name
    ${product_locator}=    Set Variable    xpath://div[@data-test='inventory-item-name' and normalize-space()='${product_name}']
    Wait Until Element Is Visible    ${product_locator}    timeout=10s
    Element Should Be Visible    ${product_locator}

    # Validate quantity is 1
    ${quantity_locator}=    Set Variable    xpath://div[@data-test='item-quantity' and normalize-space()='${expected_quantity}']
    Wait Until Element Is Visible    ${quantity_locator}    timeout=30s
    Element Should Be Visible    ${quantity_locator}

    Log    '${product_name}' with quantity '${expected_quantity}' is present in cart.
    Capture Page Screenshot    cart_validation_${product_name}.png


# Adds multiple products to the cart
Add Products To Cart
    Handle Unexpected Alert
    Title Should Be    Swag Labs
    Click Button    xpath://button[@id='add-to-cart-sauce-labs-backpack']
    Click Button    xpath://button[@id='add-to-cart-sauce-labs-bike-light']
    Click Button    xpath=//button[@data-test='add-to-cart-sauce-labs-bolt-t-shirt']

    Click link    xpath://a[@data-test='shopping-cart-link']
    Sleep    5s

    Wait Until Page Contains Element    xpath=//span[@class='title']    timeout=20s
    Page Should Contain Element    xpath=//span[@class='title' and normalize-space()='Your Cart']


# Validates product and quantity in checkout summary
Validate Products In Checkout Summary
     # Validate products name are listed
    [Arguments]    ${product_name}    ${expected_quantity}
    ${product_locator}=    Set Variable    xpath://div[@class='inventory_item_name' and normalize-space()='${product_name}']
    Wait Until Element Is Visible    ${product_locator}    timeout=10s
    Element Should Be Visible    ${product_locator}

    # Validate quantity is 1
    ${quantity_locator}=    Set Variable    xpath://div[@data-test='item-quantity' and normalize-space()='${expected_quantity}']

    Wait Until Element Is Visible    ${quantity_locator}    timeout=5s
    Element Should Be Visible        ${quantity_locator}
    Element Text Should Be    ${quantity_locator}    ${expected_quantity}

    Log    '${product_name}' with quantity 1 is present in checkout summary


# Fills checkout form with user details
Fill Checkout Information
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}

    Input Text     xpath=//input[@id='first-name']    ${first_name}
    Input Text     xpath=//input[@id='last-name']    ${last_name}
    Input Text    xpath=//input[@id='postal-code']    ${postal_code}
    Click Button    xpath=//input[@id='continue']


#  Validates error message for invalid login
Verify Error Message On Invalid Login
    [Arguments]    ${username}    ${password}
    Login With Credentials    ${INVALID_USER}    ${INVALID_PASS}
    Element Should Be Visible    xpath://h3[@data-test="error"]
    Element Text Should Be    xpath://h3[@data-test="error"]    Epic sadface: Username and password do not match any user in this service
    Capture Page Screenshot    Unsuccessful_login_${username}_${password}.png
    Close Browser
