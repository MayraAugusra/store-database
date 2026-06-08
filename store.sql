CREATE TABLE clients (
    id_client   SERIAL PRIMARY KEY,
    cli_name    CHARACTER VARYING(50),
    birthdate   DATE,
    address     CHARACTER VARYING(100),
    city        CHARACTER VARYING(30),
    email       CHARACTER VARYING(50),
    phone       CHARACTER VARYING(20)
);

CREATE TABLE sellers (
    id_seller       SERIAL PRIMARY KEY,
    sel_name        CHARACTER VARYING(50),
    birthdate       DATE,
    address         CHARACTER VARYING(100),
    email           CHARACTER VARYING(50),
    register_number INTEGER,
    admission_date  DATE
);

CREATE TABLE products (
    id_product  SERIAL PRIMARY KEY,
    prod_name   CHARACTER VARYING(50),
    category    CHARACTER VARYING(50),
    description TEXT,
    price       MONEY
);

CREATE TABLE sales (
    id_sales   SERIAL PRIMARY KEY,
    seller_id  INTEGER REFERENCES sellers(id_seller),
    client_id  INTEGER REFERENCES clients(id_client)
);