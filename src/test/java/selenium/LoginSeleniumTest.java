
package selenium;

import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class LoginSeleniumTest {

    private static final String BASE_URL =
            "http://localhost:8080/MEDNEX";

    // THAY BẰNG TÀI KHOẢN THẬT TRONG DATABASE
    private static final String PATIENT_EMAIL =
            "patient@example.com";

    private static final String PATIENT_PASSWORD =
            "Patient@123";

    private static final String ADMIN_EMAIL =
            "admin@example.com";

    private static final String ADMIN_PASSWORD =
            "Admin@123";

    private static WebDriver driver;
    private static WebDriverWait wait;

    public static void main(String[] args) {

        setup();

        try {

            testLoginValid();
            testWrongPassword();
            testEmailNotFound();
            testEmailTrimUppercase();
            testAdminLoginPatientPage();
            testLongPassword();

        } finally {

            tearDown();
        }
    }

    // =====================================================
    // SETUP
    // =====================================================

    private static void setup() {

        System.out.println("======================================");
        System.out.println("MEDNEX - SELENIUM LOGIN TEST");
        System.out.println("======================================");

        System.out.println("1. Dang khoi tao ChromeDriver...");

        driver = new ChromeDriver();

        System.out.println("2. ChromeDriver da khoi dong!");

        driver.manage().window().maximize();

        wait = new WebDriverWait(
                driver,
                Duration.ofSeconds(10)
        );

        System.out.println("3. Selenium da san sang!");
    }

    // =====================================================
    // TC-LOGIN-001 - ĐĂNG NHẬP HỢP LỆ
    // =====================================================

    private static void testLoginValid() {

        openLoginPage();

        fillLoginForm(
                PATIENT_EMAIL,
                PATIENT_PASSWORD
        );

        clickLogin();

        try {

            wait.until(
                    ExpectedConditions.urlToBe(BASE_URL + "/")
            );

            pass(
                    "TC-LOGIN-001",
                    "Dang nhap tai khoan benh nhan hop le"
            );

        } catch (Exception e) {

            fail(
                    "TC-LOGIN-001",
                    "Khong chuyen ve trang chu"
            );
        }
    }

    // =====================================================
    // TC-LOGIN-002 - SAI MẬT KHẨU
    // =====================================================

    private static void testWrongPassword() {

        openLoginPage();

        fillLoginForm(
                PATIENT_EMAIL,
                "Wrong@123"
        );

        clickLogin();

        assertError(
                "TC-LOGIN-002",
                "Dang nhap sai mat khau"
        );
    }

    // =====================================================
    // TC-LOGIN-003 - EMAIL KHÔNG TỒN TẠI
    // =====================================================

    private static void testEmailNotFound() {

        openLoginPage();

        fillLoginForm(
                "notfound@example.com",
                "Test@123456"
        );

        clickLogin();

        assertError(
                "TC-LOGIN-003",
                "Email khong ton tai"
        );
    }

    // =====================================================
    // TC-LOGIN-004 - EMAIL CHỮ HOA VÀ KHOẢNG TRẮNG
    // =====================================================

    private static void testEmailTrimUppercase() {

        openLoginPage();

        JavascriptExecutor js =
                (JavascriptExecutor) driver;

        WebElement emailInput =
                driver.findElement(By.name("email"));

        WebElement passwordInput =
                driver.findElement(By.name("password"));

        // Nhập email có khoảng trắng và chữ hoa
        js.executeScript(
                "arguments[0].value = arguments[1];",
                emailInput,
                "  " + PATIENT_EMAIL.toUpperCase() + "  "
        );

        passwordInput.sendKeys(PATIENT_PASSWORD);

        // Tắt kiểm tra HTML để gửi email có khoảng trắng
        js.executeScript(
                "document.querySelector('form').noValidate = true;"
        );

        clickLogin();

        try {

            wait.until(
                    ExpectedConditions.urlToBe(BASE_URL + "/")
            );

            pass(
                    "TC-LOGIN-004",
                    "Email duoc trim va chuyen thanh chu thuong"
            );

        } catch (Exception e) {

            fail(
                    "TC-LOGIN-004",
                    "Khong dang nhap duoc bang email chu hoa"
            );
        }
    }

    // =====================================================
    // TC-LOGIN-005 - ADMIN ĐĂNG NHẬP QUA TRANG BỆNH NHÂN
    // =====================================================

    private static void testAdminLoginPatientPage() {

        openLoginPage();

        fillLoginForm(
                ADMIN_EMAIL,
                ADMIN_PASSWORD
        );

        clickLogin();

        assertError(
                "TC-LOGIN-005",
                "ADMIN khong duoc dang nhap qua trang benh nhan"
        );
    }

    // =====================================================
    // TC-LOGIN-006 - MẬT KHẨU TRÊN 128 KÝ TỰ
    // =====================================================

    private static void testLongPassword() {

        openLoginPage();

        String longPassword = repeat("A", 129);

        fillLoginForm(
                PATIENT_EMAIL,
                longPassword
        );

        clickLogin();

        assertError(
                "TC-LOGIN-006",
                "Mat khau vuot qua 128 ky tu"
        );
    }

    // =====================================================
    // MỞ TRANG LOGIN
    // =====================================================

    private static void openLoginPage() {

        // Xóa cookie để mỗi test có session mới
        driver.manage().deleteAllCookies();

        driver.get(
                BASE_URL + "/login.jsp"
        );

        wait.until(
                ExpectedConditions.visibilityOfElementLocated(
                        By.name("email")
                )
        );

        System.out.println();

        System.out.println(
                "Open: " + driver.getCurrentUrl()
        );
    }

    // =====================================================
    // NHẬP FORM LOGIN
    // =====================================================

    private static void fillLoginForm(
            String email,
            String password
    ) {

        WebElement emailInput =
                driver.findElement(By.name("email"));

        WebElement passwordInput =
                driver.findElement(By.name("password"));

        emailInput.clear();
        emailInput.sendKeys(email);

        passwordInput.clear();
        passwordInput.sendKeys(password);
    }

    // =====================================================
    // CLICK BUTTON LOGIN
    // =====================================================

    private static void clickLogin() {

        WebElement button =
                driver.findElement(
                        By.cssSelector(
                                "button[name='action']"
                        )
                );

        button.click();
    }

    // =====================================================
    // KIỂM TRA THÔNG BÁO LỖI
    // =====================================================

    private static void assertError(
            String testId,
            String testName
    ) {

        try {

            WebElement error =
                    wait.until(
                            ExpectedConditions.visibilityOfElementLocated(
                                    By.cssSelector(".auth-error")
                            )
                    );

            String actual = error.getText();

            String expected =
                    "Email hoặc mật khẩu không chính xác.";

            if (actual.contains(expected)) {

                pass(
                        testId,
                        testName
                );

            } else {

                fail(
                        testId,
                        testName + " | Actual: " + actual
                );
            }

        } catch (Exception e) {

            fail(
                    testId,
                    testName + " | Khong tim thay thong bao loi"
            );
        }
    }

    // =====================================================
    // TẠO CHUỖI
    // =====================================================

    private static String repeat(
            String text,
            int count
    ) {

        StringBuilder result =
                new StringBuilder();

        for (int i = 0; i < count; i++) {

            result.append(text);
        }

        return result.toString();
    }

    // =====================================================
    // PASS
    // =====================================================

    private static void pass(
            String testId,
            String testName
    ) {

        System.out.println(
                testId + " PASS - " + testName
        );
    }

    // =====================================================
    // FAIL
    // =====================================================

    private static void fail(
            String testId,
            String testName
    ) {

        System.out.println(
                testId + " FAIL - " + testName
        );
    }

    // =====================================================
    // TEARDOWN
    // =====================================================

    private static void tearDown() {

        System.out.println();

        System.out.println(
                "======================================"
        );

        System.out.println(
                "END SELENIUM LOGIN TEST"
        );

        System.out.println(
                "======================================"
        );

        if (driver != null) {

            driver.quit();
        }
    }
}
