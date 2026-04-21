-- cách để dùng sum đếm được những đơn cancelled là sẽ dùng case when , nếu đơn là cancelled thì gán cho nó bằng 1 rồi dùng sum để cộng tổng vào
create database booking_system;
use booking_system;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(50),
    status VARCHAR(20) 
);

INSERT INTO Bookings (user_id, status) 
VALUES 
('hoang_minh', 'SUCCESS'), ('hoang_minh', 'SUCCESS'), ('hoang_minh', 'SUCCESS'),
('scammer_01', 'CANCELLED'), ('scammer_01', 'CANCELLED'), ('scammer_01', 'CANCELLED'),
('scammer_01', 'CANCELLED'), ('scammer_01', 'CANCELLED'), ('scammer_01', 'CANCELLED'),
('scammer_01', 'CANCELLED'), ('scammer_01', 'CANCELLED'), 
('scammer_01', 'SUCCESS'), ('scammer_01', 'SUCCESS'), ('scammer_01', 'SUCCESS'), ('scammer_01', 'SUCCESS');

SELECT user_id, COUNT(*) total_bookings, SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) cancelled_count
FROM Bookings
GROUP BY user_id
HAVING total_bookings >= 10 AND cancelled_count > 5;