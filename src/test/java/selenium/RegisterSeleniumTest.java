package selenium;

import java.time.Duration;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class RegisterSeleniumTest {

    private static final String BASE_URL =
            "http://localhost:8080/MEDNEX";

    private static WebDriver driver;
    private static WebDriverWait wait;

    public static void main(String[] args) {

        setup();

        try {

            testRegisterValid();
            testShortName();
            testLongName();
            testInvalidEmail();
            testShortPassword();
            testLongPassword();
            testPasswordNotMatch();
            testDuplicateEmail();
            testNameTrim();
            testUppercaseEmail();

        } finally {

            tearDown();
        }
    }

    private static void setup() {

        System.out.println("======================================");
        System.out.println("MEDNEX - SELENIUM REGISTER TEST");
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
    // TC01 - ĐĂNG KÝ HỢP LỆ
    // =====================================================

    private static void testRegisterValid() {

        String email = uniqueEmail();

        openRegisterPage();

        fillForm(
                "Nguyen Van Selenium",
                email,
                "Test@123456",
                "Test@123456"
        );

        clickRegister();

        wait.until(
                ExpectedConditions.urlContains("/login.jsp")
        );

        String currentUrl = driver.getCurrentUrl();

        if (currentUrl.contains("/login.jsp")) {

            pass(
                    "TC01",
                    "Đăng ký tài khoản hợp lệ"
            );

        } else {

            fail(
                    "TC01",
                    "Không chuyển sang trang đăng nhập"
            );
        }
    }

    // =====================================================
    // TC02 - HỌ TÊN DƯỚI 2 KÝ TỰ
    // =====================================================

    private static void testShortName() {

        openRegisterPage();

        disableHtmlValidation();

        fillForm(
                "A",
                uniqueEmail(),
                "Test@123456",
                "Test@123456"
        );

        clickRegister();

        assertError(
                "TC02",
                "Họ tên dưới 2 ký tự",
                "Họ tên phải dài từ 2 đến 100 ký tự."
        );
    }

    // =====================================================
    // TC03 - HỌ TÊN TRÊN 100 KÝ TỰ
    // =====================================================

    private static void testLongName() {

        openRegisterPage();

        disableHtmlValidation();

        String longName = repeat("A", 101);

        fillForm(
                longName,
                uniqueEmail(),
                "Test@123456",
                "Test@123456"
        );

        clickRegister();

        assertError(
                "TC03",
                "Họ tên trên 100 ký tự",
                "Họ tên phải dài từ 2 đến 100 ký tự."
        );
    }

    // =====================================================
    // TC04 - EMAIL SAI ĐỊNH DẠNG
    // =====================================================

    private static void testInvalidEmail() {

        openRegisterPage();

        disableHtmlValidation();

        fillForm(
                "Nguyen Van Test",
                "abc@",
                "Test@123456",
                "Test@123456"
        );

        clickRegister();

        assertError(
                "TC04",
                "Email sai định dạng",
                "Email không đúng định dạng."
        );
    }

    // =====================================================
    // TC05 - MẬT KHẨU DƯỚI 8 KÝ TỰ
    // =====================================================

    private static void testShortPassword() {

        openRegisterPage();

        disableHtmlValidation();

        fillForm(
                "Nguyen Van Test",
                uniqueEmail(),
                "1234567",
                "1234567"
        );

        clickRegister();

        assertError(
                "TC05",
                "Mật khẩu dưới 8 ký tự",
                "Mật khẩu cần từ 8 đến 128 ký tự."
        );
    }

    // =====================================================
    // TC06 - MẬT KHẨU TRÊN 128 KÝ TỰ
    // =====================================================

    private static void testLongPassword() {

        openRegisterPage();

        disableHtmlValidation();

        String longPassword = repeat("A", 129);

        fillForm(
                "Nguyen Van Test",
                uniqueEmail(),
                longPassword,
                longPassword
        );

        clickRegister();

        assertError(
                "TC06",
                "Mật khẩu trên 128 ký tự",
                "Mật khẩu cần từ 8 đến 128 ký tự."
        );
    }

    // =====================================================
    // TC07 - PASSWORD VÀ CONFIRM PASSWORD KHÔNG KHỚP
    // =====================================================

    private static void testPasswordNotMatch() {

        openRegisterPage();

        disableHtmlValidation();

        fillForm(
                "Nguyen Van Test",
                uniqueEmail(),
                "Test@123456",
                "Test@654321"
        );

        clickRegister();

        assertError(
                "TC07",
                "Mật khẩu xác nhận không khớp",
                "Mật khẩu xác nhận không khớp."
        );
    }

    // =====================================================
    // TC08 - EMAIL ĐÃ TỒN TẠI
    // =====================================================

    private static void testDuplicateEmail() {

        openRegisterPage();

        disableHtmlValidation();

        /*
         * THAY EMAIL NÀY bằng email thực sự đã tồn tại
         * trong database MEDNEX.
         */
        String existingEmail =
                "existing@example.com";

        fillForm(
                "Nguyen Van Duplicate",
                existingEmail,
                "Test@123456",
                "Test@123456"
        );

        clickRegister();

        assertError(
                "TC08",
                "Email đã tồn tại",
                "Email đã được sử dụng. Vui lòng chọn email khác."
        );
    }

    // =====================================================
    // TC09 - HỌ TÊN CÓ KHOẢNG TRẮNG
    // =====================================================

    private static void testNameTrim() {

        String email = uniqueEmail();

        openRegisterPage();

        fillForm(
                "   Nguyen Van Trim   ",
                email,
                "Test@123456",
                "Test@123456"
        );

        clickRegister();

        wait.until(
                ExpectedConditions.urlContains("/login.jsp")
        );

        if (driver.getCurrentUrl().contains("/login.jsp")) {

            pass(
                    "TC09",
                    "Họ tên có khoảng trắng đầu/cuối"
            );

        } else {

            fail(
                    "TC09",
                    "Đăng ký không thành công"
            );
        }
    }

    // =====================================================
    // TC10 - EMAIL CHỮ HOA
    // =====================================================

    private static void testUppercaseEmail() {

        String email =
                "SELENIUM" +
                System.currentTimeMillis() +
                "@EXAMPLE.COM";

        openRegisterPage();

        fillForm(
                "Nguyen Van Upper",
                email,
                "Test@123456",
                "Test@123456"
        );

        clickRegister();

        wait.until(
                ExpectedConditions.urlContains("/login.jsp")
        );

        if (driver.getCurrentUrl().contains("/login.jsp")) {

            pass(
                    "TC10",
                    "Email chữ hoa được xử lý"
            );

        } else {

            fail(
                    "TC10",
                    "Không đăng ký được email chữ hoa"
            );
        }
    }

    // =====================================================
    // MỞ TRANG REGISTER
    // =====================================================

    private static void openRegisterPage() {

        driver.get(
                BASE_URL + "/register.jsp"
        );

        wait.until(
                ExpectedConditions.visibilityOfElementLocated(
                        By.name("fullname")
                )
        );

        System.out.println();
        System.out.println(
                "Open: " + driver.getCurrentUrl()
        );
    }

    // =====================================================
    // NHẬP FORM
    // =====================================================

    private static void fillForm(
            String fullname,
            String email,
            String password,
            String confirmPassword
    ) {

        WebElement nameInput =
                driver.findElement(
                        By.name("fullname")
                );

        WebElement emailInput =
                driver.findElement(
                        By.name("email")
                );

        WebElement passwordInput =
                driver.findElement(
                        By.name("password")
                );

        WebElement confirmInput =
                driver.findElement(
                        By.name("confirmPassword")
                );

        nameInput.clear();
        nameInput.sendKeys(fullname);

        emailInput.clear();
        emailInput.sendKeys(email);

        passwordInput.clear();
        passwordInput.sendKeys(password);

        confirmInput.clear();
        confirmInput.sendKeys(confirmPassword);
    }

    // =====================================================
    // CLICK BUTTON ĐĂNG KÝ
    // =====================================================

    private static void clickRegister() {

        WebElement button =
                driver.findElement(
                        By.cssSelector(
                                "button[name='action']"
                        )
                );

        button.click();
    }

    // =====================================================
    // TẮT HTML5 VALIDATION
    // =====================================================

    private static void disableHtmlValidation() {

        org.openqa.selenium.JavascriptExecutor js =
                (org.openqa.selenium.JavascriptExecutor) driver;

        js.executeScript(
                "document.querySelector('form').noValidate = true;"
        );
    }

    // =====================================================
    // KIỂM TRA ERROR
    // =====================================================

    private static void assertError(
            String testId,
            String testName,
            String expected
    ) {

        try {

            WebElement error =
                    wait.until(
                            ExpectedConditions.visibilityOfElementLocated(
                                    By.cssSelector(".auth-error")
                            )
                    );

            String actual =
                    error.getText();

            if (actual.contains(expected)) {

                pass(
                        testId,
                        testName
                );

            } else {

                fail(
                        testId,
                        testName +
                        " | Expected: " +
                        expected +
                        " | Actual: " +
                        actual
                );
            }

        } catch (Exception e) {

            fail(
                    testId,
                    testName +
                    " | Không tìm thấy thông báo lỗi"
            );
        }
    }

    // =====================================================
    // UNIQUE EMAIL
    // =====================================================

    private static String uniqueEmail() {

        return "selenium" +
                System.currentTimeMillis() +
                "@example.com";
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
                testId +
                " PASS - " +
                testName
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
                testId +
                " FAIL - " +
                testName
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
                "END SELENIUM TEST"
        );
        System.out.println(
                "======================================"
        );

        if (driver != null) {

            driver.quit();
        }
    }
}