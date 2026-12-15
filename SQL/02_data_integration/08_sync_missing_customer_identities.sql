-- Insert missing customer identities while preserving existing IDs

INSERT INTO dim_customer_identity (
    document_hash
)

SELECT
    c.document_hash

FROM vw_current_customer_identity c

LEFT JOIN dim_customer_identity d
    ON c.document_hash = d.document_hash

WHERE d.customer_identity_id IS NULL

ORDER BY c.document_hash;
