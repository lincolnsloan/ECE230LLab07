# Number Theory: Subtraction

In this lab you've learned the basics of number theory as it relates to subtraction.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names

## Summary
In this lab we utilized the full adder we designed in the last lab to create a 4-bit ones compliment 
subtractor as well as a 8-bit twos compliment converter. In ones compliment we made a 4 bit adder and added 
the carry back into the output with another 4 bit adder to get a final output from the subtraction problem. 
The half subtractor used the truth table given to us in the lab instructions. This subtracted one bit number 
from another and produced an ouput and a Borrow. The twos compliment converter switched the value of the 
8 input bits, then added 1 in order to get the twos compliment represenetation of any given number.
## Lab Questions

### 1 - Explain the differences between our Half Adder from last lab and the Half Subtractor from this lab.
The half adder in the last lab produced an output and a carry, where they could be strung together in order to 
create a larger adder. The half subtractor instead has an output and a borrow instead of a carry. The only 
difference in the truth tables of these 2 is between the borrow and the carry.
### 2 - What about the end around carry of One’s Complement makes it hard to use and implement?
For the end around carry you need to add the numbers, then add the carry around. This requires TWO adders of 
the bit length of the numbers being added. 
### 3 - What is the edge case and problem with Two’s Complement number representation?
If all the bits are 0 besides the MSB, which is a 1, trying to negate the number by flipping the bits and 
adding 1 will just result in the same number. For example, the 4 bit number 1000 (-8) will become 0111 (7), 
then back to 1000 (-8) after adding 1. 