package com.utils;

import java.util.regex.Pattern;

public class ValidationUtils {

    // Validate email format
    public static boolean validateEmail(String email) {
        String emailRegex = "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$";
        return email != null && Pattern.matches(emailRegex, email);
    }

    // Validate password rules
    public static boolean validatePasswordRules(String password) {
        String passwordRegex = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]{8,}$";
        return password != null && Pattern.matches(passwordRegex, password);
    }

    // Validate CAPTCHA
    public static boolean validateCaptcha(String inputCaptcha, String sessionCaptcha) {
        return inputCaptcha != null && inputCaptcha.equals(sessionCaptcha);
    }
}