module box(x,y,z,w,d,h){translate([x,y,z]) cube([w,d,h]);}
module bar(p,y,d){translate([0,y+d,0]) rotate([90,0,0]) linear_extrude(d) polygon(p);}
W=75.7;D=145.5;
module rack(){
 union(){
  for(x=[0,W-5])box(x,0,0,5,D,3);
  for(y=[0,50,100,D-4])box(0,y,0,W,5-(y==D-4?1:0),3);
  box(0,0,0,W,13,3);
  bar([[0,0],[-2.5,0],[-2.5,3],[0,5.5],[0.3,5.5],[0.3,0]],2,100);
  bar([[W,0],[W+2.5,0],[W+2.5,3],[W,5.5],[W-.3,5.5],[W-.3,0]],2,100);
  // Boards stand on a long edge; front mounting notch is clamped with an M2 screw/nut.
  for(i=[0:3])let(x=10+18*i){
   difference(){
    box(x-3,2,2,3,8,19);
    translate([x-4,6,17])rotate([0,90,0]) cylinder(h=6,d=2.45,$fn=32);
   }
   // Narrow low guides contact the bare PCB edge at midspan.
   box(x-2,50,2,5,5,4);
   box(x-2,50,5.9,1.8,5,1.1);
   box(x+1.2,50,5.9,1.8,5,1.1);
  }
 }
}
translate([2.5,0,0]) rack();
