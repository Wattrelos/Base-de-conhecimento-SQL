# Base-de-conhecimento-SQL
Exemplos de cógigos SQL

Para atualizar dados em uma tabela MySQL concatenando com dados de outra tabela, utilize a sintaxe
UPDATE com JOIN:

UPDATE tabela_destino AS td
JOIN tabela_origem AS to ON td.coluna_join = to.coluna_join
SET td.coluna_a_atualizar = CONCAT(td.coluna_existente, to.coluna_a_concatenar);


Para usar
CONCAT_WS no MySQL e inserir uma vírgula entre os campos apenas se eles não forem vazios ou nulos, você pode combinar CONCAT_WS com a função NULLIF ou COALESCE, se necessário, para garantir que campos vazios sejam tratados como nulos antes da concatenação. A função CONCAT_WS (Concatenate With Separator) já ignora automaticamente os valores NULL [1]. 
Aqui está a sintaxe básica e exemplos:

CONCAT_WS(separador, valor1, valor2, valor3, ...)
