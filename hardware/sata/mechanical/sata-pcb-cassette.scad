// Coordinates: front y=0, right x+, print bed z=0.
module box(x,y,z,w,d,h){translate([x,y,z]) cube([w,d,h]);}
// Extrude an x-z outline forward along y.
module bar(p,y,d){translate([0,y+d,0]) rotate([90,0,0]) linear_extrude(d) polygon(p);}
module cassette(){
  W=75.7; D=145.5;
  union(){
    // Rectangular skid frame. Internal side faces at x=2.5 and 73.2 (70.7 apart).
    for(x=[0,W-5])box(x,0,0,5,D,3);
    for(y=[0,64,D-4])box(0,y,0,W,4,3);
    for(x=[0,W-2.5])box(x,0,0,2.5,104,52);
    // Four pairs of edge ledges. Drive nose stops at y=3.
    for(z=[6,18,30,42]){
      bar([[2, z-4],[5.6,z-1],[5.6,z],[2,z]],2,101.5);
      bar([[W-2,z-4],[W-5.6,z-1],[W-5.6,z],[W-2,z]],2,101.5);
    }
    for(x=[0,W-9])box(x,0,0,9,3,52);
    // Keyed runners sit low enough to print directly off the bed.
    bar([[0,0],[-2.5,0],[-2.5,3],[0,5.5],[0.3,5.5],[0.3,0]],2,100);
    bar([[W,0],[W+2.5,0],[W+2.5,3],[W,5.5],[W-.3,5.5],[W-.3,0]],2,100);
  }
}
// PCB coordinates map (x,y) -> (x+1.85,y+89) in the original cassette.
$fn=48;
module posts() {
    difference(){
        union(){
            for(x=[5.85,69.85]) {
                translate([x-3.4,106,0])cube([6.8,38.5,4]);
                for(y=[109,141]){
                    translate([x,y,1])cylinder(h=53,r=3.45);
                    hull(){
                        translate([x,y,3])cylinder(h=2,r=3.45);
                        translate([x,y+(y==109?7:-7),3])cylinder(h=2,r=3.2);
                        translate([x,y,25])cylinder(h=1,r=3.45);
                    }
                }
            }
        }
        for(x=[5.85,69.85],y=[109,141])
            translate([x,y,44])cylinder(h=11,d=2.6);
    }
}
module frame() {union(){cassette();posts();}}
module drive_stack(){
    for(z=[6,18,30,42])translate([(75.7-69.85)/2,3,z])cube([69.85,100.45,7]);
}
module pcb(){
    translate([1.85,89,54])difference(){
        union(){cube([72,58,1.6]);translate([6.6,58,0])cube([20.3,8.4,1.6]);}
        for(x=[4,68],y=[20,52])translate([x,y,-1])cylinder(h=4,d=3.2);
    }
}
// Preview uses a bounding box for the module and simplified card edge.
mode="print";
if(mode=="preview"){color("grey")frame();color("LightSlateGray")drive_stack();color("green")pcb();
color("RoyalBlue")translate([1.85+10.25,89+6.4,55.6+2.48])cube([30,42,9.2]);}
else if(mode=="collision")intersection(){union(){posts();pcb();}drive_stack();}
else translate([2.5,0,0])frame();
