/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7923aa4919f7e36.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using script_4c1c79908638037;
#using scripts\mp\common\weapons\weap_scarabww.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_98a0e60dcbbf4f1c;

function private autoexec __init__system__() {
  system::register(#"hash_4b28f3ad54b77a2c", undefined, &__init__, undefined);
}

function __init__() {
  if(!getdvarint(@ "hash_1389eb7dad9f9d83", 0)) {
    return;
  }

  level thread function_25226fd67ec6c870();
}

function function_25226fd67ec6c870() {
  level.var_559edbde0bdae0c7 = spawnStruct();
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("zm_sat_scarab_intel_cs_completed");
  zm_save::function_1f44a48caae2acbf();
  level callback::add(#"player_connect", &function_41da1cb9de6c0688);
  level callback::add(#"hash_78694f61c22b5057", &function_85a0b5b797af9dd0);
  function_f283ccc571e7120b();
  level thread function_f829cfa7958e381();
}

function private function_85a0b5b797af9dd0(params) {
  if(isDefined(params.player)) {
    params.player utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_scarab_artifact_2");
  }
}

function private function_f283ccc571e7120b() {
  var_7bf25d8a4bb1407d = getentitylessscriptablearray("intel_web", #targetname);

  foreach(web in var_7bf25d8a4bb1407d) {
    web setscriptablepartstate("base", "on");
    web namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_190deddae604eaac, 1);
  }
}

function private function_190deddae604eaac(params) {
  if(params.var_5e5a2456deacd236 != "fire" && !utility::isfiredamage(params.smeansofdeath) && !utility::isexplosivedamage(params.smeansofdeath) && !namespace_fb063fc109fff64c::function_3a1514a781375202(params)) {
    return 0;
  }

  self setscriptablepartstate("base", "hit");
  self setscriptablepartstate("health", "ignore_damage");
  namespace_d50fa30cd4ed0709::function_c31f9d79d5ceb7ec(&function_190deddae604eaac, 0);
  return params.idamage;
}

function private function_41da1cb9de6c0688(params) {
  self waittill(#"spawned_player");
  callback::add(#"hash_476fcd5501956e2c", &function_f62bf81709107036);
}

function private function_f62bf81709107036(params) {
  if(params.var_7a0f0020cf8738fc == "zmintel_sat_scarab_document_5") {
    utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_scarab_audiolog_3", undefined, level.var_704fb5f66fb99126.var_af5efbfb575597e9);
    callback::remove(#"hash_476fcd5501956e2c", &function_f62bf81709107036);
  }
}

function private function_f829cfa7958e381() {
  level endon(#"game_ended");
  var_bb69c3f5bd6dbaec = utility::getStruct("bed_jump_trigger");
  var_9c9ba785d9243302 = spawn("noent_volume_trigger_radius", var_bb69c3f5bd6dbaec.origin, 0, var_bb69c3f5bd6dbaec.radius, var_bb69c3f5bd6dbaec.radius);

  for(i = 0; i < 5; i++) {
    var_9c9ba785d9243302 waittill(#"trigger", triggeredent);
    wait 0.5;
  }

  var_4f96dbe97996752a = utility::getStruct("scarab_document_6_landing");
  intel::function_b5b0f2028390608c(undefined, undefined, var_4f96dbe97996752a.origin + (0, 0, 30), var_4f96dbe97996752a.angles, "zmintel_sat_scarab_document_6", var_4f96dbe97996752a.origin);
}