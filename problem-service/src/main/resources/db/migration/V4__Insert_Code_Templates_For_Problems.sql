-- V4__Insert_Code_Templates_For_Problems.sql

-- Problem 1: Two Sum (Easy)
UPDATE problems
SET
    user_code_template = 'import java.util.HashMap;
import java.util.Map;

class Solution {
    public int[] twoSum(int[] nums, int target) {
        {{USER_CODE_PLACEHOLDER}}
    }
}',
    driver_code_template = 'import java.util.Arrays;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        // Read nums array
        String numsStr = scanner.nextLine(); // e.g., "[2,7,11,15]"
        int[] nums = Arrays.stream(numsStr.substring(1, numsStr.length() - 1).split(","))
                           .mapToInt(Integer::parseInt)
                           .toArray();

        // Read target
        int target = Integer.parseInt(scanner.nextLine());

        Solution sol = new Solution();
        int[] result = sol.twoSum(nums, target);

        // Print result in a standardized format
        System.out.println(Arrays.toString(result));
        scanner.close();
    }
}'
WHERE id = 1;

-- Problem 2: Valid Parentheses (Easy)
UPDATE problems
SET
    user_code_template = 'import java.util.Stack;

class Solution {
    public boolean isValid(String s) {
        {{USER_CODE_PLACEHOLDER}}
    }
}',
    driver_code_template = 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String s = scanner.nextLine();
        Solution sol = new Solution();
        boolean result = sol.isValid(s);
        System.out.println(result);
        scanner.close();
    }
}'
WHERE id = 2;

-- Problem 3: Merge Sorted Array (Easy)
UPDATE problems
SET
    user_code_template = 'import java.util.Arrays;

class Solution {
    public void merge(int[] nums1, int m, int[] nums2, int n) {
        {{USER_CODE_PLACEHOLDER}}
    }
}',
    driver_code_template = 'import java.util.Arrays;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String nums1Str = scanner.nextLine();
        int[] nums1 = Arrays.stream(nums1Str.substring(1, nums1Str.length() - 1).split(","))
                            .mapToInt(Integer::parseInt)
                            .toArray();
        int m = Integer.parseInt(scanner.nextLine());
        String nums2Str = scanner.nextLine();
        int[] nums2 = Arrays.stream(nums2Str.substring(1, nums2Str.length() - 1).split(","))
                            .mapToInt(Integer::parseInt)
                            .toArray();
        int n = Integer.parseInt(scanner.nextLine());

        Solution sol = new Solution();
        sol.merge(nums1, m, nums2, n);
        System.out.println(Arrays.toString(nums1));
        scanner.close();
    }
}'
WHERE id = 3;

-- Problem 4: Add Two Numbers (Medium)
-- This problem requires ListNode definition. For simplicity, we'll assume ListNode is defined in the template or provided.
UPDATE problems
SET
    user_code_template = '/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     int val;
 *     ListNode next;
 *     ListNode() {}
 *     ListNode(int val) { this.val = val; }
 *     ListNode(int val, ListNode next) { this.val = val; this.next = next; }
 * }
 */
class Solution {
    public ListNode addTwoNumbers(ListNode l1, ListNode l2) {
        {{USER_CODE_PLACEHOLDER}}
    }

    // Helper to convert array to ListNode
    public ListNode createListNode(int[] arr) {
        if (arr == null || arr.length == 0) return null;
        ListNode head = new ListNode(arr[0]);
        ListNode current = head;
        for (int i = 1; i < arr.length; i++) {
            current.next = new ListNode(arr[i]);
            current = current.next;
        }
        return head;
    }

    // Helper to convert ListNode to array string
    public String listNodeToString(ListNode node) {
        StringBuilder sb = new StringBuilder("[");
        while (node != null) {
            sb.append(node.val);
            if (node.next != null) sb.append(",");
            node = node.next;
        }
        sb.append("]");
        return sb.toString();
    }
}',
    driver_code_template = 'import java.util.Arrays;
import java.util.Scanner;

// Definition for singly-linked list (must be outside Main for Solution to see it)
class ListNode {
    int val;
    ListNode next;
    ListNode() {}
    ListNode(int val) { this.val = val; }
    ListNode(int val, ListNode next) { this.val = val; this.next = next; }
}

public class Main {
    // Helper to convert array to ListNode
    public static ListNode createListNode(int[] arr) {
        if (arr == null || arr.length == 0) return null;
        ListNode head = new ListNode(arr[0]);
        ListNode current = head;
        for (int i = 1; i < arr.length; i++) {
            current.next = new ListNode(arr[i]);
            current = current.next;
        }
        return head;
    }

    // Helper to convert ListNode to array string
    public static String listNodeToString(ListNode node) {
        StringBuilder sb = new StringBuilder("[");
        while (node != null) {
            sb.append(node.val);
            if (node.next != null) sb.append(",");
            node = node.next;
        }
        sb.append("]");
        return sb.toString();
    }

    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String l1Str = scanner.nextLine(); // e.g., "[2,4,3]"
        String l2Str = scanner.nextLine(); // e.g., "[5,6,4]"

        int[] arr1 = Arrays.stream(l1Str.substring(1, l1Str.length() - 1).split(","))
                           .mapToInt(Integer::parseInt)
                           .toArray();
        int[] arr2 = Arrays.stream(l2Str.substring(1, l2Str.length() - 1).split(","))
                           .mapToInt(Integer::parseInt)
                           .toArray();

        ListNode l1 = createListNode(arr1);
        ListNode l2 = createListNode(arr2);

        Solution sol = new Solution();
        ListNode resultNode = sol.addTwoNumbers(l1, l2);

        System.out.println(listNodeToString(resultNode));
        scanner.close();
    }
}'
WHERE id = 4;

-- Problem 5: Longest Substring Without Repeating Characters (Medium)
UPDATE problems
SET
    user_code_template = 'import java.util.HashSet;
import java.util.Set;

class Solution {
    public int lengthOfLongestSubstring(String s) {
        {{USER_CODE_PLACEHOLDER}}
    }
}',
    driver_code_template = 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String s = scanner.nextLine();
        Solution sol = new Solution();
        int result = sol.lengthOfLongestSubstring(s);
        System.out.println(result);
        scanner.close();
    }
}'
WHERE id = 5;

-- Problem 6: Palindrome Number (Easy)
UPDATE problems
SET
    user_code_template = 'class Solution {
    public boolean isPalindrome(int x) {
        {{USER_CODE_PLACEHOLDER}}
    }
}',
    driver_code_template = 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int x = Integer.parseInt(scanner.nextLine());
        Solution sol = new Solution();
        boolean result = sol.isPalindrome(x);
        System.out.println(result);
        scanner.close();
    }
}'
WHERE id = 6;

-- Problem 7: Reverse Integer (Medium)
UPDATE problems
SET
    user_code_template = 'class Solution {
    public int reverse(int x) {
        {{USER_CODE_PLACEHOLDER}}
    }
}',
    driver_code_template = 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int x = Integer.parseInt(scanner.nextLine());
        Solution sol = new Solution();
        int result = sol.reverse(x);
        System.out.println(result);
        scanner.close();
    }
}'
WHERE id = 7;

-- Problem 8: Maximum Subarray (Medium)
UPDATE problems
SET
    user_code_template = 'import java.util.Arrays;

class Solution {
    public int maxSubArray(int[] nums) {
        {{USER_CODE_PLACEHOLDER}}
    }
}',
    driver_code_template = 'import java.util.Arrays;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String numsStr = scanner.nextLine();
        int[] nums = Arrays.stream(numsStr.substring(1, numsStr.length() - 1).split(","))
                           .mapToInt(Integer::parseInt)
                           .toArray();
        Solution sol = new Solution();
        int result = sol.maxSubArray(nums);
        System.out.println(result);
        scanner.close();
    }
}'
WHERE id = 8;

-- Problem 9: Fizz Buzz (Easy)
UPDATE problems
SET
    user_code_template = 'import java.util.ArrayList;
import java.util.List;

class Solution {
    public List<String> fizzBuzz(int n) {
        {{USER_CODE_PLACEHOLDER}}
    }
}',
    driver_code_template = 'import java.util.List;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int n = Integer.parseInt(scanner.nextLine());
        Solution sol = new Solution();
        List<String> result = sol.fizzBuzz(n);
        System.out.println(result);
        scanner.close();
    }
}'
WHERE id = 9;

-- Problem 10: Trapping Rain Water (Hard)
UPDATE problems
SET
    user_code_template = 'import java.util.Arrays;

class Solution {
    public int trap(int[] height) {
        {{USER_CODE_PLACEHOLDER}}
    }
}',
    driver_code_template = 'import java.util.Arrays;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String heightStr = scanner.nextLine();
        int[] height = Arrays.stream(heightStr.substring(1, heightStr.length() - 1).split(","))
                             .mapToInt(Integer::parseInt)
                             .toArray();
        Solution sol = new Solution();
        int result = sol.trap(height);
        System.out.println(result);
        scanner.close();
    }
}'
WHERE id = 10;
