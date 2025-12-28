CREATE DATABASE supermarket
CREATE TABLE `Providers` (
    `provider_id` int PRIMARY KEY AUTO_INCREMENT, `provider_name` varchar(255) NOT NULL, `provider_phone` varchar(255)
);

CREATE TABLE `Products` (
    `product_id` int PRIMARY KEY AUTO_INCREMENT, `product_name` varchar(100) NOT NULL, `product_type` varchar(100) NOT NULL, `product_expired_date` date NOT NULL, `product_state` bool NOT NULL, `price` DECIMAL(10, 2) NOT NULL
);

CREATE TABLE `Customers` (
    `customer_id` int PRIMARY KEY AUTO_INCREMENT, `customer_name` varchar(100) NOT NULL, `customer_phone` varchar(100)
);

CREATE TABLE `cashier` (
    `cashier_id` int PRIMARY KEY AUTO_INCREMENT, `cashier_name` varchar(100) NOT NULL, `cashier_phone` varchar(100)
);

CREATE TABLE `Sup_Orders` (
    `so_order_id` int PRIMARY KEY, `provider_id` int, `product_id` int, `cashier_id` int, `order_date` DATE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE `Sup_order_details` (
    `order_id` INT, `product_id` INT, `quantity` INT NOT NULL, PRIMARY KEY (`order_id`, `product_id`)
);

CREATE TABLE `customer_Orders` (
    `cus_order_id` int PRIMARY KEY, `customer_id` int, `product_id` int, `cashier_id` int, `order_date` DATE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE `customer_order_details` (
    `order_id` INT, `product_id` INT, `quantity` INT NOT NULL, PRIMARY KEY (`order_id`, `product_id`)
);

ALTER TABLE `Sup_Orders`
ADD FOREIGN KEY (`provider_id`) REFERENCES `Providers` (`provider_id`);

ALTER TABLE `Sup_Orders`
ADD FOREIGN KEY (`product_id`) REFERENCES `Products` (`product_id`);

ALTER TABLE `Sup_Orders`
ADD FOREIGN KEY (`cashier_id`) REFERENCES `cashier` (`cashier_id`);

ALTER TABLE `Sup_order_details`
ADD FOREIGN KEY (`order_id`) REFERENCES `Sup_Orders` (`so_order_id`);

ALTER TABLE `Sup_order_details`
ADD FOREIGN KEY (`product_id`) REFERENCES `Products` (`product_id`);

ALTER TABLE `customer_Orders`
ADD FOREIGN KEY (`customer_id`) REFERENCES `Customers` (`customer_id`);

ALTER TABLE `customer_Orders`
ADD FOREIGN KEY (`product_id`) REFERENCES `Products` (`product_id`);

ALTER TABLE `customer_Orders`
ADD FOREIGN KEY (`cashier_id`) REFERENCES `cashier` (`cashier_id`);

ALTER TABLE `customer_order_details`
ADD FOREIGN KEY (`order_id`) REFERENCES `customer_Orders` (`cus_order_id`);

ALTER TABLE `customer_order_details`
ADD FOREIGN KEY (`product_id`) REFERENCES `Products` (`product_id`);