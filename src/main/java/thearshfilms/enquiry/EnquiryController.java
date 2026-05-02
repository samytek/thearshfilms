package thearshfilms.enquiry;

import jakarta.validation.Valid;
import java.util.Map;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/enquiries")
public class EnquiryController {

    private static final Logger logger = LoggerFactory.getLogger(EnquiryController.class);

    private final EnquiryService enquiryService;

    public EnquiryController(EnquiryService enquiryService) {
        this.enquiryService = enquiryService;
    }

    @PostMapping
    public ResponseEntity<Map<String, String>> sendEnquiry(@Valid @RequestBody EnquiryRequest request) {
        logger.info("Received enquiry request from: {}", request.getEmail());

        try {
            enquiryService.sendEnquiryEmail(request);
            logger.info("Enquiry email sent successfully to: {}", request.getEmail());
            return ResponseEntity.ok(Map.of("message", "Enquiry sent successfully"));
        } catch (Exception e) {
            logger.error("Failed to send enquiry email for: {}", request.getEmail(), e);
            return ResponseEntity.internalServerError()
                    .body(Map.of("message", "Failed to send enquiry. Please try again later."));
        }
    }
}
