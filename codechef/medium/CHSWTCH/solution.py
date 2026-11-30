# cook your dish here
T=int(input())
for _ in range(T):
    N,M=map(int,input().split())
    F=list(map(int,input().split()))
    C=list(map(int,input().split()))
    i=0;j=0
    curr=1;count=0
    while i<len(F) and j<len(C):
        if F[i]<C[j]:
            if curr==2:
                count+=1
                curr=1
            i+=1
        else:
            if curr==1:
                count+=1
                curr=2
            j+=1
    while i<len(F):
        if curr==1:
            i+=1
        else:
            count+=1
            curr=1
    while j<len(C):
        if curr==1:
            count+=1
            curr=2
        else:
            j+=1
    print(count)            