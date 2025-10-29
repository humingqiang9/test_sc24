<?php
// PHP script to handle form processing
// Saved with random filename as requested

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = sanitizeInput($_POST["name"] ?? "");
    $email = sanitizeInput($_POST["email"] ?? "");
    $message = sanitizeInput($_POST["message"] ?? "");
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save data
    if (empty($errors)) {
        // Prepare data to save
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Save to a file (in JSON format)
        $filename = "form_data_" . date('Y-m-d') . ".json";
        $filepath = __DIR__ . "/" . $filename;
        
        // Read existing data if file exists
        $existingData = [];
        if (file_exists($filepath)) {
            $existingData = json_decode(file_get_contents($filepath), true) ?: [];
        }
        
        // Append new data
        $existingData[] = $data;
        
        // Save back to file
        file_put_contents($filepath, json_encode($existingData, JSON_PRETTY_PRINT));
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submitted Successfully</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .success { color: green; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2 class='success'>Form Submitted Successfully!</h2>
                <p><strong>Name:</strong> " . $name . "</p>
                <p><strong>Email:</strong> " . $email . "</p>
                <p><strong>Message:</strong> " . nl2br($message) . "</p>
                <p><em>Data saved at: " . date('Y-m-d H:i:s') . "</em></p>
                <a href='form.html'>Submit another form</a>
            </div>
        </body>
        </html>";
    } else {
        // Show errors
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
                .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
                .error { color: red; }
            </style>
        </head>
        <body>
            <div class='container'>
                <h2 class='error'>Please fix the following errors:</h2>
                <ul>";
        foreach ($errors as $error) {
            echo "<li class='error'>" . $error . "</li>";
        }
        echo "      </ul>
                <a href='form.html'>Go back to form</a>
            </div>
        </body>
        </html>";
    }
} else {
    // If not POST method, show a simple form for testing
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            input[type='submit'] { background-color: #4CAF50; color: white; border: none; cursor: pointer; }
            input[type='submit']:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h2>Sample Form</h2>
            <form method='post' action=''>
                <div class='form-group'>
                    <label for='name'>Name:</label>
                    <input type='text' id='name' name='name' required>
                </div>
                <div class='form-group'>
                    <label for='email'>Email:</label>
                    <input type='email' id='email' name='email' required>
                </div>
                <div class='form-group'>
                    <label for='message'>Message:</label>
                    <textarea id='message' name='message' rows='5' required></textarea>
                </div>
                <div class='form-group'>
                    <input type='submit' value='Submit'>
                </div>
            </form>
        </div>
    </body>
    </html>";
}
?>