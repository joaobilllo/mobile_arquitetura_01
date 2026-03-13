# mobile_arquitetura_01

Aplicação Flutter que consome a FakeStore API (`https://fakestoreapi.com/products`) para exibir produtos, organizada em camadas (presentation, domain, data, core).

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

## Executando
1) Instale dependências: `flutter pub get`
2) Rode o app: `flutter run`

## Testes
`flutter test`
