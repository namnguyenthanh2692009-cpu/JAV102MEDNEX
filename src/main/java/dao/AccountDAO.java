
package dao;

import model.Account;
import util.Database;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Locale;

public class AccountDAO {

    // Tìm tài khoản đang hoạt động theo email.
    // Dùng cho đăng nhập bệnh nhân.
    public Account findByEmail(String email) throws SQLException {

        String sql = "SELECT maTK, hoTen, email, vaiTro, matKhauHash "
                + "FROM dbo.TaiKhoan "
                + "WHERE email = ? AND trangThai = N'Hoạt động'";

        try (Connection cn = Database.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, email.trim().toLowerCase(Locale.ROOT));

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Account(
                            rs.getInt("maTK"),
                            rs.getString("hoTen"),
                            rs.getString("email"),
                            rs.getString("vaiTro"),
                            rs.getString("matKhauHash")
                    );
                }
            }
        }

        return null;
    }

    // Tìm riêng tài khoản ADMIN đang hoạt động.
    // Dùng cho AdminLoginServlet.
    public Account findAdminByEmail(String email) throws SQLException {

        String sql = "SELECT maTK, hoTen, email, vaiTro, matKhauHash "
                + "FROM dbo.TaiKhoan "
                + "WHERE email = ? "
                + "AND vaiTro = 'ADMIN' "
                + "AND trangThai = N'Hoạt động'";

        try (Connection cn = Database.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, email.trim().toLowerCase(Locale.ROOT));

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Account(
                            rs.getInt("maTK"),
                            rs.getString("hoTen"),
                            rs.getString("email"),
                            rs.getString("vaiTro"),
                            rs.getString("matKhauHash")
                    );
                }
            }
        }

        return null;
    }

    // Tạo hồ sơ bệnh nhân và tài khoản trong cùng một transaction.
    public void registerPatient(String fullName, String email,
                                String passwordHash) throws SQLException {

        try (Connection cn = Database.getConnection()) {

            cn.setAutoCommit(false);

            try {
                int patientId;

                // Tạo hồ sơ bệnh nhân.
                String patientSql =
                        "INSERT INTO dbo.BenhNhan(hoTen, email) VALUES(?, ?)";

                try (PreparedStatement ps = cn.prepareStatement(
                        patientSql, Statement.RETURN_GENERATED_KEYS)) {

                    ps.setString(1, fullName);
                    ps.setString(2, email);

                    ps.executeUpdate();

                    try (ResultSet keys = ps.getGeneratedKeys()) {
                        if (!keys.next()) {
                            throw new SQLException(
                                    "Không tạo được mã bệnh nhân."
                            );
                        }

                        patientId = keys.getInt(1);
                    }
                }

                // Tạo tài khoản bệnh nhân.
                String accountSql =
                        "INSERT INTO dbo.TaiKhoan"
                        + "(hoTen, email, matKhauHash, vaiTro, maBN) "
                        + "VALUES(?, ?, ?, N'BENH_NHAN', ?)";

                try (PreparedStatement ps = cn.prepareStatement(accountSql)) {

                    ps.setString(1, fullName);
                    ps.setString(2, email);
                    ps.setString(3, passwordHash);
                    ps.setInt(4, patientId);

                    ps.executeUpdate();
                }

                cn.commit();

            } catch (SQLException | RuntimeException ex) {

                cn.rollback();
                throw ex;

            } finally {
                cn.setAutoCommit(true);
            }
        }
    }
}
