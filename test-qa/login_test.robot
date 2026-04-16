*** Settings ***
Library     SeleniumLibrary
Resource    ../resources/login_page.robot
Resource    ../resources/resource.robot

*** Test Cases ***
User Can Login With Valid Credentials
    Open Browser To Login Page
    Login With Valid Credentials
    Verify Login Success
    Close Browser