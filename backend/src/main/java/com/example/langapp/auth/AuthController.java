package com.example.langapp.auth;

import com.example.langapp.auth.dto.*;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
  private final AuthService service;
  public AuthController(AuthService service){ this.service = service; }

  @PostMapping("/signup")
  public ResponseEntity<AuthResponse> signup(@RequestBody RegisterRequest r) {
    return ResponseEntity.ok(service.register(r));
  }

  @PostMapping("/login")
  public ResponseEntity<AuthResponse> login(@RequestBody LoginRequest r) {
    return ResponseEntity.ok(service.login(r));
  }
}
