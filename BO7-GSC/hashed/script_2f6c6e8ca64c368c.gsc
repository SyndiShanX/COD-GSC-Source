/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f6c6e8ca64c368c.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_fb52902d3d69cd0e;

function function_ca660988c89ba0b1() {
  if(!level._effect["vfx_sat_ob_gameplay_chest_spawn"]) {
    level._effect["vfx_sat_ob_gameplay_chest_spawn"] = loadfxasset("vfx_sat_ob_gameplay_chest_spawn");
  }
}

function function_22f5cae566348e23(itemspawnlist, origin, angles) {
  spawn_options = common_item::function_bc5ff2958b71a708(origin, angles);
  item_name = function_c11af7a197679429(itemspawnlist, 1);
  item = common_item::function_61c2c0251e742ffd(item_name[0], undefined, spawn_options);
  playFX(utility::getfx("vfx_sat_ob_gameplay_chest_spawn"), origin);
  playsoundatpos(origin, "evt_mimic_prop_hide");
}