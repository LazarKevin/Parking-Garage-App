*** Settings ***
Library           SeleniumLibrary


*** Test Cases ***
Auto rögzítése
    Open Browser    https://parking-garage-app.netlify.app/    FireFox
    Click Element    id:login-link
    Input Text    id:email    lazar.kevin.krisztofer@diak.szbi-pg.hu
    Input Password    id:password    jelszo123
    Click Element    id:login-button

    Wait Until Element Is Visible    id:home-cars-button
    Click Element    id:home-cars-button
    Wait Until Element Is Visible    class:add-button
    Click Button    class:add-button
    Input Text    id:brand    Bmw
    Input Text    id:model    X5
    Input Text    id:licensePlate    ABC-123

    Textfield Value Should Be    id:brand    Bmw
    Textfield Value Should Be    id:model    X5
    Textfield Value Should Be    id:licensePlate    ABC-123
    Click Button    class:submit-button
    Sleep    2s
    Close Browser

