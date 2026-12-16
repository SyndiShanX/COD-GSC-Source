/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_348c82d9ed961912.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\mp\common_training_course.gsc;
#using scripts\mp\augments\zombie_augments.gsc;
#using scripts\mp\perk_machines.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\zm\gametypes\training_course.gsc;
#using scripts\mp\zm\systems\zm_exfil_sat.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_9b5f893c39bde3a;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\bots\bots;
#using scripts\mp\objidpoolmanager;

#namespace namespace_bfae23ff7d219497;

function private autoexec __init__system__() {
  system::register(#"hash_ca932aec679f058c", undefined, undefined, &post_init);
}

function post_init() {
  function_4b2f2905d5289b45();
}

function function_4b2f2905d5289b45() {
  if(level.gametype != "zm_training_course") {
    var_e02b93bed5014121 = getEnt("training_course_m_mod_clip", #targetname);

    if(isDefined(var_e02b93bed5014121)) {
      var_e02b93bed5014121 delete();
    }

    return;
  }

  utility::registersharedfunc(#"zm_training_course", #"hash_16bbb95c1445ab30", &function_cfd549d3b517d5d7);
  utility::registersharedfunc(#"zm_training_course", #"hash_4b007afd0ee58bf5", &function_8891f0045d953656);
  utility::registersharedfunc(#"zm_training_course", #"hash_6960518184a79f8a", &function_8529c738ae472da7);
  utility::registersharedfunc(#"zm_training_course", #"hash_391416dc7af79661", &function_6349ef9a6d9b8dc1);
  utility::registersharedfunc(#"zm_training_course", #"hash_6ffb1cc9fe4e2a2c", &function_3f34684009adab33);
  utility::registersharedfunc(#"zm_training_course", #"hash_b3c16b6a92965d26", &function_2e194f7a24e2a167);
  utility::registersharedfunc(#"zm_training_course", #"hash_8775d7c2b0206b4f", &function_fb1010871dfb8930);
  utility::registersharedfunc(#"zm_training_course", #"hash_bb09f555d7eb17d8", &function_55048cea52309e6f);
  utility::registersharedfunc(#"zm_training_course", #"hash_ef0442be4157154", &function_489160069d773bc1);
  utility::registersharedfunc(#"zm_training_course", #"hash_d90d9dc519b1dcdb", &function_5360bf714f709210);
  utility::registersharedfunc(#"perk_machine", #"hash_dce0d2ce4dd5c816", &function_cb9879effffb73b5);
  utility::registersharedfunc(#"zm_training_course", #"hash_b96b1e6732a96908", &function_c458239334898ff);
  utility::registersharedfunc(#"zm_training_course", #"hash_1bd21ef18846d762", &function_c7850f5200526983);
  utility::registersharedfunc(#"zm_training_course", #"hash_195f203d03088d84", &function_24772f3926b2aa71);
  utility::registersharedfunc(#"zm_training_course", #"hash_70c5a48db480e546", &function_1412df7f7334b60f);
  utility::registersharedfunc(#"zm_training_course", #"hash_b02a2a8452300ba8", &function_9bc3e1de4d552b05);
  utility::registersharedfunc(#"zm_training_course", #"hash_c4d85b5fed40904a", &function_4cb96402dbce8b25);
  utility::registersharedfunc(#"zm_training_course", #"hash_25ee19c5f56e5431", &function_a3caab6ab9ce1a0a);
  utility::registersharedfunc(#"zm_training_course", #"hash_edeba11d47bd605e", &function_86af15e18a6a5ca);
  utility::registersharedfunc(#"zm_sat_exfil", #"hash_47c6e605071f9f2a", &function_c49560448cdc2375);
  utility::registersharedfunc(#"zm_training_course", #"hash_929930c8609230f3", &function_9f01e92bc745daa4);
  level utility::flag_wait("scriptables_ready");
  level utility::flag_set("power_on2");
  zone_manager::function_b59ce32b3b1a7b17("zone_farm", 1);
  zone_manager::function_b59ce32b3b1a7b17("zone_farm_close_to_tower", 1);
  level.challengesallowed = 0;
  var_ef5c80f53fe457fc = utility::getStruct("survival_pap_set_zone_farm", "targetname");

  if(!isDefined(level.var_db52bcfd04d45a7a)) {
    level.var_db52bcfd04d45a7a = [];
  }

  level.var_db52bcfd04d45a7a[level.var_db52bcfd04d45a7a.size] = var_ef5c80f53fe457fc;
  var_ef5c80f53fe457fc thread pack_a_punch::function_168917014e423ee8();
  training_course::open_door("farm_barn_db");
  var_2e99fbdfba33ba24 = utility::getStruct("melee_macchiato_for_training_course", "target");

  if(isDefined(var_2e99fbdfba33ba24)) {
    instance = spawnStruct();
    instance.script_currency = #"essence";
    var_2e99fbdfba33ba24 namespace_34fc1661493f2405::function_9a3e81eb8357ad32(instance);
  }

  override_perk_model = utility::getStruct("override_perk_model", "targetname");
  utility::spawn_model(override_perk_model.script_noteworthy, override_perk_model.origin, override_perk_model.angles);
  var_e904f8ed3ee3a389 = getEntArray("task_col", #targetname);

  foreach(clip in var_e904f8ed3ee3a389) {
    clip connectpaths();
    clip delete();
  }

  level.var_96d4f8dc0c3cfea3 = 1;
  activateworldevent("we_t10_zm_machine_m_mod_training");
}

function function_9f01e92bc745daa4(player) {
  if(!isDefined(player)) {
    return;
  }

  var_2dee1c96fa1e744d = player getweaponslistprimaries();

  foreach(primary_weapon in var_2dee1c96fa1e744d) {
    if(isnullweapon(primary_weapon)) {
      continue;
    }

    player takeweapon(primary_weapon);
  }

  new_weapon = weapon::buildweapon("sat_pi_timir_mp");

  if(isDefined(new_weapon)) {
    player giveweapon(new_weapon);
    max_ammo = utility::get_max_stock_ammo(new_weapon, 0);
    player setweaponammostock(new_weapon, max_ammo);
    player switchtoweapon(new_weapon);
  }
}

function function_86af15e18a6a5ca() {
  var_a49da5bf39597dfa = training_course::function_78c8f97212bb7409("farm_garage_db");

  if(!training_course::function_288d30ef0b434b1(var_a49da5bf39597dfa)) {
    training_course::open_door("farm_garage_db");
  }
}

function function_c7850f5200526983(player) {
  player thread training_course::function_a647d2d93bf91cc5("dx_zm_satc_zmtc_asgt_ztcgglsnst", 1);
}

function function_24772f3926b2aa71(player) {
  player training_course::function_a647d2d93bf91cc5("dx_zm_satc_zmtc_asgt_ztcggstwth", 1);
}

function function_1412df7f7334b60f(player) {
  player thread training_course::function_a647d2d93bf91cc5("dx_zm_satc_zmtc_asgt_ztcggusd", 1);
}

function function_9bc3e1de4d552b05(player) {
  player thread training_course::function_a647d2d93bf91cc5("dx_zm_satc_zmtc_asgt_ztcgganthr", 1);
}

function function_4cb96402dbce8b25(player) {
  player thread training_course::function_a647d2d93bf91cc5("dx_zm_satc_zmtc_asgt_ztcggltdtm", 1);
}

function function_a3caab6ab9ce1a0a(player) {
  player training_course::function_a647d2d93bf91cc5("dx_zm_satc_zmtc_asgt_ztcgglsncmp", 0);
}

function function_cfd549d3b517d5d7() {
  level.players[0] zombie_augments::function_eae5368ab01aaa9f();
  level.players[0] perkpackage::perkpackage_giveimmediate("super_dark_flare", undefined, undefined, undefined, 1);
  level.players[0] perkpackage::perkpackage_reset();
}

function function_fb1010871dfb8930(player) {
  return sortbydistance(utility::getStructArray("sat_sm_orca_mp", "script_noteworthy"), player.origin)[0];
}

function function_6349ef9a6d9b8dc1() {
  level.var_a28a6b70b096f4e5 = "zm_sat_item_weapon_ar_hawk";
  activateworldevent("we_lgt_power_on_farm");
}

function function_cb9879effffb73b5(instance) {
  if(self.target == "melee_macchiato_for_training_course") {
    return false;
  }

  return true;
}

function function_8529c738ae472da7() {
  var_a49da5bf39597dfa = training_course::function_78c8f97212bb7409("farm_garage_db");

  if(!training_course::function_288d30ef0b434b1(var_a49da5bf39597dfa)) {
    training_course::open_door("farm_garage_db");
  }
}

function function_8891f0045d953656() {
  params = spawnStruct();
  params.var_54181fced3ca0cd1 = "farm_house_db";
  var_74750fb624d5b801 = training_course::function_78c8f97212bb7409("farm_house_db");
  params.var_a49da5bf39597dfa = var_74750fb624d5b801;
  return params;
}

function function_3f34684009adab33() {
  return "sat_sm_orca_mp";
}

function function_2e194f7a24e2a167() {
  return "sat_sm_orca_mp";
}

function function_55048cea52309e6f() {
  return ["zm_sat_item_weapon_sn_drake", "zm_sat_item_weapon_sh_corso", "zm_sat_item_weapon_sm_zebra", "zm_sat_item_weapon_sn_baltic"];
}

function function_c458239334898ff() {
  return "zm_sat_item_weapon_pi_raygun";
}

function function_489160069d773bc1(player, tutorial) {
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_7_step_1", 3);
  player training_course::function_a647d2d93bf91cc5("dx_zm_satc_zmtc_asgt_ztcexfrndcdntutln01", 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  wait 1;
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_7_step_2_sat", 3);
  var_7c0cd29464dc309e = namespace_6538eb3d75c4239b::function_67ea1c632232000e("available", player.origin);
  wait 3;
  player thread training_course::function_a647d2d93bf91cc5("dx_zm_satc_zmtc_asgt_ztcexfrndcdntutln02", 1);
  player val::set("training_course", "interactions", 1);

  if(isDefined(var_7c0cd29464dc309e.interact)) {
    var_7c0cd29464dc309e.interact interaction::function_e4a4753e6eac02d7();
  }

  level utility::flag_wait("exfil_kill_hvt_start");

  iprintlnbold("<dev string:x24>");

  if(isDefined(var_7c0cd29464dc309e.var_c6883f07ae9a466)) {
    var_7c0cd29464dc309e utility::ent_flag_clear("exfil_phone_booth_active");
    objidpoolmanager::returnobjectiveid(var_7c0cd29464dc309e.var_c6883f07ae9a466);
    var_7c0cd29464dc309e.var_c6883f07ae9a466 = undefined;
  }

  player.var_20a46fc07cec1dd5 = 1;
  player val::set("training_course", "allow_scripted_bgb_use", 1);
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
  player thread training_course::function_a06f3edcbf68bb0e(5, "dx_zm_satc_zmtc_asgt_ztcclchpcg");
  wait 1;
  player val::reset("training_course", "ignoreme");
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_7_step_3_sat", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_7_step_3_hint_sat");
  level thread function_6c29373dec801f5b();
  level utility::flag_wait("exfil_escape_step_start");
  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  player thread training_course::function_a06f3edcbf68bb0e(1, "dx_zm_satc_zmtc_asgt_ztcexfcmpcg");
  player val::set("training_course", "ignoreme", 1);
  wait 1;
  player val::reset("training_course", "ignoreme");
  namespace_c419434b8e2c5126::function_a6e8c085165e0898(player, &"zm_training_course/zombie_station_7_step_4_sat", 3);
  namespace_c419434b8e2c5126::function_ac53a17fd5b74658(player, &"zm_training_course/zombie_station_7_step_4_hint");
  player utility::ent_flag_wait("sat_exfil_completed");
  player training_course::function_9268caa7bcfa85c2(["dx_zm_aitc_zmtc_asgt_adsexfcmpcg", "dx_zm_aitc_zmtc_asgt_adscrscmpcg"]);
  level utility::flag_set("exfil_completed_vo_finished");

  if(level.players.size > 1) {
    bots::drop_bots(1, player.team);
  }

  namespace_c419434b8e2c5126::function_5e3e773127f754db(player);
  namespace_c419434b8e2c5126::function_55099ffa73b4eff1(player);
  player playSound("uin_t10_training_course_objective_success");
  thread namespace_c419434b8e2c5126::completetutorial(player, tutorial);
}

function function_c49560448cdc2375() {
  level endon(#"game_ended");
  level utility::flag_wait("exfil_completed_vo_finished");
  wait 1;
}

function function_6c29373dec801f5b() {
  level endon(#"game_ended");
  level endon(#"exfil_escape_step_start");
  var_ff3661001b5d5276 = level.var_d59cf14644e9665e.var_8bebb26a2e66edb1 - 15;
  wait var_ff3661001b5d5276;

  if(isalive(level.var_d59cf14644e9665e.var_d550813bd98b6d66)) {
    level.var_d59cf14644e9665e.var_d550813bd98b6d66 kill();
  }
}

function function_5360bf714f709210() {}