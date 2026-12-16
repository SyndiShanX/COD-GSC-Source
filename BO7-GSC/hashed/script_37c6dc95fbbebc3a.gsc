/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_37c6dc95fbbebc3a.gsc
**********************************************/

#using script_1c6bb6c699d4cbdc;
#using script_6995a3eb7d571a9f;
#using scripts\common\utility;

#namespace auto_drone_mp;

function private autoexec main() {
  killstreaks::registerkillstreak("auto_drone", &auto_drone::function_948ef213e45dfc60);
  utility::registersharedfunc(#"auto_drone", #"attachxrays", &auto_drone_attachxrays);
  auto_drone::init();
}

function auto_drone_attachxrays(autodrone) {
  autodrone setentityhudoutlinedata(3, autodrone.team);
  return autodrone;
}