-- V6__Insert_Python_Templates_For_Problems.sql

-- Problem 1: Two Sum (Easy)
UPDATE problems
SET
    user_code_template_python = '''
class Solution:
    def twoSum(self, nums: list[int], target: int) -> list[int]:
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys
import json

def main():
    lines = sys.stdin.readlines()
    nums = json.loads(lines[0])
    target = int(lines[1])
    
    sol = Solution()
    result = sol.twoSum(nums, target)
    
    print(json.dumps(result))

if __name__ == "__main__":
    main()
'''
WHERE id = 1;

-- Problem 2: Valid Parentheses (Easy)
UPDATE problems
SET
    user_code_template_python = '''
class Solution:
    def isValid(self, s: str) -> bool:
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys

def main():
    s = sys.stdin.readline().strip()
    
    sol = Solution()
    result = sol.isValid(s)
    
    print(str(result).lower())

if __name__ == "__main__":
    main()
'''
WHERE id = 2;

-- Problem 3: Merge Sorted Array (Easy)
UPDATE problems
SET
    user_code_template_python = '''
class Solution:
    def merge(self, nums1: list[int], m: int, nums2: list[int], n: int) -> None:
        """
        Do not return anything, modify nums1 in-place instead.
        """
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys
import json

def main():
    lines = sys.stdin.readlines()
    nums1 = json.loads(lines[0])
    m = int(lines[1])
    nums2 = json.loads(lines[2])
    n = int(lines[3])
    
    sol = Solution()
    sol.merge(nums1, m, nums2, n)
    
    print(json.dumps(nums1))

if __name__ == "__main__":
    main()
'''
WHERE id = 3;

-- Problem 4: Add Two Numbers (Medium)
UPDATE problems
SET
    user_code_template_python = '''
# Definition for singly-linked list.
# class ListNode:
#     def __init__(self, val=0, next=None):
#         self.val = val
#         self.next = next
class Solution:
    def addTwoNumbers(self, l1: Optional[ListNode], l2: Optional[ListNode]) -> Optional[ListNode]:
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys
import json

# Definition for singly-linked list.
class ListNode:
    def __init__(self, val=0, next=None):
        self.val = val
        self.next = next

def create_list_node(arr):
    if not arr:
        return None
    head = ListNode(arr[0])
    current = head
    for val in arr[1:]:
        current.next = ListNode(val)
        current = current.next
    return head

def list_node_to_string(node):
    if not node:
        return "[]"
    
    result = []
    while node:
        result.append(node.val)
        node = node.next
    return json.dumps(result)

def main():
    lines = sys.stdin.readlines()
    arr1 = json.loads(lines[0])
    arr2 = json.loads(lines[1])
    
    l1 = create_list_node(arr1)
    l2 = create_list_node(arr2)
    
    sol = Solution()
    result_node = sol.addTwoNumbers(l1, l2)
    
    print(list_node_to_string(result_node))

if __name__ == "__main__":
    main()
'''
WHERE id = 4;

-- Problem 5: Longest Substring Without Repeating Characters (Medium)
UPDATE problems
SET
    user_code_template_python = '''
class Solution:
    def lengthOfLongestSubstring(self, s: str) -> int:
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys

def main():
    s = sys.stdin.readline().strip()
    
    sol = Solution()
    result = sol.lengthOfLongestSubstring(s)
    
    print(result)

if __name__ == "__main__":
    main()
'''
WHERE id = 5;

-- Problem 6: Palindrome Number (Easy)
UPDATE problems
SET
    user_code_template_python = '''
class Solution:
    def isPalindrome(self, x: int) -> bool:
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys

def main():
    x = int(sys.stdin.readline())
    
    sol = Solution()
    result = sol.isPalindrome(x)
    
    print(str(result).lower())

if __name__ == "__main__":
    main()
'''
WHERE id = 6;

-- Problem 7: Reverse Integer (Medium)
UPDATE problems
SET
    user_code_template_python = '''
class Solution:
    def reverse(self, x: int) -> int:
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys

def main():
    x = int(sys.stdin.readline())
    
    sol = Solution()
    result = sol.reverse(x)
    
    print(result)

if __name__ == "__main__":
    main()
'''
WHERE id = 7;

-- Problem 8: Maximum Subarray (Medium)
UPDATE problems
SET
    user_code_template_python = '''
class Solution:
    def maxSubArray(self, nums: list[int]) -> int:
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys
import json

def main():
    nums = json.loads(sys.stdin.readline())
    
    sol = Solution()
    result = sol.maxSubArray(nums)
    
    print(result)

if __name__ == "__main__":
    main()
'''
WHERE id = 8;

-- Problem 9: Fizz Buzz (Easy)
UPDATE problems
SET
    user_code_template_python = '''
class Solution:
    def fizzBuzz(self, n: int) -> list[str]:
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys
import json

def main():
    n = int(sys.stdin.readline())
    
    sol = Solution()
    result = sol.fizzBuzz(n)
    
    print(json.dumps(result))

if __name__ == "__main__":
    main()
'''
WHERE id = 9;

-- Problem 10: Trapping Rain Water (Hard)
UPDATE problems
SET
    user_code_template_python = '''
class Solution:
    def trap(self, height: list[int]) -> int:
        {{USER_CODE_PLACEHOLDER}}
''',
    driver_code_template_python = '''
import sys
import json

def main():
    height = json.loads(sys.stdin.readline())
    
    sol = Solution()
    result = sol.trap(height)
    
    print(result)

if __name__ == "__main__":
    main()
'''
WHERE id = 10;
