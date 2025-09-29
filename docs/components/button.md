https://www.uxpin.com/studio/blog/ultimate-guide-to-component-documentation/

# Componente: Botão (Button)
#### Última atualização: xx/xx/2025
#### Versão: 1.0.0

## Descrição Geral
Um componente de botão interativo que suporta múltiplos estados visuais e de interação.

## Especificações de Design
* **Estilo**
    * **Borda Radius**: 16px todos os lados
    * **Cor de Fundo**: De acordo com o Estado do componente

* **Dimensões**:
    * **Altura**: 60px.
    * **Largura**: 100% (para ocupar a largura total do container, a menos que especificado de outra forma).

* **Tipografia**:
    * **Fonte**: Inter.
    * **Tamanho da Fonte**: 16px.
    * **Peso da Fonte**: Bold.
    * **Cor da Fonte**:  De acordo com o Estado do componente

* **Loading Indicator**:
    * **Tipo**: SVG animado.
    * **Especificação do SVG**: [Link para o arquivo SVG].
    * **Posicionamento**: Centralizado vertical e horizontalmente dentro do botão.

* **Espaçamento Interno**:
    * **Padding Horizontal**: 24px (em cada lado).
    * **Padding Vertical**: 10px (em cada lado).

## Propriedades (Props)
* `text`: [String]: [Required]- O texto exibido no botão.
* `isDisabled`: [Boolean]: [Optional] - Se `true`, o botão é desativado e não pode ser clicado. Padrão: `false`.
* `isLoading`: [Boolean]: [Optional] - Se `true`, exibe um estado de carregamento, desativando a interação e emissão de eventos. Padrão: `false`.
* `type`: [Enum]: [Optional] - O enum terá os tipos: `default`, `outline`. Padrão: `default`

## Eventos (Events)
* `click`: [Function]: [Required] - Função de callback a ser executada quando o botão é pressionado

## Tipos de Botão (Types)
| Nome da Variação | Valor da Prop `type` | Descrição | Exemplo Visual |
| :--- | :--- | :--- | :--- |
| **Default** | `default` | O botão principal de destaque. | `background: #; color: #; border: none` |
| **Outline** | `outline` | Apenas com bordas, sem cor de fundo.  | `background: #; color: #; border-style: line; border-size: 1px; border-color: #` |

## Estados Visuais (Visual State)

#### Tipo: `default`
Esta variação possui um fundo sólido.

| Estado | Descrição | Estilo Visual |
| :--- | :--- | :--- |
| **Padrão (Default)** | Estado inicial do botão. | `background: #; color: #;` |
| **Hover [Web only]** | O cursor do mouse está sobre o botão. | `background: #;` |
| **Active** | O botão está sendo clicado. | `background: #;` |
| **Disabled** | O botão está desabilitado. | `background: #; cursor: not-allowed;` |
| **Loading** | O botão está carregando. | `background: #; cursor: wait;` (com um spinner no centro) |

#### Tipo: `outline`
Esta variação possui apenas bordas e um fundo transparente.

| Estado | Descrição | Estilo Visual |
| :--- | :--- | :--- |
| **Padrão (Default)** | Estado inicial do botão. | `background: transparent; color: #; border: 1px solid #;` |
| **Hover [Web only]** | O cursor do mouse está sobre o botão. | `background: #e6f2ff;` |
| **Active** | O botão está sendo clicado. | `background: #cce0ff;` |
| **Disabled** | O botão está desabilitado. | `background: transparent; color: #; border: 1px solid #; cursor: not-allowed;` |
| **Loading** | O botão está carregando. | `background: transparent; cursor: wait;` (com um spinner no centro na cor da borda) |


## Comportamento (Behavior)
* **Ao Clicar**: O evento `onClick` é disparado somente se `isDisabled` e `isLoading` forem `false`.
* **Estado de Carregamento**: Quando `isLoading` é `true`, o botão deve desativar-se, prevenir cliques, e exibir um indicador de carregamento (spinner).


## Acessibilidade
Navegação por Teclado: O botão é totalmente navegável usando a tecla Tab. A ação pode ser acionada com as teclas Enter ou Espaço.

Atributos ARIA:

* aria-label: Use quando o botão contiver apenas um ícone para fornecer uma descrição textual para leitores de tela.
* aria-disabled: O atributo disabled é usado para o estado desabilitado.
* aria-pressed: Pode ser usado para botões de alternância (toggle).
* aria-live: Para anunciar o estado de carregamento.
