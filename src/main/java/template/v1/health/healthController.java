package template.v1.health;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/health")
@RequiredArgsConstructor
public class healthController {

    @GetMapping()
    public ResponseEntity<String> checkHealth() {
        return ResponseEntity.ok("Service Running");
    }
}
