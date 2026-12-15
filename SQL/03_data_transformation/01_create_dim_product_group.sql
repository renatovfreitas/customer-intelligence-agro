CREATE TABLE dim_product_group (
    product_subgroup_id INT NOT NULL,
    product_subgroup VARCHAR(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
    product_group_id INT NOT NULL,
    product_group VARCHAR(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,

    PRIMARY KEY (product_subgroup_id),

    INDEX idx_product_group_id (product_group_id),
    INDEX idx_product_group_name (product_group)
);
