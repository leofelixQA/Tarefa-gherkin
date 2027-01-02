            #language: pt

            Funcionalidade: Configurar produto
            Como cliente da EBAC-SHOP
            Quero configurar meu produto de acordo com meu tamanho e gosto
            E escolher a quantidade
            Para depois inserir no carrinho

            Contexto: Dado que eu esteja na página do produto

            Cenário: Tela do produto
            Quando eu selecionar as características do produto
            E clicar em comprar
            Então o produto será enviado ao carrinho

            Cenário: Limpar configurações
            Quando eu selecionar as características do produto
            E clicar em limpar
            Então a configuração do produto deve ser reiniciada ao estado padrão

            Cenário: Adicionar ao carrinho sem configurar produto
            Quando eu clicar em comprar sem configurar o produto
            Então deve exibir a mensagem "Selecione uma das opções do produto antes de adicioná-lo ao carrinho."

            Cenário: Comprar mais de 10 produtos
            Quando eu tentar selecionar quantidade de produto superior a 10
            E clicar em comprar
            Então deve exibir a mensagem de alerta "quantidade acima do permitido"


            Esquema do Cenário: Configurar produto
            Quando eu selecionar <cor>,<tamanho>,<quantidade>
            E clicar em comprar
            Então deve exibir a <mensagem> de sucesso

            Exemplos:
            | tamanho   | cor       | quantidade | mensagem                                  |
            | "size S"  | "verde"   | "1"        | "produto enviado ao carrinho com sucesso" |
            | "size XL" | "amarelo" | "5"        | "produto enviado ao carrinho com sucesso" |
            | "size X"  | "azul"    | "11"       | "quantidade acima do permitido"           |
            | "size L"  | "roxo"    | "12"       | "quantidade acima do permitido"           |

