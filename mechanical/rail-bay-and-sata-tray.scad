part = "bay"; // [bay,cassette]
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
module bay(){
  W=75.7; D=145.5;
  // Coordinates relative to the inserted cassette. Bottom riding surface at z=0.
  union(){
    for(x=[-6.5,W-4])box(x,-1,-3,10.5,D+4.5,3);
    for(y=[-1,64,D-.5])box(-6.5,y,-3,W+13,4,3);
    // Inward-sloping rail retainers, 0.5 mm side clearance, open front.
    p=[[-6.2,-1],[-3,-1],[-3,3.35],[-.5,5.85],[-.5,12],[-6.2,12]];
    bar(p,-1,106);
    bar([for(pt=p)[W-pt[0],pt[1]]],-1,106);
    box(-6.5,D+.5,-.5,W+13,3,7.5);
  }
}
if(part=="bay") translate([6.5,1,3]) bay();
else translate([2.5,0,0]) cassette();
