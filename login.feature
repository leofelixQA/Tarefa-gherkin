            #language: pt

            Funcionalidade: Tela de login
            Como cliente da EBAC-SHOP
            Quero fazer o login (autenticação) na plataforma
            Para visualizar meus pedidos

            Contexto:Dado que eu acesse a plataforma EBAC SHOP

            Cenário: Autenticação válida
            Quando eu digitar o e-mail "joão@ebac.com"
            E a senha "senha123"
            Então deve exibir uma mensagem de boas vindas "Olá joão"

            Cenário: Usuário inexistente
            Quando eu digitar o e-mail "aaabbbvvv@ebac.com"
            E a senha "senha123"
            Então deve exibir uma mensagem de alerta "usuário inexistente"

            Cenário: Usuário com senha inválida
            Quando eu digitar o e-mail "joão@ebac.com"
            E senha "senhaabc"
            Então deve exibir uma mensagem de alerta "Usuário ou senha inválidos"

            Esquema do Cenário: Multiplos usuários
            Quando eu digitar o <usuario>
            E a <senha>
            Então deve exibir a <mensagem> de sucesso

            Exemplos:
            | usuario           | senha           | mensagem              |
            | "joão@ebac.com"   | "Senha123"      | "Olá João!"           |
            | "josé@ebac.com"   | "Senhaabc"      | "Olá José!"           |
            | "Mario@@ebac.com" | "Senhasenha"    | "usuário inexistente" |
            | "@joseebac.com"   | "Senha123senha" | "usuário inexistente" |
            | "Mario@ebac.com"  | "aff123"        | "senha inválida"      |
            | "Mario@ebac.com"  | "0123"          | "senha inválida"      |