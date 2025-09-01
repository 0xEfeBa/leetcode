-- V8__Insert_Csharp_Templates_For_Problems.sql

-- Problem 1: Two Sum (Easy)
UPDATE problems
SET
    user_code_template_csharp = '''
using System.Collections.Generic;

public class Solution {
    public int[] TwoSum(int[] nums, int target) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;
using System.Linq;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        string numsJson = Console.ReadLine();
        int target = int.Parse(Console.ReadLine());

        int[] nums = JsonSerializer.Deserialize<int[]>(numsJson);

        Solution sol = new Solution();
        int[] result = sol.TwoSum(nums, target);

        Console.WriteLine(JsonSerializer.Serialize(result));
    }
}
'''
WHERE id = 1;

-- Problem 2: Valid Parentheses (Easy)
UPDATE problems
SET
    user_code_template_csharp = '''
using System.Collections.Generic;

public class Solution {
    public bool IsValid(string s) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;

public class Program {
    public static void Main(string[] args) {
        string s = Console.ReadLine();

        Solution sol = new Solution();
        bool result = sol.IsValid(s);

        Console.WriteLine(result.ToString().ToLower());
    }
}
'''
WHERE id = 2;

-- Problem 3: Merge Sorted Array (Easy)
UPDATE problems
SET
    user_code_template_csharp = '''
public class Solution {
    public void Merge(int[] nums1, int m, int[] nums2, int n) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;
using System.Linq;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        int[] nums1 = JsonSerializer.Deserialize<int[]>(Console.ReadLine());
        int m = int.Parse(Console.ReadLine());
        int[] nums2 = JsonSerializer.Deserialize<int[]>(Console.ReadLine());
        int n = int.Parse(Console.ReadLine());

        Solution sol = new Solution();
        sol.Merge(nums1, m, nums2, n);

        Console.WriteLine(JsonSerializer.Serialize(nums1));
    }
}
'''
WHERE id = 3;

-- Problem 4: Add Two Numbers (Medium)
UPDATE problems
SET
    user_code_template_csharp = '''
public class ListNode {
    public int val;
    public ListNode next;
    public ListNode(int val=0, ListNode next=null) {
        this.val = val;
        this.next = next;
    }
}

public class Solution {
    public ListNode AddTwoNumbers(ListNode l1, ListNode l2) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json;

public class Program {
    public static ListNode CreateListNode(int[] arr) {
        if (arr == null || arr.Length == 0) return null;
        ListNode head = new ListNode(arr[0]);
        ListNode current = head;
        for (int i = 1; i < arr.Length; i++) {
            current.next = new ListNode(arr[i]);
            current = current.next;
        }
        return head;
    }

    public static string ListNodeToString(ListNode node) {
        var list = new List<int>();
        while (node != null) {
            list.Add(node.val);
            node = node.next;
        }
        return JsonSerializer.Serialize(list);
    }

    public static void Main(string[] args) {
        int[] arr1 = JsonSerializer.Deserialize<int[]>(Console.ReadLine());
        int[] arr2 = JsonSerializer.Deserialize<int[]>(Console.ReadLine());

        ListNode l1 = CreateListNode(arr1);
        ListNode l2 = CreateListNode(arr2);

        Solution sol = new Solution();
        ListNode resultNode = sol.AddTwoNumbers(l1, l2);

        Console.WriteLine(ListNodeToString(resultNode));
    }
}
'''
WHERE id = 4;

-- Problem 5: Longest Substring Without Repeating Characters (Medium)
UPDATE problems
SET
    user_code_template_csharp = '''
using System.Collections.Generic;

public class Solution {
    public int LengthOfLongestSubstring(string s) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;

public class Program {
    public static void Main(string[] args) {
        string s = Console.ReadLine();

        Solution sol = new Solution();
        int result = sol.LengthOfLongestSubstring(s);

        Console.WriteLine(result);
    }
}
'''
WHERE id = 5;

-- Problem 6: Palindrome Number (Easy)
UPDATE problems
SET
    user_code_template_csharp = '''
public class Solution {
    public bool IsPalindrome(int x) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;

public class Program {
    public static void Main(string[] args) {
        int x = int.Parse(Console.ReadLine());

        Solution sol = new Solution();
        bool result = sol.IsPalindrome(x);

        Console.WriteLine(result.ToString().ToLower());
    }
}
'''
WHERE id = 6;

-- Problem 7: Reverse Integer (Medium)
UPDATE problems
SET
    user_code_template_csharp = '''
public class Solution {
    public int Reverse(int x) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;

public class Program {
    public static void Main(string[] args) {
        int x = int.Parse(Console.ReadLine());

        Solution sol = new Solution();
        int result = sol.Reverse(x);

        Console.WriteLine(result);
    }
}
'''
WHERE id = 7;

-- Problem 8: Maximum Subarray (Medium)
UPDATE problems
SET
    user_code_template_csharp = '''
public class Solution {
    public int MaxSubArray(int[] nums) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;
using System.Linq;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        int[] nums = JsonSerializer.Deserialize<int[]>(Console.ReadLine());

        Solution sol = new Solution();
        int result = sol.MaxSubArray(nums);

        Console.WriteLine(result);
    }
}
'''
WHERE id = 8;

-- Problem 9: Fizz Buzz (Easy)
UPDATE problems
SET
    user_code_template_csharp = '''
using System.Collections.Generic;

public class Solution {
    public IList<string> FizzBuzz(int n) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;
using System.Collections.Generic;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        int n = int.Parse(Console.ReadLine());

        Solution sol = new Solution();
        IList<string> result = sol.FizzBuzz(n);

        Console.WriteLine(JsonSerializer.Serialize(result));
    }
}
'''
WHERE id = 9;

-- Problem 10: Trapping Rain Water (Hard)
UPDATE problems
SET
    user_code_template_csharp = '''
public class Solution {
    public int Trap(int[] height) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
''',
    driver_code_template_csharp = '''
using System;
using System.Linq;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        int[] height = JsonSerializer.Deserialize<int[]>(Console.ReadLine());

        Solution sol = new Solution();
        int result = sol.Trap(height);

        Console.WriteLine(result);
    }
}
'''
WHERE id = 10;
