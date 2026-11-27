"""Original pixel-space header. Run: python3 scripts/render_header.py (Pillow)."""
import math, os, random
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont
OUT=Path(__file__).resolve().parents[1]/'assets'
OUT.mkdir(exist_ok=True)
F=Path(os.environ.get('PROFILE_FONT_DIR','/System/Library/Fonts/Supplemental'))
def font(n,s): return ImageFont.truetype(str(F/n),s)
bold=font('Arial Bold.ttf',71)
small=font('Andale Mono.ttf',17)
label=font('Andale Mono.ttf',14)
body=font('Arial.ttf',22)
BG,CREAM,ORANGE,MUTED,CYAN='#12151b','#fff3dc','#ff7548','#a3abb9','#9ae5da'
rng=random.Random(42)
stars=[(rng.randint(750,1160),rng.randint(70,350),rng.choice([2,2,3])) for _ in range(32)]
def astronaut(d,x,y,phase):
 s=8
 def box(a,b,c,e,color): d.rectangle((x+a*s,y+b*s,x+c*s-1,y+e*s-1),fill=color)
 box(2,5,5,14,'#5c7182')
 box(4,2,13,4,CREAM); box(3,4,14,10,CREAM)
 box(4,4,13,8,'#29374a'); box(5,4,12,5,CYAN)
 box(5,8,12,10,'#d6d9cf'); box(5,10,12,17,CREAM)
 box(6,11,11,14,ORANGE); box(7,12,10,13,BG)
 box(3,11,5,15,CREAM); box(2,14,4,17,'#d6d9cf')
 box(12,10,14,13,CREAM); box(14,8 if phase<0 else 9,16,12,CREAM)
 box(5,17,8,20,CREAM); box(9,17,12,20,CREAM)
 box(4,19,8,21,ORANGE); box(9,19,13,21,ORANGE); box(9,5,11,6,'#ffffff')
frames=[]
for i in range(48):
 t=i/48*math.tau
 im=Image.new('RGB',(1200,440),BG); d=ImageDraw.Draw(im)
 d.rounded_rectangle((1,1,1198,438),radius=24,outline='#30343e',width=2)
 d.line((32,52,1168,52),fill='#30343e')
 for n,c in enumerate([ORANGE,'#f8d47b',CYAN]): d.ellipse((32+n*20,25,40+n*20,33),fill=c)
 d.text((110,21),'MOHA / THE CREATIVE PLAYGROUND',font=label,fill=MUTED)
 d.text((948,21),'NAIROBI, KENYA',font=label,fill=MUTED)
 d.text((43,85),'KARIBU. I’M MOHA.',font=small,fill=ORANGE)
 d.text((40,121),'Serious craft.',font=bold,fill=CREAM)
 d.text((40,198),'A playful mind.',font=bold,fill=ORANGE)
 d.text((44,296),'Frontend · Mobile · Creative development',font=body,fill=CREAM)
 d.text((44,336),'Building useful things with a little more personality.',font=label,fill=MUTED)
 for j,(sx,sy,sz) in enumerate(stars):
  d.rectangle((sx,sy,sx+sz,sy+sz),fill=CYAN if math.sin(t+j)>0.7 else '#535e70')
 d.ellipse((772,120,1145,341),outline='#34404c',width=2)
 ox=int(957+185*math.cos(t)); oy=int(231+110*math.sin(t))
 d.ellipse((ox-5,oy-5,ox+5,oy+5),fill=ORANGE)
 astronaut(d,897,133+round(7*math.sin(t)),math.sin(t))
 d.text((814,365),'< make it work. make it feel. >',font=label,fill=CYAN)
 d.line((32,397,1168,397),fill='#30343e')
 d.text((43,413),'IDEA → INTERFACE → SOMETHING PEOPLE CAN USE',font=label,fill=MUTED)
 d.text((973,413),'LET’S BUILD ↗',font=label,fill=ORANGE)
 frames.append(im)
frames[0].save(OUT/'playground.png')
palette=frames[0].quantize(colors=96)
frames=[f.quantize(palette=palette,dither=Image.Dither.NONE) for f in frames]
frames[0].save(OUT/'playground.gif',save_all=True,append_images=frames[1:],duration=100,loop=0,optimize=True,disposal=1)
print(f'Rendered {len(frames)} frames; {(OUT/"playground.gif").stat().st_size:,} bytes')
