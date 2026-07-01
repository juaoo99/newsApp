# newas

Um aplicativo Flutter de notícias que traz um feed de artigos, busca por notícias, detalhes de leitura e histórico de visualização.

## Visão Geral

`newas` é um app mobile que exibe notícias de forma visual e organizada, com suporte a:

- Feed de notícias com cards de destaque e lista horizontal
- Tela de detalhes de notícia com compartilhamento e abertura do artigo original
- Histórico de notícias visualizadas usando Hive
- Tema customizável via `ThemeProvider`
- Navegação por abas usando `BottomNavScreen`

## Estrutura do Projeto

### Diretórios principais

- `lib/main.dart` - inicialização do app, configuração do Hive e provider de tema
- `lib/data/models/` - definição do modelo `ArticleModel` para notícias
- `lib/data/services/` - lógica de serviço, incluindo `HistoryService` e chamadas à API
- `lib/presentation/home/` - telas e widgets da área principal de notícias
- `lib/themes/` - definição de tema claro/escuro e provider de tema

### Funcionalidades importantes

- `HistoryService` usa Hive para armazenar e recuperar o histórico de notícias
- `ProfilePage` exibe o histórico recente de artigos vistos
- `NewsDetails` salva automaticamente o artigo no histórico quando é aberto
- `BottomNavScreen` gerencia a navegação entre as abas do app

## Como Executar

1. Certifique-se de ter o Flutter instalado e configurado.
2. Abra o projeto no terminal em `c:\Users\jpssg\flutter_projects\newas`.
3. Execute:

```bash
flutter pub get
flutter run
```

## Dependências principais

- `flutter`
- `provider`
- `hive` e `hive_flutter`
- `url_launcher`
- `share_plus`
- `google_fonts`

## Observações

- O histórico de notícias é mantido localmente pelo Hive em `news_history_box`.
- O app depende de uma fonte de notícias que popula `ArticleModel`.
- Para gerar os adapters Hive, use `flutter pub run build_runner build --delete-conflicting-outputs`.
