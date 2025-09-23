-- Flyway Migration Script
-- Version: V3
-- Description: Inserts test cases for all initial problems.

-- =================================================================================================
-- Test Cases for Problem 11: Binary Search
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    11,
    -- Case 1 from your screenshot
    -- Input: nums=[-1,0,2,4,6,8], target=4
    '[-1,0,2,4,6,8]\n4',
    
    -- Expected Output from your screenshot
    '3'
),
(
    11,
    -- Case 2 from your screenshot
    -- Input: nums=[-1,0,2,4,6,8], target=3
    '[-1,0,2,4,6,8]\n3',

    -- Expected Output from your screenshot
    '-1'
);

-- NOTE: Test cases for other problems will be added below this line.


-- =================================================================================================
-- Test Cases for Problem 12: Concatenation of Array
-- Input format: A single line containing the JSON array for 'nums'.
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    12,
    -- Case 1 from UI:
    -- Input: nums=[1,4,1,2]
    '[1,4,1,2]',
    
    -- Expected Output from UI:
    '[1,4,1,2,1,4,1,2]'
),
(
    12,
    -- Case 2 from UI:
    -- Input: nums=[22,21,20,1]
    '[22,21,20,1]',

    -- Expected Output from UI:
    '[22,21,20,1,22,21,20,1]'
);

-- =================================================================================================
-- Test Cases for Problem 13: Contains Duplicate
-- Input format: A single line containing the JSON array for 'nums'.
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    13,
    -- Case 1 from UI:
    -- Input: nums=[1,2,3,3]
    '[1,2,3,3]',
    
    -- Expected Output from UI:
    'true'
),
(
    13,
    -- Case 2 from UI:
    -- Input: nums=[1,2,3,4]
    '[1,2,3,4]',

    -- Expected Output from UI:
    'false'
);


-- =================================================================================================
-- Test Cases for Problem 14: Search a 2D Matrix
-- Input format: The first line is the JSON 2D-array for 'matrix', the second line is the integer for 'target'.
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    14,
    -- Case 1 from UI:
    -- Input: matrix=[[1,3,5,7],[10,11,16,20],[23,30,34,60]], target=3
    '[[1,3,5,7],[10,11,16,20],[23,30,34,60]]\n3',
    
    -- Expected Output from UI:
    'true'
),
(
    14,
    -- Case 2 from UI:
    -- Input: matrix=[[1,3,5,7],[10,11,16,20],[23,30,34,60]], target=13
    '[[1,3,5,7],[10,11,16,20],[23,30,34,60]]\n13',

    -- Expected Output from UI:
    'false'
);

-- =================================================================================================
-- Test Cases for Problem 15: Serialize and Deserialize Binary Tree
-- Input format: A single line containing the level-order serialized array for the tree 'root'.
-- The output is expected to be the same as the input after a serialize -> deserialize cycle.
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    15,
    -- Case 1 from UI:
    -- Input: root=[1,2,3,null,null,4,5]
    '[1,2,3,null,null,4,5]',
    
    -- Expected Output from UI:
    '[1,2,3,null,null,4,5]'
),
(
    15,
    -- Case 2 from UI:
    -- Input: root=[]
    '[]',

    -- Expected Output from UI:
    '[]'
);

-- =================================================================================================
-- Test Cases for Problem 16: Trapping Rain Water
-- Input format: A single line containing the JSON array for 'height'.
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    16,
    -- Case 1 from UI:
    -- Input: height=[0,2,0,3,1,0,1,3,2,1]
    '[0,2,0,3,1,0,1,3,2,1]',
    
    -- Expected Output from UI:
    '9'
);


-- =================================================================================================
-- Test Cases for Problem 17: Permutation in String
-- Input format: The first line is the string 's1', the second line is the string 's2'.
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    17,
    -- Case 1 from UI:
    -- Input: s1="ab", s2="lecabee"
    'ab\nlecabee',
    
    -- Expected Output from UI:
    'true'
),
(
    17,
    -- Case 2 from UI:
    -- Input: s1="abc", s2="lecaabee"
    'abc\nlecaabee',

    -- Expected Output from UI:
    'false'
);

-- =================================================================================================
-- Test Cases for Problem 18: Best Time to Buy and Sell Stock
-- Input format: A single line containing the JSON array for 'prices'.
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    18,
    -- Case 1 from UI:
    -- Input: prices=[7,1,5,3,6,4]
    '[7,1,5,3,6,4]',
    
    -- Expected Output from UI:
    '5'
),
(
    18,
    -- Case 2 from UI:
    -- Input: prices=[7,6,4,3,1]
    '[7,6,4,3,1]',

    -- Expected Output from UI:
    '0'
);


-- =================================================================================================
-- Test Cases for Problem 19: Baseball Game
-- Input format: A single line containing the JSON array of strings for 'ops'.
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    19,
    -- Case 1 from UI:
    -- Input: ops=["1","2","+","C","5","D"]
    '["1","2","+","C","5","D"]',
    
    -- Expected Output from UI:
    '18'
),
(
    19,
    -- Case 2 from UI:
    -- Input: ops=["5","D","+","C"]
    '["5","D","+","C"]',

    -- Expected Output from UI:
    '15'
);

-- =================================================================================================
-- Test Cases for Problem 20: Two Sum
-- Input format: The first line is the JSON array for 'nums', the second line is the integer for 'target'.
-- =================================================================================================
INSERT INTO test_cases (problem_id, input, expected_output) VALUES
(
    20,
    -- Case 1 from UI:
    -- Input: nums=[3,4,5,6], target=7
    '[3,4,5,6]\n7',
    
    -- Expected Output from UI:
    '[0,1]'
),
(
    20,
    -- Case 2 from UI:
    -- Input: nums=[4,5,6], target=10
    '[4,5,6]\n10',

    -- Expected Output from UI:
    '[0,2]'
);