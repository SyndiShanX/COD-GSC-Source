/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\vehicle\empty_nocollision.gsc
*************************************************/

#using scripts\common\vehicle_build;

#namespace empty_nocollision;

function main(model, type, classname) {
  vehicle_build::build_template(type, model, undefined, classname);
  vehicle_build::build_localinit(&init_local);
  vehicle_build::build_life(90000);
  vehicle_build::build_is_airplane();
}

function init_local() {
  self.disable_wash = 1;
  self hideallparts();
}