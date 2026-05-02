package thearshfilms.enquiry;

import jakarta.validation.Valid;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/enquiries")
@CrossOrigin(origins = {"http://localhost:4200", "http://127.0.0.1:4200"})
public class EnquiryController {

    private final EnquiryService enquiryService;

    public EnquiryController(EnquiryService enquiryService) {
        this.enquiryService = enquiryService;
    }

    @PostMapping
    public ResponseEntity<Map<String, String>> sendEnquiry(@Valid @RequestBody EnquiryRequest request) {
        enquiryService.sendEnquiryEmail(request);
        return ResponseEntity.ok(Map.of("message", "Enquiry sent successfully"));
    }
}
