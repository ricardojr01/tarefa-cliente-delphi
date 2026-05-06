# TarefaCliente (VCL Client)

Este é o **Cliente VCL** desenvolvido em Delphi com o objetivo de consumir a API REST (TarefaAPI) e fornecer uma interface gráfica Rica, Responsiva e *Thread-Safe* para gerenciamento de tarefas e exibição de estatísticas.

## 🚀 Tecnologias e Boas Práticas

- **Delphi 12 Community**
- **Arquitetura em Camadas** (Models, Views e Services)
- **SOLID & Clean Code**: Alta coesão e baixo acoplamento.
- **TRESTClient Nativo**: Consumo REST sem dependências de terceiros.
- **REST.Json**: Desserialização limpa com atributos `[JSONName]`.
- **Programação Assíncrona**: Uso intensivo de `TTask` e `TThread.Queue / TThread.Synchronize` para evitar travamentos da interface (UI Freeze).
- **Sem Memory Leaks**: Gerenciamento rígido do ciclo de vida dos objetos (blocos `try..finally`) e uso do `ReportMemoryLeaksOnShutdown`.
- **Autenticação**: Suporte nativo a *Basic Authentication* integrado à requisição.

## 🛠️ Como Executar

1. Certifique-se de que a **API (Servidor)** esteja rodando (por padrão na porta `9000`).
2. Abra o arquivo `TarefaCliente.dproj` na sua IDE do Delphi.
3. Compile e rode o projeto (`F9`).

> [!NOTE]
> A aplicação está configurada para conectar na API em `http://localhost:9000`. Se a sua API roda em outra porta, altere a URL base na instanciação do `TTarefaService` no `ufrmMain.pas`.
> A autenticação já está configurada nativamente na classe de serviço (`admin` / `admin123`).

## 📊 Funcionalidades

- **Dashboard Integrado**: Exibe o Total de Tarefas, Média de Prioridades e Tarefas Concluídas nos últimos 7 dias no topo da tela principal.
- **Listagem Veloz**: Exibe as tarefas utilizando um `TListView` customizado, atualizado de forma totalmente assíncrona.
- **Ações Rápidas**: Inclusão de Novas Tarefas via formulário modal, Exclusão direta e opção prática para mudar o Status (`Pendente`, `Concluída`, `Cancelada`).
