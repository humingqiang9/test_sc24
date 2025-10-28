const { addNumbers, multiplyNumbers } = require('./calculate');

// Mocha test for the calculate functions
const assert = require('assert');
describe('Calculate Functions', () => {
  describe('addNumbers', () => {
    it('should add two positive numbers correctly', () => {
      const result = addNumbers(2, 3);
      assert.strictEqual(result, 5);
    });

    it('should add two negative numbers correctly', () => {
      const result = addNumbers(-2, -3);
      assert.strictEqual(result, -5);
    });

    it('should add a positive and negative number correctly', () => {
      const result = addNumbers(5, -3);
      assert.strictEqual(result, 2);
    });

    it('should throw an error when first argument is not a number', () => {
      assert.throws(() => addNumbers('2', 3), {
        message: 'Both arguments must be numbers'
      });
    });

    it('should throw an error when second argument is not a number', () => {
      assert.throws(() => addNumbers(2, '3'), {
        message: 'Both arguments must be numbers'
      });
    });
  });

  describe('multiplyNumbers', () => {
    it('should multiply two positive numbers correctly', () => {
      const result = multiplyNumbers(3, 4);
      assert.strictEqual(result, 12);
    });

    it('should multiply two negative numbers correctly', () => {
      const result = multiplyNumbers(-3, -4);
      assert.strictEqual(result, 12);
    });

    it('should multiply a positive and negative number correctly', () => {
      const result = multiplyNumbers(5, -3);
      assert.strictEqual(result, -15);
    });

    it('should throw an error when one argument is not a number', () => {
      assert.throws(() => multiplyNumbers('5', 3), {
        message: 'Both arguments must be numbers'
      });
    });
  });
});