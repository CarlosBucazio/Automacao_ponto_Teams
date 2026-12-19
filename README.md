<div align="center">

# ⏰ Automação de Ponto & Status no Microsoft Teams

**Notifique sua equipe e clientes, copie seu status e encerre o expediente em segundos — direto do terminal.**

<br />

![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![Power Automate](https://img.shields.io/badge/Power_Automate-0066FF?style=for-the-badge&logo=powerautomate&logoColor=white)
![Microsoft Teams](https://img.shields.io/badge/Microsoft_Teams-6264A7?style=for-the-badge&logo=microsoftteams&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

</div>

<br />

---

## 🎯 Sobre o Projeto

Todo dia é a mesma rotina repetitiva: abrir o Microsoft Teams, avisar os colegas e clientes que saiu para o almoço (ou encerrou o expediente), mudar o status de disponibilidade e garantir que ninguém ficou sem aviso.

Este projeto resolve isso com **um único comando**: scripts em **PowerShell** disparam requisições **HTTP POST** para fluxos no **Microsoft Power Automate**, enviando notificações automáticas no Teams e já copiando o status formatado para o seu `Ctrl+V`.

---

## ✨ Principais Recursos

- ⚡ **Disparo rápido** via PowerShell para múltiplos fluxos simultâneos (ex.: Equipe Interna e Clientes).
- 📋 **Clipboard automático** com a mensagem de status pronta para colar no Teams.
- 🔒 **Segurança por padrão:** URLs de webhook, e-mails e mensagens ficam isolados em um `config.json` local, totalmente ignorado pelo `.gitignore`.
- 🧩 **Fácil de adaptar:** adicione ou remova fluxos editando apenas o JSON, sem tocar no código dos scripts.

---

## 🔄 Fluxos no Power Automate

> Arquitetura dos gatilhos HTTP responsáveis por receber o JSON do PowerShell e disparar as notificações no Teams.

### 🍽️ Horário de Almoço
| Equipe Interna | Cliente |
| :---: | :---: |
| ![Fluxo Almoço Equipe](flows/flow_inicio_almoco_UP.png) | ![Fluxo Almoço Cliente](flows/flow_almoco_GC.png) |

### 🌙 Encerramento de Expediente
| Equipe Interna | Cliente |
| :---: | :---: |
| ![Fluxo Encerramento Equipe](flows/flow_fim_UP.png) | ![Fluxo Encerramento Cliente](flows/flow_fim_GC.png) |

---

## 📂 Estrutura do Repositório

```text
Automacao_ponto_Teams/
├── flows/
│   ├── flow_inicio_almoco_UP.png   # Fluxo de almoço (Equipe Interna)
│   ├── flow_almoco_GC.png          # Fluxo de almoço (Cliente)
│   ├── flow_fim_UP.png             # Fluxo de encerramento (Equipe Interna)
│   └── flow_fim_GC.png             # Fluxo de encerramento (Cliente)
├── scripts/
│   ├── sair-almoco.ps1             # Dispara aviso de almoço + copia status
│   └── encerramento.ps1            # Dispara aviso de fim de expediente
├── config.example.json             # Modelo de configuração (sem dados reais)
├── .gitignore                      # Protege o config.json e dados sensíveis
├── LICENSE
└── README.md
```

---

## 🚀 Como Usar

### 1. Clone o repositório
```powershell
git clone https://github.com/CarlosBucazio/Automacao_ponto_Teams.git
cd Automacao_ponto_Teams
```

### 2. Configure suas credenciais locais
1. Copie o arquivo `config.example.json` e renomeie a cópia para `config.json`.
2. Preencha as URLs dos seus webhooks do Power Automate (`flowUrl`), os destinatários e as mensagens desejadas.

> ⚠️ **Importante:** O arquivo `config.json` já está listado no `.gitignore` para impedir que suas URLs privadas ou e-mails corporativos sejam enviados para o GitHub.

### 3. Execute os scripts

**Sair para o almoço:**
```powershell
.\scripts\sair-almoco.ps1
```

**Encerrar o expediente:**
```powershell
.\scripts\encerramento.ps1
```

---

## 🔒 Boas Práticas de Segurança

- **Nunca** faça commit das URLs reais de webhook HTTP do Power Automate (parâmetros `sig=` dão acesso direto ao disparo).
- Antes de publicar qualquer adaptação ou fork, utilize sempre o `config.example.json` com dados fictícios.

---

<div align="center">

Feito com ☕ e PowerShell por **Carlos Eduardo Bucazio**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/carlosbucaziogit /)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/CarlosBucazio)

</div>