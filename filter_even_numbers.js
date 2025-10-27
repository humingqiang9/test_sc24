// Function to filter even numbers from an array and save to a random-named file
const fs = require('fs');
const path = require('path');

function filterEvenNumbersAndSave(inputArray) {
  // Filter even numbers from the input array
  const evenNumbers = inputArray.filter(num => num % 2 === 0);
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.txt`;
  const filePath = path.join(__dirname, randomFileName);
  
  // Convert the even numbers array to a string
  const content = evenNumbers.join(', ');
  
  // Write the content to the file
  fs.writeFileSync(filePath, content);
  
  console.log(`Filtered even numbers: [${evenNumbers}]`);
  console.log(`Saved to file: ${randomFileName}`);
  
  return {
    evenNumbers: evenNumbers,
    fileName: randomFileName,
    filePath: filePath
  };
}

// Example usage
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const result = filterEvenNumbersAndSave(sampleArray);

module.exports = { filterEvenNumbersAndSave };