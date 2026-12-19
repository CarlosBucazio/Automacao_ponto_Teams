```

---

## 🔄 Fluxos no Power Automate

### Horário de Almoço
| Equipe Interna | Cliente |
| :---: | :---: |
| ![Fluxo Almoço Equipe](flows/flow_inicio_almoco_UP.png) | ![Fluxo Almoço Cliente](flows/flow_almoco_GC.png) |

### Encerramento de Expediente
| Equipe Interna | Cliente |
| :---: | :---: |
| ![Fluxo Encerramento Equipe](flows/flow_fim_UP.png) | ![Fluxo Encerramento Cliente](flows/flow_fim_GC.png) |

---

## ⚙️ Como Configurar e Usar

### 1. Clonar o repositório
```powershell
git clone [https://github.com/CarlosBucazio/Automacao_ponto_Teams.git](https://github.com/CarlosBucazio/Automacao_ponto_Teams.git)
cd Automacao_ponto_Teams
```

### 2. Configurar as variáveis locais
1. Copie o arquivo `config.example.json` e renomeie a cópia para `config.json`.
2. Cole as URLs dos seus Webhooks do Power Automate (`flowUrl`) e ajuste os e-mails e mensagens conforme a sua equipe.
> ⚠️ **Segurança:** O arquivo `config.json` está listado no `.gitignore` para evitar o envio acidental de URLs privadas ou e-mails corporativos.

### 3. Executar
Para o horário de almoço:
```powershell
.\scripts\sair-almoco.ps1
```

Para encerrar o expediente:
```powershell
.\scripts\encerramento.ps1
```

---

## 🔒 Boas Práticas de Segurança
- **Nunca** faça commit das URLs reais dos Webhooks HTTP do Power Automate.
- Substitua e-mails, nomes de clientes e canais corporativos por placeholders antes de publicar forks ou adaptações.

---

## 👨‍💻 Autor
Desenvolvido por **Carlos Eduardo Bucazio**  
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/SEU-USUARIO-AQUI/)