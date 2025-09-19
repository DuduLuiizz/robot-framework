*** Settings ***

Library     JSONLibrary
Resource    ../../resources/keywords_reservas.robot

*** Test Cases ***

Listar Todas As Reservas
    ${lista}=    Listar Reservas
    Should Not Be Empty    ${lista}
