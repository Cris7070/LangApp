package com.example.langapp.auth;

import com.example.langapp.auth.dto.AuthResponse;
import com.example.langapp.auth.dto.LoginRequest;
import com.example.langapp.auth.dto.RegisterRequest;
import com.example.langapp.model.User;
import com.example.langapp.repository.UserRepository;
import com.example.langapp.security.JwtUtil;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtUtil jwtUtil;

    public AuthService(UserRepository userRepository, PasswordEncoder passwordEncoder, JwtUtil jwtUtil) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtUtil = jwtUtil;
    }

   public AuthResponse register(RegisterRequest request) {
    User user = new User();
    user.setUsername(request.username());
    user.setEmail(request.email());
    user.setPasswordHash(passwordEncoder.encode(request.password()));
    userRepository.save(user);

    // generate JWT for new user
 String token = jwtUtil.generateToken(user.getEmail());
return new AuthResponse(token, user.getUsername());

}


   public AuthResponse login(LoginRequest request) {
    User user = userRepository.findByEmail(request.email())
            .orElseThrow(() -> new RuntimeException("User not found"));

    if (!passwordEncoder.matches(request.password(), user.getPasswordHash())) {
        throw new RuntimeException("Invalid password");
    }

    String token = jwtUtil.generateToken(user.getEmail());
return new AuthResponse(token, user.getUsername());

}

}
