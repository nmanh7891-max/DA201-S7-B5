SELECT 
    id_khach_hang,
    SUM(tong_tien) AS tong_chi_tieu
FROM don_hang
GROUP BY id_khach_hang
ORDER BY tong_chi_tieu DESC;
SELECT 
    danh_muc,
    COUNT(*) AS so_luong_don
FROM don_hang
GROUP BY danh_muc;
SELECT 
    id_khach_hang
FROM don_hang
GROUP BY id_khach_hang
HAVING COUNT(*) > 1;
SELECT 
    danh_muc,
    SUM(tong_tien) AS tong_doanh_thu
FROM don_hang
WHERE trang_thai = 'Hoan thanh'
GROUP BY danh_muc
HAVING SUM(tong_tien) > 10000000;
