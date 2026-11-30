# DPNMAO22

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

### Fixed Vowel Permutations

You are given a string $S$ of uppercase English letters. Keeping all vowels ($A$, $E$, $I$, $O$, $U$) fixed, rearrange the consonants among the remaining positions.

Treat every consonant occurrence as distinct, even if some letters are the same. Find the number of possible arrangements.

### Input Format
- A single line containing the string $S$.
### Output Format
- Print a single integer: the number of possible arrangements.
### Constraints
- $1 \leq |S| \leq 12$
- $S$ contains only uppercase English letters.
### Sample 1:
Input
Output

```
ABC
```

```
2
```

### Explanation:

The vowel $A$ stays in its position. The valid arrangements are:

- ABC
- ACB
### Sample 2:
Input
Output

```
AEIOU
```

```
1
```

### Explanation:

There are no consonants to rearrange, so there is exactly $1$ arrangement.

### Sample 3:
Input
Output

```
BANANA
```

```
6
```

### Explanation:

All three occurrences of $A$ stay in their positions. To tell the two occurrences of $N$ apart, they are labelled `N1` and `N2`. The numbers are only labels and are not part of the string.

The valid arrangements are:

- B A N1 A N2 A
- B A N2 A N1 A
- N1 A B A N2 A
- N1 A N2 A B A
- N2 A B A N1 A
- N2 A N1 A B A

## Solution

**Language:** Python  
**Runtime:** N/A  
**Memory:** N/A  
**Submitted:** 2026-11-30T15:17:26.227Z  

```py
# cook your dish here
S=input()
count=0
for i in S:
    if i=='A' or i=='E'  or i=='I' or i=='O'or i=='U':
        continue
    else:
        count+=1
ans=1        
for i in range(2,count+1):
    ans=ans*i
print(ans)    
```

---

[View on CodeChef](https://www.codechef.com/problems/DPNMAO22)