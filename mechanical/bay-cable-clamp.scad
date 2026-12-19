installed = false; // Set true to inspect the clamp in bay coordinates.
// Installed coordinates are those of the exported bay STL.
module block(x,y,z,w,d,h){translate([x,y,z])cube([w,d,h]);}
module clamp(){
 difference(){
  union(){
   block(26,143.7,10,36,26.3,5.5); // crossbar cap and saddle
   block(26,143.7,6.8,36,3,4);    // inner lip clears loaded skid
   block(26,150.4,4,36,5,6.5);    // screw jaw
   block(26,155.4,15,36,2.5,3);
   block(26,167.5,15,36,2.5,3);
  }
  for(x=[33,55]){
   translate([x,149.8,8.1])rotate([-90,0,0])cylinder(d=2.55,h=6.1,$fn=32);
   block(x-2.7,155.55,11.7,5.4,15,2.1); // tie slot; open both ends below saddle lips
   // expose its forward mouth from above for threading
   block(x-2.7,155.55,11.7,5.4,2.8,7);
  }
 }
}
if(installed)clamp();
else translate([18,-143.7,-26])rotate([0,-90,0])clamp();
