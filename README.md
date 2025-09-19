# 🧪 Automação de Testes de API com Robot Framework

Este projeto contém testes automatizados da API [Restful-Booker](https://restful-booker.herokuapp.com/apidoc/index.html) utilizando **Robot Framework**.
A proposta é praticar os principais verbos HTTP (`GET`, `POST`, `PUT`, `DELETE`) e reforçar o aprendizado sobre autenticação com **token**.

---

## 📚 Objetivo da Prática

* Criar um projeto de automação do zero usando Robot Framework.
* Testar múltiplas rotas da API Restful-Booker.
* Implementar cenários positivos e negativos.
* Versionar o código diariamente em uma branch dedicada no Git.

---

## 🚀 Tecnologias Utilizadas

* [Robot Framework](https://robotframework.org/)
* [RequestsLibrary](https://marketsquare.github.io/robotframework-requests/)
* [JSONLibrary](https://github.com/robotframework-thailand/robotframework-jsonlibrary)
* [Collections](https://robotframework.org/robotframework/latest/libraries/Collections.html)

---

## 📂 Estrutura do Projeto

```
Trabalho-Robot/
├── dados/
│   ├── reservas/
│   │   ├── reserva_valida.json
│   │   ├── reserva_invalida.json
│   │   └── reserva_update.json
│   └── login.json
├── resources/
│   └── keywords_reservas.robot
├── testes/
│   ├── reservas.robot
│   └── listar_reservas.robot
├── .gitignore
└── README.md
```

---

## 🧩 Funcionalidades Testadas

* **Criar Reserva Válida** ✅
* **Criar Reserva Inválida** ❌ (validação de erro)
* **Listar Todas as Reservas**
* **Obter Reserva por ID**
* **Obter Reserva Inexistente**
* **Login e geração de Token** 🔑
* **Atualizar Reserva Existente**
* **Deletar Reserva Existente**
* **Deletar Reserva Inexistente**

---

## ▶️ Como Executar os Testes

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/seu-repo.git
cd Trabalho-Robot
```

### 2. Crie e ative um ambiente virtual (opcional, mas recomendado)

```bash
python -m venv .venv
source .venv/bin/activate   # Linux/Mac
.venv\Scripts\activate      # Windows
```

### 3. Instale as dependências

```bash
pip install -r requirements.txt
```

> Se não tiver o arquivo `requirements.txt`, instale manualmente:

```bash
pip install robotframework requests robotframework-requests robotframework-jsonlibrary
```

### 4. Execute os testes

```bash
robot testes
```

---

## 📊 Relatórios

Após a execução, serão gerados automaticamente:

* `output.xml`
* `log.html`
* `report.html`

Abra o `report.html` no navegador para visualizar os resultados detalhados ✅

---

## 🌱 Branch de Desenvolvimento

Durante esta sprint, as atualizações foram versionadas diariamente em uma **branch dedicada** no Git.

Fluxo sugerido:

```bash
git checkout -b feature/api-tests
git add .
git commit -m "Implementação inicial dos testes de reservas"
git push origin feature/api-tests
```

---

## 💡 Exemplo de Payloads Usados

### Reserva Válida

```json
{
  "firstname": "Joao",
  "lastname": "Bruno",
  "totalprice": 111,
  "depositpaid": true,
  "bookingdates": {
    "checkin": "2025-01-01",
    "checkout": "2025-01-10"
  },
  "additionalneeds": "Breakfast"
}
```

### Reserva Inválida

```json
{
  "firstname": "Invalid",
  "lastname": 12345,
  "totalprice": "abc",
  "depositpaid": "yes",
  "bookingdates": {
    "checkin": "20-09-2025",
    "checkout": "25-09-2025"
  }
}
```

### Login

```json
{
  "username": "admin",
  "password": "password123"
}
```

---

## 📌 Observações

* O parâmetro `verify=False` foi usado para evitar problemas de SSL na criação da sessão.
* Os testes foram estruturados em **Keywords reutilizáveis** dentro de `resources/keywords_reservas.robot`.
* Foram contemplados cenários **positivos** e **negativos** para reforçar boas práticas de automação.

---

👨‍💻 Desenvolvido como prática de automação de testes com Robot Framework.
