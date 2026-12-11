// Galaxy S20 windshield mount (comma-style), small version with Noctua NF-A4x20 PWM fan
// Coordinates (assembly): X = car right (driver view), Y = toward road, Z = up.
// Phone stands vertical, landscape, power button up, rear camera looks at the road.
// Phone back face at Y=0, phone bottom edge at Z=0 (clamped).
//
// Clamp: a separate lower jaw is pulled up by two printed M8 screws that run in threads printed in the holder.
// Rail mount to the glass base: two side rails + center rib, tapered, stops against the end wall of the base.
// part = "assembly" | "holder" | "jaw" | "screws" | "buckle" | "base" | "mount_only"
//      | "print_holder" | "print_jaw" | "print_screw" | "print_buckle" | "print_base"
//      | "jaw_plus" | "print_jaw_plus"  (S20+ jaw)
part = "assembly";

/* [Windshield] */
glass_angle = 25;          // windshield angle from horizontal (deg). Buckle groups: 25 / 30 / 35
holder_angle = 25;         // the holder is made for this angle and is the same for every car;
                           // the buckle takes the difference glass_angle - holder_angle as a wedge

/* [Phone: Galaxy S20] */
pL = 151.7; pW = 69.1; pT = 7.9;
phone_x = 95;              // holder center measured from the camera end of the phone
cam_x0 = 7.5; cam_x1 = 41; // camera module span from camera end (landscape)
cam_z0 = 7;   cam_z1 = 24; // camera module span from top edge
cam_bump = 1.4;            // camera module height above the phone back
// Camera stop: a block on the plate face at the camera-side edge (-X), in the phone/plate gap.
// It clears the phone back by cs_clear and catches the camera module (overlap cam_bump - cs_clear)
// before the module can slide in behind the plate.
cs_w = 4; cs_clear = 1.7;  // stop sticks out of the plate face by y_pf - cs_clear = 1.3 (was 2.8, cut by 1.5)
cs_zc = 13; cs_len = 5;    // stop centred 13 mm below the phone top edge, 5 mm long in total

/* [Fan screws] */
hole_d = 3.5;              // M3 clearance holes
nut_af = 5.7;              // M3 nut pocket across flats (+clearance)

/* [Plate & fan] */
gap     = 3;               // phone back -> plate front: side exit for the fan air
plate_t = 5;               // 5 -> 4 -> 5: the plate bent at 4 (fan bolts M3x25 still end at the plate front face)
plate_w = 56;              // 80 -> 56 -> 50 -> 56: the plate bent at 50; side ribs 3.5 -> 6.5 deep
arm_w   = 36;              // width of the arm where it leaves the top block (62 -> 44 -> 36)
// Noctua NF-A4x20 PWM: 40x40x20, mounting holes 32x32
fan = 40; fan_depth = 20; fan_pitch = 32;
fan_open = 36;             // 36 (not 37): leaves 1.3 mm between the opening and the nut pockets
fan_zc = 38;               // fan center height
rail_top = 5.5;            // top of the beam (7 -> 5.5): with jaw_h 9.5 the beam starts 0.5 higher, so the thread stays 7.35 mm

/* [Grooves (same profile as s20_jaw_11.75mm)] */
gr_R = 4.06;
gr_depth = 1.75;
jaw_h = 9.5;               // lower jaw height (15 -> 11 -> 10 -> 9.5): small version builds the 0.5 jaw lift in here, so the flange-to-holder gap stays the proven 0.9
jaw_lip_cut = 0.6;         // jaw top (the lips beside the phone groove) this much lower than gr_depth (0.1 -> 0.6: lip 1.15, wall ~46 deg at the top)
jaw_gr_dy = 0.4;           // jaw groove moved this much toward the plate (+Y) (0.2 -> 0.4)
jaw_gr_dz = 0.1;           // jaw groove cut this much deeper (-Z), same radius (0.05 -> 0.1)
jaw_w = 46;                // 52 -> 46 (plate is 50 wide)

/* [S20+ jaw] */
// The holder holds the phone by its top edge, so the taller S20+ (73.7 x 7.8) sits plus_dz lower.
// Only the jaw changes: groove and front lip plus_dz lower; flange, screw holes, flange-to-holder gap and the
// wall against the plate front face (d) stay as for the S20.
plus_pW = 73.7; plus_pT = 7.8;
plus_dz = plus_pW - pW;    // 4.6

/* [Screw clamp] */
th_d = 8; th_p = 1.75; th_h = 0.8;   // printed thread: M8 x 1.75, depth 0.8 = same tooth as the working M10 (engagement th_h - th_c = 0.5). 1.25 / 0.6 left only 0.3 engagement and the screw skipped; ~4.2 turns in the beam
th_c = 0.30;               // radial clearance of the printed thread in the holder (0.35 -> 0.30: hole 0.1 smaller in diameter)
jaw_hole_c = 0.2;          // radial clearance of the plain screw hole in the jaw (0.5 let the jaw shift back and forth)
jaw_back_dy = 0.02;        // jaw front block back face (against the plate front face) made this much thicker toward the plate (+Y): closes the small gap seen on the print
jaw_lift = 0;              // small version: 0 (jaw_h already 0.5 lower, holder made to match)
                           // s20_small_jaw_low.stl / s20_small_jaw_plus_low.stl: jaw_lift = 0.1 (phone contact 0.1 lower, room for an anti-slip sticker),
                           // made with -D jaw_lift=0.1 and part = "print_jaw" / "print_jaw_plus"
scr_dx = 15;               // screws at +-scr_dx (16 -> 15)
flange_h = 5;              // jaw flange under the beam (8 -> 6 -> 5)
jaw_reserve = 0.9;         // gap left between jaw flange and holder when the phone is clamped (0.4 bottomed out before the phone was tight)
knob_d = 16; knob_h = 7;   // (22 x 12 -> 17 x 8 -> 14 x 7 -> 16 x 7: 14 was too small to turn)
knob_n = 11;               // grip lobes around the knob (12 at 17 mm, 10 at 14 mm)
knob_cb = 2; knob_ct = 1;  // knob chamfers: hand side (bed side when printing) / jaw side
top_contact_x0 = -10;      // top groove contacts the phone only for X > this (button relief on the left)
btn_relief = 1.5;

/* [Rail mount] (frame: x lateral, y down the glass = insert direction, z toward glass; base floor z=0) */
taper = 5;                 // rail taper per side (deg): loose entry, snug only at the end
fit = 0;                   // side clearance of the buckle when it sits against the end wall (smaller = tighter; 0.1 was loose, -0.35 too tight)
base_tight = 0.1;          // base slot made this much narrower per side than nominal (fit 0 was still slightly loose)
rw = 16.9;                 // slot half width at the rail entry (y = rail_y0)
rv = 2.5;                  // wing vertical edge height
rs = 3.2;                  // 45 deg slope run under the rail lips
bk_bot = -10;              // buckle bottom face (joins the holder foot); top face is z=0
rail_h = 8; rail_out = 21;
bp_w = 44; bp_t = 3;       // base plate (glass face at z = bp_t)
bp_y0 = -20; bp_y1 = 28;   // glass plate 48 long (back to the original glass area); the rail block stays 40 (rb_y0..rb_y1)
rail_y0 = -14;             // rail entry end (-20 -> -14)
bk_front = 21;             // (23 -> 21: buckle 43 -> 35 long) buckle front face = end wall of the base (seated position, buckle fills the slot)
rb_y0 = rail_y0 - 2; rb_y1 = bk_front + 3;   // rail block outline: 2 mm before the rail entry, 3 mm end wall
rib_w = 4; rib_h = 2;      // center guide rib on the base (clearance fit)
foot_w = 24; foot_t = 6; foot_y0 = rail_y0;   // foot spans the whole (shorter) buckle
// Buckle-to-foot joint: dovetail tongue under the buckle, pressed into a dovetail slot in the foot.
// The slot runs along X (vertical when the holder prints on its side), closed at -X (the stop), open at +X.
// Both taper along X, so the tongue slides in freely and only gets tight over the last few mm.
dv_yc = (foot_y0 + bk_front)/2;   // slot centre (rail frame y): middle of the foot
dv_w  = 9;                 // slot half width at the foot face, at the closed end (~6 mm walls in the 35 mm foot)
dv_d  = 3.5;               // slot depth into the foot
dv_a  = 30;                // dovetail flank angle from vertical (buckle prints it pointing up: < 45 deg)
dv_t  = 1;                 // taper per side along X (deg)
dv_i  = 0.05;              // interference per side when fully pressed in (larger = tighter); the pin does the locking
// Lock pin: a piece of 1.75 mm filament pushed along Y through the foot and the tongue once the buckle is seated.
pin_d = 1.9;               // hole diameter (teardrop, so it prints without support in both parts)
pin_x = 0;                 // rail frame x of the pin (middle of the tongue)
pin_z = bk_bot - 1.65;     // middle of the tongue depth
dv_c  = 0.2;               // clearance between tongue tip and slot floor (buckle face sits on the foot)
dv_x0 = -10; dv_x1 = 10;   // tongue ends; dv_x0 is also the closed end of the slot

$fn = 72;
eps = 0.01;

// ---------- derived ----------
yc     = -pT/2;
y_pf   = gap;
y_pb   = gap + plate_t;
y_bf   = -9.45;            // front face of top block and jaw
// screws pulled toward the plate: 2 mm wall to the plate front face, 2.2 mm wall to the back of the beam
y_scr  = y_pf + 2 + th_d/2 + th_c;
y_rb   = y_scr + th_d/2 + th_c + 2.2;   // back of the beam (8.8 mm behind the plate, was 13)
beam_bev = 2;              // 45 deg bevel on the top back edge of the beam
z_jb   = gr_depth - jaw_h;
plate_bot = z_jb + flange_h + jaw_reserve;
top_h  = 74;               // 75 -> 74: 4.9 mm of top block above the phone (narrower span)
My = 0; Mz = top_h + 17;   // rail frame origin in assembly coords (19 -> 17: top block corner still ~3 mm clear of the base when sliding in)
scr_len = flange_h + jaw_reserve + (rail_top - plate_bot) - 0.8;
stop_y = bk_front;         // end wall of the base slot
function wy(y) = rw - (y - rail_y0) * tan(taper);

// Wedge buckle: the holder frame is the rail frame of a holder_angle glass. The glass (rail) frame is the
// holder frame turned by wedge_a about a hinge line along X on the foot face. The hinge sits inside the buckle,
// so the thin end comes closer to the base by as much as the thick end grows (hinge in the middle), but by no
// more than wedge_lift: the foot face is only 2 mm below the rail block at holder_angle, and the rail block
// covers the whole buckle length. 30 deg: hinge in the middle (1.5 / 1.5), 35 deg: thin end 1.5, thick end 4.4.
wedge_a = glass_angle - holder_angle;
wedge_lift = 1.5;          // most the thin end may come up: 2 mm gap to the rail block at holder_angle, 2 - wedge_lift left (1 -> 1.5: thick end 0.5 lower)
wedge_l = (wedge_a == 0) ? 0 : min(wedge_lift, (bk_front - foot_y0)/2 * abs(sin(wedge_a)));   // thin end lift used
wedge_p = [0, (wedge_a >= 0 ? bk_front : foot_y0) - (wedge_a == 0 ? 0 : wedge_l / sin(wedge_a)), bk_bot];
module to_holder() translate(wedge_p) rotate([wedge_a, 0, 0]) translate(-wedge_p) children();   // holder frame -> rail frame
module holderframe() translate([0, My, Mz]) rotate([-holder_angle, 0, 0]) children();
module glassframe() holderframe() translate(wedge_p) rotate([-wedge_a, 0, 0]) translate(-wedge_p) children();

module yz_cyl(r, y0, y1, fn=$fn) translate([0, y1, 0]) rotate([90,0,0]) cylinder(r=r, h=y1-y0, $fn=fn);
module x_cyl(r, x0, x1) translate([x0,0,0]) rotate([0,90,0]) cylinder(r=r, h=x1-x0);
module along_y(y0, y1) translate([0, y1, 0]) rotate([90,0,0]) linear_extrude(y1-y0) children();   // 2D = (x, z)
module along_x(x0, x1) translate([x0, 0, 0]) rotate([90,0,90]) linear_extrude(x1-x0) children();   // 2D = (y, z)

// box with all 12 edges chamfered by c (c = 0: plain box)
module cbox(p0, p1, c) {
  s = p1 - p0;
  if (c <= 0) translate(p0) cube(s);
  else translate(p0) hull() {
    translate([c,c,0]) cube([s.x-2*c, s.y-2*c, s.z]);
    translate([c,0,c]) cube([s.x-2*c, s.y, s.z-2*c]);
    translate([0,c,c]) cube([s.x, s.y-2*c, s.z-2*c]);
  }
}

ch  = 1.0;                 // edge chamfer of holder, jaw and buckle end
hw  = plate_w/2;
rib_in = fan/2 + 0.5;      // side ribs start just outside the fan
rib_land = 1;              // flat left on the back of the rib (so it does not end in a knife edge)
rib_d  = hw - rib_land - rib_in; // rib depth behind the plate = its width, so the inner face is 45 deg
rib_cut = 1;               // rib tip cut off square: rib 1 shallower, flat back face rib_land + rib_cut = 2 wide (no 45 deg chamfer)
rib_back = y_pb + rib_d - rib_cut;  // back face of the rib

// wing/neck cross-section (x, z) for half width w, down to zb
// The section is a T (wing + neck), so it is built from two convex parts; hull() of the whole T would fill the notch.
// c = extra clearance of the slot on the vertical wing wall and the neck only (slopes + floor are the contact faces).
// dw = how much narrower the body is than the slot (buckle: fit), i.e. the clearance on the 45 deg slopes.
function wing_pts(w, c) = [[-(w+c),0],[w+c,0],[w+c,-rv+c],[w-rs,-rv-rs],[-(w-rs),-rv-rs],[-(w+c),-rv+c]];
function neck_pts(w, zb, c) = [[-(w-rs+c),0],[w-rs+c,0],[w-rs+c,zb],[-(w-rs+c),zb]];
module slice(y, pts, inset=0) translate([0, y, 0]) rotate([90,0,0]) linear_extrude(eps) offset(delta=-inset) polygon(pts);
// rc = 45 deg chamfer around the y0 end face only (the end that stays outside the base)
module taper_body(y0, y1, zb, c=0, dw=0, rc=0) {
  w0 = wy(y0+eps) - dw; w1 = wy(y1) - dw; wr = wy(y0+rc+eps) - dw;
  hull() { slice(y0+eps, wing_pts(w0, c), rc); slice(y0+rc+eps, wing_pts(wr, c)); slice(y1, wing_pts(w1, c)); }
  hull() { slice(y0+eps, neck_pts(w0, zb, c), rc); slice(y0+rc+eps, neck_pts(wr, zb, c)); slice(y1, neck_pts(w1, zb, c)); }
}

module foot() cbox([-foot_w/2, foot_y0, bk_bot-foot_t], [foot_w/2, bk_front, bk_bot], ch);

// dovetail between x0 and x1 (rail frame): half width at the foot face = dv_w + (x-dv_x0)*tan(dv_t) + dw,
// from z_top down to bk_bot-d (flanks widen with depth at dv_a).
// The section is not convex (undercut at bk_bot), so the neck above bk_bot and the trapezoid below are hulled separately.
function dv_hw(x, dw) = dv_w + (x - dv_x0) * tan(dv_t) + dw;
// pin hole along Y (rail frame); tip = direction of the teardrop point in (x, z) = "up" when that part is printed
module pin_hole(tip) translate([pin_x, 0, pin_z]) along_y(-60, 60)
  hull() { circle(d=pin_d, $fn=24); translate(tip * pin_d/2 * sqrt(2)) square(0.01, center=true); }

module dovetail(x0, x1, d, dw, z_top) {
  hull() for (x=[x0, x1]) translate([x,0,0]) along_x(0, eps) let(h = dv_hw(x, dw))
    polygon([[dv_yc-h, z_top], [dv_yc+h, z_top], [dv_yc+h, bk_bot-eps], [dv_yc-h, bk_bot-eps]]);
  hull() for (x=[x0, x1]) translate([x,0,0]) along_x(0, eps) let(h = dv_hw(x, dw), hb = h + d*tan(dv_a))
    polygon([[dv_yc-h, bk_bot], [dv_yc+h, bk_bot], [dv_yc+hb, bk_bot-d], [dv_yc-hb, bk_bot-d]]);
}

// ---------- printed thread (screw clamp) ----------
// Trapezoid with 45 deg flanks. t = position within one pitch (0..1) -> height 0..1
function th_prof(t) = let(a = th_h/th_p, f = (1 - 2*a)/2)
  t < a ? t/a : t < a+f ? 1 : t < 2*a+f ? 1 - (t-a-f)/a : 0;
// right-hand thread, z = 0..len, c = radial clearance (for the hole)
module thread(len, c=0) {
  n = 72; turns = len/th_p;
  linear_extrude(height=len, twist=-360*turns, slices=ceil(turns*n), convexity=10)
    polygon([for (i=[0:n-1]) let(t=i/n, r = th_d/2 - th_h + th_h*th_prof(t) + c) [r*cos(360*t), r*sin(360*t)]]);
}
// threaded hole. The holder prints with +X up, so the thread is left out on the +X side of the hole (no hanging ridges).
module thread_hole(len) {
  thread(len, th_c);
  linear_extrude(len) polygon(concat([[0,0]], [for (a=[-50:5:50]) (th_d/2+th_c)*[cos(a), sin(a)]]));
}

// ---------- holder ----------
module holder() {
  difference() {
    union() {
      cbox([-hw, y_pf, plate_bot], [hw, y_pb, top_h], ch);              // plate
      cbox([-hw, y_pf, plate_bot], [hw, y_rb, rail_top], ch);           // beam along the bottom
      cbox([-hw, y_bf, pW-gr_depth], [hw, y_pb, top_h], ch);            // top block
      // camera stop (its -X face is on the bed when printing)
      translate([-hw, cs_clear, pW-cs_zc-cs_len/2]) cube([cs_w, y_pf-cs_clear+1, cs_len]);
      // side ribs behind the plate, beside the fan: they carry the bending across the fan opening.
      // Triangular, so the upper one (+X when printing) grows at 45 deg from the plate without support.
      // They start inside the beam and run out into the plate at 45 deg below the chamfered top edge,
      // so no rib corner sticks out past the chamfers of the beam and the top of the plate.
      for (sx=[-1,1]) hull() {
        translate([0, 0, rail_top-1]) linear_extrude(top_h-ch-(rib_back-y_pb)-(rail_top-1)) polygon([
          [sx*hw, y_pb-1], [sx*hw, rib_back], [sx*(rib_in+rib_back-y_pb), rib_back], [sx*rib_in, y_pb], [sx*rib_in, y_pb-1]]);
        translate([0, 0, top_h-ch-eps]) linear_extrude(eps) polygon([
          [sx*hw, y_pb-1], [sx*hw, y_pb], [sx*rib_in, y_pb], [sx*rib_in, y_pb-1]]);
      }
      hull() {                                                          // arm
        cbox([-arm_w/2, y_bf, top_h-3], [arm_w/2, y_pb, top_h], ch);
        holderframe() foot();
      }
    }
    // bevel on the top back edge of the beam
    along_x(-hw-1, hw+1) polygon([[y_rb-beam_bev, rail_top+eps], [y_rb+eps, rail_top+eps], [y_rb+eps, rail_top-beam_bev]]);
    // dovetail slot for the buckle: closed at -X, open through everything on the +X side (up when printing)
    holderframe() dovetail(dv_x0, 80, dv_d, 0, bk_bot+1);
    holderframe() pin_hole([1, 0]);                                     // holder prints with +X up
    // top groove (contact zone) + raised groove for button relief, 45 deg transition (prints without support)
    translate([0, yc, pW-gr_R]) x_cyl(gr_R, -plate_w, plate_w);
    hull() {
      translate([0, yc, pW-gr_R+btn_relief]) x_cyl(gr_R, -plate_w, top_contact_x0-btn_relief);
      translate([0, yc, pW-gr_R]) x_cyl(gr_R, top_contact_x0-eps, top_contact_x0);
    }
    // printed threads for the jaw screws
    for (sx=[-1,1]) translate([sx*scr_dx, y_scr, plate_bot-1]) thread_hole(rail_top-plate_bot+2);
    // fan opening (round)
    translate([0, 0, fan_zc]) yz_cyl(fan_open/2, y_pf-1, y_pb+1, 160);
    // fan screws + nut pockets on the phone side
    for (sx=[-1,1], sz=[-1,1]) translate([sx*fan_pitch/2, 0, fan_zc+sz*fan_pitch/2]) {
      yz_cyl(hole_d/2, y_pf-1, y_pb+1);
      yz_cyl(nut_af/sqrt(3)+0.05, y_pf-1, y_pf+2.6, 6);
    }
  }
}

// ---------- jaw (clamped position) ----------
// dz = how much lower the phone bottom sits (S20: 0, S20+: plus_dz), t = phone thickness
module jaw(dz=0, t=pT) {
  lip  = z_jb+jaw_h-jaw_lip_cut;               // lip top for the S20
  y_gb = -t/2+jaw_gr_dy+gr_R;                  // back edge of the groove
  difference() {
    union() {
      cbox([-jaw_w/2, y_bf, z_jb+jaw_lift], [jaw_w/2, y_pf+jaw_back_dy, lip-dz], ch);
      // S20+: wall behind the phone (d) kept at the S20 height, so it still rides on the plate front face
      if (dz > 0) cbox([-jaw_w/2, y_gb, z_jb+jaw_lift], [jaw_w/2, y_pf+jaw_back_dy, lip], ch);
      // S20+: flange starts behind the groove, so under the phone the lips match the S20 jaw (only lower)
      cbox([-jaw_w/2, dz > 0 ? y_gb : y_bf+3, z_jb+jaw_lift], [jaw_w/2, y_rb, z_jb+jaw_lift+flange_h], ch);
    }
    translate([0, -t/2+jaw_gr_dy, gr_R-jaw_gr_dz-dz]) x_cyl(gr_R, -jaw_w, jaw_w);
    for (sx=[-1,1]) translate([sx*scr_dx, y_scr, z_jb+jaw_lift-1]) cylinder(d=th_d+2*jaw_hole_c, h=flange_h+2);
    // S20 only: the S20+ front face is too low for the text (lettering would be under 2.5 mm)
    if (dz == 0) translate([0, y_bf+0.6, z_jb+jaw_lift+jaw_h/2-1.2]) rotate([90,0,0])
      linear_extrude(1) text("npilot", size=5, font="Liberation Sans:style=Bold", halign="center", valign="center");
  }
}

// ---------- screw (screw clamp; knob at z = 0..knob_h, thread above) ----------
module screw() {
  tip = 1.7;
  // knob: knob_n rounded lobes (no sharp edges), chamfered top and bottom
  intersection() {
    linear_extrude(knob_h) offset(r=1.2) offset(r=-2.4) offset(r=1.2) difference() {
      circle(d=knob_d);
      for (i=[0:knob_n-1]) rotate(i*360/knob_n) translate([knob_d/2+1.3, 0]) circle(d=4.6, $fn=48);
    }
    union() {
      cylinder(d1=knob_d-2*knob_cb, d2=knob_d, h=knob_cb);
      translate([0,0,knob_cb-eps]) cylinder(d=knob_d, h=knob_h-knob_cb-knob_ct+2*eps);
      translate([0,0,knob_h-knob_ct]) cylinder(d1=knob_d, d2=knob_d-2*knob_ct, h=knob_ct);
    }
  }
  translate([0, 0, knob_h]) intersection() {
    thread(scr_len);
    union() {
      cylinder(d=th_d+1, h=scr_len-tip);
      translate([0, 0, scr_len-tip]) cylinder(d1=th_d+1, d2=th_d+1-2*tip, h=tip);
    }
  }
}
// both screws in the clamped position, turned so that their thread lines up with the thread in the holder
module screws() for (sx=[-1,1]) translate([sx*scr_dx, y_scr, z_jb+jaw_lift-knob_h])
  rotate(360*(z_jb+jaw_lift-(plate_bot-1))/th_p) screw();

// bottom face of the buckle body (thin slab), the footprint the holder foot sits against
module buckle_floor() intersection() {
  taper_body(rail_y0, bk_front, bk_bot, 0, fit, ch);
  translate([-50, rail_y0 - 1, bk_bot]) cube([100, bk_front - rail_y0 + 2, eps]);
}

// ---------- buckle (rail frame, seated against the end wall) ----------
// Separate part: printed top face down, so the rail faces come out clean (no support marks).
// Pressed onto the holder foot with the dovetail tongue: slid in from the +X side up to the closed end of the slot,
// then locked with a filament pin. Only the rear end face (outside the base) is chamfered; rail, top, front and
// bottom faces and the tongue are left sharp because they are the mating faces.
module buckle() {
  difference() {
    union() {
      // body + wedge from the buckle bottom (rail frame) to the holder foot face (holder frame), same footprint,
      // trimmed to the foot face (near the thin end the foot face is above the buckle bottom)
      intersection() {
        union() {
          taper_body(rail_y0, bk_front, bk_bot, 0, fit, ch);
          if (wedge_a != 0) hull() { buckle_floor(); to_holder() buckle_floor(); }
        }
        if (wedge_a != 0) to_holder() translate([-100, -100, bk_bot]) cube([200, 200, 100]);
      }
      to_holder() dovetail(dv_x0, dv_x1, dv_d - dv_c, dv_i, bk_bot + 0.5);
    }
    // groove for the center guide rib
    translate([-rib_w/2-0.3, rail_y0-1, -rib_h-0.6]) cube([rib_w+0.6, bk_front-rail_y0+2, rib_h+2]);
    to_holder() pin_hole([0, -1]);                                     // buckle prints top face down: rail -z is up
  }
}

// ---------- base (rail frame, glass face at z = bp_t) ----------
module round_rect(y0, y1) translate([0, (y0+y1)/2]) offset(r=6) square([bp_w-12, y1-y0-12], center=true);
module base_outline() round_rect(bp_y0, bp_y1);   // glass plate
module rail_fp() intersection() {
  translate([-rail_out, rail_y0]) square([2*rail_out, rb_y1-rail_y0]);
  offset(delta=-0.8) round_rect(rb_y0, rb_y1);
}
module base() {
  bc = 1.2;
  // plate, chamfered on the cabin side (glass face keeps full area)
  hull() {
    translate([0,0,0.8]) linear_extrude(bp_t-0.8) base_outline();
    linear_extrude(eps) offset(delta=-0.8) base_outline();
  }
  difference() {
    // rail block (rails + end wall), chamfered on its outer cabin-side edges
    hull() {
      translate([0,0,-rail_h+bc]) linear_extrude(rail_h-bc+eps) rail_fp();
      translate([0,0,-rail_h]) linear_extrude(eps) offset(delta=-bc) rail_fp();
    }
    taper_body(rail_y0-1, stop_y, -rail_h-1, 0.35, base_tight);
  }
  // center guide rib
  translate([-rib_w/2, rail_y0, -rib_h]) cube([rib_w, stop_y-rail_y0+1, rib_h+0.5]);
}

// ---------- reference models ----------
module phone_ghost() {
  color([0.15,0.15,0.18,0.55]) translate([-phone_x, -pT, 0]) cube([pL, pT, pW]);
  color([0.9,0.2,0.2,0.8]) translate([-phone_x+cam_x0, 0, pW-cam_z1]) cube([cam_x1-cam_x0, cam_bump, cam_z1-cam_z0]);
}
module fan_ghost() color([0.85,0.75,0.6,0.7]) difference() {
  translate([-fan/2, y_pb, fan_zc-fan/2]) cube([fan, fan_depth, fan]);
  translate([0, 0, fan_zc]) yz_cyl(fan_open/2, y_pb-1, y_pb+fan_depth+1);
}
module glass_ghost() color([0.5,0.75,1,0.25]) glassframe()
  translate([-150, -70, bp_t+1]) cube([300, 140, 5]);

if (part == "assembly") {
  color([0.25,0.25,0.28]) holder();
  color([0.8,0.45,0.1]) glassframe() buckle();
  color([0.35,0.35,0.4]) jaw(); color([0.85,0.35,0.2]) screws();
  color([0.2,0.45,0.25]) glassframe() base();
  phone_ghost(); fan_ghost(); glass_ghost();
}
if (part == "mount_only") { color([0.8,0.45,0.1]) buckle(); color([0.2,0.45,0.25,0.6]) base(); }
if (part == "holder") holder();
if (part == "jaw") jaw();
if (part == "screws") screws();
if (part == "buckle") glassframe() buckle();
if (part == "print_buckle") rotate([180,0,0]) buckle();               // top face on the bed
if (part == "base") glassframe() base();
if (part == "print_holder") rotate([0,-90,0]) holder();
if (part == "print_jaw") jaw();
if (part == "jaw_plus") jaw(plus_dz, plus_pT);
if (part == "print_jaw_plus") jaw(plus_dz, plus_pT);                // S20+ jaw
if (part == "print_screw") screw();                                    // knob on the bed
if (part == "print_base") rotate([180,0,0]) base();
