// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        // Check if the element is a number and is even
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const characters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    let result = '';
    const length = 10; // Length of the random part of the filename
    
    for (let i = 0; i < length; i++) {
        result += characters.charAt(Math.floor(Math.random() * characters.length));
    }
    
    return `/workspace/${result}${extension}`;
}

// Function to save filtered even numbers to a randomly named file
function filterAndSave(arr, extension = '.txt') {
    try {
        const evenNumbers = filterEvenNumbers(arr);
        const randomFilename = generateRandomFilename(extension);
        
        // Convert the array to a string for saving
        const content = evenNumbers.join(', ');
        
        // Using Node.js fs module to write the file
        const fs = require('fs');
        fs.writeFileSync(randomFilename, content);
        
        console.log(`Filtered even numbers saved to: ${randomFilename}`);
        console.log(`Even numbers: [${content}]`);
        
        return randomFilename;
    } catch (error) {
        console.error('Error:', error.message);
        throw error;
    }
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
// filterAndSave(numbers);

// Export functions for use in other modules
module.exports = {
    filterEvenNumbers,
    filterAndSave,
    generateRandomFilename
};