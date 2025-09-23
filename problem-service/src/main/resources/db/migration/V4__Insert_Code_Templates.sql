-- =================================================================================================
-- Problem 11: Binary Search
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    11,
    'java',
    -- User Code Template for Java
    $$
class Solution {
    public int search(int[] nums, int target) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for Java
    $$
import java.util.Arrays;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Read the input line for the array, e.g., "[-1,0,2,4,6,8]"
        String numsLine = scanner.nextLine();
        // Read the input line for the target, e.g., "4"
        int target = Integer.parseInt(scanner.nextLine());
        
        // Parse the string into an integer array
        String[] numsStr = numsLine.substring(1, numsLine.length() - 1).split(",");
        int[] nums = new int[numsStr.length];
        for (int i = 0; i < numsStr.length; i++) {
            nums[i] = Integer.parseInt(numsStr[i].trim());
        }
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int result = sol.search(nums, target);
        
        // Print the result to standard output
        System.out.println(result);
        
        scanner.close();
    }
}
$$
);

-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    11,
    'python',
    -- User Code Template for Python
    $$
from typing import List

class Solution:
    def search(self, nums: List[int], target: int) -> int:
        {{USER_CODE_PLACEHOLDER}}
$$,
    -- Driver Code Template for Python
    $$
import sys
import json

def main():
    # Read all lines from standard input
    lines = sys.stdin.readlines()
    
    # The first line is the list of numbers
    nums = json.loads(lines[0])
    
    # The second line is the target number
    target = int(lines[1])
    
    # Create an instance of the user's solution and call the method
    sol = Solution()
    result = sol.search(nums, target)
    
    # Print the result to standard output
    print(result)

# This is the standard entry point for Python scripts
if __name__ == "__main__":
    main()
$$
);

-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    11,
    'csharp',
    -- User Code Template for C#
    $$
public class Solution {
    public int Search(int[] nums, int target) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Linq;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        // Read the input line for the array, e.g., "[-1,0,2,4,6,8]"
        string numsJson = Console.ReadLine();
        // Read the input line for the target, e.g., "4"
        int target = int.Parse(Console.ReadLine());
        
        // Deserialize the JSON string into an integer array
        int[] nums = JsonSerializer.Deserialize<int[]>(numsJson);
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int result = sol.Search(nums, target);
        
        // Print the result to standard output
        Console.WriteLine(result);
    }
}
$$
);
-- Language: JavaScript
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    11,
    'javascript',
    -- User Code Template for JavaScript
    $$
/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number}
 */
var search = function(nums, target) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    -- Driver Code Template for JavaScript
    $$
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

    // LeetCode's environment often uses a global function, 
    // but we will instantiate the class to match a more modern approach if needed.
    // For this problem, a standalone function is simpler and matches LeetCode's common pattern.
    const result = search(nums, target);
    
    console.log(result);
});
$$
);




-- =================================================================================================
-- Problem 12: Concatenation of Array
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    12,
    'java',
    -- User Code Template for Java
    $$
class Solution {
    public int[] getConcatenation(int[] nums) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for Java
    $$
import java.util.Arrays;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Read the single input line for the array, e.g., "[1,4,1,2]"
        String numsLine = scanner.nextLine();
        
        // Parse the string into an integer array
        String[] numsStr = numsLine.substring(1, numsLine.length() - 1).split(",");
        int[] nums = new int[numsStr.length];
        if (numsLine.length() > 2) { // Handle empty array case "[]"
            for (int i = 0; i < numsStr.length; i++) {
                nums[i] = Integer.parseInt(numsStr[i].trim());
            }
        }
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int[] result = sol.getConcatenation(nums);
        
        // Print the result array in a standardized JSON-like format
        System.out.println(Arrays.toString(result));
        
        scanner.close();
    }
}
$$
);


-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    12,
    'python',
    -- User Code Template for Python
    $$
from typing import List

class Solution:
    def getConcatenation(self, nums: List[int]) -> List[int]:
        {{USER_CODE_PLACEHOLDER}}
$$,
    -- Driver Code Template for Python
    $$
import sys
import json

def main():
    # Read the single line of input
    line = sys.stdin.readline()
    
    # The line is the list of numbers
    nums = json.loads(line)
    
    # Create an instance of the user's solution and call the method
    sol = Solution()
    result = sol.getConcatenation(nums)
    
    # Print the result list as a JSON array
    # json.dumps ensures there are no spaces, e.g., "[1,2,1,2]"
    print(json.dumps(result))

if __name__ == "__main__":
    main()
$$
);

-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    12,
    'csharp',
    -- User Code Template for C#
    $$
public class Solution {
    public int[] GetConcatenation(int[] nums) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        // Read the single input line for the array, e.g., "[1,4,1,2]"
        string numsJson = Console.ReadLine();
        
        // Deserialize the JSON string into an integer array
        int[] nums = JsonSerializer.Deserialize<int[]>(numsJson);
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int[] result = sol.GetConcatenation(nums);
        
        // Serialize the result array back to a JSON string for standardized output
        string outputJson = JsonSerializer.Serialize(result, new JsonSerializerOptions { WriteIndented = false });
        Console.WriteLine(outputJson);
    }
}
$$
);

-- Language: JavaScript
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    12,
    'javascript',
    -- User Code Template for JavaScript
    $$
/**
 * @param {number[]} nums
 * @return {number[]}
 */
var getConcatenation = function(nums) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    -- Driver Code Template for JavaScript
    $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    try {
        const nums = JSON.parse(line);
        const result = getConcatenation(nums);
        // JSON.stringify ensures a consistent, compact output format, e.g., "[1,2,1,2]"
        console.log(JSON.stringify(result));
    } catch (e) {
        // Handle potential JSON parsing errors for robustnes
        console.error("Error parsing input:", e);
    } finally {
        rl.close();
    }
});
$$
);

-- =================================================================================================
-- Problem 13: Contains Duplicate
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    13,
    'java',
    -- User Code Template for Java (with common imports)
    $$
import java.util.*;
import java.util.stream.*;

class Solution {
    public boolean containsDuplicate(int[] nums) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for Java (Using a standard for-loop for parsing)
    $$
import java.util.Arrays;
import java.util.Scanner;
import java.util.*;
import java.util.stream.*;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Read the single input line for the array, e.g., "[1,2,3,3]"
        String numsLine = scanner.nextLine();
        
        // Remove brackets and split the string by commas
        String content = numsLine.substring(1, numsLine.length() - 1);
        String[] stringArray = content.isEmpty() ? new String[0] : content.split(",");
        
        // Create an integer array and parse each string element
        int[] nums = new int[stringArray.length];
        for (int i = 0; i < stringArray.length; i++) {
            nums[i] = Integer.parseInt(stringArray[i].trim());
        }
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        boolean result = sol.containsDuplicate(nums);
        
        // Print the boolean result
        System.out.println(result);
        
        scanner.close();
    }
}
$$
);

-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    13,
    'python',
    -- User Code Template for Python
    $$
from typing import List

class Solution:
    def containsDuplicate(self, nums: List[int]) -> bool:
        {{USER_CODE_PLACEHOLDER}}
$$,
    -- Driver Code Template for Python
    $$
import sys
import json

def main():
    # Read the single line of input for the array
    line = sys.stdin.readline()
    
    # Parse the JSON string into a Python list
    nums = json.loads(line)
    
    # Create an instance of the user's solution and call the method
    sol = Solution()
    result = sol.containsDuplicate(nums)
    
    # Print the boolean result as a lowercase string
    print(str(result).lower())

if __name__ == "__main__":
    main()
$$
);


-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    13,
    'csharp',
    -- User Code Template for C#
    $$
using System.Collections.Generic;

public class Solution {
    public bool ContainsDuplicate(int[] nums) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Text.Json;
using System.Collections.Generic;

public class Program {
    public static void Main(string[] args) {
        // Read the single input line for the array
        string numsJson = Console.ReadLine();
        
        // Deserialize the JSON string into an integer array
        int[] nums = JsonSerializer.Deserialize<int[]>(numsJson);
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        bool result = sol.ContainsDuplicate(nums);
        
        // Print the boolean result as a lowercase string
        Console.WriteLine(result.ToString().ToLower());
    }
}
$$
);

-- Language: JavaScript
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    13,
    'javascript',
    -- User Code Template for JavaScript
    $$
/**
 * @param {number[]} nums
 * @return {boolean}
 */
var containsDuplicate = function(nums) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    -- Driver Code Template for JavaScript
    $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    try {
        const nums = JSON.parse(line);
        const result = containsDuplicate(nums);
        console.log(result);
    } catch (e) {
        console.error("Error parsing input:", e);
    } finally {
        rl.close();
    }
});
$$
);



-- =================================================================================================
-- Problem 14: Search a 2D Matrix
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    14,
    'java',
    -- User Code Template for Java
    $$
class Solution {
    public boolean searchMatrix(int[][] matrix, int target) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for Java
    $$
import java.util.Arrays;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Read the input line for the matrix, e.g., "[[1,3,5],[10,11,16],[23,30,34]]"
        String matrixLine = scanner.nextLine();
        // Read the input line for the target
        int target = Integer.parseInt(scanner.nextLine());
        
        // Parse the string into a 2D integer array
        int[][] matrix = parseMatrix(matrixLine);
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        boolean result = sol.searchMatrix(matrix, target);
        
        // Print the boolean result as a lowercase string
        System.out.println(result);
        
        scanner.close();
    }
    
    // Helper method to parse a 2D matrix from a string representation
    private static int[][] parseMatrix(String matrixStr) {
        // Handle empty matrix case "[]"
        if (matrixStr.equals("[]")) {
            return new int[0][0];
        }

        // Remove the outer brackets
        String content = matrixStr.substring(1, matrixStr.length() - 1);
        
        // Handle case with empty inner content "[[]]"
        if (content.isEmpty() || content.equals("[]")) {
             return new int[1][0];
        }
        
        // Split into rows
        String[] rows = content.substring(1, content.length() - 1).split("\\], ?\\[");
        
        int[][] matrix = new int[rows.length][];
        for (int i = 0; i < rows.length; i++) {
            String[] elements = rows[i].split(",");
            if (elements.length == 1 && elements[0].isEmpty()) {
                matrix[i] = new int[0];
            } else {
                matrix[i] = new int[elements.length];
                for (int j = 0; j < elements.length; j++) {
                    matrix[i][j] = Integer.parseInt(elements[j].trim());
                }
            }
        }
        return matrix;
    }
}
$$
);



-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    14,
    'python',
    -- User Code Template for Python
    $$
from typing import List

class Solution:
    def searchMatrix(self, matrix: List[List[int]], target: int) -> bool:
        {{USER_CODE_PLACEHOLDER}}
$$,
    -- Driver Code Template for Python
    $$
import sys
import json

def main():
    # Read all lines from standard input
    lines = sys.stdin.readlines()
    
    # The first line is the 2D list for the matrix
    matrix = json.loads(lines[0])
    
    # The second line is the target number
    target = int(lines[1])
    
    # Create an instance of the user's solution and call the method
    sol = Solution()
    result = sol.searchMatrix(matrix, target)
    
    # Print the boolean result as a lowercase string
    print(str(result).lower())

if __name__ == "__main__":
    main()
$$
);

-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    14,
    'csharp',
    -- User Code Template for C#
    $$
public class Solution {
    public bool SearchMatrix(int[][] matrix, int target) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        // Read the input line for the matrix
        string matrixJson = Console.ReadLine();
        // Read the input line for the target
        int target = int.Parse(Console.ReadLine());
        
        // Deserialize the JSON string into a 2D integer array (jagged array)
        int[][] matrix = JsonSerializer.Deserialize<int[][]>(matrixJson);
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        bool result = sol.SearchMatrix(matrix, target);
        
        // Print the boolean result as a lowercase string
        Console.WriteLine(result.ToString().ToLower());
    }
}
$$
);

-- Language: JavaScript
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    14,
    'javascript',
    -- User Code Template for JavaScript
    $$
/**
 * @param {number[][]} matrix
 * @param {number} target
 * @return {boolean}
 */
var searchMatrix = function(matrix, target) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    -- Driver Code Template for JavaScript
    $$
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
    try {
        const matrix = JSON.parse(lines[0]);
        const target = parseInt(lines[1], 10);
        
        const result = searchMatrix(matrix, target);
        
        console.log(result);
    } catch (e) {
        console.error("Error parsing input:", e);
    }
});
$$
);

-- =================================================================================================
-- Problem 15: Serialize and Deserialize Binary Tree
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    15,
    'java',
    -- User Code Template for Java
    $$
import java.util.Arrays;
import java.util.LinkedList;
import java.util.Queue;

/**
 * Definition for a binary tree node.
 * public class TreeNode {
 *     int val;
 *     TreeNode left;
 *     TreeNode right;
 *     TreeNode(int x) { val = x; }
 * }
 */
public class Codec {

    // Encodes a tree to a single string.
    public String serialize(TreeNode root) {
        {{USER_CODE_PLACEHOLDER_SERIALIZE}}
    }

    // Decodes your encoded data to tree.
    public TreeNode deserialize(String data) {
        {{USER_CODE_PLACEHOLDER_DESERIALIZE}}
    }
}

// Your Codec object will be instantiated and called as such:
// Codec ser = new Codec();
// Codec deser = new Codec();
// TreeNode ans = deser.deserialize(ser.serialize(root));
$$,
    -- Driver Code Template for Java
    $$
import java.util.Arrays;
import java.util.LinkedList;
import java.util.Queue;
import java.util.Scanner;

// TreeNode class definition needs to be available to the Main class
class TreeNode {
    int val;
    TreeNode left;
    TreeNode right;
    TreeNode(int x) { val = x; }
}

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        // Read the serialized tree string, e.g., "[1,2,3,null,null,4,5]"
        String data = scanner.nextLine();
        
        Codec ser = new Codec();
        Codec deser = new Codec();
        
        // The test process: deserialize the input string, then serialize the resulting tree back.
        // The final string should match the original input string if the logic is correct.
        TreeNode root = deser.deserialize(data);
        String result = ser.serialize(root);
        
        System.out.println(result);
        
        scanner.close();
    }
}
$$
);



-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    15,
    'python',
    -- User Code Template for Python
    $$
from typing import Optional

# Definition for a binary tree node.
class TreeNode:
    def __init__(self, val=0, left=None, right=None):
        self.val = val
        self.left = left
        self.right = right

class Codec:
    
    def serialize(self, root: Optional[TreeNode]) -> str:
        """Encodes a tree to a single string.
        """
        {{USER_CODE_PLACEHOLDER_SERIALIZE}}

    def deserialize(self, data: str) -> Optional[TreeNode]:
        """Decodes your encoded data to tree.
        """
        {{USER_CODE_PLACEHOLDER_DESERIALIZE}}

# Your Codec object will be instantiated and called as such:
# ser = Codec()
# deser = Codec()
# ans = deser.deserialize(ser.serialize(root))
$$,
    -- Driver Code Template for Python
    $$
import sys
import json
from collections import deque

# TreeNode definition must be available to the driver
class TreeNode:
    def __init__(self, val=0, left=None, right=None):
        self.val = val
        self.left = left
        self.right = right

def main():
    # Read the serialized tree string from standard input
    data = sys.stdin.readline().strip()
    
    # Instantiate the user's Codec class
    codec = Codec()
    
    # The test process is to deserialize and then serialize again
    root = codec.deserialize(data)
    result = codec.serialize(root)
    
    # Print the final serialized string to standard output
    print(result)

if __name__ == "__main__":
    main()
$$
);


-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    15,
    'csharp',
    -- User Code Template for C#
    $$
using System.Collections.Generic;
using System.Text;

/**
 * Definition for a binary tree node.
 */
public class TreeNode {
    public int val;
    public TreeNode left;
    public TreeNode right;
    public TreeNode(int x) { val = x; }
}
 
public class Codec {

    // Encodes a tree to a single string.
    public string Serialize(TreeNode root) {
        {{USER_CODE_PLACEHOLDER_SERIALIZE}}
    }

    // Decodes your encoded data to tree.
    public TreeNode Deserialize(string data) {
        {{USER_CODE_PLACEHOLDER_DESERIALIZE}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Collections.Generic;
using System.Text;
using System.Linq;

// TreeNode class is required here for the Main method
public class TreeNode {
    public int val;
    public TreeNode left;
    public TreeNode right;
    public TreeNode(int x) { val = x; }
}

public class Program {
    public static void Main(string[] args) {
        string data = Console.ReadLine();
        
        Codec codec = new Codec();
        
        TreeNode root = codec.Deserialize(data);
        string result = codec.Serialize(root);
        
        Console.WriteLine(result);
    }
}
$$
);


-- Language: JavaScript
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    15,
    'javascript',
    -- User Code Template for JavaScript
    $$
/**
 * Definition for a binary tree node.
 * function TreeNode(val) {
 *     this.val = val;
 *     this.left = this.right = null;
 * }
 */

/**
 * Encodes a tree to a single string.
 *
 * @param {TreeNode} root
 * @return {string}
 */
var serialize = function(root) {
    {{USER_CODE_PLACEHOLDER_SERIALIZE}}
};

/**
 * Decodes your encoded data to tree.
 *
 * @param {string} data
 * @return {TreeNode}
 */
var deserialize = function(data) {
    {{USER_CODE_PLACEHOLDER_DESERIALIZE}}
};

/**
 * Your functions will be called as such:
 * deserialize(serialize(root));
 */
$$,
    -- Driver Code Template for JavaScript
    $$
// Definition for a binary tree node.
function TreeNode(val) {
    this.val = val;
    this.left = this.right = null;
}

const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    try {
        const data = line;
        
        // The test process: deserialize the input, then serialize the resulting tree back.
        const root = deserialize(data);
        const result = serialize(root);
        
        console.log(result);
    } catch (e) {
        console.error("Error during execution:", e);
    } finally {
        rl.close();
    }
});
$$
);



-- =================================================================================================
-- Problem 16: Trapping Rain Water
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    16,
    'java',
    -- User Code Template for Java
    $$
import java.util.*;

class Solution {
    public int trap(int[] height) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for Java
    $$
import java.util.Arrays;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Read the single input line for the array
        String heightLine = scanner.nextLine();
        
        // Parse the string into an integer array
        int[] height;
        if (heightLine.length() <= 2) {
            height = new int[0];
        } else {
            String arrayContent = heightLine.substring(1, heightLine.length() - 1);
            height = Arrays.stream(arrayContent.split(","))
                         .map(String::trim)
                         .mapToInt(Integer::parseInt)
                         .toArray();
        }
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int result = sol.trap(height);
        
        // Print the integer result
        System.out.println(result);
        
        scanner.close();
    }
}
$$
);



-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    16,
    'python',
    -- User Code Template for Python
    $$
from typing import List

class Solution:
    def trap(self, height: List[int]) -> int:
        {{USER_CODE_PLACEHOLDER}}
$$,
    -- Driver Code Template for Python
    $$
import sys
import json

def main():
    # Read the single line of input for the array
    line = sys.stdin.readline()
    
    # Parse the JSON string into a Python list
    height = json.loads(line)
    
    # Create an instance of the user's solution and call the method
    sol = Solution()
    result = sol.trap(height)
    
    # Print the integer result
    print(result)

if __name__ == "__main__":
    main()
$$
);


-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    16,
    'csharp',
    -- User Code Template for C#
    $$
using System;
using System.Collections.Generic;

public class Solution {
    public int Trap(int[] height) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        // Read the single input line for the array
        string heightJson = Console.ReadLine();
        
        // Deserialize the JSON string into an integer array
        int[] height = JsonSerializer.Deserialize<int[]>(heightJson);
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int result = sol.Trap(height);
        
        // Print the integer result
        Console.WriteLine(result);
    }
}
$$
);


-- Language: JavaScript
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    16,
    'javascript',
    -- User Code Template for JavaScript
    $$
/**
 * @param {number[]} height
 * @return {number}
 */
var trap = function(height) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    -- Driver Code Template for JavaScript
    $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    try {
        const height = JSON.parse(line);
        const result = trap(height);
        console.log(result);
    } catch (e) {
        console.error("Error parsing input:", e);
    } finally {
        rl.close();
    }
});
$$
);




-- =================================================================================================
-- Problem 17: Permutation in String
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    17,
    'java',
    -- User Code Template for Java
    $$
import java.util.*;

class Solution {
    public boolean checkInclusion(String s1, String s2) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for Java
    $$
import java.util.Scanner;
import java.util.*;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Read the first string (s1)
        String s1 = scanner.nextLine();
        // Read the second string (s2)
        String s2 = scanner.nextLine();
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        boolean result = sol.checkInclusion(s1, s2);
        
        // Print the boolean result as a lowercase string
        System.out.println(result);
        
        scanner.close();
    }
}
$$
);





-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    17,
    'python',
    -- User Code Template for Python
    $$
import collections

class Solution:
    def checkInclusion(self, s1: str, s2: str) -> bool:
        {{USER_CODE_PLACEHOLDER}}
$$,
    -- Driver Code Template for Python
    $$
import sys
import collections

def main():
    # Read all lines from standard input
    lines = sys.stdin.readlines()
    
    # The first line is s1, the second is s2
    s1 = lines[0].strip()
    s2 = lines[1].strip()
    
    # Create an instance of the user's solution and call the method
    sol = Solution()
    result = sol.checkInclusion(s1, s2)
    
    # Print the boolean result as a lowercase string
    print(str(result).lower())

if __name__ == "__main__":
    main()
$$
);

-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    17,
    'csharp',
    -- User Code Template for C#
    $$
using System;
using System.Collections.Generic;

public class Solution {
    public bool CheckInclusion(string s1, string s2) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Collections.Generic;

public class Program {
    public static void Main(string[] args) {
        // Read the first string s1
        string s1 = Console.ReadLine();
        // Read the second string s2
        string s2 = Console.ReadLine();
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        bool result = sol.CheckInclusion(s1, s2);
        
        // Print the boolean result as a lowercase string
        Console.WriteLine(result.ToString().ToLower());
    }
}
$$
);


-- Language: JavaScript
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    17,
    'javascript',
    -- User Code Template for JavaScript
    $$
/**
 * @param {string} s1
 * @param {string} s2
 * @return {boolean}
 */
var checkInclusion = function(s1, s2) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    -- Driver Code Template for JavaScript
    $$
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
    try {
        const s1 = lines[0];
        const s2 = lines[1];
        
        const result = checkInclusion(s1, s2);
        
        console.log(result);
    } catch (e) {
        console.error("Error during execution:", e);
    }
});
$$
);


-- =================================================================================================
-- Problem 18: Best Time to Buy and Sell Stock
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    18,
    'java',
    -- User Code Template for Java
    $$
import java.util.*;

class Solution {
    public int maxProfit(int[] prices) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for Java
    $$
import java.util.Arrays;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Read the single input line for the array
        String pricesLine = scanner.nextLine();
        
        // Parse the string into an integer array
        int[] prices;
        if (pricesLine.length() <= 2) {
            prices = new int[0];
        } else {
            String arrayContent = pricesLine.substring(1, pricesLine.length() - 1);
            prices = Arrays.stream(arrayContent.split(","))
                         .map(String::trim)
                         .mapToInt(Integer::parseInt)
                         .toArray();
        }
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int result = sol.maxProfit(prices);
        
        // Print the integer result
        System.out.println(result);
        
        scanner.close();
    }
}
$$
);

-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    18,
    'python',
    -- User Code Template for Python
    $$
from typing import List

class Solution:
    def maxProfit(self, prices: List[int]) -> int:
        {{USER_CODE_PLACEHOLDER}}
$$,
    -- Driver Code Template for Python
    $$
import sys
import json

def main():
    # Read the single line of input for the array
    line = sys.stdin.readline()
    
    # Parse the JSON string into a Python list
    prices = json.loads(line)
    
    # Create an instance of the user's solution and call the method
    sol = Solution()
    result = sol.maxProfit(prices)
    
    # Print the integer result
    print(result)

if __name__ == "__main__":
    main()
$$
);

-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    18,
    'csharp',
    -- User Code Template for C#
    $$
using System;

public class Solution {
    public int MaxProfit(int[] prices) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Text.Json;

public class Program {
    public static void Main(string[] args) {
        // Read the single input line for the array
        string pricesJson = Console.ReadLine();
        
        // Deserialize the JSON string into an integer array
        int[] prices = JsonSerializer.Deserialize<int[]>(pricesJson);
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int result = sol.MaxProfit(prices);
        
        // Print the integer result
        Console.WriteLine(result);
    }
}
$$
);


-- =================================================================================================
-- Problem 19: Baseball Game
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    19,
    'java',
    -- User Code Template for Java
    $$
import java.util.*;

class Solution {
    public int calPoints(String[] operations) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for Java
    $$
import java.util.Arrays;
import java.util.Scanner;
import java.util.*;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Read the single input line for the array, e.g., "[\"5\",\"D\",\"+\",\"C\"]"
        String opsLine = scanner.nextLine();
        
        // Parse the string into a String array
        String content = opsLine.substring(1, opsLine.length() - 1);
        String[] ops = content.isEmpty() ? new String[0] : content.split(",");
        
        // Remove quotes from each element
        for (int i = 0; i < ops.length; i++) {
            ops[i] = ops[i].trim().replaceAll("^\"|\"$", "");
        }
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int result = sol.calPoints(ops);
        
        // Print the integer result
        System.out.println(result);
        
        scanner.close();
    }
}
$$
);


-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    19,
    'python',
    -- User Code Template for Python
    $$
from typing import List

class Solution:
    def calPoints(self, operations: List[str]) -> int:
        {{USER_CODE_PLACEHOLDER}}
$$,
    -- Driver Code Template for Python
    $$
import sys
import json

def main():
    # Read the single line of input for the array of operations
    line = sys.stdin.readline()
    
    # Parse the JSON string into a Python list of strings
    operations = json.loads(line)
    
    # Create an instance of the user's solution and call the method
    sol = Solution()
    result = sol.calPoints(operations)
    
    # Print the integer result
    print(result)

if __name__ == "__main__":
    main()
$$
);

-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    19,
    'csharp',
    -- User Code Template for C#
    $$
using System.Collections.Generic;

public class Solution {
    public int CalPoints(string[] operations) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Text.Json;
using System.Collections.Generic;

public class Program {
    public static void Main(string[] args) {
        // Read the single input line for the array
        string opsJson = Console.ReadLine();
        
        // Deserialize the JSON string into a string array
        string[] operations = JsonSerializer.Deserialize<string[]>(opsJson);
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int result = sol.CalPoints(operations);
        
        // Print the integer result
        Console.WriteLine(result);
    }
}
$$
);

-- Language: JavaScript
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    19,
    'javascript',
    -- User Code Template for JavaScript
    $$
/**
 * @param {string[]} operations
 * @return {number}
 */
var calPoints = function(operations) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    -- Driver Code Template for JavaScript
    $$
const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    terminal: false
});

rl.on('line', (line) => {
    try {
        const operations = JSON.parse(line);
        const result = calPoints(operations);
        console.log(result);
    } catch (e) {
        console.error("Error parsing input:", e);
    } finally {
        rl.close();
    }
});
$$
);




-- =================================================================================================
-- Problem 20: Two Sum
-- =================================================================================================

-- Language: Java
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    20,
    'java',
    -- User Code Template for Java
    $$
import java.util.HashMap;
import java.util.Map;

class Solution {
    public int[] twoSum(int[] nums, int target) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for Java
    $$
import java.util.Arrays;
import java.util.Scanner;
import java.util.HashMap;
import java.util.Map;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        
        // Read the input line for the array
        String numsLine = scanner.nextLine();
        // Read the input line for the target
        int target = Integer.parseInt(scanner.nextLine());
        
        // Parse the string into an integer array
        int[] nums;
        if (numsLine.length() <= 2) {
            nums = new int[0];
        } else {
            String arrayContent = numsLine.substring(1, numsLine.length() - 1);
            nums = Arrays.stream(arrayContent.split(","))
                         .map(String::trim)
                         .mapToInt(Integer::parseInt)
                         .toArray();
        }
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int[] result = sol.twoSum(nums, target);
        
        // Print the result array in a standardized JSON-like format
        System.out.println(Arrays.toString(result));
        
        scanner.close();
    }
}
$$
);

-- Language: Python
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    20,
    'python',
    -- User Code Template for Python
    $$
from typing import List

class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:
        {{USER_CODE_PLACEHOLDER}}
$$,
    -- Driver Code Template for Python
    $$
import sys
import json

def main():
    # Read all lines from standard input
    lines = sys.stdin.readlines()
    
    # The first line is the list of numbers
    nums = json.loads(lines[0])
    
    # The second line is the target number
    target = int(lines[1])
    
    # Create an instance of the user's solution and call the method
    sol = Solution()
    result = sol.twoSum(nums, target)
    
    # Print the result list as a JSON array
    print(json.dumps(result))

if __name__ == "__main__":
    main()
$$
);


-- Language: C#
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    20,
    'csharp',
    -- User Code Template for C#
    $$
using System.Collections.Generic;

public class Solution {
    public int[] TwoSum(int[] nums, int target) {
        {{USER_CODE_PLACEHOLDER}}
    }
}
$$,
    -- Driver Code Template for C#
    $$
using System;
using System.Text.Json;
using System.Collections.Generic;

public class Program {
    public static void Main(string[] args) {
        // Read the input line for the array
        string numsJson = Console.ReadLine();
        // Read the input line for the target
        int target = int.Parse(Console.ReadLine());
        
        // Deserialize the JSON string into an integer array
        int[] nums = JsonSerializer.Deserialize<int[]>(numsJson);
        
        // Create an instance of the user's solution and call the method
        Solution sol = new Solution();
        int[] result = sol.TwoSum(nums, target);
        
        // Serialize the result array back to a JSON string for standardized output
        string outputJson = JsonSerializer.Serialize(result);
        Console.WriteLine(outputJson);
    }
}
$$
);



-- Language: JavaScript
INSERT INTO code_templates (problem_id, language, user_code_template, driver_code_template) VALUES
(
    20,
    'javascript',
    -- User Code Template for JavaScript
    $$
/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number[]}
 */
var twoSum = function(nums, target) {
    {{USER_CODE_PLACEHOLDER}}
};
$$,
    -- Driver Code Template for JavaScript
    $$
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
    try {
        const nums = JSON.parse(lines[0]);
        const target = parseInt(lines[1], 10);
        
        const result = twoSum(nums, target);
        
        console.log(JSON.stringify(result));
    } catch (e) {
        console.error("Error during execution:", e);
    }
});
$$
);