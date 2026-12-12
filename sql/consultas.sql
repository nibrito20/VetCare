USE vetcare;

-- Relatório: Cães cadastrados (Filtro)
SELECT Codigo, Nome, Especie, Raca FROM Animal WHERE Especie = 'Canino' ORDER BY Nome ASC;

-- Relatório: Atendimentos completos (JOIN)
SELECT a.Codigo AS ID, an.Nome AS Animal, d.Nome AS Dono, f.Nome AS Veterinario, a.Custo
FROM Atendimento a
         JOIN Animal an ON a.fk_Animal_Codigo = an.Codigo
         JOIN Dono d ON an.fk_Dono_CPF = d.CPF
         JOIN Funcionario f ON a.fk_Funcionario_CPF = f.CPF;

-- Relatório: Faturamento por espécie (GROUP BY)
SELECT an.Especie, COUNT(a.Codigo) AS Total_Atendimentos, SUM(a.Custo) AS Total_Faturado
FROM Atendimento a
         JOIN Animal an ON a.fk_Animal_Codigo = an.Codigo
GROUP BY an.Especie;

-- Relatório: Veterinários que mais faturam (HAVING com subconsulta)
SELECT f.Nome AS Veterinario, COUNT(a.Codigo) AS Qtd, SUM(a.Custo) AS Total
FROM Funcionario f
         JOIN Atendimento a ON f.CPF = a.fk_Funcionario_CPF
GROUP BY f.CPF, f.Nome
HAVING SUM(a.Custo) > (SELECT AVG(Custo) FROM Atendimento);