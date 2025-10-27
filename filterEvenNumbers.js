/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

/**
 * 将过滤后的偶数数组保存到文件
 * @param {number[]} arr - 输入的数字数组
 * @param {string} filename - 文件名
 * @returns {number[]} - 返回过滤后的偶数数组
 */
function saveEvenNumbersToFile(arr, filename) {
    const evenNumbers = filterEvenNumbers(arr);
    const fs = require('fs');
    
    // 将偶数数组转换为JSON字符串并写入文件
    fs.writeFileSync(filename, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`偶数数组已保存到文件: ${filename}`);
    return evenNumbers;
}

// 生成随机文件名的函数
function generateRandomFilename(extension = '.json') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// 示例使用
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const randomFilename = generateRandomFilename('.json');
const evenNumbers = saveEvenNumbersToFile(numbers, randomFilename);

console.log('原始数组:', numbers);
console.log('偶数数组:', evenNumbers);