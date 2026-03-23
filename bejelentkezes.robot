*** Settings ***
Library           SeleniumLibrary




*** Test Cases ***
Bejelentkezés jól
    Open Browser    https://parking-garage-app.netlify.app/    FireFox
    Click Element    id:login-link
    Input Text    id:email    lazar.kevin.krisztofer@diak.szbi-pg.hu
    Input Password    id:password    jelszo123
    Click Element    id:login-button
    Sleep    2s
    Close Browser

Bejelentkezés hibas jelszóval
    Open Browser    https://parking-garage-app.netlify.app/    FireFox
    Click Element    id:login-link
    Input Text    id:email    lazar.kevin.krisztofer@diak.szbi-pg.hu
    Input Password    id:password    jelszo12
    Click Element    id:login-button
    Wait Until Page Contains    Invalid email or password.
    Sleep    2s
    Close Browser
    

Bejelentkezés hibas emaillel
    Open Browser    https://parking-garage-app.netlify.app/    FireFox
    Click Element    id:login-link
    Input Text    id:email    lazar.kevin.krisztofer@diak.szbi-pg.huuuuuu
    Input Password    id:password    jelszo123
    Click Element    id:login-button
    Wait Until Page Contains    Invalid email or password.
    Sleep    2s
    Close Browser

Bejelentkezés ures adattal
    Open Browser    https://parking-garage-app.netlify.app/    FireFox
    Click Element    id:login-link
    Input Text    id:email    ${EMPTY}
    Input Password    id:password    ${EMPTY}
    Click Element    id:login-button
    Sleep    2s
    Close Browser


Kijelentkezés
    Open Browser    https://parking-garage-app.netlify.app/    FireFox
    Click Element    id:login-link
    Input Text    id:email    lazar.kevin.krisztofer@diak.szbi-pg.hu
    Input Password    id:password    jelszo123
    Click Element    id:login-button
    Wait Until Element Is Visible    class:logout-button
    Click Button    class:logout-button
    Sleep    2s
    Close Browser