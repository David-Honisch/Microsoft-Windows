from PIL import Image, ImageDraw
import numpy as np, os, struct, zlib
OUT='./'
SRC='./paste-1795716879-01.png'
os.makedirs(OUT,exist_ok=True)
DPI=300; W,H=1075,720; MM=72/25.4; page_w,page_h=91*MM,61*MM
src=Image.open(SRC).convert('RGB')
points={'front':[(31,4),(1508,4),(1508,554),(31,554)], 'back':[(31,557),(1508,557),(1508,1014),(31,1014)]}

def rect(quad):
 ul,ur,br,bl=quad
 return src.transform((W,H),Image.Transform.QUAD,(ul[0],ul[1],bl[0],bl[1],br[0],br[1],ur[0],ur[1]),Image.Resampling.BICUBIC)

def cmyk_bytes(rgb):
 return rgb.convert('CMYK').tobytes()
# Minimal native CMYK DeviceCMYK PDF writer. Image XObject has /ColorSpace /DeviceCMYK and 300ppi effective output.
def make_pdf(path,sides):
 objs=[]
 def add(b): objs.append(b); return len(objs)
 # image objects
 image_ids=[]
 for side in sides:
  raw=cmyk_bytes(rect(points[side])); comp=zlib.compress(raw,9)
  image_ids.append(add(b'<< /Type /XObject /Subtype /Image /Width 1075 /Height 720 /ColorSpace /DeviceCMYK /BitsPerComponent 8 /Filter /FlateDecode /Length '+str(len(comp)).encode()+b' >>\nstream\n'+comp+b'\nendstream'))
 # Reserve the Pages object now so every Page can reference its fixed object number.
 pages_id=add(b'')
 page_ids=[]; content_ids=[]
 for i,im_id in enumerate(image_ids):
  # CMYK black trim lines. image maps over full 91x61mm media page.
  tx=3*MM; ty=3*MM; tw=85*MM; th=55*MM; L=2*MM
  marks=[]
  for x in (tx,tx+tw):
   for y in (ty,ty+th):
    marks += [f'{x:.4f} {y:.4f} m {x+(-L if x==tx else L):.4f} {y:.4f} l S',f'{x:.4f} {y:.4f} m {x:.4f} {y+(-L if y==ty else L):.4f} l S']
  stream=('q\n%.5f 0 0 %.5f 0 0 cm\n/Im%d Do\nQ\n0 0 0 1 K\n0.25 w\n%s\n' % (page_w,page_h,im_id,'\n'.join(marks))).encode()
  content_ids.append(add(b'<< /Length '+str(len(stream)).encode()+b' >>\nstream\n'+stream+b'endstream'))
  page_ids.append(add(b'<< /Type /Page /Parent '+str(pages_id).encode()+b' 0 R /MediaBox [0 0 '+f'{page_w:.5f} {page_h:.5f}'.encode()+b'] /Resources << /XObject << /Im'+str(im_id).encode()+b' '+str(im_id).encode()+b' 0 R >> >> /Contents '+str(content_ids[-1]).encode()+b' 0 R >>'))
 kids=b' '.join(str(x).encode()+b' 0 R' for x in page_ids)
 # Fill the reserved Pages object after the child page object IDs are known.
 objs[pages_id-1]=b'<< /Type /Pages /Kids ['+kids+b'] /Count '+str(len(page_ids)).encode()+b' >>'
 catalog=add(b'<< /Type /Catalog /Pages '+str(pages_id).encode()+b' 0 R /ViewerPreferences << /PrintScaling /None >> >>')
 info=add(b'<< /Title (Business Card Print Artwork) /Producer (CMYK production exporter) >>')
 with open(path,'wb') as f:
  f.write(b'%PDF-1.6\n%\xe2\xe3\xcf\xd3\n'); offs=[0]
  for n,o in enumerate(objs,1):
   offs.append(f.tell()); f.write(f'{n} 0 obj\n'.encode()+o+b'\nendobj\n')
  x=f.tell(); f.write(b'xref\n0 '+str(len(objs)+1).encode()+b'\n0000000000 65535 f \n')
  for off in offs[1:]: f.write(f'{off:010d} 00000 n \n'.encode())
  f.write(b'trailer\n<< /Size '+str(len(objs)+1).encode()+b' /Root '+str(catalog).encode()+b' 0 R /Info '+str(info).encode()+b' 0 R >>\nstartxref\n'+str(x).encode()+b'\n%%EOF\n')

for side in points:
 rgb=rect(points[side]); rgb.save(os.path.join(OUT,side+'_rgb_working.png'))
 rgb.convert('CMYK').save(os.path.join(OUT,side+'_cmyk_300dpi.tif'),dpi=(300,300),compression='tiff_lzw')
 proof=rgb.copy();d=ImageDraw.Draw(proof);d.rectangle((35,35,1040,685),outline=(255,0,0),width=2);d.rectangle((70,70,1005,650),outline=(0,255,255),width=2);proof.save(os.path.join(OUT,side+'_proof.png'))
make_pdf(os.path.join(OUT,'front.pdf'),['front']);make_pdf(os.path.join(OUT,'back.pdf'),['back']);make_pdf(os.path.join(OUT,'business-cards-front-back.pdf'),['front','back'])
open(os.path.join(OUT,'README.txt'),'w').write('''PRINT PRODUCTION NOTES\nFiles: front.pdf, back.pdf, business-cards-front-back.pdf\nMedia size: 91 x 61 mm. Trim: 85 x 55 mm, inset 3 mm from each edge. Bleed: 3 mm.\nPDF images are native DeviceCMYK (8-bit/process CMYK) at 1075 x 720 pixels: exactly 300ppi at the 91 x 61mm media size. Vector DeviceCMYK black trim marks mark final trim corners.\nProofs: red = trim; cyan = 3mm safe-area guide. Source artwork was reconstructed from the upper/front and lower/back bands with white divider/context removed.\nPDF/X-4 is not claimed: no installed PDF/X conformance/preflight engine was available.\n''')
print('wrote PDFs')
