CREATE DATABASE ss05_bt4;
USE ss05_bt4;

-- 1. Giải pháp kiến trúc
-- Công cụ chính được sử dụng ở đây là biểu thức CASE WHEN.

-- Đây là từ khóa cho phép thực hiện logic "Nếu... Thì..." (If-Then-Else) ngay trong câu lệnh SELECT. Nó giúp chúng ta tính toán và tạo ra một cột ảo (Calculated Column) dựa trên giá trị của các cột có sẵn mà không làm thay đổi cấu trúc bảng dữ liệu gốc.

-- 2. Xử lý ngoại lệ (Dữ liệu NULL)
-- Trong SQL, giá trị NULL không phải là số 0, nó đại diện cho trạng thái "chưa xác định". Nếu chúng ta chỉ so sánh > 100 hay < 100, các dòng có NULL thường sẽ bị bỏ qua hoặc rơi vào nhánh mặc định một cách không kiểm soát.

-- Luồng xử lý:

-- Chúng ta sẽ đưa điều kiện kiểm tra IS NULL lên đầu tiên trong cấu trúc CASE WHEN.

-- Mọi khách hàng mới (chưa có đơn hàng nào hoặc dữ liệu trống) sẽ được quy về mức thấp nhất là 'Bạc' để đảm bảo họ vẫn nhận được sự chăm sóc từ Marketing mà không làm lỗi câu lệnh truy vấn.
SELECT 
    customer_name AS Tên_Khách_Hàng,
    CASE 
        -- Ưu tiên xử lý giá trị trống hoặc chưa có đơn hàng trước
        WHEN total_orders IS NULL THEN 'Bạc'
        
        -- Phân loại theo số lượng đơn hàng
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng'
        
        -- Các trường hợp còn lại (dưới 100 đơn)
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;

-- Giải thích kỹ thuật:
-- Thứ tự kiểm tra: SQL kiểm tra các điều kiện từ trên xuống dưới. Khi một điều kiện đúng, nó sẽ dừng lại và trả về kết quả ngay. Vì vậy, ta đặt total_orders > 500 trước total_orders >= 100. Nếu một người có 600 đơn, họ sẽ trúng nhánh 'Kim Cương' ngay thay vì bị rơi vào nhánh 'Vàng'.

-- Tính an toàn: Việc sử dụng ELSE 'Bạc' ở cuối cùng đóng vai trò như một "lưới bảo hiểm", đảm bảo tất cả các trường hợp nằm ngoài dự tính đều được gán nhãn hợp lệ.

-- Bí danh (Alias): Từ khóa AS Xep_Hang giúp đặt tên cho cột mới để đội Marketing có thể dễ dàng nhận diện và sử dụng để chạy chiến dịch Email.