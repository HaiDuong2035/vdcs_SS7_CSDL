-- Cơ chế short-circuit của EXISTS:
-- EXISTS chỉ kiểm tra có bản ghi thỏa điều kiện hay không
-- Khi tìm thấy dòng đầu tiên phù hợp thì dừng ngay
-- Không cần duyệt toàn bộ tập kết quả subquery

-- Vì sao NOT EXISTS hiệu năng tốt hơn NOT IN:
-- NOT IN:
-- Thường phải tạo toàn bộ danh sách ID từ Payments
-- Dễ gây full scan + bộ nhớ lớn
-- Có rủi ro NULL làm sai kết quả
-- NOT EXISTS:
-- Duyệt từng học viên
-- Tìm thấy giao dịch thì dừng sớm (short-circuit)
-- Tận dụng tốt index (StudentID, PaymentDate)
select student_id
from student s
where not exists (
	select payment_id
    from payment p
    where p.student_id = s.student_id
    and p.payment_date between '2024-01-01' and '2024-12-31'
);