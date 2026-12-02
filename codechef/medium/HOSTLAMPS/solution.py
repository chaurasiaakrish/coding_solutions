# cook your dish here
T=int(input())
for _ in range(T):
    N=int(input())
    l=[0]*N
    i=1
    while i<N+1:
        for j in range(len(l)):
            if j%i==0:
                if l[i]==0:
                    l.replace(l[i],1)
                else:
                    l.replace(l[i],0)
        if i!=len(l):
            if l[i]==1:
                l.replace(l[i+1],1)
        i+=1
    count=0    
    for k in l:
        if l[k]==1:
            count+=1
    print(count)        