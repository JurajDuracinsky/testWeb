*** Keywords ***

 Prihlasit Uzivatela
    [Arguments]    ${first_name}    ${last_name}    ${email}    ${date_of_birth}= 01 Jan 1995
    Input Text    id=firstName    ${first_name}
    Input Text    id=lastName     ${last_name}
    Wait Until Element Is Visible    id=userEmail    10s
    Input Text                      id=userEmail    ${email}
    Click Element    xpath=//label[@for="gender-radio-1"]
    Input Text    id=userNumber   1234567892
    Input Text     id=dateOfBirthInput   ${date_of_birth}
    Press Keys     id=dateOfBirthInput   ENTER
    Input Text     id=subjectsInput    Maths
    Press Keys    id=subjectsInput    ENTER
   # Scroll Element Into View    xpath=//label[@for='hobbies-checkbox-2']
    Click Element    xpath=//div[contains(@class,"custom-control custom-checkbox custom-control-inline")]  # Reading
   
Odoslanie Formulara
   Page Should Contain    demoqa
   Wait Until Page Contains Element    id=submit    10s
   Scroll Element Into View             id=submit
   Sleep    1s
   Execute JavaScript    document.getElementById('submit').click();
   Should Contain    xpath=//div[@id='mexample-modal-sizes-title-lg']    Thanks for submitting the form