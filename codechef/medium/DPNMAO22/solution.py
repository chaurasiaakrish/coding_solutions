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