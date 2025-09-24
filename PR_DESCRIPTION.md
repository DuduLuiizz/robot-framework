# feat: complementar testes com cenários do Amazon Q


**O que foi adicionado**


- Nova suite de testes: `tests/amazonq_extra_reservas.robot` com cenários extras sugeridos pelo Amazon Q:
- Criar reserva com campo obrigatório faltando
- Criar reserva com datas inválidas
- Tentar atualizar uma reserva sem autenticação
- Atualização parcial (PATCH) usando token
- Novos payloads em `dados/reservas/`:
- `reserva_invalida_missing_firstname.json`
- `reserva_invalid_dates.json`


**Como validar localmente**
- Ajuste o `BASE_URL` se necessário (o projeto já usa `https://restful-booker.herokuapp.com` por padrão).
- Rode os comandos do checklist abaixo.


**Observações sobre o uso do Amazon Q**
- Onde foi efetivo:
- Sugestão de cenários de borda (datas inválidas, falta de campos).
- Indicação de testes que verificam comportamento com/sem token.
- Limitações:
- Não substitui conhecimento do negócio; status codes exatos podem variar e precisam validação manual.