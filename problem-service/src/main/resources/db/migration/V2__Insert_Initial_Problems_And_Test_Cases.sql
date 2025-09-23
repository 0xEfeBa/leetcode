-- Flyway Migration Script
-- Version: V2
-- Description: Inserts the initial set of problems into the database. Test cases will be added in a subsequent migration.

-- =================================================================================================
-- SECTION 1: INSERT PROBLEMS
-- =================================================================================================

-- Problem 11: Binary Search
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    11,
    'Binary Search',
    '{
      "mainText": "You are given an array of distinct integers nums, sorted in ascending order, and an integer target.\n\nImplement a function to search for target within nums. If it exists, then return its index, otherwise, return -1.\n\nYour solution must run in O(log n) time.",
      "examples": [
        { "id": 1, "input": "nums = [-1,0,2,4,6,8], target = 4", "output": "3" },
        { "id": 2, "input": "nums = [-1,0,2,4,6,8], target = 3", "output": "-1" }
      ],
      "constraints": [
        "1 <= nums.length <= 10000.",
        "-10000 < nums[i], target < 10000",
        "All the integers in nums are unique"
      ],
      "hints": [
        { "id": 1, "text": "Can you find an algorithm that is useful when the array is sorted? Maybe other than linear seacrh." },
        { "id": 2, "text": "The problem name is the name of the algorithm that we can use. We need to find a target value and if it does not exist in the array return -1. We have l and r as the boundaries of the segment of the array in which we are searching. Try building conditions to eliminate half of the search segment at each step. Maybe sorted nature of the array can be helpful." },
        { "id": 3, "text": "We compare the target value with the mid of the segment. For example, consider the array [1, 2, 3, 4, 5] and target = 4. The mid value is 3, thus, on the next iteration we search to the right of mid. The remaining segment is [4,5]. Why" },
        { "id": 4, "text": "Because the array is sorted, all elements to the left of mid (including 3) are guaranteed to be smaller than the target. Therefore, we can safely eliminate that half of the array from consideration, narrowing the search to the right half and repeat this search until we find the target." }
      ]
    }'::jsonb,
    'Easy'
);

-- Problem 12: Concatenation of Array
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    12,
    'Concatenation of Array',
    '{
      "mainText": "You are given an integer array nums of length n. Create an array ans of length 2n where ans[i] == nums[i] and ans[i + n] == nums[i] for 0 <= i < n (0-indexed).\n\nSpecifically, ans is the concatenation of two nums arrays.\n\nReturn the array ans.",
      "examples": [
        { "id": 1, "input": "nums = [1,4,1,2]", "output": "[1,4,1,2,1,4,1,2]" },
        { "id": 2, "input": "nums = [22,21,20,1]", "output": "[22,21,20,1,22,21,20,1]" }
      ],
      "constraints": [
        "n == nums.length",
        "1 <= n <= 1000",
        "1 <= nums[i] <= 1000"
      ]
    }'::jsonb,
    'Easy'
);

-- Problem 13: Contains Duplicate
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    13,
    'Contains Duplicate',
    '{
      "mainText": "Given an integer array nums, return true if any value appears more than once in the array, otherwise return false.",
      "examples": [
        { "id": 1, "input": "nums = [1, 2, 3, 3]", "output": "true" },
        { "id": 2, "input": "nums = [1, 2, 3, 4]", "output": "false" }
      ],
      "constraints": [
        "1 <= nums.length <= 10^5",
        "-10^9 <= nums[i] <= 10^9"
      ],
      "hints": [
        { "id": 1, "text": "A brute force solution would be to check every element against every other element in the array. This would be an O(n^2) solution. Can you think of a better way?" },
        { "id": 2, "text": "Is there a way to check if an element is a duplicate without comparing it to every other element? Maybe there''s a data structure that is useful here." },
        { "id": 3, "text": "We can use a hash data structure like a hash set or hash map to store elements we''ve already seen. This will allow us to check if an element is a duplicate in constant time." }
      ]
    }'::jsonb,
    'Easy'
);

-- Problem 14: Search a 2D Matrix
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    14,
    'Search a 2D Matrix',
    '{
      "mainText": "You are given an m x n 2-D integer array matrix and an integer target.\n\n- Each row in matrix is sorted in non-decreasing order.\n- The first integer of every row is greater than the last integer of the previous row.\n\nReturn true if target exists within matrix or false otherwise.\n\nCan you write a solution that runs in O(log(m * n)) time?",
      "examples": [
        {
          "id": 1,
          "imageUrl": "/images/problems/search-2d-matrix-ex1.png",
          "input": "matrix = [[1,2,4,8],[10,11,12,13],[14,20,30,40]], target = 10",
          "output": "true"
        },
        {
          "id": 2,
          "imageUrl": "/images/problems/search-2d-matrix-ex2.png",
          "input": "matrix = [[1,2,4,8],[10,11,12,13],[14,20,30,40]], target = 15",
          "output": "false"
        }
      ],
      "constraints": [
        "m == matrix.length",
        "n == matrix[i].length",
        "1 <= m, n <= 100",
        "-10000 <= matrix[i][j], target <= 10000"
      ],
      "hints": [
        { "id": 1, "text": "A brute force solution would be to do a linear search on the matrix. This would be an O(m * n) solution. Can you think of a better way? Maybe an efficient searching algorithm, as the given matrix is sorted." },
        { "id": 2, "text": "We can use binary search, which is particularly effective when we visualize a row as a range of numbers, [x, y] where x is the first cell and y is the last cell of a row. Using this representation, it becomes straightforward to check if the target value falls within the range. How can you use binary search to solve the problem?" },
        { "id": 3, "text": "We perform a binary search on the rows to identify the row in which the target value might fall. This operation takes O(logm) time, where m is the number of rows. Now, when we find the potential row, can you find the best way to search the target in that row? The sorted nature of each row is the hint." },
        { "id": 4, "text": "Once we identify the potential row where the target might exist, we can perform a binary search on that row which acts as a one dimensional array. It takes O(logn) time, where n is the number of columns in the row." }
      ]
    }'::jsonb,
    'Medium'
);


-- Problem 15: Serialize and Deserialize Binary Tree
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    15,
    'Serialize and Deserialize Binary Tree',
    '{
      "mainText": "Implement an algorithm to serialize and deserialize a binary tree.\n\nSerialization is the process of converting an in-memory structure into a sequence of bits so that it can be stored or sent across a network to be reconstructed later in another computer environment.\n\nYou just need to ensure that a binary tree can be serialized to a string and this string can be deserialized to the original tree structure. There is no additional restriction on how your serialization/deserialization algorithm should work.",
      "examples": [
        {
          "id": 1,
          "imageUrl": "/images/problems/serialize-deserialize-tree-ex1.png",
          "input": "root = [1,2,3,null,null,4,5]",
          "output": "[1,2,3,null,null,4,5]"
        },
        {
          "id": 2,
          "input": "root = []",
          "output": "[]"
        }
      ],
      "constraints": [
        "The number of nodes in the tree is in the range [0, 10^4].",
        "-1000 <= Node.val <= 1000"
      ],
      "hints": [
        { "id": 1, "text": "A straightforward way to serialize a tree is by traversing it and adding nodes to a string separated by a delimiter (example: \",\"), but this does not handle null nodes effectively. During deserialization, it becomes unclear where to stop or how to handle missing children. Can you think of a way to indicate null nodes explicitly?" },
        { "id": 2, "text": "Including a placeholder for null nodes (example: \"N\") during serialization ensures that the exact structure of the tree is preserved. This placeholder allows us to identify missing children and reconstruct the tree accurately during deserialization." },
        { "id": 3, "text": "We can use the Depth First Search (DFS) algorithm for both serialization and deserialization. During serialization, we traverse the tree and add node values to the result string separated by a delimiter, inserting N whenever we encounter a null node. During deserialization, we process the serialized string using an index i, create nodes for valid values, and return from the current path whenever we encounter N, reconstructing the tree accurately." }
      ],
      "notes": [
        "The input/output format in the examples is the same as how LeetCode/NeetCode serializes a binary tree. You do not necessarily need to follow this format."
      ]
    }'::jsonb,
    'Hard'
);


-- Problem 16: Trapping Rain Water
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    16,
    'Trapping Rain Water',
    '{
      "mainText": "You are given an array of non-negative integers height which represent an elevation map. Each value height[i] represents the height of a bar, which has a width of 1.\n\nReturn the maximum area of water that can be trapped between the bars.",
      "examples": [
        {
          "id": 1,
          "imageUrl": "/images/problems/trapping-rain-water-ex1.png",
          "input": "height = [0,2,0,3,1,0,1,3,2,1]",
          "output": "9"
        }
      ],
      "constraints": [
        "n == height.length",
        "1 <= n <= 2 * 10^4",
        "0 <= height[i] <= 10^5"
      ],
      "hints": [
        { "id": 1, "text": "How can we determine the amount of water that can be trapped at a specific position in the array? Perhaps looking at the image might help clarify." },
        { "id": 2, "text": "From the image, we can see that to calculate the amount of water trapped at a position, the greater element to the left l and the greater element to the right r of the current position are crucial. The formula for the trapped water at index i is given by: min(height[l], height[r]) - height[i]." },
        { "id": 3, "text": "A brute force solution would involve iterating through the array with index i, finding the greater elements to the left (l) and right (r) for each index, and then calculating the trapped water for that position. The total amount of trapped water would be the sum of the water trapped at each index. Finding l and r for each index involves repeated work, resulting in an O(n^2) solution. Can you think of a more efficient approach? Maybe there is something that we can precompute and store in arrays." },
        { "id": 4, "text": "We can store the prefix maximum in an array by iterating from left to right and the suffix maximum in another array by iterating from right to left. For example, in [1, 5, 2, 3, 4], for the element 3, the prefix maximum is 5, and the suffix maximum is 4. Once these arrays are built, we can iterate through the array with index i and calculate the total water trapped at each position using the formula: min(prefix[i], suffix[i]) - height[i]." }
      ]
    }'::jsonb,
    'Hard'
);

-- Problem 17: Permutation in String
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    17,
    'Permutation in String',
    '{
      "mainText": "You are given two strings s1 and s2.\n\nReturn true if s2 contains a permutation of s1, or false otherwise. That means if a permutation of s1 exists as a substring of s2, then return true.\n\nBoth strings only contain lowercase letters.",
      "examples": [
        {
          "id": 1,
          "input": "s1 = \"abc\", s2 = \"lecabee\"",
          "output": "true",
          "explanation": "The substring \"cab\" is a permutation of \"abc\" and is present in \"lecabee\"."
        },
        {
          "id": 2,
          "input": "s1 = \"abc\", s2 = \"lecaabee\"",
          "output": "false"
        }
      ],
      "constraints": [
        "1 <= s1.length, s2.length <= 10^4",
        "s1 and s2 consist of lowercase English letters."
      ],
      "hints": [
        { "id": 1, "text": "A brute force solution would be to check every substring of s2 with s1 by sorting s1 as well as the substring of s2. This would be an O(n^2) solution. Can you think of a better way? Maybe we can use the freqency of the characters of both the strings as we did in checking anagrams." },
        { "id": 2, "text": "We return false if the length of s1 is greater than the length of s2. To count the frequency of each character in a string, we can simply use an array of size O(26), since the character set consists of a through z (26 continuous characters). Which algorithm can we use now?" },
        { "id": 3, "text": "We use a sliding window approach on s2 with a fixed window size equal to the length of s1. To track the current window, we maintain a running frequency count of characters in s2. This frequency count represents the characters in the current window. At each step, if the frequency count matches that of s1, we return true." }
      ]
    }'::jsonb,
    'Medium'
);


-- Problem 18: Best Time to Buy and Sell Stock
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    18,
    'Best Time to Buy and Sell Stock',
    '{
      "mainText": "You are given an integer array prices where prices[i] is the price of a given stock on the ith day.\n\nYou may choose a single day to buy one stock and choose a different day in the future to sell it.\n\nReturn the maximum profit you can achieve. You may choose to not make any transactions, in which case the profit would be 0.",
      "examples": [
        {
          "id": 1,
          "input": "prices = [10,1,5,6,7,1]",
          "output": "6",
          "explanation": "Buy at prices[1] (price = 1) and sell at prices[4] (price = 7), profit = 7 - 1 = 6."
        },
        {
          "id": 2,
          "input": "prices = [10,8,7,5,2]",
          "output": "0",
          "explanation": "No profitable transactions can be made, thus the max profit is 0."
        }
      ],
      "constraints": [
        "1 <= prices.length <= 10^5",
        "0 <= prices[i] <= 10^4"
      ],
      "hints": [
        { "id": 1, "text": "A brute force solution would be to iterate through the array with index i, considering it as the day to buy, and trying all possible options for selling it on the days to the right of index i. This would be an O(n^2) solution. Can you think of a better way?" },
        { "id": 2, "text": "You should buy at a price and always sell at a higher price. Can you iterate through the array with index i, considering it as either the buying price or the selling price?" },
        { "id": 3, "text": "We can iterate through the array with index i, considering it as the selling value. But what value will it be optimal to consider as buying point on the left of index i?" },
        { "id": 4, "text": "We are trying to maximize profit = sell - buy. If the current i is the sell value, we want to choose the minimum buy value to the left of i to maximize the profit. The result will be the maximum profit among all. However, if all profits are negative, we can return 0 since we are allowed to skip doing transaction." }
      ]
    }'::jsonb,
    'Easy'
);


-- Problem 19: Baseball Game
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    19,
    'Baseball Game',
    '{
      "mainText": "You are keeping the scores for a baseball game with strange rules. At the beginning of the game, you start with an empty record.\n\nGiven a list of strings operations, where operations[i] is the ith operation you must apply to the record and is one of the following:\n- An integer x: Record a new score of x.\n- ''+'': Record a new score that is the sum of the previous two scores.\n- ''D'': Record a new score that is the double of the previous score.\n- ''C'': Invalidate the previous score, removing it from the record.\n\nReturn the sum of all the scores on the record after applying all the operations.",
      "notes": [
        "The test cases are generated such that the answer and all intermediate calculations fit in a 32-bit integer and that all operations are valid."
      ],
      "examples": [
        {
          "id": 1,
          "input": "ops = [\"1\",\"2\",\"+\",\"C\",\"5\",\"D\"]",
          "output": "18",
          "explanation": "\"1\" - Add 1 to the record, record = [1].\n\"2\" - Add 2 to the record, record = [1, 2].\n\"+\" - Add 1 + 2 = 3 to the record, record = [1, 2, 3].\n\"C\" - Invalidate and remove the previous score, record = [1, 2].\n\"5\" - Add 5 to the record, record = [1, 2, 5].\n\"D\" - Add 2 * 5 = 10 to the record, record = [1, 2, 5, 10].\nThe total sum is 1 + 2 + 5 + 10 = 18."
        },
        {
          "id": 2,
          "input": "ops = [\"5\",\"D\",\"+\",\"C\"]",
          "output": "15",
          "explanation": "\"5\" - Add 5 to the record, record = [5].\n\"D\" - Add 2 * 5 = 10 to the record, record = [5, 10].\n\"+\" - Add 5 + 10 = 15 to the record, record = [5, 10, 15].\n\"C\" - Invalidate and remove the previous score, record = [5, 10].\nThe total sum is 5 + 10 = 15."
        }
      ],
      "constraints": [
        "1 <= operations.length <= 1000",
        "operations[i] is \"C\", \"D\", \"+\", or a string representing an integer in the range [-30000, 30000].",
        "For operation \"+\", there will always be at least two previous scores on the record.",
        "For operations \"C\" and \"D\", there will always be at least one previous score on the record."
      ]
    }'::jsonb,
    'Easy'
);


-- Problem 20: Two Sum
INSERT INTO problems (id, title, content, difficulty) VALUES
(
    20,
    'Two Sum',
    '{
      "mainText": "Given an array of integers nums and an integer target, return the indices i and j such that nums[i] + nums[j] == target and i != j.\n\nYou may assume that every input has exactly one pair of indices i and j that satisfy the condition.\n\nReturn the answer with the smaller index first.",
      "examples": [
        {
          "id": 1,
          "input": "nums = [3,4,5,6], target = 7",
          "output": "[0,1]",
          "explanation": "nums[0] + nums[1] == 7, so we return [0, 1]."
        },
        {
          "id": 2,
          "input": "nums = [4,5,6], target = 10",
          "output": "[0,2]"
        },
        {
          "id": 3,
          "input": "nums = [5,5], target = 10",
          "output": "[0,1]"
        }
      ],
      "constraints": [
        "2 <= nums.length <= 10^5",
        "-10^9 <= nums[i] <= 10^9",
        "-10^9 <= target <= 10^9",
        "Only one valid answer exists."
      ],
      "hints": [
        { "id": 1, "text": "A brute force solution would be to check every pair of numbers in the array. This would be an O(n^2) solution. Can you think of a better way? Maybe in terms of mathematical equation?" },
        { "id": 2, "text": "Given, We need to find indices i and j such that i != j and nums[i] + nums[j] == target. Can you rearrange the equation and try to fix any index to iterate on?" },
        { "id": 3, "text": "we can iterate through nums with index i. Let difference = target - nums[i] and check if difference exists in the hash map as we iterate through the array, else store the current element in the hashmap with its index and continue. We use a hashmap for O(1) lookups." }
      ]
    }'::jsonb,
    'Easy'
);