-- BTVN5
/*
1.Thiết kế luồng xử lý
-Số lượng âm: Dùng ràng buộc CHECK (Quantity > 0) khi tạo bảng hoặc kiểm tra ở tầng ứng dụng
-Sản phẩm đã có trong giỏ hàng: Kiểm tra xem món hàng đó đã có trong giỏ của người dùng chưa bằng lệnh SELECT
    Nếu chưa có: Dùng INSERT
    Nếu đã có: Dùng UPDATE

*/
CREATE TABLE CART_ITEMS (
CartItemID INT auto_increment PRIMARY KEY ,
UserID INT, 
ProductID INT, 
Quantity INT, 
AddedDate timestamp default current_timestamp
);

-- Giả sử đang thao tác cho UserID = 99 và ProductID = 7 (Lốc sữa)
-- 1. Add to cart
-- Kiểm tra
SELECT Quantity FROM CART_ITEMS 
WHERE UserID = 99 AND ProductID = 7;

-- Nếu kết quả rỗng (chưa có sữa):
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity) 
VALUES (99, 7, 1);

-- Nếu kết quả trả về là 1 (đã có 1 lốc):
UPDATE CART_ITEMS 
SET Quantity = Quantity + 1 
WHERE UserID = 99 AND ProductID = 7;

-- 2.View cart
SELECT ProductID, Quantity, AddedDate
FROM CART_ITEMS
WHERE UserID = 99; 

-- 3. Update quantity
UPDATE CART_ITEMS
SET Quantity = 5
WHERE UserID = 99 AND ProductID = 7;

-- 4. Delete items
DELETE FROM CART_ITEMS
WHERE UserID = 99 AND ProductID = 7;

