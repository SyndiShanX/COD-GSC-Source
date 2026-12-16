/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d3b7bc40770accc.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace perk_huntmaster;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_8af0e02974a10428);
}

function function_8af0e02974a10428(params) {
  bundle = level.perkbundles["specialty_huntmaster"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_huntmaster", &sethuntmaster, &unsethuntmaster, ["specialty_tracker_pro", "specialty_kill_report"], &inithuntmaster);
  }
}

function private inithuntmaster() {}

function private sethuntmaster() {}

function private unsethuntmaster() {}