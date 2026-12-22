# NOTE: readme.txt contains important information you need to take into account
# before running this suite.

*** Settings ***
Resource                      ../resources/common.robot
Resource                      ../resources/Reusable_block.robot
Suite Setup                   Setup Browser
Suite Teardown                End suite
Library                       DateTime
Library                       String
Library                       FakerLibrary


*** Variables ***
${username}                   # SHOULD BE GIVEN IN CRT VARIABLES SECTION
${password}                   # SHOULD BE GIVEN IN CRT SENSITIVE VARIABLES SECTION
${login_url}                  # SHOULD BE GIVEN IN CRT VARIABLES SECTION              # Salesforce instance. NOTE: Should be overwritten in CRT variables
${jwt_client_id}              # SHOULD BE GIVEN IN CRT SENSITIVE VARIABLES SECTION
${private_key}                # SHOULD BE GIVEN IN CRT SENSITIVE VARIABLES SECTION
${secret}                     ${NONE}                     # SHOULD BE GIVEN IN CRT SENSITIVE VARIABLES SECTION IF NON-ADMIN (OTP) MFA IS NEEDED

*** Test Cases ***
Account creation
    [Documentation]           Verif new account creation in sales console
    [tags]                    Account 
    Appstate                Home 
   Login To Salesforce     # login block
    
    VerifyText                Accounts
    ClickText                 Accounts
    ClickText                 New
    UseModal                  On
    VerifyText                New Account
    ${AName}                  FakerLibrary.Company
    TypeText                  Account Name                ${AName}
    ComboBox                  Parent Account              ${Account.Parent_Account}
    ${Account_Number}         FakerLibrary.Random Number
    ${Account_Number}         Convert To String           ${Account_Number}
    TypeText                  Account Number              ${Account_Number}
    ${Account_Site}           Generate Random String      10                          abcdefghijklmnopqrstuvwxyz
    TypeText                  Account Site                www.${Account_Site}.com
    PickList                  Type                        ${Account.Type}
    PickList                  Industry                    ${Account.Industry}
    ${Annual_Revenue}         Generate Random String      3                           123456789
    TypeText                  Annual Revenue              ${Annual_Revenue}
    PickList                  Rating                      ${Account.Rating}
    ${Phone}                  Generate Random String      10                          123456789
    TypeText                  Phone                       ${Phone}
    ${Fax}                    Generate Random String      10                          1234567890bcdefghijklmnopqrstuvwxyz
    TypeText                  Fax                         ${Fax}
    TypeText                  Website                     www.${Account_Site}.com
    ${Ticker_symbol}          Generate Random String      5                           abcdefghijklmnopqrstuvwxyz
    TypeText                  Ticker Symbol               ${Ticker_symbol}
    PickList                  Ownership                   ${Account.Ownership}
    ${Employees}              Generate Random String      3                           123456789
    TypeText                  Employees                   ${Employees}
    TypeText                  SIC Code                    ${Account_Number}

    #Entering Billing and Shipping Address Details
    ${Billingstreet}          FakerLibrary.Street Address
    ScrollTo                  Billing Address
    TypeText                  Billing Street              ${Billingstreet}
    ${billingcity}            FakerLibrary.City
    TypeText                  Billing City                ${billingcity}
    ${Billingzip}             FakerLibrary.Postcode
    TypeText                  Billing Zip/Postal Code     ${Billingzip}
    TypeText                  Billing State/Province      ${Account.BillingState}
    ${Billing_Country}        FakerLibrary.Country
    TypeText                  Billing Country             ${Billing_Country}
    TypeText                  Shipping Street             ${Billingstreet}
    TypeText                  Shipping City               ${billingcity}
    TypeText                  Shipping Zip/Postal Code    ${Billingzip}
    TypeText                  Shipping State/Province     ${${Account.Billing State}}
    Typetext                  Shipping Country            ${Billing_Country}
    # Entering Addtional Information
    PickList                  Customer Priority           ${Account.Customer Priority}
    ${SLA_Expiration_Date}    Get Current Date            result_format=%d/%m/%Y
    TypeText                  SLA Expiration Date         ${SLA_Expiration_Date}
    ${Number_of_Locations}    Generate Random String      2                           1234567890
    TypeText                  Number of Locations         ${Number_of_Locations}
    PickList                  Active                      ${Account.Active}
    PickList                  SLA                         ${Account.SLA}
    ${SLA_Serial_Number}      Generate Random String      9                           1234567890
    TypeText                  SLA Serial Number           ${SLA_Serial_Number}
    PickList                  Upsell Opportunity          ${Account.Upsell Opportunity}
    # Entering Description information
    ScrollTo                  Description
    # ${Description}          FakerLibrary.Text
    TypeText                  Description                 ${Account.Description}
    ClickText                 Save                        partial_match=False
    UseModal                  Off
    # Verifying Account Details page
    ClickText                 Details
    VerifyField               Account Name                ${AName}
    VerifyField               Parent Account              ${Account.Parent_Account}
    VerifyField               Account Number              ${Account_Number}
    VerifyField               Account Site                www.${Account_Site}.com
    VerifyField               Type                        ${Account.Type}
    VerifyField               Industry                    ${Account.Industry}
    VerifyField               Annual Revenue              ${Annual_Revenue}           partial_match=True
    VerifyField               Rating                      ${Account.Rating}
    VerifyField               Phone                       ${Phone}
    VerifyField               Fax                         ${Fax}
    VerifyField               Website                     www.${Account_Site}.com
    VerifyField               Ticker Symbol               ${Ticker_symbol}
    VerifyField               Ownership                   ${Account.Ownership}
    VerifyField               Employees                   ${Employees}
    VerifyField               SIC Code                    ${Account_Number}
    ScrollTo                  Billing Address
    VerifyField               Billing Address             ${Billingstreet}            partial_match=True
    VerifyField               Shipping Address            ${Billingstreet}            partial_match=True
    VerifyField               Customer Priority           ${Account.Customer Priority}
    VerifyField               SLA Expiration Date         ${SLA_Expiration_Date}
    VerifyField               Number of Locations         ${Number_of_Locations}
    VerifyField               Active                      ${Account.Active}
    VerifyField               SLA                         ${Account.SLA}
    VerifyField               SLA Serial Number           ${SLA_Serial_Number}
    VerifyField               Upsell Opportunity          ${Account.Upsell Opportunity}
    Scrollto                  Description
    VerifyField               Description                 ${Account.Description}
    Logout From Salesforce   #Logout block









