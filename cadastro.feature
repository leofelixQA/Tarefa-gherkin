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

Esquema do Cenário: Multiplos Cadastros
Quando eu preencher o campo <nome>
E o campo <sobrenome>
E o campo <país>
E o campo <endereço>
E o campo <cidade>
E o campo <estado>
E o campo <cep>
E o campo <telefone>
E o campo <endereço de e-mail>
E finalizar minha compra 
Então deve exibir a <mensagem> de sucesso

Exemplos:
|nome|sobrenome|país|endereço|cidade|estado|cep|telefone|endereço de e-mail|mensagem|
|"jose"|"Ernesto"|Brasil|"Avenida Dom pedro"|"são paulo"|"são paulo"|"12926655"|"11955902323"|"jose@ebac.com"|"Obrigado. Seu pedido foi recebido."