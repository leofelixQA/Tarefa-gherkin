            #language: pt

            Funcionalidade: Tela de Cadastro
            Como cliente da EBAC-SHOP
            Quero fazer concluir meu cadastro
            Para finalizar minha compra

            Contexto: Dado que eu acesse a página de checkout da plataforma EBAC

            Cenário: Credenciais válidas
            Quando eu preencher todos os campos obrigatórios do cadastro
            E finalizar a compra
            Então deve exibir uma mensagem de confirmação "Obrigado. Seu pedido foi recebido."


            Cenário: Campo E-mail formato inválido
            Quando eu preencher o campo e-mail com formato de e-mail inválido
            E finalizar a compra
            Então deve exibir mensagem de alerta O campo "Endereço de e-mail" não é um endereço de e-mail válido.

            Cenário: Campos obrigatórios vazios
            Quando eu finalizar a compra sem preencher os campos obrigatórios
            Então deve exibir a mensagem "campos com asterisco são obrigatórios"

            Esquema do Cenário: Campo E-mail formato inválido
            Quando eu finalizar a compra com <e-mail_inválido>
            Então deve exibir a <mensagem>

            Exemplos:
            | email                   | mensagem                             |
            | "maria@hotmail.com"     | "Obrigado. Seu pedido foi recebido." |
            | "leonardo2027@ebac.com" | "Obrigado. Seu pedido foi recebido." |
            | "pedropastor@gmail.com" | "Obrigado. Seu pedido foi recebido." |
            | "@maria.com"            | "formato de e-mail inválido"         |
            | "maria@@aff.com"        | "formato de e-mail inválido"         |
            | "maria_ebac.com"        | "formato de e-mail inválido"         |