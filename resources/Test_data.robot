*** Variables ***
${BASE_URL}    https://www.saucedemo.com/

${VALID_USER}    standard_user
${VALID_PASS}    secret_sauce

${INVALID_USER}    fake_user
${INVALID_PASS}    fake_pass

${PRODUCT_ID}=    Set Variable    ${product_name.lower()}
${PRODUCT_NAME}    Sauce Labs Backpack

@{PRODUCT_IDS}    sauce-labs-bike-light    sauce-labs-bolt-t-shirt
@{PRODUCT_NAMES}    Sauce Labs Bike Light    Sauce Labs Bolt T-Shirt

@{firstname}     firstnameuser1
@{lastname}     lastnameuser1
${postal_code}    600100


