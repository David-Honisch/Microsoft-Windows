from PIL import Image, ImageFilter
import numpy as np, os
p='./paste-1795716879-01.png'
os.makedirs('./',exist_ok=True)
im=Image.open(p).convert('RGB')
a=np.array(im)
gray=np.dot(a[...,:3],[.299,.587,.114])
# Write quadrant crops with coordinate grid marks
from PIL import ImageDraw, ImageFont
out=im.copy(); d=ImageDraw.Draw(out)
for x in range(0,1537,100): d.line((x,0,x,1024), fill=(255,0,0), width=1); d.text((x+2,2),str(x),fill=(255,0,0))
for y in range(0,1025,100): d.line((0,y,1536,y), fill=(255,0,0), width=1); d.text((2,y+2),str(y),fill=(255,0,0))
out.save('/workspace/card-artwork-production/source_grid.png')
# print color/brightness summaries by 16 x 12 cells
for y in range(0,1024,64):
 print(y, ' '.join(f'{gray[y:y+64,x:x+64].mean():.0f}' for x in range(0,1536,64)))
# bounding boxes for nonwhite threshold
for t in [245,235,220,200,180]:
 m=gray<t; ys,xs=np.where(m)
 print('threshold',t,'bbox', (xs.min(),ys.min(),xs.max(),ys.max()), 'fraction',m.mean())
 # x/y density intervals threshold 5% nonwhite
 for axis,name in [(0,'x'),(1,'y')]:
  dens=m.mean(axis=axis)
  inds=np.where(dens>.05)[0]
  runs=[]
  if len(inds):
   st=pr=inds[0]
   for q in inds[1:]:
    if q>pr+1:runs.append((st,pr,round(float(dens[st:pr+1].max()),2)));st=q
    pr=q
   runs.append((st,pr,round(float(dens[st:pr+1].max()),2)))
  print(name,runs)
