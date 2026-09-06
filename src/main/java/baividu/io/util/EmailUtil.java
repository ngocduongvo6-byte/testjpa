package baividu.io.util;

import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUtil {

    /*
     * ==============================
     * CẤU HÌNH EMAIL GỬI OTP
     * ==============================
     */

    private static final String SMTP_HOST =
            "smtp.gmail.com";

    private static final String SMTP_PORT =
            "587";

    /*
     * Email Gmail của bạn
     */
    private static final String FROM_EMAIL =
            "email";

    /*
     * App Password của Gmail
     *
     *
     */
    private static final String APP_PASSWORD =
            "em xoá để bảo mật thông tin cá nhân ";

    private EmailUtil() {
    }

    public static void sendOtpEmail(
            String toEmail,
            String otp) {

        Properties properties =
                new Properties();

        properties.put(
                "mail.smtp.auth",
                "true"
        );

        properties.put(
                "mail.smtp.starttls.enable",
                "true"
        );

        properties.put(
                "mail.smtp.host",
                SMTP_HOST
        );

        properties.put(
                "mail.smtp.port",
                SMTP_PORT
        );

        Session session =
                Session.getInstance(
                        properties,
                        new Authenticator() {

                            @Override
                            protected PasswordAuthentication
                            getPasswordAuthentication() {

                                return new PasswordAuthentication(
                                        FROM_EMAIL,
                                        APP_PASSWORD
                                );
                            }
                        }
                );

        try {

            Message message =
                    new MimeMessage(session);

            message.setFrom(
                    new InternetAddress(FROM_EMAIL)
            );

            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(toEmail)
            );

            message.setSubject(
                    "Mã OTP kích hoạt tài khoản"
            );

            String content =
                    "Xin chào,\n\n"
                    + "Mã OTP để kích hoạt tài khoản của bạn là: "
                    + otp
                    + "\n\n"
                    + "Mã OTP có hiệu lực trong 5 phút."
                    + "\n\n"
                    + "Nếu bạn không thực hiện đăng ký, "
                    + "hãy bỏ qua email này.";

            message.setText(
                    content
                 
            );

            Transport.send(message);

        } catch (Exception e) {

            throw new RuntimeException(
                    "Không thể gửi email OTP",
                    e
            );
        }
    }
}
