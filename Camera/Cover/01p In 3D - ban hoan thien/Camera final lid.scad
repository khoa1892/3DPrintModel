// Nắp che màn hình camera – MÓC DƯỚI, VÁT CONG ẨN Ở MÉP TRÊN, 4 CẶP NAM CHÂM (v42)
// Khung: 1 tấm phẳng dày 2,0 dán TRÊN kính cường lực 55 × 44; lòng chữ nhật trơn; 4 hốc nam châm trong 2 cạnh trái/phải;
//        giữa cạnh dưới có rãnh khoét bên dưới (cho móc).
// Nắp: khe 0,8 đều cả 4 bên (nam châm tự canh nắp); viền trái/phải/trên ngắn (trùm mép khung 0,9, có vát dẫn hướng);
//      viền dưới cao đủ và mang móc (vuốt thon 2 đầu, vát mép trên) luồn vào rãnh dưới cạnh dưới khung.
// Mặt trước nắp trơn hoàn toàn: chỗ gỡ là 1 vát cong lõm ở MẶT SAU, ngay giữa mép trên (viền cắt bỏ ở đó),
// → nhìn từ trước không thấy. Khung: cạnh trên thẳng, không khuyết.
// Cạnh dưới nắp vát cho động tác kéo xuống: vát 45° mép ngoài dưới viền (không cấn kính khi nghiêng) + mũi móc vát 45° cả mặt trên lẫn mặt dưới (vào/ra đều êm);
//   gờ khung phía trên rãnh cũng vát 45° cho khớp với mũi móc.
// GỠ: luồn đầu ngón tay / móng vào dưới mép trên, nhấc cạnh trên lên ~1° rồi kéo nắp XUỐNG ~1,5 mm cho móc ra khỏi rãnh.
// LẮP: nghiêng nắp, đẩy móc vào rãnh từ phía dưới, rồi hạ cạnh trên xuống → nam châm hút.
// IN: khung in ÚP (mặt trên xuống bàn); nắp in mặt trước xuống bàn. Không support.
// Đơn vị mm. Chọn PART rồi F6 → Export STL. Chưa chạy thử trong OpenSCAD: nhấn F5 kiểm tra trước khi xuất.

PART = "lid";   // "lid" | "frame"

/* [1. Đo trên máy] */
GP = 0.8;  PROT = 0.4;  PROT_W = 55;  PROT_H = 44;

/* [2. Nam châm] */
MAG_D = 6;  MAG_H = 1;  MAG_CLR = 0.2;  MAG_Y = 5;  WALL = 0.6;

/* [3. Khung] */
F_IN = 0.8;  BR = 3;  W_BAR = 3.5;  H_F = 2.0;
W_S = max(4.5, MAG_D + MAG_CLR + 2*WALL);
RB_H = 1.1;  RB_D = 1.8;  LC = 0.3;   // rãnh dưới cạnh dưới (cao, sâu), vát gờ khung trên rãnh

/* [4. Nắp + móc] */
SK_CLR = 0.8;  SK_OV = 0.9;  CHM = 0.5;  SK_T = 1.2;  SK_GAP = 0.3;  C_T = 1.6;  FIL = 0.6;
HK_Z0 = 0.2;  HK_Z1 = 0.8;  HK_R = 1.4;  HK_W = 24;  HK_TP = 3;  HK_CH = 0.3;  CH_O = 0.8;   // vát đầu móc, vát mép ngoài dưới viền
SC_L = 16;  SC_D = 0.8;  SC_IN = 0;   // vát cong: rộng, sâu ở mép, ăn vào trên khung

$fn = 48;
GCX = 26.5;  GCY = 32.75;  Z0 = GP + PROT;
PL = GCX - PROT_W/2;  PR = GCX + PROT_W/2;  PB = GCY - PROT_H/2;  PT = GCY + PROT_H/2;
FX0 = PL + F_IN;  FX1 = PR - F_IN;  FY0 = PB + F_IN;  FY1 = PT - F_IN;
O = SK_CLR + SK_T;  CX0 = FX0 - O;  CX1 = FX1 + O;  CY0 = FY0 - O;  CY1 = FY1 + O;  CR = BR + O;
DZ0 = Z0 + H_F;  DZ1 = DZ0 + C_T;
MAGS = [[FX0+W_S/2, FY0+MAG_Y], [FX1-W_S/2, FY0+MAG_Y], [FX1-W_S/2, FY1-MAG_Y], [FX0+W_S/2, FY1-MAG_Y]];
HX0 = GCX - HK_W/2;  HX1 = GCX + HK_W/2;

module rr(x0,y0,x1,y1,r) { hull() for (x=[x0+r,x1-r], y=[y0+r,y1-r]) translate([x,y]) circle(r=r); }
module ring2d() { difference() { rr(CX0,CY0,CX1,CY1,CR); rr(FX0-SK_CLR,FY0-SK_CLR,FX1+SK_CLR,FY1+SK_CLR,BR+SK_CLR); } }

module frame() {
    difference() {
        translate([0,0,Z0]) linear_extrude(H_F) difference() {
            rr(FX0,FY0,FX1,FY1,BR);
            rr(FX0+W_S,FY0+W_BAR,FX1-W_S,FY1-W_BAR,1);
        }
        translate([HX0-SK_CLR-0.2, FY0-5, Z0-1]) cube([HK_W+2*SK_CLR+0.4, 5+RB_D, 1+RB_H]);   // rãnh cho móc
        translate([HX0-SK_CLR-0.2,0,0]) rotate([90,0,90]) linear_extrude(HK_W+2*SK_CLR+0.4)   // vát 45° gờ khung trên rãnh (khớp mũi móc)
            polygon([[FY0-1, Z0+RB_H-0.01], [FY0+LC+0.01, Z0+RB_H-0.01], [FY0-1, Z0+RB_H+LC+1]]);
        for (m = MAGS) translate([m[0], m[1], Z0+H_F-MAG_H-0.05]) cylinder(d=MAG_D+MAG_CLR, h=MAG_H+1);
    }
}
module lid() { difference() { union() {
    difference() {
        union() {
            translate([0,0,DZ0]) linear_extrude(C_T-FIL+0.01) rr(CX0,CY0,CX1,CY1,CR);
            for (k=[0:3]) let(dz = FIL*(k+1)/4, i = FIL - sqrt(max(0, FIL*FIL - dz*dz)))
                translate([0,0,DZ1-FIL+FIL*k/4]) linear_extrude(FIL/4+0.01) rr(CX0+i,CY0+i,CX1-i,CY1-i,CR-i);
        }
        translate([GCX-SC_L/2,0,0]) rotate([90,0,90]) linear_extrude(SC_L)   // vát cong ẩn ở mặt sau, mép trên
            polygon(concat([for (i=[0:12]) let(t=i/12) [CY1-(CY1-(FY1-SC_IN))*sqrt(1-t*t), DZ0+SC_D*t]], [[CY1+1, DZ0+SC_D], [CY1+1, DZ0-0.01], [FY1-SC_IN, DZ0-0.01]]));
        for (m = MAGS) translate([m[0], m[1], DZ0-1]) cylinder(d=MAG_D+MAG_CLR, h=1+MAG_H+0.05);
    }
    ZS = Z0 + H_F - SK_OV;
    difference() {           // viền ngắn + vát dẫn hướng, cắt bỏ ở chỗ vát cong
        translate([0,0,ZS]) linear_extrude(DZ0-ZS+0.01) rr(CX0,CY0,CX1,CY1,CR);
        hull() {
            translate([0,0,ZS-0.01]) linear_extrude(0.01) rr(FX0-SK_CLR-CHM,FY0-SK_CLR-CHM,FX1+SK_CLR+CHM,FY1+SK_CLR+CHM,BR+SK_CLR+CHM);
            translate([0,0,ZS+CHM]) linear_extrude(DZ0-ZS) rr(FX0-SK_CLR,FY0-SK_CLR,FX1+SK_CLR,FY1+SK_CLR,BR+SK_CLR);
        }
        translate([GCX-SC_L/2, FY1, ZS-1]) cube([SC_L, CY1-FY1+1, DZ0-ZS+1]);
    }
    intersection() {         // viền dưới cao đủ (mang móc)
        translate([0,0,Z0+SK_GAP]) linear_extrude(ZS-Z0-SK_GAP+0.01) ring2d();
        translate([CX0-1, CY0-1, 0]) cube([CX1-CX0+2, FY0+BR-CY0+1, 20]);
    }
    hull() for (s = [[HK_Z0, HK_R-HK_CH], [HK_Z0+HK_CH, HK_R], [HK_Z1-HK_CH, HK_R], [HK_Z1-0.01, HK_R-HK_CH]])   // móc ẩn: vuốt 2 đầu, mũi vát 45° cả trên lẫn dưới
        translate([0,0,Z0+s[0]]) linear_extrude(0.01)
            polygon([[HX0,CY0],[HX1,CY0],[HX1,FY0-SK_CLR],[HX1-HK_TP,FY0+s[1]],[HX0+HK_TP,FY0+s[1]],[HX0,FY0-SK_CLR]]);
    }
    translate([CX0-1,0,0]) rotate([90,0,90]) linear_extrude(CX1-CX0+2)   // vát 45° mép ngoài dưới viền dưới
        polygon([[CY0-1, Z0+HK_Z0+CH_O+1], [CY0+CH_O+1, Z0+HK_Z0-1], [CY0-1, Z0+HK_Z0-1]]);
} }
if (PART == "lid") lid(); else frame();
