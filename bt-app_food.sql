CREATE DATABASE BT_APP_FOOD
USE BT_APP_FOOD 

CREATE TABLE users (
	userId INT PRIMARY KEY AUTO_INCREMENT,
	fullname VARCHAR(100),
	email VARCHAR(100),
	password VARCHAR(100)
)

CREATE TABLE restaurant (
	resId INT PRIMARY KEY AUTO_INCREMENT,
	resname VARCHAR(100),
	image VARCHAR(255),
	`desc` VARCHAR(255)
)
CREATE TABLE food_type (
	typeId INT PRIMARY KEY AUTO_INCREMENT,
	typename VARCHAR(100)
)
CREATE TABLE food(
	foodId INT PRIMARY KEY AUTO_INCREMENT,
	foodname VARCHAR(100),
	image VARCHAR(255),
	price FLOAT,
	`desc` VARCHAR(255),
	typeId INT ,
	FOREIGN KEY (typeId ) REFERENCES food_type(typeId)
)

CREATE TABLE sub_food (
	subId INT PRIMARY KEY AUTO_INCREMENT,
	subname VARCHAR(100),
	subprice FLOAT,
	foodId INT,
	FOREIGN KEY(foodId) REFERENCES food(foodId)
)

CREATE TABLE `order`(
	userId INT ,
	foodId INT,
	amount INT,
	code VARCHAR(50),
	arrsubId VARCHAR(100),
	FOREIGN KEY (userId) REFERENCES users(userId),
	FOREIGN KEY (foodId) REFERENCES food(foodId)
)

CREATE TABLE like_res (
	userId INT,
	resId INT,
	datelike DATETIME,
	FOREIGN KEY (userId) REFERENCES users(userId),
	FOREIGN KEY (resId) REFERENCES restaurant(resId)
)
CREATE TABLE rate_res(
	userId INT,
	resId INT,
	amount INT,
	daterate DATETIME,
	FOREIGN KEY (userId) REFERENCES users(userId),
	FOREIGN KEY (resId) REFERENCES restaurant(resId)
	
)
INSERT INTO users (fullname, email, password) VALUES
('An', 'an@gmail.com', '123'),
('Binh', 'binh@gmail.com', '123'),
('Chi', 'chi@gmail.com', '123'),
('Dung', 'dung@gmail.com', '123'),
('Linh', 'linh@gmail.com', '123');

INSERT INTO restaurant (resname, image, `desc`) VALUES
('Pizza Hut', 'pizza.png', 'Pizza ngon'),
('KFC', 'kfc.png', 'Gà rán'),
('Highlands', 'coffee.png', 'Cà phê');


INSERT INTO food_type (typename) VALUES
('Fast Food'),
('Drink');

INSERT INTO food (foodname, image, price, `desc`, typeId) VALUES
('Pizza Hải Sản', 'pizza1.png', 120000, 'Pizza ngon', 1),
('Gà rán', 'ga.png', 80000, 'Gà giòn', 1),
('Cà phê sữa', 'coffee.png', 40000, 'Cà phê ngon', 2);

INSERT INTO sub_food (subname, subprice, foodId) VALUES
('Thêm phô mai', 15000, 1),
('Thêm xúc xích', 20000, 1),
('Size lớn', 10000, 3);

INSERT INTO `order` (userId, foodId, amount, code, arrsubId) VALUES
(1, 1, 2, 'ORD001', '1,2'),
(2, 2, 1, 'ORD002', ''),
(3, 1, 3, 'ORD003', '1'),
(3, 3, 2, 'ORD004', '3');

INSERT INTO like_res (userId, resId, datelike) VALUES
(1, 1, NOW()),
(1, 2, NOW()),
(2, 1, NOW()),
(3, 1, NOW()),
(3, 2, NOW()),
(3, 3, NOW());

INSERT INTO rate_res (userId, resId, amount, daterate) VALUES
(1, 1, 5, NOW()),
(2, 1, 4, NOW()),
(3, 2, 5, NOW()),
(3, 3, 4, NOW());

--CÂU 1 : TÌM 5 NGƯỜI ĐÃ LIKE NHÀ HÀNG NHIỀU NHẤT
SELECT 
    u.userId,
    u.fullname,
    COUNT(l.userId) AS total_like
FROM users u
JOIN like_res l ON u.userId = l.userId
GROUP BY u.userId, u.fullname
ORDER BY total_like DESC
LIMIT 5;

--CÂU 2: TÌM 2 NHÀ HÀNG CÓ LƯỢT LIKE NHIỀU NHẤT
SELECT 
    r.resId,
    r.resname,
    COUNT(l.resId) AS total_like
FROM restaurant r
JOIN like_res l ON r.resId = l.resId
GROUP BY r.resId, r.resname
ORDER BY total_like DESC
LIMIT 2;

--CÂU 3: TÌM NGƯỜI ĐẶT HÀNG NHIỀU NHẤT
SELECT 
    u.userId,
    u.fullname,
    COUNT(o.userId) AS total_order
FROM users u
JOIN `order` o ON u.userId = o.userId
GROUP BY u.userId, u.fullname
ORDER BY total_order DESC
LIMIT 1;


--CÂU 4 : TÌM NGƯỜI DÙNG `KHÔNG` HOẠT ĐỘNG
SELECT 
    u.userId,
    u.fullname
FROM users u
LEFT JOIN `order` o ON u.userId = o.userId
LEFT JOIN like_res l ON u.userId = l.userId
LEFT JOIN rate_res r ON u.userId = r.userId
WHERE o.userId IS NULL
  AND l.userId IS NULL
  AND r.userId IS NULL;
