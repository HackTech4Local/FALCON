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
-- DEFAULT PASSWORD: "IQBOLSHOH" (HASHED FOR SECURITY)  
-- ==============================  

INSERT INTO accounts (id, name, number, email, username, password, role, status, registration_date) VALUES
(1, 'Iqbolshoh', '+998997799333', 'Iqbolshoh@gmail.com', 'Iqbolshoh', '52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027', 'admin', 'active', '2024-05-14 11:17:25'),
(2, 'seller', '+998997733999', 'seller@gmail.com', 'seller', '52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027', 'seller', 'active', '2024-05-14 11:17:25'),
(3, 'user', '+998993399777', 'user@gmail.com', 'user', '52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027', 'user', 'active', '2024-05-14 11:17:25'),
(4, 'userAKA', '+998993399177', 'userAKA@gmail.com', 'userAKA', '52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027', 'user', 'active', '2024-05-14 11:17:25');

INSERT INTO categories (id, category_name) VALUES
(1, 'Phone'),
(2, 'Tablet'),
(3, 'Computer'),
(4, 'Television');

INSERT INTO products (name, category_id, seller_id, price_old, price_current, description, rating, quantity) VALUES
('Tecno Spark 20', 1, 2, 350, 249, ' Display: 6.78 (2460x1080), Full HD, IPS; Screen refresh rate: 120 Hz; Screen features: touch screen, scratch-resistant glass, color screen. Number of main (rear) cameras: 3; Main camera resolution: 108 MP; Front camera resolution: 32 MP; Max. video resolution: 2K; Video recording (main camera): 1920x1080; Headphone output: mini-jack 3.5 mm. Processor: MediaTek Helio G99; Characteristics - frequency: 2200 MHz; number of cores: 8; 2x2.2 GHz Cortex-A76, 6x2.0 GHz Cortex-A55; video processor: Mali-G57 MC2; Built-in memory: 256 GB; RAM: 8 GB; Memory card slot: available. Battery capacity: 5000 mAh; Charging connector type: USB-C; Charging functions: fast charging. Number of SIM cards: Dual nanoSIM; Communication standard: 2G, 3G, 4G LTE, 2G/3G/4G (LTE), 4G; Wireless interfaces: Bluetooth, NFC, Wi-Fi, GPS. Features: accelerometer, gyroscope, light sensor, proximity sensor, compass, face recognition sensor, fingerprint scanner, pedometer. Authentication: face unlock, fingerprint scanner. Body type: classic; Body material: plastic; Protection level: IP53, IPX5; Smartphone weight: 206 g; Dimensions (WxDxH): 76.61x168.61x8.4 mm. OS version: Android 13 at the beginning of sales. Factory equipment: documentation, charger, protective film (sticky to the screen)', 5.0, 25)
;

INSERT INTO product_images (product_id, image_url) VALUES
(1, '458258f7c743f74c3e7bd080d895f1a3.jpg');
