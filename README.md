# Clube de Leitura

Aplicativo desenvolvido em **Flutter** com **Material 3** para gerenciar leituras de um clube de leitura em memória.

## Sobre o Aplicativo

O **Clube de Leitura** permite registrar e acompanhar livros lidos pelos participantes diretamente na memória da aplicação (sem necessidade de banco de dados externo). Ele foi estruturado de forma simples e didática, separando o modelo de dados e as telas de listagem e formulário.

## Estrutura do Projeto

- `lib/main.dart`: ponto de entrada da aplicação, configurando o `MaterialApp` com `useMaterial3: true` e abrindo a `ListaScreen`.
- `lib/models/leitura.dart`: modelo `Leitura` com os campos de dados.
- `lib/screens/lista_screen.dart`: tela principal (`ListaScreen`) responsável por exibir, criar, editar e excluir leituras na lista em memória.
- `lib/screens/form_screen.dart`: tela de formulário (`FormScreen`) usada tanto para cadastro quanto para edição de uma leitura.
- `test/widget_test.dart`: testes automatizados de widget cobrindo listagem, criação, validação, edição e exclusão.

## Campos do Registro (`Leitura`)

Cada registro da classe `Leitura` possui três campos obrigatórios do tipo `String`:

| Campo | Descrição |
| --- | --- |
| **Livro** | Título do livro lido. |
| **Leitor** | Nome da pessoa que realizou a leitura. |
| **Gênero** | Gênero literário da obra (ex.: Conto, Romance). |

## Funcionalidades

- **Listagem em memória**: a `ListaScreen` exibe uma `AppBar` com o título `"Clube de Leitura"` e inicia com um registro de exemplo (`O Alienista`, leitora `Eva`, gênero `Conto`). Os registros aparecem em `Card`s com o livro como título e leitor + gênero como informações complementares. Quando a lista está vazia, é exibida a mensagem `"Nenhuma leitura cadastrada"`.
- **Cadastro**: o botão flutuante (`+`) abre a `FormScreen` no modo `"Nova Leitura"`. Ao salvar, o novo registro é retornado via `Navigator.pop(context, leitura)` e adicionado à lista com `setState`.
- **Edição**: ao tocar em um item da lista ou no ícone de lápis, a `FormScreen` é aberta preenchida com os dados atuais no modo `"Editar Leitura"`. Ao confirmar, o item é substituído na mesma posição da lista com `setState`, evitando duplicatas.
- **Exclusão**: ao tocar no ícone de lixeira, um `AlertDialog` solicita confirmação antes de remover o item da lista e atualizar a interface com `setState`.
- **Validação**: o formulário utiliza `Form` com `GlobalKey<FormState>` e impede o envio de campos vazios ou preenchidos apenas com espaços em branco (`trim().isEmpty`).

## Como Rodar

Certifique-se de ter o SDK do Flutter instalado e configurado para desktop Linux. No diretório do projeto, execute:

```bash
flutter pub get
flutter run -d linux
```

Para verificar a análise estática e os testes automatizados:

```bash
flutter analyze
flutter test
```

## Autor

**Matheus Machado Oliveira**
