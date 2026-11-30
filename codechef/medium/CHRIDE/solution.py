# cook your dish here
X,P,M=map(int,input().split())
if X<5:
    if X*P<=M:
        print("YES")
    else:
        print("NO")
else:
    free=X-1
    if free*P<=M:
        print("YES")
    else:
        print("NO")
    
        