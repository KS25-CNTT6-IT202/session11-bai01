CALL CancelAppointment(10);
-- giả sử lịch khám có id là 10 và lịch khám này ở trạng thái 'Pending' hay trạng thái khác đều sẽ được đổi sang trạng thái 'Cancel' hết

-- Giải thích:
-- vì trước câu lệnh cập nhật hiện tại chưa có kiểm tra xem lịch khám đos là 'Pending' hay chưa mà nó chỉ có lệnh cập nhật mà thôi nên tất cả trạng thái đều bị thay đổi hết
-- và đó thì nó phạm quy tắc chỉ có 'Pending' mới đổi sang 'Cancel'

-- xóa thủ tục cũ 
DROP PROCEDURE IF EXISTS CancelAppointment;

-- tạo lại thủ tục
DELIMITER //
CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE v_status VARCHAR(50);

    -- Lấy trạng thái của lịch khám để có thể kiểm tra
    SELECT status INTO v_status
    FROM Appointments
    WHERE appointment_id = p_appointment_id;

    -- sử dụng lệnh IF ELSE để thực hiện đúng quy tắc chỉ 'Pending' mới đổi sang 'Cancel'
    IF v_status = 'Pending' THEN
        UPDATE Appointments
        SET status = 'Cancelled'
        WHERE appointment_id = p_appointment_id;
    ELSE
        SET MESSAGE_TEXT = 'Chỉ được phép hủy lịch ở trạng thái Pending';
    END IF;
END //

DELIMITER ;
