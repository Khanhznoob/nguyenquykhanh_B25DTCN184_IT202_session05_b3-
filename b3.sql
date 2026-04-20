CREATE DATABASE driver_system;
USE driver_system;

CREATE TABLE drivers(
	driver_id INT primary key auto_increment,
    driver_name varchar(100) not null,
    status varchar(20),
    trust_score int,
    distance_km decimal(4,2)
);

INSERT INTO Drivers (driver_name, status, trust_score, distance_km) VALUES
('Nguyễn Văn A', 'AVAILABLE', 85, 1.5),  
('Trần Thị B', 'AVAILABLE', 95, 1.5),    
('Lê Văn C', 'LOCKED', 99, 0.5),        
('Phạm Văn D', 'AVAILABLE', 75, 0.8),   
('Hoàng Văn E', 'AVAILABLE', 90, 2.2),    
('Ngô Văn F', 'BUSY', 88, 1.2);       

select * from Drivers
where status = 'AVAILABLE' -- chỉ lấy trạng thái AVAILABLE
and trust_score >= 80 	   -- điểm tin cậy lớn hơn hoặc bằng 80 
order by 
	distance_km ASC,	   -- tài xế có khoảng cách tới quán gần nhất lên đầu
    trust_score DESC;	   -- ai có điểm tín nhiệm cao hơn sẽ được xếp trên
