


*** Settings ***
Library    SeleniumLibrary
Resource   login_keyword.robot

*** Variables ***
${BROWSER}    Chrome
${URL}        https://demoqa.com/automation-practice-form
${email}      test@test.sk


*** Test Cases ***
Login Test   
    Open Browser    ${URL}  ${BROWSER} 
    Prihlasit Uzivatela    John    Doe    novy@gmail.com    10 Jan 1990
    Odoslanie Formulara
    Close Browser


    SeleniumLibrary.Click Element 	 locator=id=submit 	 

Login Test2  
    Open Browser    ${URL}  ${BROWSER} 
    Prihlasit Uzivatela    fero    Doe    novy@gmail
    Odoslanie Formulara
    Close Browser


    SeleniumLibrary.Click Element 	 locator=id=submit 	 