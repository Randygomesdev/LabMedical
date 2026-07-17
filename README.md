# 🏥 LABMedical — Monorepo da Plataforma

Seja bem-vindo ao monorepo oficial do **LABMedical**, uma plataforma de gestão de inventário médico e acompanhamento clínico, projetada sob medida para atender à demanda operacional da Rede LABMedicine.

O projeto une duas frentes principais de tecnologia:
1. **Frontend (Angular 17):** Interface do usuário interativa, responsável por exibir os prontuários de pacientes, gráficos informativos de cadastros e telas de agendamento de consultas/exames.
2. **Backend (Java 17 / Spring Boot):** API robusta que fornece endpoints seguros para gerenciar usuários, cadastros médicos e dados persistidos no PostgreSQL.

---

## 🏗️ Arquitetura e Fluxo do Sistema

O LABMedical utiliza uma estrutura híbrida de dados para acelerar o desenvolvimento local e garantir consistência:

```mermaid
graph TD
    subgraph Cliente ["Interface Web"]
        FE["Frontend (Angular 17)"]:::frontend
    end

    subgraph MockAPI ["Mock de Dados (Inventário & Pacientes)"]
        JSON["json-server (Port 3000)"]:::redis
        DB_JSON[("db.json")]:::database
    end

    subgraph API_Real ["Serviço Principal Backend"]
        BE["Backend API (Spring Boot 3.3)"]:::service
        POSTGRES[("PostgreSQL DB (Port 5432)")]:::database
    end

    %% Fluxos de Comunicação
    FE -->|Busca & Persistência CRUD| JSON
    JSON --> DB_JSON
    FE -.->|Chamadas API futuras / Gestão de Contas| BE
    BE --> POSTGRES

    %% Estilos CSS
    classDef frontend fill:#dd0031,stroke:#333,stroke-width:2px,color:#fff;
    classDef service fill:#6db33f,stroke:#333,stroke-width:2px,color:#fff;
    classDef database fill:#336791,stroke:#333,stroke-width:2px,color:#fff;
    classDef redis fill:#b8860b,stroke:#333,stroke-width:2px,color:#fff;
```

---

## 📁 Organização das Pastas

```text
LabMedical/
├── Backend/        # API REST em Java 17 + Spring Boot 3.3 (Maven)
│   ├── src/        # Código-fonte da aplicação Java
│   ├── .env        # Configuração das credenciais do PostgreSQL local
│   ├── pom.xml     # Arquivo de dependências Maven
│   └── mvnw.cmd    # Wrapper do Maven para execução portátil
├── Frontend/       # Aplicação Web SPA desenvolvida em Angular 17
│   ├── src/        # Componentes, rotas e estilos da interface
│   ├── db.json     # Banco de dados simulado (usado pelo json-server)
│   └── package.json# Scripts e dependências NPM
└── start-all.ps1   # Script PowerShell para inicialização rápida do ecossistema
```

---

## ⚡ Tecnologias por Camada

### Frontend (Pasta `Frontend/`)
* **Framework:** Angular 17.2.3
* **Estilização:** Bootstrap 5.3.3 + Angular Material
* **Banco de Dados Local:** LocalStorage/SessionStorage (usados para fluxo simplificado de autenticação e simulação de JWT).
* **Banco de Dados Mock:** `json-server` operando na porta `3000` para consumo do inventário de dados de pacientes.

### Backend (Pasta `Backend/`)
* **Linguagem:** Java 17
* **Framework:** Spring Boot 3.3.4
* **Persistência:** Spring Data JPA + Hibernate + PostgreSQL
* **Validação:** Spring Validation + Lombok

---

## 🚀 Como Executar o Projeto

### 1. Pré-requisitos
* **Java SDK 17** instalado.
* **Node.js 18+** e gerenciador `npm`.
* **PostgreSQL** instalado e ativo no seu sistema operacional.
* **Windows Terminal** (recomendado para a inicialização automática).

### 2. Configuração do Banco de Dados PostgreSQL (Backend)
1. Crie um banco de dados vazio chamado `labmedicationbd` no seu PostgreSQL local.
2. Certifique-se de que o arquivo `.env` foi configurado na pasta `Backend/` com as suas credenciais reais de acesso do banco:
   ```properties
   SPRING_DATASOURCE_URL=jdbc:postgresql://localhost:5432/labmedicationbd
   SPRING_DATASOURCE_USERNAME=seu_usuario
   SPRING_DATASOURCE_PASSWORD=sua_senha
   ```

---

### 3. Execução

#### Opção A: Inicialização Rápida (Recomendada no Windows)
Na pasta raiz do monorepo (`C:\Projects\LabMedical`), abra o PowerShell e execute:
```powershell
.\start-all.ps1
```
Esse script abrirá automaticamente o **Windows Terminal** com três abas dedicadas:
1. Inicia o **Backend Java** (usando o wrapper `.\mvnw spring-boot:run`).
2. Sobe o banco de dados simulado do **json-server** na porta `3000`.
3. Inicia o **servidor de testes do Angular** na porta `4200` (`http://localhost:4200`).

#### Opção B: Inicialização Manual

1. **Rodar o Backend:**
   ```bash
   cd Backend
   ./mvnw spring-boot:run
   ```
2. **Rodar o Banco Mock (json-server):**
   ```bash
   cd Frontend
   npm install json-server
   npx json-server --watch db.json --port 3000
   ```
3. **Rodar o Frontend Angular:**
   ```bash
   cd Frontend
   npm install
   npm start
   ```
   Acesse a aplicação no navegador em `http://localhost:4200`.

---

Desenvolvido por [Randy Gomes](https://github.com/randygomesdev).
