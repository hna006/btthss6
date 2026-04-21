SELECT 
    u.UserName AS TenKhachHang,
    h.StarRating AS HangKhachSan,
    SUM(b.Amount) AS TongChiTieu
FROM Users u
JOIN Bookings b ON u.UserID = b.UserID
JOIN Hotels h ON b.HotelID = h.HotelID
WHERE b.Status = 'COMPLETED'
GROUP BY u.UserName, h.StarRating
HAVING SUM(b.Amount) > 50000000
ORDER BY h.StarRating DESC, TongChiTieu DESC;
