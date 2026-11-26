import cv2, numpy as np
p='/workspace/.conversations/1795716782907/incoming/paste-1795716879-01.png'
im=cv2.imread(p)
g=cv2.cvtColor(im,cv2.COLOR_BGR2GRAY)
for name, roi in [('top',g[:555]),('bottom',g[557:])]:
 e=cv2.Canny(roi,40,120,apertureSize=3)
 lines=cv2.HoughLinesP(e,1,np.pi/180,threshold=100,minLineLength=150,maxLineGap=30)
 print('\n',name)
 vals=[]
 for l in lines[:,0]:
  x1,y1,x2,y2=map(int,l); length=np.hypot(x2-x1,y2-y1); angle=np.degrees(np.arctan2(y2-y1,x2-x1))
  if abs(angle)<10 or abs(abs(angle)-90)<10: vals.append((round(length,1),round(angle,2),(x1,y1,x2,y2)))
 for v in sorted(vals,reverse=True)[:100]: print(v)
 cv2.imwrite('/workspace/card-artwork-production/edges_'+name+'.png',e)
