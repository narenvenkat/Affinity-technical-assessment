SELECT COUNT(*) AS acacia_type_count
FROM taxonomy
WHERE species LIKE 'Acacia%';

SELECT T.species AS wheat_type, R.length AS DNA_sequence_length
FROM rfamseq R JOIN taxonomy T ON R.ncbi_id = T.ncbi_id
WHERE T.species LIKE '%wheat%'
ORDER BY DNA_sequence_length DESC
LIMIT 1;

