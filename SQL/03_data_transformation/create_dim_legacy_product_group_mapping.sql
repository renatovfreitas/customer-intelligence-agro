CREATE TABLE dim_legacy_product_group_mapping (
    legacy_product_group_id INT PRIMARY KEY,
    product_group VARCHAR(50) NOT NULL,
    mapping_status VARCHAR(20) NOT NULL,
    notes VARCHAR(255)
);
