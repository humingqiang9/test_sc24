/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} numbers - 要处理的数字数组
 * @returns {Promise<string>} 返回保存文件的路径
 */
async function filterAndSaveEvenNumbers(numbers) {
  // 过滤出偶数
  const evenNumbers = numbers.filter(num => num % 2 === 0);
  
  // 如果没有偶数，返回提示
  if (evenNumbers.length === 0) {
    console.log('数组中没有偶数');
    return null;
  }
  
  // 生成随机文件名（使用时间戳 + 随机数）
  const fileName = `even_numbers_${Date.now()}_${Math.random().toString(36).substr(2, 9)}.txt`;
  
  // 导入fs模块
  const fs = require('fs').promises;
  
  // 将偶数转换为字符串并写入文件
  const content = evenNumbers.join(', ');
  await fs.writeFile(fileName, content, 'utf8');
  
  console.log(`偶数已保存到文件: ${fileName}`);
  console.log(`偶数内容: ${content}`);
  
  return fileName;
}

// 使用示例
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
filterAndSaveEvenNumbers(numbers)
  .then(filePath => {
    if (filePath) {
      console.log(`文件保存成功: ${filePath}`);
    }
  })
  .catch(error => {
    console.error('保存文件时出错:', error);
  });

module.exports = filterAndSaveEvenNumbers;