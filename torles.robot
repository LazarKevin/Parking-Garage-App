*** Settings ***
Library           SeleniumLibrary

*** Test Cases ***
Torles
    Open Browser    https://parking-garage-app.netlify.app/    FireFox
    Click Element    id:login-link
    Input Text    id:email    lazar.kevin.krisztofer@diak.szbi-pg.hu
    Input Password    id:password    jelszo123
    Click Element    id:login-button
    Sleep    2s
    Click Element    //*[@id="cars-navbarlink"]
    Wait Until Element Is Visible    xpath=/html/body/div/main/div/div[2]/div[2]/div[3]/button[2]
    Click Element    xpath=/html/body/div/main/div/div[2]/div[2]/div[3]/button[2]
    Alert Should Be Present
    Sleep    2s
    Close Browser

Torles megsem
    Open Browser    https://parking-garage-app.netlify.app/    FireFox
    Click Element    id:login-link
    Sleep    1s
    Input Text    id:email    lazar.kevin.krisztofer@diak.szbi-pg.hu
    Input Password    id:password    jelszo123
    Click Element    id:login-button
    Sleep    2s
    Click Element    //*[@id="cars-navbarlink"]
    Wait Until Element Is Visible    xpath=/html/body/div/main/div/div[2]/div[2]/div[3]/button[2]
    Click Element    xpath=/html/body/div/main/div/div[2]/div[2]/div[3]/button[2]
    sleep    1s
    Alert Should Be Present    action=Mégse
    Sleep    2s
    Close Browser