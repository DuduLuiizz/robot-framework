*** Settings ***
Resource    ../../resources/keywords_reservas.robot
Suite Setup    Criar Sessao

*** Keywords ***
Setup Inicial
    Criar Sessao
    

*** Test Cases ***
Criar Reserva Válida
    ${body}=    Load JSON From File    ${CURDIR}/../../dados/reservas/reserva_valida.json
    ${resp}=    POST On Session    restful    /booking    json=${body}
    Should Be Equal As Integers    ${resp.status_code}    200
    ${json}=    Convert To Dictionary    ${resp.json()}
    Set Suite Variable    ${ID_RESERVA}    ${json["bookingid"]}
    Log    ID da reserva criada: ${ID_RESERVA}
    
Criar Reserva Invalida
    ${dados}=    Load JSON From File    ${EXECDIR}/dados/reservas/reserva_invalida.json
    ${resp}=    POST On Session    restful    /booking    json=${dados}    expected_status=500
    Should Be Equal As Integers    ${resp.status_code}    500

Listar Todas As Reservas
    ${lista}=    Listar Reservas
    Should Not Be Empty    ${lista}


Obter Reserva Por ID
    ${response}=    GET On Session    restful    /booking/${ID_RESERVA}
    Should Be Equal As Integers    ${response.status_code}    200

Obter Reserva Inexistente
    ${resp}=    GET On Session    restful    /booking/999999    expected_status=404
    Should Be Equal As Integers    ${resp.status_code}    404

Fazer Login
    ${LOGIN}=    Load JSON From File    ${EXECDIR}/dados/login.json
    ${resp}=    POST On Session    restful    /auth    json=${LOGIN}
    Should Be Equal As Integers    ${resp.status_code}    200
    ${json}=    Convert To Dictionary    ${resp.json()}
    ${token}=   Get From Dictionary    ${json}    token
    Set Suite Variable    ${TOKEN}    ${token}
    Log    Token gerado: ${TOKEN}

Atualizar Reserva Existente
    ${response}=    Atualizar Reserva    ${ID_RESERVA}    reserva_update.json
    Should Be Equal As Strings    ${response.status_code}    200

Deletar Reserva Existente
    ${response}=    Deletar Reserva    ${ID_RESERVA}
    Should Be True    ${response.status_code} in [200,201,204]


Deletar Reserva Inexistente
    ${response}=    Deletar Reserva    999999
    Should Be True    ${response.status_code} in [404,405]

