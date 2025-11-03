<?php
/**
 * Function to validate an email address
 * @param string $email The email address to validate
 * @return bool True if the email is valid, false otherwise
 */
function validateEmail($email) {
    // First, check if the email has a valid format using filter_var
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        return false;
    }
    
    // Additional check for length (email addresses shouldn't be too long)
    if (strlen($email) > 254) {
        return false;
    }
    
    // Check if the domain part has valid characters
    $domain = substr($email, strpos($email, '@') + 1);
    if (!preg_match('/^[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/', $domain)) {
        return false;
    }
    
    return true;
}

// Example usage:
// echo validateEmail("test@example.com") ? "Valid" : "Invalid";
?>