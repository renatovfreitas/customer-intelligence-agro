CREATE TABLE dim_product_group_override (
    product_id INT NOT NULL,
    product_name VARCHAR(150),
    product_group_id INT NOT NULL,
    product_group VARCHAR(100) NOT NULL,

    PRIMARY KEY (product_id)
);
