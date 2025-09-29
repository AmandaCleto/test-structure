# Componente: Campo de Texto (Input)
#### Última atualização: xx/xx/2025
#### Versão: 1.0.0

## Descrição Geral
Um componente de campo de texto que permite aos usuários inserir e editar texto. É usado em formulários para coletar informações como nomes, e-mails e senhas.

## Especificações de Design
* **Estilo**
    * **Borda Radius**: `8px` todos os lados
    * **Cor de Fundo**: De acordo com o Estado do componente
    * **Borda**: `1px` (sólida)
    * **Cor de Borda**: De acordo com o Estado do componente

* **Dimensões**:
    * **Altura**: `56px`.
    * **Largura**: `100%` (para ocupar a largura total do container).

* **Tipografia**:
    * **Fonte**: Inter.
    * **Label**:
        * **Tamanho**: `14px`
        * **Peso**: Medium
        * **Cor**: #
    * **Text**:
        * **Tamanho**: `16px`
        * **Peso**: Regular
        * **Cor**: #
    * **Placeholder**:
        * **Tamanho**: `12px`
        * **Peso**: Regular
        * **Cor**: #

* **Ícones (Opcional)**:
    * **Tipo**: Material Icon.
    * **Posicionamento**: Pode ser posicionado no início (leading) ou no final (trailing) do campo.
    * **Tamanho**: `24px x 24px`.

* **Espaçamento Interno**:
    * **Padding Horizontal**: `16px` (em cada lado).
    * **Padding Vertical**: `8px` (em cada lado).

## Propriedades (Props)
* `value`: \[String]: \[Required] - O valor atual do campo de texto.
* `label`: \[String]: \[Optional] - O texto exibido acima do campo como seu rótulo.
* `placeholder`: \[String]: \[Optional] - O texto de exemplo exibido dentro do campo antes da digitação.
* `helperText`: \[String]: \[Optional] - Texto de suporte ou de erro exibido abaixo do campo.
* `isDisabled`: \[Boolean]: \[Optional] - Se `true`, o campo é desativado. Padrão: `false`.
* `hasError`: \[Boolean]: \[Optional] - Se `true`, aplica o estilo de erro ao campo. Padrão: `false`.
* `type`: \[Enum]: \[Optional] - Define o tipo do input. Aceita: `'text'`, `'password'`, `'email'`, `'number'`. Padrão: `'text'`.
* `leadingIcon`: \[Node]: \[Optional] - Ícone a ser exibido no início do campo.
* `trailingIcon`: \[Node]: \[Optional] - Ícone a ser exibido no final do campo.
* `mask`: \[Enum]: \[Optional] - Aplica uma máscara de formatação ao texto do input. Aceita: `'phone'`, `'cpf'`, `'cep'`, `'date'`. Padrão: `undefined`.

## Eventos (Events)
onChange: [Function]: [Required] - Função de callback executada sempre que o valor do campo muda. O valor recebido já estará formatado caso uma mask esteja aplicada.
* `onFocus`: \[Function]: \[Optional] - Função de callback executada quando o campo recebe foco.
* `onBlur`: \[Function]: \[Optional] - Função de callback executada quando o campo perde o foco.

## Estados Visuais (Visual State)

| Estado                | Descrição                                         | Estilo Visual                                                                      |
| :-------------------- | :------------------------------------------------ | :--------------------------------------------------------------------------------- |
| **Padrão (Default)** | Estado inicial, pronto para interação.            | `border-color: #; background: #;`                                      |
| **Focado (Focused)** | O cursor está ativo dentro do campo.              | `border-color: #; box-shadow: 0 0 0 2px #;` |
| **Preenchido (Filled)** | O campo contém algum valor.                     | `border-color: #;`                              |
| **Desabilitado (Disabled)** | O campo está inativo (`isDisabled: true`).          | `background: #; color: #; cursor: not-allowed;`                        |
| **Erro (Error)** | O campo possui um erro de validação (`hasError: true`). | `border-color: #;`                       |
| **Hover [Web only]** | O cursor do mouse está sobre o campo.             | `border-color: #;`                                                           |

## Comportamento (Behavior)
* **Label Flutuante**: O `label` deve estar posicionado sobre a borda superior do campo quando este estiver focado ou preenchido.
* **Estado de Erro**: Quando a prop `hasError` for `true`, a cor da borda, do label e do `helperText` devem mudar para a cor de erro.
* **Ícones**: Ícones não devem ser interativos por padrão, a menos que uma função de `onClick` seja explicitamente adicionada a eles.
* **Máscara de Formatação**: Quando a propriedade `mask` é definida, o componente formata automaticamente o valor digitado pelo usuário. Por exemplo, com `mask='phone'`, digitar `11999999999` resultará no valor formatado `(11) 99999-9999`. A lógica de formatação é interna do componente e aplicada no evento `onChange`.

## Acessibilidade
* **Associação de Label**: O componente deve garantir que o elemento `<label>` esteja corretamente associado ao `<input>` através dos atributos `for` e `id` para garantir a acessibilidade.
* **Atributos ARIA**:
    * `aria-invalid`: Deve ser `true` quando a prop `hasError` for `true`.
    * `aria-describedby`: Deve ser usado para vincular o campo ao `helperText`, especialmente quando exibe uma mensagem de erro.
    * `aria-disabled`: Deve ser `true` quando a prop `isDisabled` for `true`.