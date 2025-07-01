DROP DATABASE sanja;
CREATE DATABASE IF NOT EXISTS sanja;

USE sanja;

CREATE TABLE accounts (
  id INT(11) NOT NULL AUTO_INCREMENT,
  name VARCHAR(30) NOT NULL,
  number VARCHAR(20) NOT NULL,
  email VARCHAR(255) NOT NULL,
  username VARCHAR(255) NOT NULL,
  password VARCHAR(255) NOT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'user',
  status ENUM('active', 'blocked') NOT NULL DEFAULT 'active',
  registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
);

CREATE TABLE categories (
  id INT(11) NOT NULL AUTO_INCREMENT,
  category_name VARCHAR(255) NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE products (
  id INT(11) NOT NULL AUTO_INCREMENT,
  name VARCHAR(30) DEFAULT NULL,
  category_id INT(11) DEFAULT NULL,
  seller_id INT(11) DEFAULT NULL,
  price_old INT(11) DEFAULT NULL,
  price_current INT(11) DEFAULT NULL,
  description VARCHAR(2000) DEFAULT NULL,
  rating DECIMAL(2,1) DEFAULT NULL,
  quantity INT(11) DEFAULT NULL,
  added_to_site TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE,
  FOREIGN KEY (seller_id) REFERENCES accounts(id) ON DELETE CASCADE
);

CREATE TABLE product_images (
  id INT(11) NOT NULL AUTO_INCREMENT,
  product_id INT(11) DEFAULT NULL,
  image_url VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (id),
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE cart (
  id INT(11) NOT NULL AUTO_INCREMENT,
  user_id INT(11) DEFAULT NULL,
  product_id INT(11) DEFAULT NULL,
  number_of_products INT(3) NOT NULL,
  PRIMARY KEY (id),
  FOREIGN KEY (user_id) REFERENCES accounts(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE wishes (
  id INT(11) NOT NULL AUTO_INCREMENT,
  user_id INT(11) DEFAULT NULL,
  product_id INT(11) DEFAULT NULL,
  PRIMARY KEY (id),
  FOREIGN KEY (user_id) REFERENCES accounts(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- ==============================  
-- 📥 DATA INSERTION (COMPLETE)  
-- ==============================  

-- ==============================  

INSERT INTO accounts (id, name, number, email, username, password, role, status, registration_date) VALUES
(1, 'admin', '+237697799333', 'admin@gmail.com', 'admin', 'Hello World', 'admin', 'active', '2024-05-14 11:17:25'),
(2, 'seller', '+237997796333', 'seller@gmail.com', 'seller', 'Hello World', 'seller', 'active', '2024-05-14 11:17:25'),
(3, 'user', '+237697799333', 'user@gmail.com', 'user', 'Hello World', 'user', 'active', '2024-05-14 11:17:25'),
(4, 'userAKA', '+237997339333', 'userAKA@gmail.com', 'userAKA', 'Hello World', 'user', 'active', '2024-05-14 11:17:25');

INSERT INTO categories (id, category_name) VALUES
(1, 'WAX'),
(2, 'BATIK'),
(3, 'KENTE'),
(4, 'FASSO DAN FANI'),
(5, 'BOGOLAN'),
(6, 'KITA');