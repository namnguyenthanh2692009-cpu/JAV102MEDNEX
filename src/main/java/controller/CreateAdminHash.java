
package controller;

import dao.AccountDAO;
import model.Account;
import util.PasswordUtil;

public class CreateAdminHash {
    public static void main(String[] args) throws Exception {
        String email = "admin@mednex.vn";
        String password = "Admin@0123456";
        String hash = PasswordUtil.hash(password);
        System.out.println("HASH MOI: " + hash);

        Account admin = new AccountDAO().findAdminByEmail(email);

        System.out.println("TIM THAY ADMIN: " + (admin != null));

        if (admin != null) {
            System.out.println("EMAIL: " + admin.getEmail());
            System.out.println("ROLE: " + admin.getRole());
            System.out.println("HASH: " + admin.getPasswordHash());
            System.out.println("KIEM TRA MAT KHAU: "
                + PasswordUtil.verify(password, admin.getPasswordHash()));
        }
    }
}
