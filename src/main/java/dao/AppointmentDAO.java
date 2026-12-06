package dao;

import util.Database;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

public class AppointmentDAO {
    public static class Doctor {
        private final int id;
        private final String name;
        private final String specialty;
        public Doctor(int id, String name, String specialty) {
            this.id = id; this.name = name; this.specialty = specialty;
        }
        public int getId() { return id; }
        public String getName() { return name; }
        public String getSpecialty() { return specialty; }
    }

    public List<Doctor> getActiveDoctors() throws SQLException {
        List<Doctor> doctors = new ArrayList<>();
        String sql = "SELECT maBS, hoTen, chuyenKhoa FROM dbo.BacSi WHERE trangThai = N'Hoạt động' ORDER BY chuyenKhoa, hoTen";
        try (Connection cn = Database.getConnection(); PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) doctors.add(new Doctor(rs.getInt(1), rs.getString(2), rs.getString(3)));
        }
        return doctors;
    }

    public static class Booking {
        private final int id;
        private final String patient, phone, doctor, specialty, date, time, status;
        public Booking(int id, String patient, String phone, String doctor, String specialty,
                       String date, String time, String status) {
            this.id=id; this.patient=patient; this.phone=phone; this.doctor=doctor;
            this.specialty=specialty; this.date=date; this.time=time; this.status=status;
        }
        public int getId(){return id;}
        public String getPatient(){return patient;}
        public String getPhone(){return phone;}
        public String getDoctor(){return doctor;}
        public String getSpecialty(){return specialty;}
        public String getDate(){return date;}
        public String getTime(){return time;}
        public String getStatus(){return status;}
    }

    public List<Booking> findBookings() throws SQLException {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT l.maLK, b.hoTen AS patient, b.soDienThoai, "
                   + "d.hoTen AS doctor, d.chuyenKhoa, l.ngayKham, l.gioKham, l.trangThai "
                   + "FROM dbo.LichKham l JOIN dbo.BenhNhan b ON b.maBN=l.maBN "
                   + "JOIN dbo.BacSi d ON d.maBS=l.maBS ORDER BY l.ngayKham DESC,l.maLK DESC";
        try (Connection cn=Database.getConnection(); PreparedStatement ps=cn.prepareStatement(sql);
             ResultSet rs=ps.executeQuery()) {
            while(rs.next()) list.add(new Booking(rs.getInt("maLK"),rs.getString("patient"),
                    rs.getString("soDienThoai"),rs.getString("doctor"),rs.getString("chuyenKhoa"),
                    rs.getString("ngayKham"),rs.getString("gioKham"),rs.getString("trangThai")));
        }
        return list;
    }

    public boolean updateStatus(int id, String status) throws SQLException {
        if (!("Chờ xác nhận".equals(status) || "Đã xác nhận".equals(status)
                || "Đã hủy".equals(status) || "Hoàn thành".equals(status)))
            throw new IllegalArgumentException("Trạng thái không hợp lệ.");
        String sql="UPDATE dbo.LichKham SET trangThai=? WHERE maLK=?";
        try (Connection cn=Database.getConnection(); PreparedStatement ps=cn.prepareStatement(sql)) {
            ps.setNString(1,status); ps.setInt(2,id);
            return ps.executeUpdate()>0;
        }
    }

    public int create(String fullName, String phone, String email, LocalDate birth,
                      int doctorId, LocalDate date, LocalTime time, String reason) throws SQLException {
        try (Connection cn = Database.getConnection()) {
            cn.setAutoCommit(false);
            try {
                // Validate doctor against persisted database before inserting.
                try (PreparedStatement ps = cn.prepareStatement(
                        "SELECT maBS FROM dbo.BacSi WHERE maBS=? AND trangThai=N'Hoạt động'")) {
                    ps.setInt(1, doctorId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) throw new SQLException("Bác sĩ không tồn tại hoặc đã ngừng hoạt động.");
                    }
                }
                int patientId;
                String patientSql = "INSERT INTO dbo.BenhNhan(hoTen,soDienThoai,email,ngaySinh) VALUES (?,?,?,?)";
                try (PreparedStatement ps = cn.prepareStatement(patientSql, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setString(1, fullName); ps.setString(2, phone);
                    if (email == null || email.isBlank()) ps.setNull(3, Types.VARCHAR); else ps.setString(3, email);
                    if (birth == null) ps.setNull(4, Types.DATE); else ps.setDate(4, Date.valueOf(birth));
                    ps.executeUpdate();
                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (!keys.next()) throw new SQLException("Không tạo được hồ sơ bệnh nhân.");
                        patientId = keys.getInt(1);
                    }
                }
                int bookingId;
                try (PreparedStatement ps = cn.prepareStatement(
                        "INSERT INTO dbo.LichKham(maBN,maBS,ngayKham,gioKham,lyDoKham) VALUES (?,?,?,?,?)",
                        Statement.RETURN_GENERATED_KEYS)) {
                    ps.setInt(1, patientId); ps.setInt(2, doctorId);
                    ps.setDate(3, Date.valueOf(date)); ps.setTime(4, Time.valueOf(time));
                    if (reason == null || reason.isBlank()) ps.setNull(5, Types.NVARCHAR); else ps.setNString(5, reason);
                    ps.executeUpdate();
                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (!keys.next()) throw new SQLException("Không tạo được lịch khám.");
                        bookingId = keys.getInt(1);
                    }
                }
                cn.commit();
                return bookingId;
            } catch (SQLException | RuntimeException e) {
                cn.rollback(); throw e;
            } finally { cn.setAutoCommit(true); }
        }
    }
}
