# mobile_arquitetura_01

Aplicacao Flutter com autenticacao DummyJSON e listagem de produtos, organizada em camadas (presentation, domain, data, core). O projeto foi evoluido em atividades descritas abaixo.

## Arquitetura
- **core**: utilidades comuns (HTTP client, exceções).
- **data**: modelos, datasources remotos e implementação de repositório.
- **domain**: entidades, contratos de repositório e casos de uso.
- **presentation**: telas, controle de estado (ChangeNotifier) e widgets.

## Estrutura de pastas
```
lib/
  core/
  data/
  domain/
  presentation/
```

## Atividade 1 — Estado e Favoritos
- Lista produtos da API DummyJSON.
- Gerenciamento de estado com **Provider/ChangeNotifier**.
- Toggle de favorito por produto e contador no AppBar da lista.
- Estados de carregamento, erro e vazio com atualização automática.

## Atividade 2 — Navegacao em Multiplas Telas
- Fluxo: **Login → Tela de produtos → Tela de detalhes**.
- Tela de login com validacao de campos e autenticacao na DummyJSON.
- Tela de produtos consome `/products` e mantem favoritos.
- Ao tocar em um item, abre detalhes via `/products/{id}` exibindo dados do produto.
- Navegacao com `Navigator.push` e retorno com `Navigator.pop`.

## Autenticacao DummyJSON
- Rota de login: `POST /auth/login`.
- Sessao salva com token em `shared_preferences`.
- Perfil do usuario via `GET /auth/me`.
- Logout limpa a sessao.

Credenciais de teste (DummyJSON):
- Usuario: `emilys`
- Senha: `emilyspass`

### Questionario (Atividade 2)
1) Estrutura antes das novas telas: app de uma tela listando produtos da FakeStore, com Provider/ChangeNotifier gerenciando carregamento/erro/favoritos.
2) Fluxo após navegação: Tela inicial → Tela de produtos → Tela de detalhes (push) e retorno com back/pop.
3) Papel do `Navigator.push()`: empilhar uma nova rota (ex.: da home para produtos; da lista para detalhes) e navegar para a próxima tela.
4) Papel do `Navigator.pop()`: remover a rota atual e voltar para a anterior (detalhes → lista; lista → home).
5) Envio de dados para detalhes: a instância de `Product` selecionada é passada via construtor no `MaterialPageRoute` para `ProductDetailPage`.
6) Dependência da tela de detalhes: ela usa o objeto recebido da tela anterior para evitar nova requisição e manter consistência (incluindo favorito).
7) Principais mudanças: criação da Home, tela de detalhes, cards clicáveis, navegação com push/pop e preservação do fluxo de favoritos.
8) Dificuldades: encaixar a navegação sem quebrar o estado existente, passar todos os dados necessários e manter o toggle de favoritos funcionando após o refactor.

## Como executar
1) Instale dependencias: `flutter pub get`
2) Rode o app: `flutter run`

## Testes
`flutter test`
