include <BOSL2/std.scad>
$fn = 100;
h1 = 0.2;
h2=3.02;
h3=4.34;
h4=2.35;
h5=0.207;

// 1
cyl(h=h1, d=0.785, rounding1=0.06, anchor=[0,0,-1]);

// 2
translate([0,0,h1])
cyl(h=h2, d=1.16, anchor=[0,0,-1]);

// 3
translate([0,0,h2+h1])
cyl(h=h3, d=1.26, anchor=[0,0,-1], rounding1=0.1);

translate([0,0,h3+h2+h1])
cyl(h4, d=1.77,rounding1=0.2, rounding2=0.1, anchor=[0,0,-1]);

translate([0,0,h4+h3+h2+h1])
cyl(h5, d=1.666,anchor=[0,0,-1]);

//tip sphere
rot([0,-180,0], cp=[0,0,0])
translate([0,0,-(h5+h4+h3+h2+h1)])
onion(d=1.77, ang=0.001, cap_h=0.001);
