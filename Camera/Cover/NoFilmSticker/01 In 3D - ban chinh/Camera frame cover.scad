// Nắp che màn hình camera – BẢN KHUNG CHỮ U (v13 – khung dán trên kính cường lực 60 × 40, không chạm vào máy)
// Khung chữ U liền khối dán TRÊN kính cường lực (băng keo không chạm thân máy/viền), có gờ chữ T.
// Gỡ kính cường lực là gỡ hết, máy sạch nguyên.
// Nắp trượt từ trên xuống. Khoá nằm khuất dưới gờ: lò xo trong lưỡi nắp bật mấu qua răng trên vách ray.
// Răng thoải đều 2 chiều (~23° vào, ~30° ra) nên giữ được nắp khi lật máy mà tháo nhẹ tay.
// Mép dưới nắp chìa 1,5 mm có gờ phía sau để tì ngón cái đẩy lên. Nhìn từ sau: mặt nắp trơn, không khe.
// Lực đi ngang theo mặt kính nên băng keo chỉ chịu lực cắt.
// Đơn vị mm. Chọn PART rồi F6 → Export STL.
// Trục: X ngang (nhìn từ sau máy), Y hướng lên, Z hướng ra sau (0 = mặt lưng máy).

PART = "cover";   // "cover" | "frame"

/* [1. ĐO TRÊN MÁY CỦA BẠN] */
GLASS_W = 61.0;  GLASS_H = 41.0;   // kính máy (chỉ để tham khảo; nắp tính theo kính cường lực)
GP   = 0.8;                         // kính nhô ra khỏi mặt lưng
PROT = 0.4;                         // độ dày kính cường lực (kể cả lớp keo của nó)
PROT_W = 60.0;  PROT_H = 40.0;      // kích thước kính cường lực (đã đo), canh giữa trên kính máy
CARD = 35.0;                        // cạnh bìa hộp film (vuông)

/* [2. Khung] */
F_IN = 0.3;   // khung lùi vào trong mép kính cường lực
F_GAP = 0.3;  F_W = 4.0;  F_BAR = 2.0;   // bề rộng cạnh (rọc từ băng 12 mm ra 3 sợi), thanh dưới 2 mm để bìa 35 mm vừa chiều cao 40
LIP_IN = 3.0;  LIP_H = 1.6;  LIP_T = 0.9;   // gờ chữ T: chìa vào 3 mm, cách mặt kính cường lực 1,6 mm, dày 0,9

/* [3. Nắp] */
CLR = 0.15;  CLR_X = 0.3;  CLR_Z = 0.25;   // khe: trên kính / ngang / trên-dưới gờ chữ T
UP_T = 1.0;  COV_OUT = 0.5;   // nắp rộng hơn kính cường lực 0,5 mm mỗi bên
  CR = 3.0;  FIL = 0.6;
SLOT_T = 0.6;  BEAD = 0.15;  WIN_MARGIN = 0.8;  WIN_R = 1.5;

/* [4. Khoá giấu (lò xo trong lưỡi nắp)] */
BEAM_L = 13.5; BEAM_W = 1.6;  SLIT = 0.8;   // lò xo rộng 4 đường in, khe 2 đường, đầu khe bo tròn
BUMP = 0.60;   // mấu nhô khỏi mép lưỡi: ăn 0,3 mm vào răng. Lỏng → 0,70; cứng → 0,50. Lò xo dài hơn (BEAM_L) → mềm hơn
BUMP_FLAT = 0.8;  BUMP_IN = 1.6;  BUMP_LOCK = 1.00;
REC = 1.0;  LOCK_L = 1.75;   // vách ray lõm 1 mm; mặt ra của răng ~30°

/* [5. Gờ tì ngón cái ở mép dưới] */
GLEDGE = 1.5;  LEDGE_T = 1.2;   // mép dưới nắp thấp hơn mép kính cường lực 1,5 mm, gờ dày 1,2 (GLEDGE = -99 để bỏ)

$fn = 40;
GB = 12;  GCX = 26.5;  GCY = GB + 20.75;
ZG = GP + PROT;
RGL = GCX - GLASS_W/2;  RGR = GCX + GLASS_W/2;  RGB = GCY - GLASS_H/2;  RGT = GCY + GLASS_H/2;   // kính máy
PL = GCX - PROT_W/2;  PR = GCX + PROT_W/2;  PB = GCY - PROT_H/2;  PT = GCY + PROT_H/2;            // kính cường lực
Z0 = ZG;  LIP_Z0 = Z0 + LIP_H;  F_H = LIP_Z0 + LIP_T;   // khung đứng trên mặt kính cường lực
FX0 = PL + F_IN;  FX1 = PR - F_IN;  FY0 = PB + F_IN;  FY_BAR = FY0 + F_BAR;  GTOP = PT - F_IN;
EL = FX0 + F_W + F_GAP;  ER = FX1 - F_W - F_GAP;      // mốc "mép kính" cho gờ chữ T (vách ray = EL - F_GAP)
DROP = FY0 - (PB - GLEDGE);  LEDGE_Z0 = GP + 0.2;
T_Z0 = ZG + CLR;  T_Z1 = LIP_Z0 - CLR_Z;
UP_Z0 = F_H + CLR_Z;  Z_TOP = UP_Z0 + UP_T;
CX0 = PL - COV_OUT;  CX1 = PR + COV_OUT;  CY0 = FY0 - DROP;  CY1 = PT + 1.0;
CEN_X0 = EL + LIP_IN + CLR_X;  CEN_X1 = ER - LIP_IN - CLR_X;  TONG = EL - F_GAP + CLR_X;
CARD_CY = max(GCY, FY0 + F_BAR + CLR + 0.8 + CARD/2);   // bìa nhích lên nếu thanh dưới chạm khe
SLOT_W = CARD + 0.8;  SLOT_Y0 = CARD_CY - CARD/2;  WIN = CARD - 2*WIN_MARGIN;
YB = FY_BAR + CLR;
BUMP_Y = YB + 1.8;  T0 = BUMP_Y + BUMP_FLAT + 0.1 - LOCK_L*(REC-(BUMP-CLR_X))/REC;
T1 = T0 + LOCK_L;  T2 = T1 + 1.0;  T3 = T2 + 2.4;   // răng: mặt ra ~30°, đỉnh phẳng 1 mm, mặt vào ~23°

module rr(x0,y0,x1,y1,r) { hull() for (x=[x0+r,x1-r], y=[y0+r,y1-r]) translate([x,y]) circle(r=r); }
module mirror_x(m) { if (m==1) translate([2*GCX,0,0]) mirror([1,0,0]) children(); else children(); }

module cover() {
    difference() {
        union() {
            translate([CEN_X0, YB, T_Z0]) cube([CEN_X1-CEN_X0, CY1-YB, UP_Z0-T_Z0+0.01]);
            translate([TONG, YB, T_Z0]) cube([CEN_X0-TONG+0.01, CY1-YB, T_Z1-T_Z0]);
            translate([CEN_X1-0.01, YB, T_Z0]) cube([2*GCX-TONG-CEN_X1+0.01, CY1-YB, T_Z1-T_Z0]);
            translate([0,0,UP_Z0]) linear_extrude(UP_T-FIL+0.01) rr(CX0,CY0,CX1,CY1,CR);
            for (k=[0:3]) {
                dz = FIL*(k+1)/4;  i = FIL - sqrt(max(0, FIL*FIL - dz*dz));
                translate([0,0,Z_TOP-FIL+FIL*k/4]) linear_extrude(FIL/4+0.01) rr(CX0+i,CY0+i,CX1-i,CY1-i,CR-i);
            }
        }
        translate([GCX-SLOT_W/2, SLOT_Y0, T_Z0+0.6]) cube([SLOT_W, CY1-SLOT_Y0+1, SLOT_T]);                     // khe bìa
        translate([0,0,T_Z0+0.6+SLOT_T-0.01]) linear_extrude(Z_TOP) rr(GCX-WIN/2,CARD_CY-WIN/2,GCX+WIN/2,CARD_CY+WIN/2,WIN_R);  // cửa sổ
        // khe tách lò xo khỏi lưỡi (2 bên), đầu khe bo tròn
        for (m=[0,1]) mirror_x(m) translate([0,0,T_Z0-0.01]) linear_extrude(T_Z1-T_Z0+0.02) hull() {
            translate([TONG+BEAM_W, YB-1]) square([SLIT, 0.01]);
            translate([TONG+BEAM_W+SLIT/2, YB+BEAM_L-SLIT/2]) circle(d=SLIT);
        }
    }
    translate([GCX-SLOT_W/2, CY1-2.0, T_Z0+0.6+SLOT_T-BEAD]) cube([SLOT_W, 1.0, BEAD+0.01]);   // gờ chặn miệng khe bìa
    // mấu ở đầu lò xo; phần thòng dưới lưỡi chỉ nằm trong vách lõm, không chạm mép kính
    for (m=[0,1]) mirror_x(m) translate([0,0,T_Z0]) linear_extrude(T_Z1-T_Z0)
        polygon([[TONG+0.01,BUMP_Y-BUMP_IN],[TONG-BUMP,BUMP_Y],[TONG-BUMP,BUMP_Y+BUMP_FLAT],[TONG+0.01,BUMP_Y+BUMP_FLAT+BUMP_LOCK]]);
    // gờ tì ngón cái ở mép dưới (mặt sau nắp)
    if (GLEDGE > -50) translate([0,0,LEDGE_Z0]) linear_extrude(UP_Z0-LEDGE_Z0+0.01) intersection() {
        rr(CX0,CY0,CX1,CY1,CR);  translate([CX0-1,CY0-1]) square([CX1-CX0+2, LEDGE_T+1]);
    }
}
module u2d(ytop) {
    difference() {
        hull() {
            translate([FX0+2, FY0+2]) circle(r=2);  translate([FX1-2, FY0+2]) circle(r=2);
            translate([FX0, ytop-0.01]) square([FX1-FX0, 0.01]);
        }
        translate([EL-F_GAP, FY_BAR]) square([ER-EL+2*F_GAP, ytop]);
    }
}
module frame() {
    difference() {
        translate([0,0,Z0]) linear_extrude(F_H-Z0) u2d(GTOP);
        // vách ray lõm + răng khoá (2 bên)
        for (m=[0,1]) mirror_x(m) translate([0,0,Z0-0.01]) linear_extrude(LIP_Z0-Z0+0.02)
            polygon([[EL-F_GAP+0.01,FY_BAR-0.01],[EL-F_GAP-REC,FY_BAR-0.01],[EL-F_GAP-REC,T0],[EL-F_GAP,T1],[EL-F_GAP,T2],
                     [EL-F_GAP-REC,T3],[EL-F_GAP-REC,GTOP+1],[EL-F_GAP+0.01,GTOP+1]]);
    }
    translate([EL-F_GAP-0.01, FY_BAR, LIP_Z0]) cube([F_GAP+LIP_IN+0.01, GTOP-FY_BAR, F_H-LIP_Z0]);   // gờ chữ T
    translate([ER-LIP_IN, FY_BAR, LIP_Z0]) cube([F_GAP+LIP_IN+0.01, GTOP-FY_BAR, F_H-LIP_Z0]);
}
if (PART == "cover") cover(); else frame();
