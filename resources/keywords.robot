*** Settings ***
Resource    keywords_reservas.robot

*** Test Cases ***
Setup Sessao e Login
    Criar Sessao
    Fazer Login

Criar Reserva Valida
    ${resp}=    Criar Reserva    reserva_update.json
    Should Be Equal As Integers    ${resp.status_code}    200
    ${id}=    Get From Dictionary    ${resp.json()}    bookingid
    Should Be True    ${id} > 0

Criar Reserva Invalida
    Should Be True    ${ID_RESERVA} != None

Listar Reservas
    ${lista}=    Listar Reservas
    Should Not Be Empty    ${lista}

Obter Reserva Por ID
    ${resp}=    Criar Reserva    reserva_update.json
    ${id}=    Get From Dictionary    ${resp.json()}    bookingid
    ${reserva}=    Obter Reserva Por ID    ${id}
    Should Be Equal    ${reserva['firstname']}    Lucas

Atualizar Reserva Valida
    ${resp}=    Criar Reserva    reserva_update.json
    ${id}=    Get From Dictionary    ${resp.json()}    bookingid
    ${resp_update}=    Atualizar Reserva    ${id}    reserva_update.json
    Should Be Equal As Integers    ${resp_update.status_code}    200
    Should Be Equal    ${resp_update.json()['firstname']}    Lucas



Deletar Reserva
    ${resp}=    Criar Reserva    reserva_update.json
    ${id}=    Get From Dictionary    ${resp.json()}    bookingid
    ${resp_delete}=    Deletar Reserva    ${id}
    Should Be Equal As Integers    ${resp_delete.status_code}    201

# Edge case: Atualizar reserva com checkout antes do checkin
Atualizar Reserva Com Datas Invalidas
    ${resp}=    Criar Reserva    reserva_update.json
    ${id}=    Get From Dictionary    ${resp.json()}    bookingid
    ${resp_update}=    Atualizar Reserva    ${id}    reserva_checkout_antes_checkin.json
    Should Be Equal As Integers    ${resp_update.status_code}    200

# Edge case: Atualizar reserva com tipo errado em depositpaid
Atualizar Reserva Com Tipo Errado
    ${resp}=    Criar Reserva    reserva_update.json
    ${id}=    Get From Dictionary    ${resp.json()}    bookingid
    ${resp_update}=    Atualizar Reserva    ${id}    reserva_depositpaid_string.json
    Should Be Equal As Integers    ${resp_update.status_code}    200