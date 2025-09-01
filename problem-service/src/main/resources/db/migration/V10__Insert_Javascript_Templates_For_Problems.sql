-- V10__Insert_Javascript_Templates_For_Problems.sql

-- Problem 1: Two Sum (Easy)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number[]}
 */
var twoSum = function(nums, target) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

let lines = [];
rl.on('line', (line) => {
    lines.push(line);
});

rl.on('close', () => {
    const nums = JSON.parse(lines[0]);
    const target = parseInt(lines[1], 10);
    const result = twoSum(nums, target);
    console.log(JSON.stringify(result));
});
$$
WHERE id = 1;

-- Problem 2: Valid Parentheses (Easy)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * @param {string} s
 * @return {boolean}
 */
var isValid = function(s) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    const result = isValid(line);
    console.log(result);
    rl.close();
});
$$
WHERE id = 2;

-- Problem 3: Merge Sorted Array (Easy)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * @param {number[]} nums1
 * @param {number} m
 * @param {number[]} nums2
 * @param {number} n
 * @return {void} Do not return anything, modify nums1 in-place instead.
 */
var merge = function(nums1, m, nums2, n) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

let lines = [];
rl.on('line', (line) => {
    lines.push(line);
});

rl.on('close', () => {
    const nums1 = JSON.parse(lines[0]);
    const m = parseInt(lines[1], 10);
    const nums2 = JSON.parse(lines[2]);
    const n = parseInt(lines[3], 10);
    merge(nums1, m, nums2, n);
    console.log(JSON.stringify(nums1));
});
$$
WHERE id = 3;

-- Problem 4: Add Two Numbers (Medium)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * Definition for singly-linked list.
 * function ListNode(val, next) {
 *     this.val = (val===undefined ? 0 : val)
 *     this.next = (next===undefined ? null : next)
 * }
 */
/**
 * @param {ListNode} l1
 * @param {ListNode} l2
 * @return {ListNode}
 */
var addTwoNumbers = function(l1, l2) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
function ListNode(val, next) {
    this.val = (val===undefined ? 0 : val)
    this.next = (next===undefined ? null : next)
}

const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

let lines = [];
rl.on('line', (line) => {
    lines.push(line);
});

function createListNode(arr) {
    if (!arr || arr.length === 0) return null;
    let head = new ListNode(arr[0]);
    let current = head;
    for (let i = 1; i < arr.length; i++) {
        current.next = new ListNode(arr[i]);
        current = current.next;
    }
    return head;
}

function listNodeToString(node) {
    let arr = [];
    while (node) {
        arr.push(node.val);
        node = node.next;
    }
    return JSON.stringify(arr);
}

rl.on('close', () => {
    const arr1 = JSON.parse(lines[0]);
    const arr2 = JSON.parse(lines[1]);
    const l1 = createListNode(arr1);
    const l2 = createListNode(arr2);
    const result = addTwoNumbers(l1, l2);
    console.log(listNodeToString(result));
});
$$
WHERE id = 4;

-- Problem 5: Longest Substring Without Repeating Characters (Medium)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * @param {string} s
 * @return {number}
 */
var lengthOfLongestSubstring = function(s) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    const result = lengthOfLongestSubstring(line);
    console.log(result);
    rl.close();
});
$$
WHERE id = 5;

-- Problem 6: Palindrome Number (Easy)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * @param {number} x
 * @return {boolean}
 */
var isPalindrome = function(x) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    const result = isPalindrome(parseInt(line, 10));
    console.log(result);
    rl.close();
});
$$
WHERE id = 6;

-- Problem 7: Reverse Integer (Medium)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * @param {number} x
 * @return {number}
 */
var reverse = function(x) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    const result = reverse(parseInt(line, 10));
    console.log(result);
    rl.close();
});
$$
WHERE id = 7;

-- Problem 8: Maximum Subarray (Medium)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * @param {number[]} nums
 * @return {number}
 */
var maxSubArray = function(nums) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    const nums = JSON.parse(line);
    const result = maxSubArray(nums);
    console.log(result);
    rl.close();
});
$$
WHERE id = 8;

-- Problem 9: Fizz Buzz (Easy)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * @param {number} n
 * @return {string[]}
 */
var fizzBuzz = function(n) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    const n = parseInt(line, 10);
    const result = fizzBuzz(n);
    console.log(JSON.stringify(result));
    rl.close();
});
$$
WHERE id = 9;

-- Problem 10: Trapping Rain Water (Hard)
UPDATE problems
SET
    user_code_template_javascript = $$
/**
 * @param {number[]} height
 * @return {number}
 */
var trap = function(height) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    driver_code_template_javascript = $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    const height = JSON.parse(line);
    const result = trap(height);
    console.log(result);
    rl.close();
});
$$
WHERE id = 10;
