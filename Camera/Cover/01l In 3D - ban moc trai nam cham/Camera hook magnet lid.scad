// Nắp che màn hình camera – MÓC TRÁI + 4 CẶP NAM CHÂM (v34)
// Khung: 1 tấm phẳng dày 2,0 dán TRÊN kính cường lực 55 × 44; lòng chữ nhật trơn; giữa mép trái có rãnh khoét bên dưới;
//        4 góc (trong 2 cạnh trái/phải) có hốc nam châm (miệng hốc ở mặt trên).
// Nắp: viền ôm mép khung (hở 0,2); viền trái có móc ẩn (vuốt thon 2 đầu, vát mép trên) luồn vào rãnh dưới khung → cạnh trái không nhấc lên được.
//      4 nam châm giữ cả 2 cạnh.
// GỠ: nhấc cạnh phải lên vài độ (tai gạt) rồi kéo nắp sang TRÁI ~1,5 mm cho móc ra khỏi rãnh.
// LẮP: nghiêng nắp, đẩy móc vào rãnh từ bên trái, rồi hạ cạnh phải xuống → nam châm hút.
// IN: khung in ÚP (mặt trên xuống bàn in) để rãnh không bị treo; nắp in mặt trước xuống bàn. Không support.
// Đơn vị mm. Chọn PART rồi F6 → Export STL. Chưa chạy thử trong OpenSCAD: nhấn F5 kiểm tra trước khi xuất.

PART = "lid";   // "lid" | "frame"

/* [1. Đo trên máy] */
GP = 0.8;  PROT = 0.4;  PROT_W = 55;  PROT_H = 44;

/* [2. Nam châm – đo cái bạn mua] */
MAG_D = 6;  MAG_H = 1;  MAG_CLR = 0.2;  MAG_Y = 5;  WALL = 0.6;

/* [3. Khung] */
F_IN = 0.8;  BR = 3;  W_BAR = 3.5;  H_F = 2.0;
W_R = max(4.5, MAG_D + MAG_CLR + 2*WALL);  W_L = W_R;
RB_H = 1.0;  RB_D = 1.2;          // rãnh dưới mép trái (cao, sâu)
RELIEF_R = 4;  RELIEF_D = 1.2;

/* [4. Nắp + móc] */
SK_CLR = 0.2;  SK_T = 1.2;  SK_GAP = 0.3;  C_T = 1.6;  FIL = 0.6;
HK_Z0 = 0.2;  HK_Z1 = 0.8;  HK_R = 1.0;   // móc: đáy/đỉnh trên kính cường lực, ăn sâu dưới khung
HK_E = 10;  HK_TP = 3;  HK_CH = 0.2;      // móc cách mép trên/dưới khung, đoạn vuốt mỗi đầu, vát mép trên đầu móc
TAB_W = 14;  TAB_OUT = 1.6;  TAB_T = 1.6;  TAB_R = 1.5;  GRIP_N = 3;  GRIP_W = 0.5;  GRIP_D = 0.3;

$fn = 48;
GCX = 26.5;  GCY = 32.75;  Z0 = GP + PROT;
PL = GCX - PROT_W/2;  PR = GCX + PROT_W/2;  PB = GCY - PROT_H/2;  PT = GCY + PROT_H/2;
FX0 = PL + F_IN;  FX1 = PR - F_IN;  FY0 = PB + F_IN;  FY1 = PT - F_IN;
O = SK_CLR + SK_T;  CX0 = FX0 - O;  CX1 = FX1 + O;  CY0 = FY0 - O;  CY1 = FY1 + O;  CR = BR + O;
DZ0 = Z0 + H_F;  DZ1 = DZ0 + C_T;
MAGS = [[FX0 + W_L/2, FY0 + MAG_Y], [FX1 - W_R/2, FY0 + MAG_Y], [FX1 - W_R/2, FY1 - MAG_Y], [FX0 + W_L/2, FY1 - MAG_Y]];
HY0 = FY0 + HK_E;  HY1 = FY1 - HK_E;

module rr(x0,y0,x1,y1,r) { hull() for (x=[x0+r,x1-r], y=[y0+r,y1-r]) translate([x,y]) circle(r=r); }
module outline2d() { difference() { rr(FX0,FY0,FX1,FY1,BR); translate([FX1, GCY]) scale([RELIEF_D, RELIEF_R]) circle(r=1); } }

module frame() {
    difference() {
        translate([0,0,Z0]) linear_extrude(H_F) difference() { outline2d(); rr(FX0+W_L,FY0+W_BAR,FX1-W_R,FY1-W_BAR,1); }
        translate([FX0-5, HY0-0.5, Z0-1]) cube([5+RB_D, HY1-HY0+1, 1+RB_H]);                  // rãnh giữa mép trái
        for (m = MAGS) translate([m[0], m[1], Z0+H_F-MAG_H-0.05]) cylinder(d=MAG_D+MAG_CLR, h=MAG_H+1);
    }
}
module lid() {
    difference() {
        union() {
            translate([0,0,DZ0]) linear_extrude(C_T-FIL+0.01) rr(CX0,CY0,CX1,CY1,CR);
            for (k=[0:3]) let(dz = FIL*(k+1)/4, i = FIL - sqrt(max(0, FIL*FIL - dz*dz)))
                translate([0,0,DZ1-FIL+FIL*k/4]) linear_extrude(FIL/4+0.01) rr(CX0+i,CY0+i,CX1-i,CY1-i,CR-i);
            translate([0,0,DZ1-TAB_T]) linear_extrude(TAB_T) rr(CX1-TAB_R-0.5, GCY-TAB_W/2, CX1+TAB_OUT, GCY+TAB_W/2, TAB_R);
        }
        for (j=[0:GRIP_N-1]) translate([CX1+TAB_OUT-0.6-GRIP_W-j*2*GRIP_W, GCY-TAB_W/2-1, DZ1-GRIP_D]) cube([GRIP_W, TAB_W+2, 1]);
        for (m = MAGS) translate([m[0], m[1], DZ0-1]) cylinder(d=MAG_D+MAG_CLR, h=1+MAG_H+0.05);
    }
    translate([0,0,Z0+SK_GAP]) linear_extrude(DZ0-Z0-SK_GAP+0.01) difference() {
        rr(CX0,CY0,CX1,CY1,CR);  rr(FX0-SK_CLR,FY0-SK_CLR,FX1+SK_CLR,FY1+SK_CLR,BR+SK_CLR);
    }
    for (s = [[HK_Z0, HK_Z1-HK_CH, HK_R], [HK_Z1-HK_CH, HK_Z1, HK_R-HK_CH]])   // móc ẩn, vuốt 2 đầu
        translate([0,0,Z0+s[0]]) linear_extrude(s[1]-s[0]+0.01)
            polygon([[CX0,HY0],[FX0-SK_CLR,HY0],[FX0+s[2],HY0+HK_TP],[FX0+s[2],HY1-HK_TP],[FX0-SK_CLR,HY1],[CX0,HY1]]);
}
if (PART == "lid") lid(); else frame();
