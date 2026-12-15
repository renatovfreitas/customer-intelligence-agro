-- Insert missing current ERP customer registration mappings

INSERT INTO bridge_customer_registration (
    customer_identity_id,
    source_system,
    customer_registration_id
)

SELECT
    d.customer_identity_id,
    'CURRENT_ERP',
    c.customer_registration_id

FROM vw_current_customers c

INNER JOIN dim_customer_identity d
    ON d.document_hash = (
        CAST(
            UPPER(SHA2(c.cpf_cnpj_normalized, 256))
            AS CHAR(64) CHARACTER SET ascii
        ) COLLATE ascii_bin
    )

LEFT JOIN bridge_customer_registration b
    ON b.customer_registration_id = c.customer_registration_id
    AND b.source_system = 'CURRENT_ERP'

WHERE b.customer_identity_id IS NULL
    AND c.cpf_cnpj_normalized IS NOT NULL

ORDER BY c.customer_registration_id;
