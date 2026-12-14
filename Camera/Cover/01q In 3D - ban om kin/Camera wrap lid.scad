// Nắp che màn hình camera – BẢN ÔM KÍN (v47). Khung giống hệt bản hoàn thiện v42 (không cần in lại).
// Nắp: viền ôm quanh KÍNH GỐC của máy (56 × 45, khe 0,3), dày 1,0, xuống tới cách thân máy 0,3 mm
//      → nhìn ngang chỉ thấy nắp, che kín kính máy + kính cường lực + khung. Viền chiếm 1,3 mm quanh kính (cần ≥ 1,5 mm trống).
//      Kính máy định vị nắp theo chiều ngang (xê dịch tối đa 0,3); móc dưới + 4 cặp nam châm giữ theo chiều ra/vào.
// GỠ: móc móng tay vào khe móng tay ẩn ở mép ngoài dưới viền TRÊN (giữa), nhấc cạnh trên lên vài độ, kéo nắp XUỐNG ~1,5 mm.
// LẮP: nghiêng nắp, đẩy móc vào rãnh từ phía dưới, hạ cạnh trên xuống → nam châm hút.
// IN: nắp in mặt trước xuống bàn, không support (móc có gân 45° đỡ). Khung in úp.
// Đơn vị mm. Chọn PART rồi F6 → Export STL. Chưa chạy thử trong OpenSCAD: nhấn F5 kiểm tra trước khi xuất.

PART = "lid";   // "lid" | "frame"

/* [1. Đo trên máy] */
GP = 0.8;  PROT = 0.4;  PROT_W = 55;  PROT_H = 44;  GLASS_W = 56;  GLASS_H = 45;  GLASS_R = 3;

/* [2. Nam châm] */
MAG_D = 6;  MAG_H = 1;  MAG_CLR = 0.2;  MAG_Y = 5;  WALL = 0.6;

/* [3. Khung] */
F_IN = 0.8;  BR = 3;  W_BAR = 3.5;  H_F = 2.0;
W_S = max(4.5, MAG_D + MAG_CLR + 2*WALL);
RB_H = 1.1;  RB_D = 1.8;  LC = 0.3;   // rãnh dưới cạnh dưới (cao, sâu), vát gờ khung trên rãnh

/* [4. Nắp ôm kín + móc] */
G_CLR = 0.3;  SK_T = 1.0;  Z_SK = 0.3;  C_T = 1.6;  FIL = 0.6;
LEAD = 0.3;                                    // vát dẫn hướng phía trong viền
RO_D = 0.5;  RO_H = 1.1;                       // bo cong mặt ngoài viền DƯỚI: ăn vào ở đáy, cao tới ngang móc
NS_W = 16;  NS_H = 1.5;  NS_D = 0.6;           // khe móng tay ẩn (mép ngoài dưới viền trên)
HK_Z0 = 0.2;  HK_Z1 = 0.8;  HK_R = 1.4;  HK_W = 24;  HK_TP = 3;  HK_CH = 0.3;  GUS = 1.0;  FR = 0.6;   // FR: bán kính bo cong góc trong dưới móc

$fn = 48;
GCX = 26.5;  GCY = 32.75;  Z0 = GP + PROT;
PL = GCX - PROT_W/2;  PR = GCX + PROT_W/2;  PB = GCY - PROT_H/2;  PT = GCY + PROT_H/2;
FX0 = PL + F_IN;  FX1 = PR - F_IN;  FY0 = PB + F_IN;  FY1 = PT - F_IN;
IX0 = GCX - GLASS_W/2 - G_CLR;  IX1 = GCX + GLASS_W/2 + G_CLR;  IY0 = GCY - GLASS_H/2 - G_CLR;  IY1 = GCY + GLASS_H/2 + G_CLR;  IR = GLASS_R + G_CLR;
LX0 = IX0 - SK_T;  LX1 = IX1 + SK_T;  LY0 = IY0 - SK_T;  LY1 = IY1 + SK_T;  LR = IR + SK_T;
DZ0 = Z0 + H_F;  DZ1 = DZ0 + C_T;
MAGS = [[FX0+W_S/2, FY0+MAG_Y], [FX1-W_S/2, FY0+MAG_Y], [FX1-W_S/2, FY1-MAG_Y], [FX0+W_S/2, FY1-MAG_Y]];
HX0 = GCX - HK_W/2;  HX1 = GCX + HK_W/2;
SK_CLR = 0.8;   // chỉ dùng cho rãnh khung (giữ như v42)

module rr(x0,y0,x1,y1,r) { hull() for (x=[x0+r,x1-r], y=[y0+r,y1-r]) translate([x,y]) circle(r=r); }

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
    difference() {   // mặt nắp + bo cạnh trước
        union() {
            translate([0,0,DZ0]) linear_extrude(C_T-FIL+0.01) rr(LX0,LY0,LX1,LY1,LR);
            for (k=[0:3]) let(dz = FIL*(k+1)/4, i = FIL - sqrt(max(0, FIL*FIL - dz*dz)))
                translate([0,0,DZ1-FIL+FIL*k/4]) linear_extrude(FIL/4+0.01) rr(LX0+i,LY0+i,LX1-i,LY1-i,LR-i);
        }
        for (m = MAGS) translate([m[0], m[1], DZ0-1]) cylinder(d=MAG_D+MAG_CLR, h=1+MAG_H+0.05);
    }
    difference() {   // viền ôm kính, xuống sát thân máy, vát dẫn hướng phía trong
        translate([0,0,Z_SK]) linear_extrude(DZ0-Z_SK+0.01) rr(LX0,LY0,LX1,LY1,LR);
        hull() {
            translate([0,0,Z_SK-0.01]) linear_extrude(0.01) rr(IX0-LEAD,IY0-LEAD,IX1+LEAD,IY1+LEAD,IR+LEAD);
            translate([0,0,Z_SK+LEAD]) linear_extrude(DZ0) rr(IX0,IY0,IX1,IY1,IR);
        }
    }
    hull() for (s = [[HK_Z0, HK_R-HK_CH], [HK_Z0+HK_CH, HK_R], [HK_Z1-HK_CH, HK_R], [HK_Z1-0.01, HK_R-HK_CH]])   // móc: 2 đầu vuốt cong, mũi vát 2 phía
        translate([0,0,Z0+s[0]]) linear_extrude(0.01)
            polygon(concat([[HX0,LY0+0.2],[HX1,LY0+0.2]],
                [for (k=[0:12]) let(a=90*k/12) [HX1-HK_TP*(1-cos(a)), IY0+(FY0+s[1]-IY0)*sin(a)]],     // 2 đầu móc vuốt cong
                [for (k=[12:-1:0]) let(a=90*k/12) [HX0+HK_TP*(1-cos(a)), IY0+(FY0+s[1]-IY0)*sin(a)]]));
    translate([HX0,0,0]) rotate([90,0,90]) linear_extrude(HK_W) difference() {   // góc trong bo cong liền từ viền tới mặt dưới móc
        translate([IY0-0.2, Z0+HK_Z0-FR]) square([FR+0.2, FR+0.01]);
        translate([IY0+FR, Z0+HK_Z0-FR]) circle(r=FR);
    }
    translate([HX0+HK_TP,0,0]) rotate([90,0,90]) linear_extrude(HK_W-2*HK_TP)   // gân 45° đỡ gốc móc khi in
        polygon([[IY0-0.2, Z0+HK_Z1-0.01], [IY0+GUS, Z0+HK_Z1-0.01], [IY0-0.2, Z0+HK_Z1+GUS+0.2]]);
    }
    translate([GCX-NS_W/2,0,0]) rotate([90,0,90]) linear_extrude(NS_W)   // khe móng tay ẩn ở mép ngoài dưới viền trên
        polygon(concat([[LY1+1, Z_SK-1], [LY1-NS_D, Z_SK-1]], [for (i=[0:12]) let(t=i/12) [LY1-NS_D*sqrt(1-t*t), Z_SK+NS_H*t]], [[LY1+1, Z_SK+NS_H]]));
    translate([LX0-1,0,0]) rotate([90,0,90]) linear_extrude(LX1-LX0+2)   // bo cong mặt ngoài phía dưới của viền dưới
        polygon(concat([[LY0-1, Z_SK-1], [LY0+RO_D, Z_SK-1]],
            [for (i=[0:16]) let(h=RO_H*i/16) [LY0 + RO_D - RO_D*sqrt(max(0, 1-pow(1-h/RO_H,2))), Z_SK+h]], [[LY0-1, Z_SK+RO_H]]));
} }
if (PART == "lid") lid(); else frame();
