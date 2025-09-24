*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://restful-booker.herokuapp.com

*** Keywords ***
Criar Sessao
    Create Session    restful    ${BASE_URL}    verify=False

Fazer Login
    ${LOGIN}=    Load JSON From File    ${EXECDIR}/dados/login.json
    ${resp}=    POST On Session    restful    /auth    json=${LOGIN}
    Should Be Equal As Integers    ${resp.status_code}    200
    ${token}=    Get From Dictionary    ${resp.json()}    token
    Set Suite Variable    ${TOKEN}    ${token}
    Log    Token gerado: ${TOKEN}

Autenticar Usuario
    ${LOGIN}=    Load JSON From File    ${EXECDIR}/dados/login.json
    ${resp}=    POST On Session    restful    /auth    json=${LOGIN}
    Should Be Equal As Integers    ${resp.status_code}    200
    ${token}=    Get From Dictionary    ${resp.json()}    token
    Set Suite Variable    ${TOKEN}    ${token}
    Log    Token gerado: ${TOKEN}
Criar Reserva
    [Arguments]    ${arquivo_json}
    ${dados}=    Load JSON From File    ${EXECDIR}/dados/reservas/${arquivo_json}
    ${resp}=    POST On Session    restful    /booking    json=${dados}
    Should Be Equal As Integers    ${resp.status_code}    200
    Salvar ID Da Reserva    ${resp}
    RETURN    ${resp}

Criar Reserva Invalida
    ${dados}=    Load JSON From File    ${EXECDIR}/dados/reservas/reserva_invalida.json
    ${resp}=    POST On Session    restful    /booking    json=${dados}    expected_status=500
    Should Be Equal As Integers    ${resp.status_code}    500

Salvar ID Da Reserva
    [Arguments]    ${response}
    ${ID_RESERVA}=    Get From Dictionary    ${response.json()}    bookingid
    Set Suite Variable    ${ID_RESERVA}
    Log    Reserva criada com ID: ${ID_RESERVA}


Listar Reservas
    ${resp}=    GET On Session    restful    /booking
    Should Be Equal As Integers    ${resp.status_code}    200
    ${lista}=    Set Variable    ${resp.json()}
    Log    ${lista}
    RETURN    ${lista}

Obter Reserva Por ID
    [Arguments]    ${id}
    ${resp}=    GET On Session    restful    /booking/${id}
    Should Be Equal As Integers    ${resp.status_code}    200
    ${reserva}=    Set Variable    ${resp.json()}
    Log    ${reserva}
    RETURN    ${reserva}

Atualizar Reserva
    [Arguments]    ${id}    ${arquivo_json}    ${expected_status}=200
    ${dados}=    Load JSON From File    ${EXECDIR}/dados/reservas/${arquivo_json}
    ${headers}=    Create Dictionary    Content-Type=application/json    Cookie=token=${TOKEN}
    ${resp}=    PUT On Session    restful    /booking/${id}    json=${dados}    headers=${headers}    expected_status=${expected_status}
    Should Be Equal As Integers    ${resp.status_code}    ${expected_status}
    Log    ${resp.text}
    RETURN    ${resp}


Deletar Reserva
    [Arguments]    ${id}
    ${headers}=    Create Dictionary    Cookie=token=${TOKEN}
    ${resp}=    DELETE On Session    restful    /booking/${id}    headers=${headers}    expected_status=any
    Log    Status da exclusão: ${resp.status_code}
    RETURN    ${resp}
