-- Yêu cầu 1: Tạo bảng employees (Nhân viên)
CREATE TABLE employees (
                           emp_id SERIAL PRIMARY KEY,
                           name VARCHAR(50),
                           position VARCHAR(50)
);

-- Yêu cầu 2: Tạo bảng employee_log (Nhật ký thay đổi)
CREATE TABLE employee_log (
                              log_id SERIAL PRIMARY KEY,
                              emp_name VARCHAR(50),
                              action_time TIMESTAMP
);

-- Thêm một nhân viên mẫu vào hệ thống
INSERT INTO employees (name, position) VALUES ('Nguyen Van A', 'Nhan vien thu viec');

-- Yêu cầu 3.1: Viết Hàm thực thi (Trigger Function)
CREATE OR REPLACE FUNCTION log_employee_update()
    RETURNS TRIGGER AS $$
BEGIN
    -- Ghi nhận lại tên nhân viên và thời gian lúc xảy ra sự kiện UPDATE
    INSERT INTO employee_log (emp_name, action_time)
    VALUES (NEW.name, NOW());

    RETURN NEW; -- Luôn trả về NEW đối với các Trigger làm thay đổi dòng
END;
$$ LANGUAGE plpgsql;

-- Yêu cầu 3.2: Gắn TRIGGER lắng nghe sự kiện AFTER UPDATE
CREATE TRIGGER trg_after_update_employee
    AFTER UPDATE ON employees
    FOR EACH ROW
EXECUTE FUNCTION log_employee_update();

-- Yêu cầu 4.1: Cập nhật thông tin nhân viên (Thăng chức)
UPDATE employees
SET position = 'Truong phong'
WHERE emp_id = 1;

-- Yêu cầu 4.2: Kiểm tra lại bảng log xem có ghi nhận không
SELECT * FROM employee_log;