-- Este exemplo faz as seguintes operações:
-- 1) Atualizar dados em uma tabela MySQL concatenando com dados de outra tabela, utilize a sintaxe;UPDATE com JOIN;
-- 2) CONCAT_WS para inserir uma vírgula entre os campos, se não for nulo;
-- 3) 
-- Sintaxe Básica
-- A estrutura geral da consulta SQL é a seguinte:

UPDATE `BD_recebedor`.`tabela_recebedora` AS t1
INNER JOIN `BD_doador`.`tabela_doadora` AS t2
    ON t1.coluna_recebedora_id = t2.coluna_doadora_id
SET
    t1.address_2 = CONCAT_WS(', ',  
					   NULLIF(t2.`Numero`, ''),      -- NULLIF ou COALESCE, se necessário, para garantir que campos vazios sejam tratados como nulos antes da concatenação;
					   NULLIF(t2.`Complemento`, '')  -- NULLIF ou COALESCE, se necessário, para garantir que campos vazios sejam tratados como nulos antes da concatenação;
                    );
					
--	Observações Importantes:
--
--    UPDATE com JOIN: Esta é a forma recomendada e mais eficiente no MySQL para este tipo de operação.
--    Alias de Tabela (AS): O uso de aliases (p e da no exemplo) torna a consulta mais legível.
--    CONCAT(): A função MySQL CONCAT() é usada para unir duas ou mais strings em uma única string resultante.
--    Cláusula WHERE (Opcional): Se precisar restringir a atualização a registros específicos, você pode adicionar uma cláusula WHERE após o JOIN

--	  Para usar CONCAT_WS no MySQL e inserir uma vírgula entre os campos apenas se eles não forem vazios ou nulos,você pode combinar CONCAT_WS com a função NULLIF ou COALESCE,
-- se necessário, para garantir que campos vazios sejam tratados como nulos antes da concatenação. A função CONCAT_WS (Concatenate With Separator) já ignora automaticamente os valores NULL