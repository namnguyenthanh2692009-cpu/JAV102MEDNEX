MEDNEX - KẾT NỐI DATABASE

Dự án dùng JDBC SQL Server, không dùng JPA/persistence.xml như dự án tham khảo.
File kết nối THỰC SỰ: src/main/java/util/Database.java

Trong Database.java, sửa ba hằng:
- URL: jdbc:sqlserver://localhost:1433;databaseName=MEDNEX;encrypt=true;trustServerCertificate=true;
- USER: tên SQL Server Login
- PASSWORD: mật khẩu SQL Server Login

KHÔNG sửa README_DATABASE.txt để đổi kết nối: đây chỉ là hướng dẫn, không phải file cấu hình ứng dụng.

Chạy SQL script trong thư mục database/ bằng SQL Server Management Studio (SSMS), chọn đúng database được khai báo trong URL.
Kết nối được gọi bởi các DAO ở src/main/java/dao/ qua util.Database.getConnection().

Không thay đổi Java hoặc thông tin kết nối trong bản sắp xếp thư mục này.
