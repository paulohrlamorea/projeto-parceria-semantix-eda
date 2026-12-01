-- ============================================================================
-- PROJETO DE PARCERIA SEMANTIX - ANÁLISE EXPLORATÓRIA DE DADOS (EDA)
-- Tema: Impacto dos Atrasos Logísticos na Satisfação e Recompra (E-commerce)
-- ============================================================================

-- 1. Visão Geral dos Indicadores (KPIs)
SELECT 
    COUNT(id_pedido) AS total_pedidos,
    ROUND(SUM(valor_pedido_brl), 2) AS receita_total_gmv,
    ROUND(100.0 * SUM(CASE WHEN dias_reais_entrega > prazo_estimado_dias THEN 1 ELSE 0 END) / COUNT(*), 1) AS taxa_atraso_pct,
    ROUND(AVG(nota_satisfacao), 2) AS nota_media_geral,
    ROUND(100.0 * SUM(CASE WHEN recompra_90d = 'Sim' THEN 1 ELSE 0 END) / COUNT(*), 1) AS taxa_recompra_pct
FROM fato_pedidos_ecommerce;

-- 2. Desempenho por Região Geográfica
SELECT 
    regiao,
    COUNT(id_pedido) AS qtd_pedidos,
    SUM(CASE WHEN dias_reais_entrega > prazo_estimado_dias THEN 1 ELSE 0 END) AS pedidos_atrasados,
    ROUND(100.0 * SUM(CASE WHEN dias_reais_entrega > prazo_estimado_dias THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_atraso,
    ROUND(AVG(valor_frete_brl), 2) AS frete_medio_brl,
    ROUND(AVG(nota_satisfacao), 2) AS nota_media
FROM fato_pedidos_ecommerce
GROUP BY regiao
ORDER BY pct_atraso DESC;

-- 3. Pontualidade e Satisfação por Transportadora
SELECT 
    transportadora,
    COUNT(id_pedido) AS qtd_envios,
    ROUND(AVG(prazo_estimado_dias), 1) AS prazo_medio_estimado,
    ROUND(AVG(dias_reais_entrega), 1) AS dias_reais_medio,
    ROUND(100.0 * SUM(CASE WHEN dias_reais_entrega > prazo_estimado_dias THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_atraso,
    ROUND(AVG(nota_satisfacao), 2) AS nota_media
FROM fato_pedidos_ecommerce
GROUP BY transportadora
ORDER BY nota_media DESC;

-- 4. Correlação: Status da Entrega vs. Satisfação e Recompra em 90 Dias
SELECT 
    CASE WHEN dias_reais_entrega > prazo_estimado_dias THEN 'Atrasado' ELSE 'No Prazo' END AS status_entrega,
    COUNT(id_pedido) AS total_pedidos,
    ROUND(AVG(nota_satisfacao), 2) AS nota_media,
    ROUND(100.0 * SUM(CASE WHEN recompra_90d = 'Sim' THEN 1 ELSE 0 END) / COUNT(*), 1) AS taxa_recompra_90d_pct
FROM fato_pedidos_ecommerce
GROUP BY status_entrega;
