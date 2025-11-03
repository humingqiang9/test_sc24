<?php
// PHP script to handle form processing and save data with random filename

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Generate random filename for saving form data
    $randomFilename = generateRandomFilename('txt');
    
    // Prepare data to save
    $dataToSave = "Form Submission Data:\n";
    $dataToSave .= "Timestamp: " . date('Y-m-d H:i:s') . "\n";
    $dataToSave .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $dataToSave .= "$field: $value\n";
    }
    
    $dataToSave .= "\n";
    
    // Save to file with random name
    if (file_put_contents($randomFilename, $dataToSave)) {
        echo "Form data successfully saved to file: $randomFilename\n";
    } else {
        echo "Error saving form data.\n";
    }
} else {
    // Display a simple form for testing
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Test Form</title>
    </head>
    <body>
        <h2>Test Form</h2>
        <form method='POST' action=''>
            <p>
                <label>Name: <input type='text' name='name' required></label>
            </p>
            <p>
                <label>Email: <input type='email' name='email' required></label>
            </p>
            <p>
                <label>Message: <textarea name='message'></textarea></label>
            </p>
            <p>
                <input type='submit' value='Submit'>
            </p>
        </form>
    </body>
    </html>";
}
?>