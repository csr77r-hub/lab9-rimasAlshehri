CREATE DATABASE Amazon;

USE Amazon;

CREATE TABLE Category(
    category_id VARCHAR(4) PRIMARY KEY ,
    name VARCHAR(30) NOT NULL CHECK ( CHAR_LENGTH(name)>3 ),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Product(
    product_id VARCHAR(4) PRIMARY KEY,
    name VARCHAR(30) NOT NULL CHECK ( CHAR_LENGTH(name)>3 ),
    price DOUBLE CHECK ( price>0 ),
    category_id VARCHAR(4),
    CONSTRAINT fk_category
    FOREIGN KEY (category_id)
    REFERENCES Category(category_id),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Merchant (
    merchant_id VARCHAR(4) PRIMARY KEY,
    name VARCHAR(30) NOT NULL CHECK ( CHAR_LENGTH(name)>3 ),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE MerchantStock(
    merchantStock_id VARCHAR(4) PRIMARY KEY,
    stock INTEGER CHECK ( stock>=0 ),
    product_id VARCHAR(4),
    CONSTRAINT fk_product
    FOREIGN KEY (product_id)
    REFERENCES Product( product_id),
    merchant_id VARCHAR(4),
    CONSTRAINT fk_merchant
    FOREIGN KEY (merchant_id)
    REFERENCES Merchant(merchant_id),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Show all tables
SHOW TABLES ;

-- Show columns in table category
SHOW COLUMNS FROM Category;

-- Show columns in table product
SHOW COLUMNS FROM Product;

-- Show columns in table merchant
SHOW COLUMNS FROM Merchant;

-- Show columns in table merchant stock
SHOW COLUMNS FROM MerchantStock;
