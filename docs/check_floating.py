"""Finds parts of an STL that would start in mid-air: every connected area of a 0.2 layer must touch the layer below.
Usage: python3 docs/check_floating.py part.stl 0.2   (the number is the grid in mm, 0.15 to 0.3)
Areas of about 0.2 mm2 at the sloped screw seats are only slivers of the grid."""
import struct,sys
from collections import defaultdict
f=sys.argv[1];h=float(sys.argv[2]);H=.2
d=open(f,'rb').read();n=struct.unpack('<I',d[80:84])[0]
T=[[struct.unpack_from('<3f',d,84+50*i+12+12*k) for k in range(3)] for i in range(n)]
x0,y0,z0=[min(p[k] for t in T for p in t) for k in range(3)];zt=max(p[2] for t in T for p in t)
col=defaultdict(list);ox,oy=x0+h*.5137,y0+h*.4871
import math
for a,b,c in T:
    D=(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    if abs(D)<1e-9:continue
    for j in range(math.ceil((min(a[1],b[1],c[1])-oy)/h),math.floor((max(a[1],b[1],c[1])-oy)/h)+1):
        y=oy+j*h;xs=[]
        for p,q in((a,b),(b,c),(c,a)):
            if (p[1]<=y)!=(q[1]<=y): xs.append(p[0]+(y-p[1])/(q[1]-p[1])*(q[0]-p[0]))
        if len(xs)<2:continue
        for i in range(math.ceil((min(xs)-ox)/h),math.floor((max(xs)-ox)/h)+1):
            x=ox+i*h;u=((x-a[0])*(c[1]-a[1])-(y-a[1])*(c[0]-a[0]))/D;v=((b[0]-a[0])*(y-a[1])-(b[1]-a[1])*(x-a[0]))/D
            col[i,j].append((a[2]+u*(b[2]-a[2])+v*(c[2]-a[2]),1 if D<0 else -1))
L=defaultdict(set)
for k,q in col.items():
    q.sort(key=lambda e:(e[0],-e[1]));w=0;s=0
    for z,g in q:
        if w==0:s=z
        w+=g
        if w==0:
            for l in range(max(0,math.ceil((s-z0)/H-.5)),math.ceil((z-z0)/H-.5)):L[l].add(k)
bad=0
for l in range(1,max(L)+1):
    rest=set(L[l])
    while rest:
        st=[rest.pop()];comp=list(st)
        while st:
            i,j=st.pop()
            for q in((i+1,j),(i-1,j),(i,j+1),(i,j-1)):
                if q in rest:rest.remove(q);st.append(q);comp.append(q)
        if len(comp)*h*h>.15 and not any(q in L[l-1] for q in comp):
            bad+=1;print('  FLOATING layer',l+1,'area %.1f'%(len(comp)*h*h),'x %.1f y %.1f'%(ox+h*sum(q[0] for q in comp)/len(comp),oy+h*sum(q[1] for q in comp)/len(comp)))
print(f.split('/')[-1],'islands:',bad)
