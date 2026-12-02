# cook your dish here
T=int(input())
for _ in range(T):
    N=int(input())
    l=[0]*N
    i=1
    while i<=N:
        for j in range(len(l)):
            if j%i==0:
                if l[i]==0:
                    l.replace()