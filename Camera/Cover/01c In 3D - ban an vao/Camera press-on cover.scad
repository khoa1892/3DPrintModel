// Nắp che màn hình camera – BẢN ẤN VÀO (v20 – tối ưu: lẫy không bị kéo cong, khoá to hơn, viền rộng hơn)
// Khung đế dán TRÊN kính cường lực 60 × 40 (băng keo không chạm máy). Nắp trơn ấn thẳng vào, kéo thẳng ra.
// 4 lẫy lò xo trên khung (2 ở thanh trên, 2 ở thanh dưới) nhún ngang và giữ 4 móc của nắp.
// Viền mỏng quanh nắp ôm mép kính cường lực để canh vị trí và che khung.
// Đơn vị mm. Chọn PART rồi F6 → Export STL. Trục: X ngang, Y lên, Z ra sau (0 = mặt lưng máy).
// Chưa chạy thử trong OpenSCAD: mở xong nhấn F5 kiểm tra trước khi xuất.

PART = "cover";   // "cover" | "base"
STYLE = "plain";  // "plain": nắp trơn | "film": khe bìa 35 × 35 + cửa sổ 33,4, viền bậc kiểu X-Pro3 | "xpro": ô lõm vuông kiểu X-Pro3 để dán sticker
FILM = (STYLE == "film");  XPRO = (STYLE == "xpro");

/* [1. Đo trên máy] */
GP = 0.8;  PROT = 0.4;           // kính máy nhô khỏi lưng máy, độ dày kính cường lực
PROT_W = 60;  PROT_H = 40;       // kính cường lực
PROT_R = 2.5;                     // bán kính góc kính cường lực (đo lại; mặt trong viền nắp ôm theo, hở 0,2 mm)

/* [2. Khung đế] */
F_IN = 0.3;  F_W = 4;  BAR = 3;  B_T = 1.4;  BR = 3;   // BR: bo góc ngoài khung đế
FING_L = 11;  FING_W = 0.9;  F_SLIT = 0.7;  LIP = 0.5;  LIP_Z = 1.0;  LIP_LEN = 5;   // lẫy hẹp mà cao: khó bị kéo cong lên   // lẫy lò xo (KHÔNG dán băng keo dưới lẫy)

/* [3. Nắp] */
BEZ_D = 0.3;  BEZ_W = 2;  BEZ_R = 3;          // viền bậc kiểu X-Pro3 quanh ô: rộng 2 mm, sâu 0,3 mm
XP_S = 28;  XP_R = 1.5;  XP_D = 0.7;         // ô sticker bản xpro: 28 × 28, sâu 0,7 (sticker + màng trong tuỳ chọn)
CARD = 35;  BACK = 0.6;  SLOT_T = 0.6;  FRONT = 1.0;  BEAD = 0.15;  WIN_MARGIN = 0.8;  WIN_R = 1.5;   // chỉ dùng khi FILM
D_GAP = 0.15;  C_T = FILM ? BACK+SLOT_T+FRONT : 1.8;  CR = 4;  FIL = 0.6;   // CR: bo 4 góc nắp
SK_OUT = 1.3;  SK_T = 1.0;  SK_GAP = 0.35;   // viền dày 1 mm, hở 0,3 mm với mép kính cường lực; đáy viền cách kính máy 0,35 mm
HOOK_CLR = 0.15;  HOOK_T = 1.2;  HOOK_W = 4.4;  BUMP = 0.5;  // mấu ăn 0,35 mm, mặt nhả 45°. Kéo ra ~1 N. Nhẹ hơn → 0,45; chặt hơn → 0,55

$fn = 48;
GCX = 26.5;  GCY = 32.75;
Z0 = GP + PROT;  BZ1 = Z0 + B_T;
PL = GCX - PROT_W/2;  PR = GCX + PROT_W/2;  PB = GCY - PROT_H/2;  PT = GCY + PROT_H/2;
FX0 = PL + F_IN;  FX1 = PR - F_IN;  FY0 = PB + F_IN;  FY1 = PT - F_IN;
DZ0 = BZ1 + D_GAP;  DZ1 = DZ0 + C_T;  SK_Z = GP + SK_GAP;
CX0 = PL - SK_OUT;  CX1 = PR + SK_OUT;  CY0 = PB - SK_OUT;  CY1 = PT + SK_OUT;
FINGERS = [[FX0+6, 1], [FX1-6, -1]];          // gốc lẫy, hướng
BARS = [[FY1-BAR, -1], [FY0+BAR, 1]];         // mép trong của thanh, hướng vào giữa

module rr(x0,y0,x1,y1,r) { hull() for (x=[x0+r,x1-r], y=[y0+r,y1-r]) translate([x,y]) circle(r=r); }
module along_x(x0, len) { translate([x0,0,0]) rotate([90,0,90]) linear_extrude(len) children(); }   // vẽ (y,z), đùn theo X

module base() {
    translate([0,0,Z0]) linear_extrude(B_T) intersection() { rr(FX0,FY0,FX1,FY1,BR); difference() {
        union() {
            translate([FX0, FY0]) square([F_W, FY1-FY0]);
            translate([FX1-F_W, FY0]) square([F_W, FY1-FY0]);
            translate([FX0, FY0]) square([FX1-FX0, BAR]);
            translate([FX0, FY1-BAR]) square([FX1-FX0, BAR]);
        }
        for (b = BARS, f = FINGERS) let(yin=b[0], d=b[1], r=f[0], dx=f[1], e=r+dx*FING_L) {
            translate([min(r, e+dx*F_SLIT), min(yin-d*FING_W, yin-d*(FING_W+F_SLIT))]) square([FING_L+F_SLIT, F_SLIT]);   // khe dọc lẫy
            translate([min(e, e+dx*F_SLIT), min(yin, yin-d*(FING_W+F_SLIT))-0.01]) square([F_SLIT, FING_W+F_SLIT+0.02]);  // khe đầu lẫy
        }
    } }
    for (b = BARS, f = FINGERS) let(yin=b[0], d=b[1], e=f[0]+f[1]*FING_L) along_x(min(e, e-f[1]*LIP_LEN), LIP_LEN)
        polygon([[yin-d*0.01,Z0+LIP_Z],[yin+d*LIP,Z0+LIP_Z],[yin+d*LIP,Z0+LIP_Z+0.1],[yin+d*0.2,BZ1],[yin-d*0.01,BZ1]]);   // gờ trên lẫy
}
CARD_CY = (CY0 + CY1)/2;  SLOT_W = CARD + 0.8;  SLOT_Y0 = CARD_CY - CARD/2;  WIN = CARD - 2*WIN_MARGIN;
module cover() {
    difference() {
        union() {
            translate([0,0,DZ0]) linear_extrude(C_T-FIL+0.01) rr(CX0,CY0,CX1,CY1,CR);
            for (k=[0:3]) {
                dz = FIL*(k+1)/4;  i = FIL - sqrt(max(0, FIL*FIL - dz*dz));
                translate([0,0,DZ1-FIL+FIL*k/4]) linear_extrude(FIL/4+0.01) rr(CX0+i,CY0+i,CX1-i,CY1-i,CR-i);
            }
        }
        if (FILM) {
            translate([GCX-SLOT_W/2, SLOT_Y0, DZ0+BACK]) cube([SLOT_W, CY1-SLOT_Y0+1, SLOT_T]);                    // khe bìa, mở ở mép trên
            translate([0,0,DZ0+BACK+SLOT_T-0.01]) linear_extrude(FRONT+1) rr(GCX-WIN/2,CARD_CY-WIN/2,GCX+WIN/2,CARD_CY+WIN/2,WIN_R);   // cửa sổ
            translate([0,0,DZ1-BEZ_D]) linear_extrude(1) rr(GCX-WIN/2-BEZ_W,CARD_CY-WIN/2-BEZ_W,GCX+WIN/2+BEZ_W,CARD_CY+WIN/2+BEZ_W,BEZ_R);   // viền bậc
        }
        if (XPRO) {
            translate([0,0,DZ1-XP_D]) linear_extrude(1) rr(GCX-XP_S/2,CARD_CY-XP_S/2,GCX+XP_S/2,CARD_CY+XP_S/2,XP_R);                         // ô sticker
            translate([0,0,DZ1-BEZ_D]) linear_extrude(1) rr(GCX-XP_S/2-BEZ_W,CARD_CY-XP_S/2-BEZ_W,GCX+XP_S/2+BEZ_W,CARD_CY+XP_S/2+BEZ_W,BEZ_R);   // viền bậc
        }
    }
    if (FILM) translate([GCX-SLOT_W/2, CY1-2, DZ0+BACK+SLOT_T-BEAD]) cube([SLOT_W, 1, BEAD+0.01]);   // gờ chặn miệng khe
    translate([0,0,SK_Z]) linear_extrude(DZ0-SK_Z+0.01) difference() {     // viền
        rr(CX0,CY0,CX1,CY1,CR);
        rr(PL-(SK_OUT-SK_T),PB-(SK_OUT-SK_T),PR+(SK_OUT-SK_T),PT+(SK_OUT-SK_T),PROT_R+SK_OUT-SK_T);
    }
    for (b = BARS, f = FINGERS) let(yin=b[0], d=b[1], e=f[0]+f[1]*FING_L, yh1=yin+d*(LIP+HOOK_CLR)) along_x(min(e-f[1]*0.3, e-f[1]*(0.3+HOOK_W)), HOOK_W) {
        translate([min(yh1, yh1+d*HOOK_T), Z0+0.15]) square([HOOK_T, DZ0-Z0-0.15+0.01]);
        polygon([[yh1+d*0.01,Z0+0.15],[yh1-d*BUMP,Z0+0.5],[yh1-d*BUMP,Z0+0.55],[yh1+d*0.01,Z0+0.55+BUMP]]);
    }
}
if (PART == "cover") cover(); else base();
