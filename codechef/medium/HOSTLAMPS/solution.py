# cook your dish here
T=int(input())
for _ in range(T):
    N=int(input())
    l=[0]*(N+1)
    i=1
    for k in range(1,N+1)
        for j in range(k,N+1,k):
            l[j]=1-l[j]
        if l[k]==1 and k+1<=N:
             l[k+1]=1-l[k+1]
    count=0    
    for k in l:
        if l[k]==1:
            count+=1
    print(count)        