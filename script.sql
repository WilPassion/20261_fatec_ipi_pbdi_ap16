-----------------------------------------------
----------- EXERCÍCÍOS CURSORES 
-----------------------------------------------

-- 1.1 Escreva um cursor que exiba as variáveis rank e youtuber de toda tupla que tiver
-- video_count pelo menos igual a 1000 e cuja category seja igual a Sports ou Music.
DO $$
DECLARE
    cur_rank_youtuber REFCURSOR;
    result_rank INT;
    result_youtuber VARCHAR(200);
BEGIN
    OPEN cur_rank_youtuber FOR
        SELECT rank, youtuber
        FROM tb_top_youtubers
        WHERE video_count >= 1000
        AND (category = 'Sports' OR category = 'Music');

    LOOP
        FETCH cur_rank_youtuber INTO result_rank, result_youtuber;
        EXIT WHEN NOT FOUND;

        RAISE NOTICE 'rank: %, youtuber: %', result_rank, result_youtuber;
    END LOOP;

    CLOSE cur_rank_youtuber;
END;
$$

-- 1.2 Escreva um cursor que exibe todos os nomes dos youtubers em ordem reversa. Para tal
-- O SELECT deverá ordenar em ordem não reversa
-- O Cursor deverá ser movido para a última tupla
-- Os dados deverão ser exibidos de baixo para cima
DO $$
DECLARE
    cur_nomes_youtubers REFCURSOR;
    result_youtuber VARCHAR(200);
BEGIN
    OPEN cur_nomes_youtubers SCROLL FOR
        SELECT youtuber
        FROM tb_top_youtubers
        ORDER BY youtuber;

    MOVE LAST FROM cur_nomes_youtubers;

    LOOP
        FETCH BACKWARD FROM cur_nomes_youtubers INTO result_youtuber;
        EXIT WHEN NOT FOUND;

        RAISE NOTICE '%', result_youtuber;
    END LOOP;

    CLOSE cur_nomes_youtubers;
END;
$$

-- 1.3 RBAR
-- RBAR é ocorre quando um programa processa dados linha 
-- por linha, geralmente usando loops ou cursores, ao invés vez 
-- de utilizar operações em conjunto, que são mais eficientes
-- em bancos de dados. 

-----------------------------------------------
-------------- CURSORES 
-----------------------------------------------
-- Um cursor é como um “ponteiro” que permite percorrer os 
-- resultados de uma consulta linha por linha.

-- Por que usar? 
-- 1. Trabalhar com muitos dados
-- Evita carregar tudo na memória
-- 2. Processar linha por linha
-- Ex: aplicar regra, calcular, deletar

-- 2.3 Passos cursor:
-- Declaração:    cur_nome REFCURSOR;
-- Abertura:    OPEN cur_nome FOR SELECT ...;
-- Recuperação de dados:    FETCH cur_nome INTO variavel;
-- Fechamento:    CLOSE cur_nome;

--  2.5.1 FOUND é uma variável automática do PostgreSQL
-- Se achou o dado -> Retorna TRUE
-- Senão --> Retona FALSE

-- VINCULADO x NÃO VINCULADO:
-- Um cursor vinculado é utilizado quando a consulta associada
-- ao cursor é fixa e conhecida no momento da declaração, tornando
-- o código mais simples e organizado. 
-- Já o cursor não vinculado é utilizado quando há necessidade de 
-- maior flexibilidade, permitindo definir ou alterar a consulta 
-- no momento da abertura do cursor.

-- Usar vinculado quando:
-- sempre mesma tabela
-- sempre mesmos campos
-- "exibir nomes"
-- cur CURSOR FOR SELECT ...; (SELECT já fica definido na declaração)

-- Usar não vinculado quando:
-- cursor com parâmetro
-- query muda
-- tabela muda
-- filtro muda
-- precisa de flexibilidade
-- OPEN cur FOR
-- SELECT youtuber FROM tb_top_youtubers WHERE category = 'Music';
-----------------------------------------------

-- 2.4.1 criando table tb_top_youtubers
-- CREATE TABLE tb_top_youtubers(
-- 	cod_top_youtubers SERIAL PRIMARY KEY,
--  	rank INT,
--  	youtuber VARCHAR(200),
--  	subscribers INT,
--  	video_views VARCHAR(200),
--  	video_count INT,
--  	category VARCHAR(200),
--  	started INT
-- );

-- query completa
-- SELECT * FROM tb_top_youtubers;

-- --  2.5.1
-- DO $$
-- DECLARE
-- 	-- declaração 
-- 	cur_nomes_youtubers REFCURSOR;
-- 	result_nomes_youtubers VARCHAR(150);
-- BEGIN
-- 	-- abertura
-- 	OPEN cur_nomes_youtubers FOR 
-- 		SELECT youtuber 
-- 		FROM tb_top_youtubers;
	
-- 	LOOP
-- 		FETCH cur_nomes_youtubers INTO result_nomes_youtubers;
-- 		EXIT WHEN NOT FOUND;
	
-- 		RAISE NOTICE '%', result_nomes_youtubers;
	
-- 	END LOOP;
	
-- 	CLOSE cur_nomes_youtubers;
-- END;
-- $$