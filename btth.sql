-- GROUP BY user_id, user_name, rating
-- Lý do:
-- GROUP BY tạo ra 1 dòng cho mỗi tổ hợp 
-- Binh + 5 sao => 1 tổ hợp => 1 dòng
-- Binh + 4 sao => 1 tổ hợp => 1 dòng  
-- Binh xuất hiện 2 dòng 
-- Nếu chỉ GROUP BY user_id => SAI 
--   Binh 5sao + Binh 4sao bị GỘP CHUNG thành 1 dòng
-- Muốn tách theo tiêu chí nào => đưa tiêu chí đó vào GROUP BY


-- logic: GROUP BY hai cột user_id và rating
-- logic chống bẫy số âm: dùng WHERE lọc sớm trước GROUP BY

CREATE DATABASE btth;
USE btth;

CREATE TABLE Users (
    user_id   INT PRIMARY KEY,
    user_name VARCHAR(50)
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    rating   TINYINT
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    `status`  VARCHAR(10),
    total_price DOUBLE,
    user_id    INT,
    hotel_id   INT,
    FOREIGN KEY (user_id)  REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

-- USERS
INSERT INTO Users (user_id, user_name) VALUES
(1, 'An'),
(2, 'Binh'),
(3, 'Chi'),
(4, 'Dung'),
(5, 'Huy');

-- HOTELS
INSERT INTO Hotels (hotel_id, rating) VALUES
(101, 3),
(102, 4),
(103, 5),
(104, 4),
(105, 3);

INSERT INTO Bookings (booking_id, status, total_price, user_id, hotel_id) VALUES
(1001, 'COMPLETED',  25000000, 1, 101),
(1002, 'CANCELLED',  30000000, 1, 102),  
(1003, 'COMPLETED',  45000000, 2, 103),
(1004, 'PENDING',    15000000, 3, 101), 
(1005, 'COMPLETED',  50000000, 3, 104),
(1006, 'COMPLETED',  20000000, 4, 105),
(1007, 'CANCELLED',  35000000, 5, 103),  
(1008, 'COMPLETED',  40000000, 2, 102),
(1009, 'COMPLETED',  -2000000, 4, 104),  
(1010, 'COMPLETED',  60000000, 5, 103); 


select u.user_name "Tên Khách Hàng", h.rating   "Hạng Sao", SUM(b.total_price) "Tổng Chi Tiêu"

from  Bookings b
Join Users  u on u.user_id  = b.user_id
join Hotels h on h.hotel_id = b.hotel_id

where b.status     = 'COMPLETED'   
  and b.total_price > 0          

group by u.user_id, u.user_name, h.rating                       
having SUM(b.total_price) > 50000000
order by
    h.rating desc,
    total_spent desc;