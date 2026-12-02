# cook your dish here
A,B,C=map(int,input().split())
if A>=35 and B>=35 and C>=53 and A+B+C>=120:
    print("PASS")
else:
    print("FAIL")