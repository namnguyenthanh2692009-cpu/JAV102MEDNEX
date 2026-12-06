package util;

import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

/** PBKDF2-HMAC-SHA256 with unique random salt; never stores plaintext passwords. */
public final class PasswordUtil {
    private PasswordUtil() {}
    private static final int ITERATIONS = 210_000;
    private static final int KEY_BITS = 256;
    private static byte[] derive(char[] password, byte[] salt, int iterations) throws Exception {
        PBEKeySpec spec = new PBEKeySpec(password, salt, iterations, KEY_BITS);
        try { return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded(); }
        finally { spec.clearPassword(); }
    }
    public static String hash(String password) {
        try {
            byte[] salt = new byte[16]; new SecureRandom().nextBytes(salt);
            byte[] value = derive(password.toCharArray(), salt, ITERATIONS);
            return "pbkdf2_sha256$" + ITERATIONS + "$" + Base64.getEncoder().encodeToString(salt)
                    + "$" + Base64.getEncoder().encodeToString(value);
        } catch (Exception e) { throw new IllegalStateException("Không thể mã hóa mật khẩu", e); }
    }
    public static boolean verify(String password, String stored) {
        try {
            if (password == null || stored == null) return false;
            String[] parts = stored.split("\\$", -1);
            if (parts.length != 4 || !"pbkdf2_sha256".equals(parts[0])) return false;
            int count = Integer.parseInt(parts[1]);
            if (count < 100_000 || count > 1_000_000) return false;
            return MessageDigest.isEqual(derive(password.toCharArray(), Base64.getDecoder().decode(parts[2]), count),
                    Base64.getDecoder().decode(parts[3]));
        } catch (Exception e) { return false; }
    }
}
