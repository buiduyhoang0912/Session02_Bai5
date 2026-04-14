/*
Phân tích kịch bản rủi ro:
Một người dùng "lách luật" để mở nhiều ví cùng lúc nhằm săn mã giảm giá (Dùng UNIQUE để chặn).
Hệ thống bị lỗi trừ tiền quá tay làm số dư bị âm, công ty bị lỗ vốn (Dùng CHECK để chặn).
Giao dịch được tạo ra mà không có số tiền hoặc không biết của ví nào (Dùng NOT NULL và FOREIGN KEY để chặn).
So sánh ngắn gọn:
Dùng ràng buộc :  dữ liệu rác không bao giờ vào được, cực kỳ an toàn.
Không dùng ràng buộc: Chỉ dựa vào code ứng dụng thì rất nguy hiểm, lỡ code lỗi là dữ liệu trong máy chủ rối tung lên ngay.
Lựa chọn: Em sẽ dùng đầy đủ cả 6 "anh bảo vệ" (Constraints) để khóa chặt mọi kẽ hở, đảm bảo tiền bạc của khách hàng không bị sai lệch một đồng nào.
*/

create table vi_dien_tu (
ma_vi int primary key, 
ma_khach_hang int unique not null, 
so_du decimal(18, 2) default 0 check (so_du >= 0), 
foreign key (ma_khach_hang) references khach_hang(id)
);

create table lich_su_giao_dich (
ma_giao_dich int primary key, -- Mã giao dịch duy nhất
ma_vi int not null, -- Phải thuộc về một ví nào đó
loai_bien_dong varchar(20) not null check (loai_bien_dong in ('nap', 'rut', 'thanh_toan')), 
so_tien decimal(18, 2) not null check (so_tien > 0),
thoi_diem datetime default current_timestamp, 
trang_thai varchar(20) default 'dang_xu_ly',
foreign key (ma_vi) references vi_dien_tu(ma_vi) 
);