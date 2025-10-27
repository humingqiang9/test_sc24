// Demo file to show how to use the filter and save function

// Import the functions from the filter_even_numbers.js file
const { filterAndSave } = require('./filter_even_numbers');

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20];

console.log('Original array:', numbers);

// Filter even numbers and save them to a randomly named file
const savedFilePath = filterAndSave(numbers);

console.log('Process completed. Check the saved file for results.');