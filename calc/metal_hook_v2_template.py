# Flat patterns for the metal hook v2 (1:1 PDF, US Letter).  Run from the project folder:  ~/venv-dafo/bin/python calc/metal_hook_v2_template.py
import math, matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Circle
from shapely.geometry import Polygon as SP
plt.rcParams['svg.fonttype']='none'
W,Hp=215.9,279.4
fig=plt.figure(figsize=(W/25.4,Hp/25.4)); ax=fig.add_axes([0,0,1,1]); ax.set_xlim(0,W); ax.set_ylim(0,Hp); ax.axis('off')
def T(x,y,s,fs=7,**k): ax.text(x,y,s,fontsize=fs,**k)
L,LIP,TOPZ,SX,FLY,FIN=36,6,93,55.5,(24,-24),35       # = MH2_SADDLE_X, MH2_FL_Y, MH2_FL_FRONT_IN
HOLES=((43,-13.5),(51,-13.5),(43,16.6),(51,16.6))   # = MH2_HOLES in cad/params.scad
sides={'RIGHT':(1,4.970,54.380,0.50447,-0.13077),'LEFT':(-1,-18.450,54.850,0.49280,0.09132)}
T(10,270,'DAFO METAL HOOK v2 - flat patterns, 1:1.  PRINT THIS PDF AT 100% / ACTUAL SIZE.  Check the bars:',8.5,weight='bold')
ax.plot([10,60],[264,264],'k-',lw=1.2); T(62,263,'50 mm',7); ax.plot([10,10+50.8],[259,259],'k-',lw=1.2); T(62,258,'2 in',7)
info=['1/16" (1.6 mm) aluminium 5052.  One piece per side (they are NOT the same: the left flange is shorter).',
      'Solid = cut (straight cuts; file the outside corners round).  Dashed = bend.  Circles = 1/8" holes, 4 per piece.  R = 1/8" RELIEF hole at the one inside corner:',
      '   drill it FIRST, then saw into it from both sides (it also stops the bend tearing there).  Drill all holes before bending.',
      'Mark OUT on the face shown.  BOTH bends go 90 deg TOWARD YOU (OUT): a big C.',
      'Bend 1: LIP (lower dashed, slanted): clamp the plate with the slanted line on the jaw edge, hammer the lip over.',
      'Bend 2: TOP (upper dashed, straight): clamp the long FLANGE deep in the vise, fold plate + lip toward you.',
      'Fit: 4 M3 nuts into the pockets under the saddle, 4 x M3 x 12 (+ washers) down through the flange; then mount the saddle on the arms.']
for i,s in enumerate(info): T(10,251-i*4.6,s,7)
base={'RIGHT':(72,120),'LEFT':(140,120)}
dimpos={'RIGHT':(10,26),'LEFT':(112,26)}
for name,(sg,k0,k1,sl,d) in sides.items():
    c=1/math.sqrt(1+d*d); m=sl*c; X0=k0-sg*5
    def uo(x,y):
        dx,dy=x-X0,y
        return (dx*d*c-dy*c, sg*c*(dx+d*dy))
    h0=TOPZ-(k1+3); hL=h0-m*L; dl=LIP*math.sqrt(1+m*m)
    p4=uo(sg*SX,FLY[0]); p3=uo(sg*SX,FLY[1]); p5=uo(sg*FIN,FLY[0])
    hl=[uo(sg*hx,hy) for hx,hy in HOLES]
    bx,by=base[name]; front_right=(name=='RIGHT')
    def P(u,v): return (bx+(-u if front_right else u), by+v)
    outline=[P(0,-h0-dl),P(0,0),P(*p5),P(*p4),P(*p3),P(L,0),P(L,-hL-dl)]
    sp=SP(outline).buffer(-1.5,join_style=1).buffer(1.5,join_style=1).union(SP(outline))   # round the outside corners only
    xs,ys=sp.exterior.xy; ax.plot(xs,ys,'k-',lw=0.6)
    ax.plot(*zip(P(0,0),P(L,0)),'k--',lw=0.6); ax.plot(*zip(P(0,-h0),P(L,-hL)),'k--',lw=0.6)
    rq=P(0,0); ax.add_patch(Circle(rq,1.6,fill=False,lw=0.8)); T(rq[0]+(2.5 if front_right else -2.5),rq[1]+2,'R',6,ha='left' if front_right else 'right',weight='bold')
    for (u,o) in hl:
        q=P(u,o); ax.add_patch(Circle(q,1.6,fill=False,lw=0.6)); ax.plot([q[0]-2.5,q[0]+2.5],[q[1]]*2,'k-',lw=.25); ax.plot([q[0]]*2,[q[1]-2.5,q[1]+2.5],'k-',lw=.25)
    T(P(L/2,0)[0],by+max(p4[1],p3[1],p5[1])+5,'%s SIDE'%name,9,weight='bold',ha='center')
    T(P(L/2,0)[0],by+20,'FLANGE',6,ha='center'); T(P(L/2,0)[0],by-h0/2+2,'PLATE',6,ha='center')
    fx=P(0,0)[0]; T(fx+(2 if front_right else -2),by-h0/2-6,'FRONT\n(toe)\nend',5.5,ha='left' if front_right else 'right')
    hs='\n'.join('   hole u %.1f, o %.1f'%(u,o) for u,o in hl)
    dims=('%s piece (mm):\n'
          'top bend line: 36.0 long\n'
          'front edge: plate %.1f + lip %.1f = %.1f below the top bend\n'
          'back edge:  plate %.1f + lip %.1f = %.1f below the top bend\n'
          'lip bend: %.1f (front) / %.1f (back) below the top bend\n'
          'u = along the bend from the FRONT end, o = out from the bend\n'
          '   flange front corners u %.1f, o %.1f  and  u %.1f, o %.1f\n'
          '   flange back corner  u %.1f, o %.1f\n%s') % (name, h0,dl,dl+h0, hL,dl,dl+hL, h0,hL, p5[0],p5[1],p4[0],p4[1],p3[0],p3[1], hs)
    T(dimpos[name][0], dimpos[name][1], dims, 5.6, family='monospace', va='bottom')
plt.savefig('drawings/metal_hook_v2_template.pdf'); plt.savefig('drawings/metal_hook_v2_template.svg'); plt.savefig('drawings/metal_hook_v2_template_preview.png',dpi=110)
print('ok')
