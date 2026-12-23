*** Settings ***
Documentation             Example resource file with custom keywords. NOTE: Some keywords below may need
...                       minor changes to work in different instances.
Resource                  ../resources/common.robot
Library                   QForce
Library                   QWeb
Library                   String
Library                   DateTime

*** Keywords ***  
Login To Salesforce
    [Documentation]       Reusable block for login. Uses the CRT variables login_url, username and password by default.
    Appstate                Home 
    LaunchApp               Sales
    VerifyText              Sales
Logout From Salesforce
    [Documentation]       Reusable block for logout. Opens the profile menu and logs out.
    ClickText             View profile
    ClickText             Log Out
    VerifyInputElement    Username                    timeout=30

