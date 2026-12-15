CREATE OR REPLACE VIEW vw_sales_enriched AS

SELECT
    mv.id AS sale_item_id,
    mv.controle AS sale_control,
    mv.data_venda AS sale_date,

    c.id AS customer_registration_id,
    c.nome_cliente AS customer_name,
    c.cpf_cnpj,

    NULLIF(
        REPLACE(
            REPLACE(
                REPLACE(
                    REPLACE(TRIM(c.cpf_cnpj), '.', ''),
                    '-', ''
                ),
                '/', ''
            ),
            ' ', ''
        ),
        ''
    ) AS cpf_cnpj_normalized,

    CASE
        WHEN NULLIF(
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(TRIM(c.cpf_cnpj), '.', ''),
                        '-', ''
                    ),
                    '/', ''
                ),
                ' ', ''
            ),
            ''
        ) IS NOT NULL
        THEN CONCAT(
            UPPER(TRIM(c.nome_cliente)),
            '|',
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(TRIM(c.cpf_cnpj), '.', ''),
                        '-', ''
                    ),
                    '/', ''
                ),
                ' ', ''
            )
        )
        ELSE CONCAT('REGISTRATION_', c.id)
    END AS customer_key,

    p.id AS product_id,
    p.nome_produto AS product_name,

    t.id AS product_subgroup_id,
    t.nome_tipo AS product_subgroup,

    COALESCE(
    d.product_group_id,
    o.product_group_id
	 ) AS product_group_id,

	 COALESCE(
	 d.product_group,
	 o.product_group,
	 'NAO CLASSIFICADO'
	 ) AS product_group,

    mv.valor AS unit_sale_price,
    mv.quant AS quantity,
    mv.vr_compra AS unit_cost,

    mv.valor * mv.quant AS revenue,

    (mv.valor - mv.vr_compra) * mv.quant AS profit

FROM mv_vendas_movimento mv

INNER JOIN mv_vendas v
    ON mv.controle = v.controle

LEFT JOIN cad_clientes c
    ON mv.id_cliente = c.id

LEFT JOIN cad_produtos p
    ON mv.id_produto = p.id

LEFT JOIN cad_produtos_tipo t
    ON p.id_tipo = t.id

LEFT JOIN dim_product_group d
    ON t.id = d.product_subgroup_id

LEFT JOIN dim_product_group_override o
    ON p.id = o.product_id

WHERE v.em_aberto = 1;
