// Nắp che màn hình camera – BẢN KHUNG CHỮ U (v5 – khoá lò xo ngang, chi tiết in được)
// Khung chữ U liền khối dán quanh kính (trên viền đen của máy), có gờ chữ T; vách ray có răng khoá.
// Nắp trượt từ trên xuống, lưỡi nắp luồn dưới gờ khung, 2 lò xo ngang trên lưỡi nắp bật mấu qua răng khoá ("tách").
// Lực khoá/nhả đi ngang theo mặt dán (lực cắt), không kéo khung bật khỏi máy.
// Ô cửa sổ vuông cho bìa hộp film 35 × 35 mm.
// Đơn vị mm. Chọn PART rồi F6 → Export STL.
// Trục: X ngang (nhìn từ sau máy), Y hướng lên, Z hướng ra sau (0 = mặt lưng máy).

PART = "cover";   // "cover" | "frame"

/* [1. ĐO TRÊN MÁY CỦA BẠN] */
GLASS_W = 56.0;  GLASS_H = 45.0;   // kích thước ngoài của kính (kể cả viền đen)
GP   = 0.8;                         // kính nhô ra khỏi mặt lưng
PROT = 0.4;                         // độ dày kính cường lực bảo vệ (0 nếu không dán)
CARD = 35.0;                        // cạnh bìa hộp film (vuông)

/* [2. Khung] */
F_GAP = 0.3;  F_W = 2.5;  F_BAR = 3.0;  F_H = 3.3;    // hở với kính, bề rộng cạnh, thanh dưới, chiều cao
LIP_IN = 3.0;  LIP_Z0 = 2.4;                           // gờ chìa vào trên mép kính 3 mm (che ~0,4 mm mép màn hình)

/* [3. Nắp] */
CLR = 0.15;  UP_T = 1.0;  COV_OUT = 0.3;  CR = 3.0;  FIL = 0.6;
SLOT_T = 0.6;  BEAD = 0.15;  WIN_MARGIN = 0.8;  WIN_R = 1.5;   // BEAD: gờ chặn miệng khe bìa

/* [4. Khoá lò xo ngang] */
BEAM_L = 9.5;  BEAM_W = 1.6;  SLIT = 0.8;   // lò xo rộng 4 đường in, khe 2 đường, đầu khe bo tròn
BUMP = 0.65;   // mấu nhô khỏi mép lưỡi: ăn 0,5 mm vào răng. Khoá cứng → 0,55; lỏng → 0,75
BUMP_FLAT = 0.8;  BUMP_IN = 1.6;  BUMP_LOCK = 0.55;  BUMP_Z0 = 0.55;   // đỉnh mấu phẳng 0,8; mấu cao 1,7 mm
REC = 1.0;  REC_Z0 = 0.4;   // vách ray lõm 1 mm cho mấu chạy tự do, chừa đáy 0,4 mm

$fn = 40;
GB = 12;  GCX = 26.5;  GCY = GB + 20.75;
ZG = GP + PROT;
EL = GCX - GLASS_W/2;  ER = GCX + GLASS_W/2;  GBOT = GCY - GLASS_H/2;  GTOP = GCY + GLASS_H/2;
FX0 = EL - F_GAP - F_W;  FX1 = ER + F_GAP + F_W;  FY0 = GBOT - F_GAP - F_BAR;  FY_BAR = GBOT - F_GAP;
T_Z0 = ZG + CLR;  T_Z1 = LIP_Z0 - CLR;
UP_Z0 = F_H + CLR;  Z_TOP = UP_Z0 + UP_T;
CX0 = FX0 - COV_OUT;  CX1 = FX1 + COV_OUT;  CY0 = FY0;  CY1 = GTOP + 1.5;
CEN_X0 = EL + LIP_IN + CLR;  CEN_X1 = ER - LIP_IN - CLR;  TONG = EL - F_GAP + CLR;
SLOT_W = CARD + 0.8;  SLOT_Y0 = GCY - CARD/2;  WIN = CARD - 2*WIN_MARGIN;
YB = FY_BAR + CLR;
BUMP_Y = YB + 1.8;  T0 = BUMP_Y + BUMP_FLAT - 0.85*(BUMP-CLR)/REC + 0.1;
T1 = T0 + 0.85;  T2 = T1 + 1.0;  T3 = T2 + 2.4;   // răng: mặt khoá ~50°, đỉnh phẳng 1 mm, mặt vào ~23°

module mirror_x(m) { if (m==1) translate([2*GCX,0,0]) mirror([1,0,0]) children(); else children(); }
module rr(x0,y0,x1,y1,r) { hull() for (x=[x0+r,x1-r], y=[y0+r,y1-r]) translate([x,y]) circle(r=r); }

module cover() {
    difference() {
        union() {
            // tấm giữa (giữa 2 gờ) + 2 lưỡi luồn dưới gờ
            translate([CEN_X0, YB, T_Z0]) cube([CEN_X1-CEN_X0, CY1-YB, UP_Z0-T_Z0+0.01]);
            translate([TONG, YB, T_Z0]) cube([CEN_X0-TONG+0.01, CY1-YB, T_Z1-T_Z0]);
            translate([CEN_X1-0.01, YB, T_Z0]) cube([2*GCX-TONG-CEN_X1+0.01, CY1-YB, T_Z1-T_Z0]);
            // tấm trên phủ cả khung, mép trước bo tròn
            translate([0,0,UP_Z0]) linear_extrude(UP_T-FIL+0.01) rr(CX0,CY0,CX1,CY1,CR);
            for (k=[0:3]) {
                dz = FIL*(k+1)/4;  i = FIL - sqrt(max(0, FIL*FIL - dz*dz));
                translate([0,0,Z_TOP-FIL+FIL*k/4]) linear_extrude(FIL/4+0.01) rr(CX0+i,CY0+i,CX1-i,CY1-i,CR-i);
            }
        }
        // khe bìa hộp, mở ở mép trên
        translate([GCX-SLOT_W/2, SLOT_Y0, T_Z0+0.6]) cube([SLOT_W, CY1-SLOT_Y0+1, SLOT_T]);
        // ô cửa sổ vuông
        translate([0,0,T_Z0+0.6+SLOT_T-0.01]) linear_extrude(Z_TOP) rr(GCX-WIN/2,GCY-WIN/2,GCX+WIN/2,GCY+WIN/2,WIN_R);
        // khe tách lò xo khỏi lưỡi (2 bên)
        for (m=[0,1]) mirror_x(m) translate([0,0,T_Z0-0.01]) linear_extrude(T_Z1-T_Z0+0.02) hull() {
            translate([TONG+BEAM_W, YB-1]) square([SLIT, 0.01]);
            translate([TONG+BEAM_W+SLIT/2, YB+BEAM_L-SLIT/2]) circle(d=SLIT);
        }
    }
    // mấu ở đầu lò xo
    for (m=[0,1]) mirror_x(m) translate([0,0,BUMP_Z0]) linear_extrude(T_Z1-BUMP_Z0)
        polygon([[TONG+0.01,BUMP_Y-BUMP_IN],[TONG-BUMP,BUMP_Y],[TONG-BUMP,BUMP_Y+BUMP_FLAT],[TONG+0.01,BUMP_Y+BUMP_FLAT+BUMP_LOCK]]);
    // gờ chặn ở miệng khe bìa (bìa ấn qua được, không tự tuột)
    translate([GCX-SLOT_W/2, CY1-2.0, T_Z0+0.6+SLOT_T-BEAD]) cube([SLOT_W, 1.0, BEAD+0.01]);
}
module frame() {
    difference() {
        linear_extrude(F_H) hull() {
            translate([FX0+2, FY0+2]) circle(r=2);  translate([FX1-2, FY0+2]) circle(r=2);
            translate([FX0, GTOP-0.01]) square([FX1-FX0, 0.01]);
        }
        translate([EL-F_GAP, FY_BAR, -1]) cube([ER-EL+2*F_GAP, GTOP-FY_BAR+1, F_H+2]);   // lỗ cho kính
        // vách ray lõm + răng khoá (2 bên), từ mặt kính bảo vệ tới đáy gờ chữ T
        for (m=[0,1]) mirror_x(m) translate([0,0,REC_Z0]) linear_extrude(LIP_Z0-REC_Z0+0.01)
            polygon([[EL-F_GAP+0.01,FY_BAR-0.01],[EL-F_GAP-REC,FY_BAR-0.01],[EL-F_GAP-REC,T0],[EL-F_GAP,T1],[EL-F_GAP,T2],
                     [EL-F_GAP-REC,T3],[EL-F_GAP-REC,GTOP+1],[EL-F_GAP+0.01,GTOP+1]]);
    }
    // gờ chữ T chìa vào trên mép kính
    translate([EL-F_GAP-0.01, FY_BAR, LIP_Z0]) cube([F_GAP+LIP_IN+0.01, GTOP-FY_BAR, F_H-LIP_Z0]);
    translate([ER-LIP_IN, FY_BAR, LIP_Z0]) cube([F_GAP+LIP_IN+0.01, GTOP-FY_BAR, F_H-LIP_Z0]);
}
if (PART == "cover") cover(); else frame();
