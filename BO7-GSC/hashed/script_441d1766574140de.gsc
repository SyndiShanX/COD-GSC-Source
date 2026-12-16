/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_441d1766574140de.gsc
**********************************************/

#using script_1da042bac00ce4d0;
#using script_26f8e8fd97898722;
#using script_2ed27b7aecded97e;
#using script_339c102ed45ddc0a;
#using script_41bf656103df6290;
#using script_5c6cef8acbef78c1;
#using script_78c27ad5df83d2eb;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_9154afce9aa785d8;

function private autoexec main() {
  function_be4e014e75f3898d();
}

function private function_be4e014e75f3898d() {
  if(!function_bdd68e56b5bb1269()) {
    return;
  }

  vehicle::register_vehicle_init(%"hash_62a07b56f29782f5", &function_e3f25747ea0e8d93);
  callback::add("on_pluto_spawned", &function_ca83f7ffbb480f49);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_8319538f82a49890", &function_fe3cf3e8a93a2d13);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_655975bf60d149e1", &function_1c1ac2d157fe5c4e);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_ed6bfe92f6416a79", &function_d05d285928ed6ea);
  utility::registersharedfunc(#"pack_a_punch", #"hash_4cbf5a5340fbfe6e", &function_6965a67190e085ef);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_11b0132ac016031c", &function_cadac76a5d6fe53a);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_c178a73f5131c339", &function_15d83b116cc098b9);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_171c9939fdff57dc", &function_4d7343cf17860004);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_17a5a9a72280815f", &function_2b4090229bfff6af);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"on_pluto_teleport", &function_85ea1ebcf7aa4529);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_a28bedf5e4f6b327", &function_5314152f5e207d3b);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", &function_26b3cc04f515132c);
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_ee3a6dc51896d3d8", &function_eb9437e8c03d6ff5);
  scriptable::scriptable_addusedcallbackbypart("pap_usable", &function_9000ad877bedab7e);
  scriptable::scriptable_adddamagedcallback(&function_e6841f5e49f1eb39);
  level utility::flag_set("pluto_functions_registered");
}

function private function_ca83f7ffbb480f49(params) {
  thread function_cb0ebdcb06cfe3fa();
}

function private function_cb0ebdcb06cfe3fa() {
  level endon(#"game_ended");
  self endon(#"death");
  self waittill(#"hash_8c5d9655be6145c9");
  level utility::flag_wait("zm_game_over");
  function_bb9f7ad1d8460570();
}