/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\vehicle\empty_heli.gsc
******************************************/

#using scripts\common\vehicle_build;

#namespace empty_heli;

function main(model, type, classname) {
  vehicle_build::build_template("empty_heli", model, type, classname);
  vehicle_build::build_is_helicopter("empty_heli");
}