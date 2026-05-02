package thearshfilms.enquiry;

import java.nio.charset.StandardCharsets;
import java.util.Objects;
import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;
import org.thymeleaf.context.Context;
import org.thymeleaf.spring6.SpringTemplateEngine;

@Service
public class EnquiryServiceImpl implements EnquiryService {

    private static final Logger logger = LoggerFactory.getLogger(EnquiryServiceImpl.class);
    private static final String TO_EMAIL = "samshaikh889844@gmail.com";

    private final JavaMailSender mailSender;
    private final SpringTemplateEngine templateEngine;
    private final String fromAddress;

    public EnquiryServiceImpl(JavaMailSender mailSender,
                              SpringTemplateEngine templateEngine,
                              @Value("${spring.mail.username}") String fromAddress) {
        this.mailSender = mailSender;
        this.templateEngine = templateEngine;
        this.fromAddress = fromAddress;
    }

    @Override
    public void sendEnquiryEmail(EnquiryRequest request) {
        logger.info("Attempting to send enquiry email for: {}", request.getEmail());
        logger.info("Using from address: {}", fromAddress);
        logger.info("Using mail host: smtp.gmail.com, port: 587");

        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true, StandardCharsets.UTF_8.name());

            helper.setFrom(Objects.requireNonNull(fromAddress, "spring.mail.username must be configured"));
            helper.setTo(TO_EMAIL);
            helper.setSubject("New Enquiry from " + request.getName());
            helper.setText(buildHtmlMessage(request), true);

            logger.info("Sending email to: {}", TO_EMAIL);
            mailSender.send(message);
            logger.info("Enquiry email sent successfully for {}", request.getEmail());
        } catch (MessagingException ex) {
            logger.error("Failed to build enquiry email", ex);
            throw new EmailSendingException("Unable to generate email content", ex);
        } catch (Exception ex) {
            logger.error("Failed to send enquiry email for: {}", request.getEmail(), ex);
            throw new EmailSendingException("Unable to send email at this time", ex);
        }
    }

    private String buildHtmlMessage(EnquiryRequest request) {
        Context context = new Context();
        context.setVariable("request", request);
        context.setVariable("guestCount", request.getGuestCount() == null || request.getGuestCount().isBlank() ? "Not provided" : request.getGuestCount());
        context.setVariable("location", request.getLocation() == null || request.getLocation().isBlank() ? "Not provided" : request.getLocation());
        context.setVariable("eventDate", request.getEventDate() == null || request.getEventDate().isBlank() ? "Not provided" : request.getEventDate());
        context.setVariable("services", request.getServices() == null || request.getServices().isBlank() ? "Not provided" : request.getServices());
        context.setVariable("messageText", request.getMessage() == null || request.getMessage().isBlank() ? "No message provided." : request.getMessage());
        return templateEngine.process("enquiry-email", context);
    }

    private String escapeHtml(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
}
