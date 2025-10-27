# Blueprint: Mente+ App

## Visão Geral

O Mente+ é um aplicativo de saúde mental para iOS e Android, desenvolvido em Flutter com Firebase. O objetivo é apoiar usuários de 16 a 40 anos no caminho para o autoconhecimento, controle do estresse e gestão da ansiedade através de uma experiência personalizada, gamificada e, opcionalmente, conectada a profissionais de psicologia.

## Arquitetura e Design

- **Arquitetura:** Clean Architecture com camadas de `presentation`, `data`, e `domain`. A estrutura de pastas seguirá o padrão *feature-first*.
- **Gestão de Estado:** `Riverpod` para uma gestão de estado reativa e escalável.
- **Navegação:** `go_router` para navegação declarativa, deep linking e um fluxo de rotas bem definido.
- **UI/UX:** Design clean e acolhedor, com um tema claro e escuro. A identidade visual é construída sobre um gradiente primário (`#067EC9` → `#7A8CFF`), tipografia com `Sora` e `Montserrat`, e componentes reutilizáveis para garantir consistência.
- **Acessibilidade:** Conformidade com o padrão AA, suporte a leitores de tela e tipografia dinâmica.

## Plano de Implementação da Sessão Atual

O foco desta sessão é estabelecer a fundação do projeto e implementar o fluxo de autenticação e onboarding.

### Passo 1: Estrutura e Configuração do Projeto

1.  **Limpar Projeto:** Remover o código de exemplo inicial.
2.  **Adicionar Dependências:**
    -   `google_fonts`: Para as fontes Sora e Montserrat.
    -   `flutter_riverpod` & `riverpod_generator`: Para gestão de estado.
    -   `go_router`: Para navegação.
    -   `firebase_core`, `firebase_auth`, `cloud_firestore`: Para integração com Firebase.
    -   `very_good_analysis`: Para análise de código estrita.
    -   `build_runner`: Para execução de geradores de código.
3.  **Estrutura de Pastas:** Criar a arquitetura de camadas e features:
    ```
    lib/
    ├── src/
    │   ├── core/           # Widgets, theming, constants
    │   ├── data/           # Repositórios e fontes de dados
    │   ├── domain/         # Modelos e casos de uso
    │   └── features/       # Módulos da UI (auth, home, etc.)
    │       ├── auth/
    │       └── home/
    └── main.dart
    ```
4.  **Análise de Código:** Configurar o `analysis_options.yaml` para usar `very_good_analysis`.

### Passo 2: Theming e Estilo Visual

1.  **Fontes:** Integrar as fontes `Sora` e `Montserrat` via `google_fonts`.
2.  **Cores:** Definir os tokens de cor em um arquivo `app_colors.dart`.
3.  **Tema:** Criar um `app_theme.dart` com `ThemeData` para os modos claro e escuro, aplicando as cores, fontes, e estilos de componentes (AppBar, ElevatedButton, etc.).
4.  **Provider de Tema:** Implementar um `ThemeProvider` com Riverpod para permitir a troca de tema.

### Passo 3: Configuração do Firebase e Navegação

1.  **Firebase:** Garantir que a configuração do Firebase (`firebase_options.dart`) esteja presente e seja chamada no `main.dart`.
2.  **Rotas:** Configurar o `go_router` com as rotas iniciais: `/splash`, `/login`, `/home`.
3.  **`main.dart`:** Atualizar o entrypoint para inicializar o Firebase, envolver o app com `ProviderScope` e usar o `MaterialApp.router`.

### Passo 4: Autenticação e Onboarding

1.  **Tela de Splash:** Uma tela inicial que aguarda a inicialização e define a rota inicial.
2.  **Tela de Login:** UI para login com e-mail/senha.
3.  **Lógica de Auth:** Criar um `AuthRepository` e um `StateNotifierProvider` para gerenciar o estado de autenticação do usuário.
4.  **Onboarding:** (Stub inicial) Criar as páginas do questionário de onboarding que serão exibidas após o primeiro login.
