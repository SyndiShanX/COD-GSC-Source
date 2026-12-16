/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\vehicles\vehicle_oob_mp.gsc
**************************************************/

#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\outofbounds;

#namespace vehicle_oob_mp;

function vehicle_oob_mp_registeroutoftimecallback(vehiclename, callback) {
  leveldata = vehicle_oob_mp_getleveldata();
  leveldata.outoftimecallbacks[vehiclename] = callback;
}

function vehicle_oob_mp_init() {
  assert(isDefined(level.vehicle), "<dev string:x24>");
  assert(!isDefined(level.vehicle.oob), "<dev string:x58>");
  leveldata = spawnStruct();
  leveldata.outoftimecallbacks = [];
  level.vehicle.oob = leveldata;
  outofbounds::registerooboutoftimecallback("vehicle", &vehicle_oob_mp_outoftimecallback);
  outofbounds::registeroobclearcallback("vehicle", &vehicle_oob_mp_clearcallback);
}

function vehicle_oob_mp_getleveldata() {
  assert(isDefined(level.vehicle), "<dev string:x8a>");
  assert(isDefined(level.vehicle.oob), "<dev string:xc6>");
  return level.vehicle.oob;
}

function vehicle_oob_mp_outoftimecallback(timeoutendnotify, clearnotify) {
  leveldata = vehicle_oob_mp_getleveldata();
  callback = leveldata.outoftimecallbacks[vehicle::get_ref()];
  assert(isDefined(callback), "<dev string:x109>");
  self.dontspawnhusk = 1;
  self[[callback]]();
}

function vehicle_oob_mp_clearcallback() {
  occupants = vehicle_occupancy::get_all_occupants(self);

  foreach(occupant in occupants) {
    occupant setclientomnvar("ui_out_of_bounds_countdown", 0);
  }
}