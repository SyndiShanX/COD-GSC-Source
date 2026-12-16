/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\weapons\weap_fireflyww.gsc
********************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_dismemberment.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using script_734dce84c468439b;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\powerups;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;
#using scripts\mp\weapons;

#namespace namespace_ee72e39a7ee4cbdf;

function private autoexec __init__system__() {
  system::register(#"hash_499289341b1856d4", undefined, &pre_main, &post_main);
}

function private pre_main() {
  init();
}

function private init() {
  weapon_name = utility::function_d0cb6b33aff40a94(#"necrofluid_gauntlet");
  level.var_b3bbee3f7fb27588 = weapon_name;
  level callback::add(#"player_weapon_change", &function_3c926a15e6e1148f, weapon_name);
  level callback::add(#"player_connect", &on_player_connect, weapon_name);
  level callback::add(#"player_disconnect", &on_player_disconnect);
  level callback::add("on_add_pap_attachments", &on_add_pap_attachments, weapon_name);
  level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  level zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  level scriptable::scriptable_adddamagedcallback(&function_baa87485292b417);
  utility::registersharedfunc(#"hash_e7a7d049d5f06935", #"hash_9cc974404dd11cf3", &function_34b4f27d58fcf9d4);
  utility::registersharedfunc(#"hash_b8f3a058212b4f34", #"hash_dd255803bfe21f65", &function_4b396e997a3479da);
  function_c45c5cc3bd54beb6(weapon_name);
  level.var_f7d8c385fccc43b4[weapon_name] = &function_9562384d11c0a0fd;
  assert(isDefined(level.var_60c1394e69f02bab.var_6d613fa7fb6593f8), "<dev string:x24>");
  level.var_f7d8c385fccc43b4[level.var_60c1394e69f02bab.var_6d613fa7fb6593f8] = &function_a5855cb20d635c85;
  level thread function_b5b50fd05d69ab45(weapon_name);
  level.var_76c45cae2094c966 = [];
  level.fireflyww_retrievable_throttle = throttle::throttle_initialize("fireflyww_retrievable_throttle");
  utility::registersharedfunc(#"hash_499289341b1856d4", #"hash_846682393a1508ed", &function_ff519e418f9b3f74);

  function_35876afbe54a862b();
}

function private post_main() {
  if(utility::issharedfuncdefined(#"hash_f2856e33eedc6428", #"hash_5857fd52a524d715")) {
    basenamehash = getxhashasset(level.var_b3bbee3f7fb27588);
    [[utility::getsharedfunc(#"hash_f2856e33eedc6428", #"hash_5857fd52a524d715")]](basenamehash, 1);
  }

  thread function_d81f48f88df7d05d();
}

function private function_d81f48f88df7d05d() {
  level endon(#"game_ended");
  utility::flag_wait("common_items_init");
  common_item::function_9c9e4c71569f3ae8(&function_b190a58d96c55ce6);
}

function private function_c45c5cc3bd54beb6(weapon_name) {
  var_ee72e39a7ee4cbdf = makeweapon(weapon_name);
  assert(isDefined(var_ee72e39a7ee4cbdf.weaponcustomsettings), "<dev string:x5d>");
  level.var_60c1394e69f02bab = {};
  level.var_60c1394e69f02bab.var_6d613fa7fb6593f8 = var_ee72e39a7ee4cbdf.weaponcustomsettings.liquidgrenadeweapon;
  level.var_60c1394e69f02bab.var_2d5bdcbb326c10ec = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_2d93eb988bd8a1ed;
  level.var_60c1394e69f02bab.var_6e45d8cfdf28c3c = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_416ed6757738bcad;
  level.var_60c1394e69f02bab.var_f84704015fb997f = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_7ac42486f2a1e1b5;
  level.var_60c1394e69f02bab.var_40f0980a5fdc6c4d = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_40f872a4c5a36615;
  level.var_60c1394e69f02bab.var_cd421d1f5bcd59e4 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_d53d14e827a2ec44;
  level.var_60c1394e69f02bab.var_6b71bd2951eccdb8 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_27c32f1af76bab5a;
  level.var_60c1394e69f02bab.var_e58354164df1c698 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_32276ce537cb8174;
  level.var_60c1394e69f02bab.var_46832807e43a7308 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_fbedf95cb1c86100;
  level.var_60c1394e69f02bab.var_8e1cb193ae553ee0 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_5425982dd7101eb8;
  level.var_60c1394e69f02bab.var_1213342b0ba595bb = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_59229260ee2bb810;
  level.var_60c1394e69f02bab.var_85e2a24d113862c4 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_27a827eec4a27957;
  level.var_60c1394e69f02bab.var_8e887a35930d051d = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_d9d8fc08b68ddab6;
  level.var_60c1394e69f02bab.var_86ecc59db88c9f10 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_5525d9e45491e6e6;
  level.var_60c1394e69f02bab.var_57caf24e25bac3a7 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_32ac9239677efe84;
  level.var_60c1394e69f02bab.var_f2c4e1253303bede = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_919ea2275a7af25;
  level.var_60c1394e69f02bab.var_8617ebba787217fa = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_92164fae79457692;
  level.var_60c1394e69f02bab.var_350600985774f1cb = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_7820d02b934377d5;
  level.var_60c1394e69f02bab.var_c846d848385ef67b = var_ee72e39a7ee4cbdf.weaponcustomsettings.explosioninterval;
  level.var_60c1394e69f02bab.var_ae25c5d56adefe79 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_3698056d9b6d25d2;
  level.var_60c1394e69f02bab.var_97164a5f0dfd86dc = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_57057633f6a1e91b;
  level.var_60c1394e69f02bab.var_204feab99962ffef = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_902f408f772473e8;
  level.var_60c1394e69f02bab.var_734e94209fa548aa = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_8652d82dffaaefc1;
  level.var_60c1394e69f02bab.var_dc517ba7808f662e = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_a9547f220eabdf14;
  level.var_60c1394e69f02bab.var_e710e0e2633294bf = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_cd4e65f4e40ff1e1;
  level.var_60c1394e69f02bab.var_445d40b18abcffec = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_9bfdab8b2f7011ce;
  level.var_60c1394e69f02bab.var_c2e16e0c0d2a3c95 = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_9636e7f63724283b;
  function_ff519e418f9b3f74("fireflyww_pap", #"ww_pap", 100, -1, 0.75);
  function_ff519e418f9b3f74("fireflyww_melee", #"ww_melee", 15, 60, 0);
  function_ff519e418f9b3f74("fireflyww_spike_shot", #"ww_shot", 15, 60, 0);
  function_ff519e418f9b3f74("fireflyww_overload", #"ww_overload", 15, 60, 0);
  function_ff519e418f9b3f74("fireflyww_spike_recall", #"ww_recall", 15, 60, 0);
  function_ff519e418f9b3f74("fireflyww_life_steal", #"hash_def936593025e0a9", 15, 60, 0);

  if(var_ee72e39a7ee4cbdf.weaponcustomsettings.var_bb951ad2d3ad9319.x && var_ee72e39a7ee4cbdf.weaponcustomsettings.var_bb951ad2d3ad9319.y && var_ee72e39a7ee4cbdf.weaponcustomsettings.var_bb951ad2d3ad9319.z) {
    level.var_60c1394e69f02bab.var_174f007fc88bf308 = (var_ee72e39a7ee4cbdf.weaponcustomsettings.var_bb951ad2d3ad9319.x, var_ee72e39a7ee4cbdf.weaponcustomsettings.var_bb951ad2d3ad9319.y, var_ee72e39a7ee4cbdf.weaponcustomsettings.var_bb951ad2d3ad9319.z);
  }

  level.var_60c1394e69f02bab.var_273e986469da1458 = physics_createcontents(["physicscontents_aiclip", "physicscontents_glass", "physicscontents_vehicle", "physicscontents_itemclip", "physicscontents_item"]);
}

function function_ff519e418f9b3f74(event_name, var_993692e6a000f9cc, var_d3e6e8b9e403a76d, var_e7915fdafc2bc0e8, delay) {
  level.var_60c1394e69f02bab.var_bde645934ace0323[event_name]["banterName"] = var_993692e6a000f9cc;
  level.var_60c1394e69f02bab.var_bde645934ace0323[event_name]["banterPlayPercentage"] = var_d3e6e8b9e403a76d;
  level.var_60c1394e69f02bab.var_bde645934ace0323[event_name]["banterPlayCooldownTime"] = var_e7915fdafc2bc0e8;
  level.var_60c1394e69f02bab.var_bde645934ace0323[event_name]["delay"] = delay;
  level.var_60c1394e69f02bab.var_bde645934ace0323[event_name]["enabled"] = 1;
}

function function_256ed8446abc7b49(event_name) {
  if(getdvarint(@ "hash_6784d7888dccf093", 0)) {
    return isDefined(level.var_60c1394e69f02bab.var_bde645934ace0323[event_name]);
  }

  return level.var_60c1394e69f02bab.var_bde645934ace0323[event_name]["enabled"];
}

function function_9636a38d5f29f36d(event_name) {
  if(!isPlayer(self)) {
    return;
  }

  event_data = level.var_60c1394e69f02bab.var_bde645934ace0323[event_name];

  if(!event_data || !function_256ed8446abc7b49(event_name)) {
    return;
  }

  var_8709c45a8485d73a = getdvarint(@ "hash_6784d7888dccf093", 0);

  if(!var_8709c45a8485d73a && !utility::percent_chance(event_data["banterPlayPercentage"] ?? 100)) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(event_data["delay"] > 0) {
    wait event_data["delay"];
  }

  played = level.var_60c1394e69f02bab function_f03330a037a88f47(event_name, event_data["banterPlayCooldownTime"], self);

  if(played) {
    data = function_30fe75a7d047474f();
    data.var_17ca702828b98fc1[event_name] = gettime();
  }
}

function private function_3c926a15e6e1148f(params, weapon_name) {
  if(params.weapon.basename == weapon_name) {
    data = function_30fe75a7d047474f();
    data.var_100d3ff729063068 = utility::callsharedfunc(#"zombie", #"get_pap_level", params.weapon) > 0;

    if(function_256ed8446abc7b49("fireflyww_first_obtain")) {
      thread function_9636a38d5f29f36d("fireflyww_first_obtain");
    } else if(data.var_100d3ff729063068) {
      thread function_9636a38d5f29f36d("fireflyww_pap");
    }

    thread function_f352e84e52df9704(weapon_name, data.var_100d3ff729063068);
    thread ww_shared::function_3472b693f638483a(weapon_name, "fireflyww_ambient", function_167413dc0cd8b032() ? function_b6759d5040e13258("on_no_vfx") : function_b6759d5040e13258("on"), "off");
    thread function_4045b358af908c75(params, weapon_name);
    val::set(weapon_name, "autoreload", 0);
    return;
  }

  self notify("stop_monitor_" + weapon_name + "_state");
  thread ww_shared::function_50a43e11790d1a15(weapon_name, "fireflyww_ambient", "off");
  val::set(weapon_name, "allow_reload_without_reserve_ammo", 0);
  val::set(weapon_name, "allow_reload_when_clip_full", 0);
  val::set(weapon_name, "autoreload", 1);
}

function private function_4045b358af908c75(params, weapon_name) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon("stop_monitor_" + weapon_name + "_state");
  childthread function_d4ba237422e15ba4(weapon_name);
  childthread function_980c80fce5c43540(weapon_name);
  childthread function_80fac4b4e2140d45(weapon_name);
  childthread function_b711d8e6dc0f228c(weapon_name);
  childthread function_28dd81801939eaf5(weapon_name);
  childthread function_a9f2d40d4d39a73e(weapon_name);
  childthread function_6b97d913c0a08aa9(weapon_name);
}

function private function_9562384d11c0a0fd(dmg_struct) {
  if(dmg_struct.biscritical && dmg_struct.smeansofdeath == "MOD_MELEE") {
    dmg_struct.idamage = dmg_struct.idamage / 1.5 * 2;
  }

  if(dmg_struct.smeansofdeath == "MOD_IMPACT") {
    loc = function_406f1f61c1e23012(dmg_struct.partname);

    if(loc) {
      dmg_struct.shitloc = loc;
      dmg_struct.metabonename = metabone::get_metabone_name(dmg_struct.shitloc, dmg_struct.partname, dmg_struct.vpoint, dmg_struct.vdir);
      dmg_struct.idamage = zombie_damage::function_f618f57aa5bae72a(dmg_struct);

      if(dmg_struct.biscritical) {
        dmg_struct.idamage *= 1.5;
      }
    }
  }

  idamage = dmg_struct.idamage;

  if(isPlayer(dmg_struct.eattacker) && dmg_struct.smeansofdeath == "MOD_MELEE") {
    var_951c89546ec50477 = dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"get_pap_level", dmg_struct.objweapon);

    switch (var_951c89546ec50477) {
      default:
        break;
      case 1:
        idamage *= level.var_60c1394e69f02bab.var_dc517ba7808f662e;
        break;
      case 2:
        idamage *= level.var_60c1394e69f02bab.var_e710e0e2633294bf;
        break;
      case 3:
        idamage *= level.var_60c1394e69f02bab.var_445d40b18abcffec;
        break;
      case 4:
        idamage *= level.var_60c1394e69f02bab.var_c2e16e0c0d2a3c95;
        break;
    }
  }

  return idamage;
}

function private function_406f1f61c1e23012(partname) {
  if(!level.var_83b0813426ce1bdb) {
    map = [];
    map[#"j_head"] = "head";
    map[#"j_neck"] = "neck";
    map[#"j_neck2"] = "neck";
    map[#"hash_d7380f9cbc886f22"] = "neck";
    map[#"j_spinelower"] = "torso_lower";
    map[#"hash_5b7788c77c33498b"] = "torso_lower";
    map[#"j_spine4"] = "torso_lower";
    map[#"j_spineupper"] = "torso_upper";
    map[#"hash_20296501e353d062"] = "torso_upper";
    map[#"j_clavicle_le"] = "left_arm_upper";
    map[#"j_shoulder_le"] = "left_arm_upper";
    map[#"j_elbow_le"] = "left_arm_lower";
    map[#"j_wrist_le"] = "left_hand";
    map[#"j_clavicle_ri"] = "right_arm_upper";
    map[#"j_shoulder_ri"] = "right_arm_upper";
    map[#"j_elbow_ri"] = "right_arm_lower";
    map[#"j_wrist_ri"] = "right_hand";
    map[#"j_hip_le"] = "left_leg_upper";
    map[#"j_knee_le"] = "left_leg_lower";
    map[#"j_ankle_le"] = "left_foot";
    map[#"j_ball_le"] = "left_foot";
    map[#"j_hip_ri"] = "right_leg_upper";
    map[#"j_knee_ri"] = "right_leg_lower";
    map[#"j_ankle_ri"] = "right_foot";
    map[#"j_ball_ri"] = "right_foot";
    level.var_83b0813426ce1bdb = map;
  }

  return level.var_83b0813426ce1bdb[partname];
}

function function_f03330a037a88f47(var_5e1c75975eb34ec4, banterPlayCooldownTime = 0, player, var_1c360473c4174a43) {
  if(overlord::function_dce0a14273dfa0a8() || level utility::flag("overlord_paused")) {
    return;
  }

  if(!function_256ed8446abc7b49(var_5e1c75975eb34ec4)) {
    return;
  }

  var_3943eb781cc3c6a4 = getdvarint(@ "hash_a17c9eea5c534809", 0);

  if(level utility::flag("player_banter_playing") || !var_3943eb781cc3c6a4 && self.var_bde645934ace0323[var_5e1c75975eb34ec4]["isBanterCoolingDown"]) {
    return;
  }

  var_8984c1f1eeea88ec = self.var_bde645934ace0323[var_5e1c75975eb34ec4]["banterName"];

  if(!var_8984c1f1eeea88ec) {
    return;
  }

  level overlord::function_724ca7b94bf1fb66(1);

  if(banterPlayCooldownTime == -1) {
    self.var_bde645934ace0323[var_5e1c75975eb34ec4]["enabled"] = 0;
  }

  players = isalive(player) ? [player] : level.players;
  var_db75d3de862ce072 = level player_banter::function_3b5ae9db63bad39(var_8984c1f1eeea88ec, players);

  if(!var_db75d3de862ce072 && isalive(player) && var_1c360473c4174a43) {
    var_db75d3de862ce072 = level battlechatter_mp::trysaylocalsound(player, var_1c360473c4174a43);
  }

  level utility::delaythread(1, &overlord::function_724ca7b94bf1fb66, 0);
  thread function_f78882adf70c9b24(var_5e1c75975eb34ec4, var_db75d3de862ce072, banterPlayCooldownTime);
  return var_db75d3de862ce072;
}

function function_f78882adf70c9b24(var_5e1c75975eb34ec4, var_db75d3de862ce072, banterPlayCooldownTime) {
  if(!getdvarint(@ "hash_a17c9eea5c534809", 0) && var_db75d3de862ce072 && banterPlayCooldownTime > 0) {
    self.var_bde645934ace0323[var_5e1c75975eb34ec4]["isBanterCoolingDown"] = 1;
    wait banterPlayCooldownTime;
    self.var_bde645934ace0323[var_5e1c75975eb34ec4]["isBanterCoolingDown"] = 0;
  }
}

function private function_d4ba237422e15ba4(weapon_name) {
  data = function_30fe75a7d047474f();
  data.var_18114bbb17ed3fbc = -1;
  data.var_c59e56a170572af9 = data.var_c59e56a170572af9 ?? 0;

  while(true) {
    self waittill(#"missile_fire", projectile, weapon);

    if(projectile.birthtime == data.var_18114bbb17ed3fbc) {
      continue;
    }

    data.var_18114bbb17ed3fbc = projectile.birthtime;

    if(isDefined(projectile) && isDefined(weapon) && (weapon.basename ?? "") == weapon_name) {
      params = {};
      params.objweapon = weapon;
      params.projectile = projectile;
      params.player = self;
      callback::callback("ww_missle_fired", params);
      projectile thread function_b56b9dc4beab6efc(self, projectile.birthtime);
      projectile thread function_ed94b371ea03ceff(self, weapon);
      projectile thread function_60a61bf3fa6336fb(self, weapon);
      projectile thread function_d9a5f9a89a091d20(self, weapon);
      projectile thread function_10700076c9984d5a(self, weapon);
    }
  }
}

function private function_b56b9dc4beab6efc(attacker, birth_time) {
  level endon(#"game_ended");
  attacker endon(#"death_or_disconnect");
  self waittill(#"death");
  data = attacker function_30fe75a7d047474f();

  if(isarray(data.var_ae56eb6c666701b7) && arraycontains(data.var_ae56eb6c666701b7, birth_time)) {
    data.var_ae56eb6c666701b7 = arrayremove(data.var_ae56eb6c666701b7, birth_time);
  }

  if(isarray(data.var_bc962cbda5262a7) && isDefined(data.var_bc962cbda5262a7[birth_time])) {
    data.var_bc962cbda5262a7[birth_time].var_164183d729ab3306 = undefined;
    data.var_bc962cbda5262a7[birth_time].var_546b525470d474ab = undefined;
    data.var_bc962cbda5262a7[birth_time] = undefined;
  }
}

function private function_ed94b371ea03ceff(attacker, weapon) {
  self endon(#"death");
  attacker endon(#"death_or_disconnect");
  frame_duration = level.framedurationseconds ?? 0.05;
  var_3c7648720e2ce6ea = squared(level.var_60c1394e69f02bab.var_6e45d8cfdf28c3c + 100);

  while(true) {
    if(isDefined(self.origin) && distancesquared(self.origin, attacker.origin) > var_3c7648720e2ce6ea) {
      script_model = spawn("script_model", self.origin);
      script_model.angles = self.angles;
      script_model setModel("wpn_sat_wm_ww_firefly_spike");
      script_model.owner = self.owner;
      script_model thread function_a37a744a04a7b209(0.02, 1);
      destroy_projectile();
      break;
    }

    waitframe();
  }
}

function private function_60a61bf3fa6336fb(attacker, weapon) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  attacker endon(#"death_or_disconnect");

  if(!isDefined(attacker.team)) {
    return;
  }

  while(true) {
    self waittill(#"projectile_impact_ai", ai);

    if(ai.team == attacker.team) {
      continue;
    }

    var_7017ea038b8731ce = attacker function_bd73336417b102ab(self.birthtime);

    foreach(info in var_7017ea038b8731ce.var_164183d729ab3306) {
      if(ai == info.victim) {
        var_474320c0f46048f0 = info;
        break;
      }
    }

    thread function_cda638b005341205(ai, attacker, weapon, var_474320c0f46048f0);
  }
}

function private function_cda638b005341205(ai, attacker, weapon, var_474320c0f46048f0) {
  self endon(#"death");
  self.var_79235a3229fa27 = (self.var_79235a3229fa27 ?? 0) + 1;

  if(self.var_79235a3229fa27 == level.var_60c1394e69f02bab.var_40f0980a5fdc6c4d) {
    if(isalive(ai)) {
      ai zombie_stun::stun_ai(level.var_60c1394e69f02bab.var_6b71bd2951eccdb8 ?? 1);
      function_e433ce330de5ef4(attacker, self.origin, self.angles, ai, var_474320c0f46048f0.partname ?? "j_spineupper");
      destroy_projectile();
    }
  } else if(ai.aicategory == "boss" || self.var_79235a3229fa27 > level.var_60c1394e69f02bab.var_40f0980a5fdc6c4d) {
    [var_7db6145784bfd3fd] = ai getboundshalfsize();
    function_e433ce330de5ef4(attacker, self.origin + anglesToForward(self.angles) * var_7db6145784bfd3fd * -1, self.angles, undefined);
    destroy_projectile();
  }

  if(self.var_79235a3229fa27 <= level.var_60c1394e69f02bab.var_40f0980a5fdc6c4d && !isalive(ai)) {
    if(ai.subclass == "zombie_base" || ai.subclass == "zombie_base_armored_light" || ai.subclass == "zombie_base_armored_heavy") {
      var_b049b96734ceb32d = function_3a0144540bf0f272(ai, attacker, weapon);

      if(!var_b049b96734ceb32d) {
        thread function_9291f5d4eff972b8(ai, attacker);
      }

      return;
    }

    thread function_9291f5d4eff972b8(ai, attacker);
  }
}

function private function_d9a5f9a89a091d20(attacker, weapon) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  attacker endon(#"death_or_disconnect");
  self waittill(#"hash_cd4e9a17c5edda52", vehicle);
  function_e433ce330de5ef4(attacker, self.origin, self.angles, vehicle);
  destroy_projectile();
}

function private function_10700076c9984d5a(attacker, weapon) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  attacker endon(#"death_or_disconnect");
  self waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);

  if(!stuckto && !surfacetype) {
    var_dbee783948bfc8df = 1000;
    var_b5189f2dbb1c7b56 = getaiarrayinradius(position, var_dbee783948bfc8df);

    foreach(ai in var_b5189f2dbb1c7b56) {
      if(ai.aicategory == "boss") {
        clip = {
          #origin: position
        };
        function_6c4980ae7e17439c(clip, attacker, velocity, position, normal);
        return;
      }
    }
  }

  if(stuckto.owner.origin && stuckto.owner.aicategory && stuckto.owner.aicategory == "boss") {
    function_6c4980ae7e17439c(stuckto, attacker, velocity, position, normal);
    return;
  }

  var_69659e84f6dce19c = position - normal;
  spawn_position = position;
  var_f85ab61758d5f08e = undefined;
  var_51d97ffc4467e4de = getentitylessscriptablearray(undefined, undefined, position, 16);

  foreach(scriptable in var_51d97ffc4467e4de) {
    if(scriptable.var_110cede20771938) {
      var_f85ab61758d5f08e = scriptable.var_110cede20771938;
      spawn_position = function_858f56f250980678(position, var_f85ab61758d5f08e);
      break;
    }

    if(scriptable.owner && scriptable.owner.var_110cede20771938) {
      var_f85ab61758d5f08e = scriptable.owner.var_110cede20771938;
      spawn_position = function_858f56f250980678(position, var_f85ab61758d5f08e);
      break;
    }
  }

  if(!var_f85ab61758d5f08e) {
    var_f85ab61758d5f08e = utility::spawn_script_origin(position, normal);
  }

  grenade = function_e433ce330de5ef4(attacker, spawn_position, vectortoangles(velocity), var_f85ab61758d5f08e);

  if(!grenade) {
    if(var_f85ab61758d5f08e && var_f85ab61758d5f08e.classname == "script_origin") {
      var_f85ab61758d5f08e delete();
    }

    destroy_projectile();
    return;
  }

  grenade.normal = normal;
  impact_fx = spawnscriptable("scriptable_ww_firefly_impact", position, vectortoangles(normal));
  impact_fx utility::function_7c10ea82c1e305b8("impact", attacker function_b6759d5040e13258("impact_decal"));
  grenade.script_model.impact_fx = impact_fx;

  if(function_c9a5cb5fd98eb173(normal)) {
    data = attacker function_30fe75a7d047474f();
    var_7017ea038b8731ce = attacker function_bd73336417b102ab(self.birthtime);

    if(isDefined(var_7017ea038b8731ce.var_546b525470d474ab)) {
      var_7017ea038b8731ce.var_546b525470d474ab.var_9093d7db187499fc = var_69659e84f6dce19c + normal * 8;
      var_7017ea038b8731ce.var_546b525470d474ab.var_e4bb4059ae1c7935 = grenade.script_model;
    }
  } else if(function_39a977fdccaa2ab(normal) && grenade.script_model isscriptable()) {
    impact_fx utility::function_7c10ea82c1e305b8("impact_floor", attacker function_b6759d5040e13258("on"));
  }

  destroy_projectile(0.1);
}

function private destroy_projectile(var_9241c1cc4d117d26) {
  if(isnumber(var_9241c1cc4d117d26)) {
    wait var_9241c1cc4d117d26;
  } else {
    waittillframeend();
  }

  if(self) {
    self delete();
  }
}

function private function_e433ce330de5ef4(attacker, spawn_position, angles, var_f85ab61758d5f08e, var_4a12e33cf5ced339) {
  assert(isDefined(level.var_60c1394e69f02bab.var_6d613fa7fb6593f8), "<dev string:x24>");

  if(!isDefined(attacker)) {
    return;
  }

  var_66d5a77de8222a4f = level.var_60c1394e69f02bab.var_6d613fa7fb6593f8;
  var_5290de2a500ac443 = attacker weapon::_launchgrenade(var_66d5a77de8222a4f, spawn_position, (0, 0, 0));

  if(!var_5290de2a500ac443) {
    assertmsg("<dev string:x96>");
    logstring("Failed to spawn liquid grenade for Necrofluid Gauntlet");
    return;
  }

  var_5290de2a500ac443 hide();
  var_5290de2a500ac443.var_9eb0e951b21fa1ff = 1;
  attacker weapons::grenadeinitialize(var_5290de2a500ac443, makeweapon(var_66d5a77de8222a4f), undefined, attacker);
  var_5290de2a500ac443.angles = angles;
  script_model = spawn("script_model", var_5290de2a500ac443.origin);
  script_model.angles = angles;
  script_model linkTo(var_5290de2a500ac443);
  script_model setModel(var_5290de2a500ac443.owner function_b6759d5040e13258("wpn_sat_wm_ww_firefly_spike"));
  script_model.hit_count = int(min(self.var_79235a3229fa27 ?? 0, level.var_60c1394e69f02bab.var_40f0980a5fdc6c4d ?? 3));
  var_5290de2a500ac443.script_model = script_model;

  if(var_f85ab61758d5f08e) {
    if(var_4a12e33cf5ced339 && var_f85ab61758d5f08e tagexists(var_4a12e33cf5ced339)) {
      forward_offset = function_e453f431549cfa0f(var_f85ab61758d5f08e.subclass);
      var_5290de2a500ac443.origin += anglesToForward(var_5290de2a500ac443.angles) * forward_offset;
      var_5290de2a500ac443 linkTo(var_f85ab61758d5f08e, var_4a12e33cf5ced339);
    } else {
      var_5290de2a500ac443 linkTo(var_f85ab61758d5f08e);
    }

    var_5290de2a500ac443.var_26e785d5f230c3c3 = var_f85ab61758d5f08e;
    var_5290de2a500ac443 thread function_cd056ad0018e5936(var_f85ab61758d5f08e);
  }

  if(script_model isscriptable()) {
    script_model utility::function_7c10ea82c1e305b8("vfx", var_5290de2a500ac443.owner function_b6759d5040e13258("active"));
    script_model hudoutlineenableforclient(var_5290de2a500ac443.owner, var_5290de2a500ac443.owner function_b6759d5040e13258("outline_ww_firefly_spike"));
  }

  data = var_5290de2a500ac443.owner function_30fe75a7d047474f();

  if(!isDefined(data.var_ae56eb6c666701b7)) {
    data.var_ae56eb6c666701b7 = [];
  }

  data.var_ae56eb6c666701b7[data.var_ae56eb6c666701b7.size] = self.birthtime;

  if(!isDefined(data.var_cbe730c624b3fc11)) {
    data.var_cbe730c624b3fc11 = [];
  }

  data.var_cbe730c624b3fc11[data.var_cbe730c624b3fc11.size] = var_5290de2a500ac443;
  return var_5290de2a500ac443;
}

function private function_e453f431549cfa0f(subclass) {
  if(issubstr(subclass, "zombie_base")) {
    offset = 3;
  } else if(issubstr(subclass, "zombie_callisto")) {
    offset = 10;
  } else if(issubstr(subclass, "zombie_shade")) {
    offset = 3;
  } else if(issubstr(subclass, "zombie_viper")) {
    offset = 6;
  } else if(issubstr(subclass, "zombie_ghoul")) {
    offset = 3;
  } else if(issubstr(subclass, "zombie_mimic")) {
    offset = 4;
  } else {
    offset = 0;
  }

  return offset;
}

function private function_cd056ad0018e5936(var_26e785d5f230c3c3) {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");
  var_26e785d5f230c3c3 utility::waittill_any("death", "shadow_vortex_lethal_teleport_start", "on_dismembered");

  if(self islinked()) {
    self unlink();
  }
}

function private function_17fdfda41f9aa95a(dmg_struct) {
  if(dmg_struct.sweapon.basename == level.var_b3bbee3f7fb27588) {
    if(dmg_struct.biscritical && dmg_struct.smeansofdeath != "MOD_MELEE") {
      dmg_struct.eattacker thread function_9636a38d5f29f36d("fireflyww_spike_shot");
    }

    if(dmg_struct.smeansofdeath == "MOD_MELEE") {
      dmg_struct.eattacker thread function_9636a38d5f29f36d("fireflyww_melee");

      if(namespace_61dff66555a7651d::function_4c732b58646bcdb8()) {
        if(utility::percent_chance(50)) {
          thread namespace_61dff66555a7651d::function_14463e39cc414bab(self.health <= dmg_struct.idamage);
        }
      }

      if(dmg_struct.eattacker) {
        var_f288afb4572c3cdc = namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(dmg_struct.eattacker, level.var_b3bbee3f7fb27588, 10);

        if(var_f288afb4572c3cdc) {
          dmg_struct.eattacker thread function_1ddca3b97638423a();
        }
      }

      return dmg_struct.idamage;
    }

    if((dmg_struct.einflictor.var_79235a3229fa27 ?? -1) >= (level.var_60c1394e69f02bab.var_40f0980a5fdc6c4d ?? 3)) {
      dmg_struct.var_d20799805edf0194 = 1;
      return 0;
    } else if(isnumber(dmg_struct.einflictor.birthtime) && dmg_struct.eattacker) {
      info = {
        #victim: self, #partname: dmg_struct.partname, #shitloc: dmg_struct.shitloc
      };
      var_7017ea038b8731ce = dmg_struct.eattacker function_bd73336417b102ab(dmg_struct.einflictor.birthtime);

      if(!isDefined(var_7017ea038b8731ce.var_164183d729ab3306)) {
        var_7017ea038b8731ce.var_164183d729ab3306 = [];
      }

      var_7017ea038b8731ce.var_164183d729ab3306[var_7017ea038b8731ce.var_164183d729ab3306.size] = info;
      function_8998cfa9b1d75620(dmg_struct);
      return dmg_struct.idamage;
    } else {
      function_8998cfa9b1d75620(dmg_struct);
      return dmg_struct.idamage;
    }

    return;
  }

  return dmg_struct.idamage;
}

function private function_8c5e06ee1e60aeb7(params) {
  if(params.sweapon.basename != level.var_b3bbee3f7fb27588) {
    return;
  }

  if(isPlayer(params.eattacker) && params.smeansofdeath == "MOD_MELEE") {
    data = params.eattacker function_30fe75a7d047474f();
    var_93b725d43e85a099 = data.var_6dcd4bd1d51a6063["fireflyww_melee_kill"];

    if(!var_93b725d43e85a099 || var_93b725d43e85a099 - gettime() > 5000) {
      params.eattacker thread function_9636a38d5f29f36d("fireflyww_melee_kill");
    }
  }
}

function private function_6c4980ae7e17439c(clip, attacker, velocity, position, normal) {
  var_69659e84f6dce19c = position - normal;
  var_53680063ab708c7d = (clip.origin + var_69659e84f6dce19c) * 0.5;
  function_e433ce330de5ef4(attacker, var_53680063ab708c7d, vectortoangles(normal * -1), clip.owner);
  destroy_projectile();
}

function private function_858f56f250980678(impact_position, var_f85ab61758d5f08e) {
  if(!isent(var_f85ab61758d5f08e)) {
    return impact_position;
  }

  var_da20088ae67ad678 = vectorNormalize(var_f85ab61758d5f08e.origin - impact_position);
  return impact_position + var_da20088ae67ad678 * 8;
}

function private function_a5855cb20d635c85(dmg_struct) {
  idamage = dmg_struct.idamage;

  if(isPlayer(dmg_struct.eattacker)) {
    foreach(var_ab85e333d7ea3be0 in dmg_struct.eattacker getweaponslistprimaries()) {
      if(var_ab85e333d7ea3be0.basename == level.var_b3bbee3f7fb27588) {
        ww = var_ab85e333d7ea3be0;
        break;
      }
    }

    if(ww) {
      var_951c89546ec50477 = dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"get_pap_level", ww);

      switch (var_951c89546ec50477) {
        default:
          break;
        case 1:
          idamage *= level.var_60c1394e69f02bab.var_ae25c5d56adefe79;
          break;
        case 2:
          idamage *= level.var_60c1394e69f02bab.var_97164a5f0dfd86dc;
          break;
        case 3:
          idamage *= level.var_60c1394e69f02bab.var_204feab99962ffef;
          break;
        case 4:
          idamage *= level.var_60c1394e69f02bab.var_734e94209fa548aa;
          break;
      }
    }
  }

  return idamage;
}

function private function_baa87485292b417(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(objweapon.basename == level.var_b3bbee3f7fb27588 && instance.origin && isnumber(instance.health) && instance.health <= idamage) {
    eattacker thread function_6d2c8966a92cb950(instance.origin);
  }
}

function private function_6d2c8966a92cb950(impact_location) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait 0.1;

  if(self) {
    data = function_30fe75a7d047474f();

    foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
      if(!var_6340de0fa276cd8.var_c29d8da28257782b && var_6340de0fa276cd8.var_26e785d5f230c3c3 && distancesquared(impact_location, var_6340de0fa276cd8.origin) <= 4096) {
        var_6340de0fa276cd8.var_c29d8da28257782b = 1;
      }
    }
  }
}

function private function_8998cfa9b1d75620(dmg_struct) {
  if(dmg_struct.idamage > 0 && dmg_struct.smeansofdeath == "MOD_IMPACT") {
    if(isvector(dmg_struct.vpoint) && isvector(dmg_struct.vdir) && dmg_struct.eattacker) {
      var_2e11e0d472add032 = spawnscriptable("scriptable_ww_firefly_impact", dmg_struct.vpoint, vectortoangles(dmg_struct.vdir * -1));
      var_2e11e0d472add032 utility::function_7c10ea82c1e305b8("impact", dmg_struct.eattacker function_b6759d5040e13258("impact_ai"));
      var_2e11e0d472add032 utility::delaycall(2, &freescriptable);
      return;
    }

    if(dmg_struct.partname && self tagexists("j_spine4") && dmg_struct.eattacker) {
      var_2e11e0d472add032 = spawnscriptable("scriptable_ww_firefly_impact", self gettagorigin("j_spine4"), self gettagangles("j_spine4"));
      var_2e11e0d472add032 utility::function_7c10ea82c1e305b8("impact", dmg_struct.eattacker function_b6759d5040e13258("impact_ai"));
      var_2e11e0d472add032 utility::delaycall(2, &freescriptable);
    }
  }
}

function private function_3a0144540bf0f272(ai, attacker, weapon) {
  level endon(#"game_ended");
  self endon(#"death");
  attacker endon(#"death_or_disconnect");
  data = attacker function_30fe75a7d047474f();
  var_7017ea038b8731ce = attacker function_bd73336417b102ab(self.birthtime);
  var_18e98b596fbf7819 = var_7017ea038b8731ce.var_164183d729ab3306;

  if(!isDefined(var_7017ea038b8731ce.var_3fa0c305f3daa4a9)) {
    var_fbcb9eadd0ebaa63 = trace::ray_trace_get_all_results(self.origin, self.origin + (level.var_60c1394e69f02bab.var_6e45d8cfdf28c3c ?? 1200) * anglesToForward(self.angles), [ai, attacker]);

    foreach(result in var_fbcb9eadd0ebaa63) {
      if(result["hittype"] == "hittype_world") {
        var_7017ea038b8731ce.var_3fa0c305f3daa4a9 = result;
        break;
      }
    }

    if(isDefined(var_7017ea038b8731ce.var_3fa0c305f3daa4a9)) {
      var_7017ea038b8731ce.var_5d2ecfcfe5f07119 = function_c9a5cb5fd98eb173(var_7017ea038b8731ce.var_3fa0c305f3daa4a9["normal"]);
    } else {
      var_7017ea038b8731ce.var_5d2ecfcfe5f07119 = 0;
    }
  }

  if(isarray(var_18e98b596fbf7819)) {
    for(i = 0; i < var_18e98b596fbf7819.size; i++) {
      if(i == (self.var_79235a3229fa27 ?? -1) - 1) {
        info = var_18e98b596fbf7819[i];
        break;
      }
    }
  }

  if(!isDefined(info)) {
    return false;
  }

  if(!var_7017ea038b8731ce.var_5d2ecfcfe5f07119) {
    return false;
  }

  if(distancesquared(self.origin, var_7017ea038b8731ce.var_3fa0c305f3daa4a9["position"]) > squared(level.var_60c1394e69f02bab.var_cd421d1f5bcd59e4)) {
    return false;
  }

  corpse = ai getcorpseentity();

  if(!isDefined(corpse)) {
    return false;
  }

  hitloc = function_38baa36248321bc3(attacker);

  if(!isDefined(info.partname) || !corpse tagexists(info.partname)) {
    if(corpse tagexists("j_spineupper")) {
      info.partname = "j_spineupper";
    } else {
      return false;
    }
  }

  bone = info.partname;
  corpse endon(#"death");
  corpse function_dd258a3da9a2b4a1(86400);
  corpse startragdoll();
  waittillframeend();

  if(!isDefined(var_7017ea038b8731ce.var_546b525470d474ab)) {
    var_7017ea038b8731ce.var_546b525470d474ab = utility::spawn_tag_origin(corpse.origin + (0, 0, 60), corpse.angles);
  }

  mover = var_7017ea038b8731ce.var_546b525470d474ab;
  mover function_dda92e5e52815f46(0);
  constraint = spawnragdollconstraint(corpse, hitloc, bone, (0, 0, 0), 0);
  constraint.origin = mover.origin;
  constraint.angles = mover.angles;
  constraint linkTo(mover);
  mover.corpse = corpse;
  mover.constraint = constraint;

  if(!isDefined(mover.projectile)) {
    mover.projectile = self;
    mover thread function_2df79f707720badd(attacker);
  }

  return true;
}

function private function_9291f5d4eff972b8(ai, attacker) {
  level endon(#"game_ended");
  self endon(#"death");
  attacker endon(#"death_or_disconnect");
  corpse = ai getcorpseentity();
  centroid = ai getcentroid();

  if(!isDefined(corpse) || !isvector(centroid)) {
    return;
  }

  v_dir = vectorNormalize(centroid - self.origin);
  var_12bed86b076c8833 = clamp(v_dir[0] * 5000, -8000, 8000);
  var_12bed76b076c8600 = clamp(v_dir[1] * 5000, -8000, 8000);
  var_12beda6b076c8c99 = clamp((v_dir[2] + 150) * 1500, 0, 4000);
  v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
  corpse startragdollfromimpact(function_38baa36248321bc3(attacker), v_launch);
}

function private function_38baa36248321bc3(attacker) {
  var_7017ea038b8731ce = attacker function_bd73336417b102ab(self.birthtime);
  var_18e98b596fbf7819 = var_7017ea038b8731ce.var_164183d729ab3306;

  if(isarray(var_18e98b596fbf7819)) {
    for(i = 0; i < var_18e98b596fbf7819.size; i++) {
      if(i == (self.var_79235a3229fa27 ?? -1) - 1) {
        info = var_18e98b596fbf7819[i];
        break;
      }
    }
  }

  if(isDefined(info)) {
    return info.shitloc;
  }

  hitlocs = ["head", "left_arm_upper", "right_arm_upper", "left_leg_upper", "right_leg_upper"];
  index = randomintrange(0, hitlocs.size);
  return hitlocs[index];
}

function private function_2df79f707720badd(attacker) {
  level endon(#"game_ended");
  self endon(#"death");
  frame_duration = level.framedurationseconds ?? 0.05;
  var_3c7648720e2ce6ea = squared(level.var_60c1394e69f02bab.var_6e45d8cfdf28c3c);

  while(true) {
    if(isDefined(self.var_9093d7db187499fc)) {
      break;
    }

    if(isDefined(self.projectile.origin) && distancesquared(self.projectile.origin, attacker.origin) <= var_3c7648720e2ce6ea) {
      self moveTo(self.projectile.origin, frame_duration);
    } else {
      function_dda92e5e52815f46(0);
      break;
    }

    wait frame_duration;
  }

  if(isDefined(self.var_9093d7db187499fc)) {
    self moveTo(self.var_9093d7db187499fc, frame_duration);
    self waittill(#"movedone");

    if(isDefined(self.var_e4bb4059ae1c7935) && isDefined(self.corpse) && isDefined(self.constraint)) {
      self.var_e4bb4059ae1c7935 function_f34645d74874bc1e(self.corpse, self.constraint);
      attacker function_ee1bc18c858fbf68(self.var_e4bb4059ae1c7935, 1);
    } else {
      function_dda92e5e52815f46(0);
    }
  }

  self delete();
}

function private function_f34645d74874bc1e(corpse, constraint) {
  self.corpse = corpse;

  if(constraint islinked()) {
    constraint unlink();
  }

  constraint linkTo(self);
  self.constraint = constraint;
}

function private function_dda92e5e52815f46(var_f91ebdbd028a2af8) {
  if(!var_f91ebdbd028a2af8 && isDefined(self.corpse)) {
    self.corpse function_dd258a3da9a2b4a1(20);
    self.corpse = undefined;
  }

  if(isDefined(self.constraint)) {
    if(self.constraint islinked()) {
      self.constraint unlink();
    }

    self.constraint delete();
    self.constraint = undefined;
  }
}

function private function_ee1bc18c858fbf68(var_89ed6c8b5f2e12c3, var_e9a4aef7c8832ef6 = 1) {
  if(!isDefined(self)) {
    return;
  }

  data = function_30fe75a7d047474f();

  if(var_e9a4aef7c8832ef6) {
    if(!isDefined(data.var_24050ca398f0035b)) {
      data.var_24050ca398f0035b = [];
    }

    data.var_24050ca398f0035b[data.var_24050ca398f0035b.size] = var_89ed6c8b5f2e12c3;
  } else {
    var_89ed6c8b5f2e12c3 function_dda92e5e52815f46(0);

    if(isarray(data.var_24050ca398f0035b) && arraycontains(data.var_24050ca398f0035b, var_89ed6c8b5f2e12c3)) {
      data.var_24050ca398f0035b = arrayremove(data.var_24050ca398f0035b, var_89ed6c8b5f2e12c3);
    }
  }

  while(data.var_24050ca398f0035b.size > (level.var_60c1394e69f02bab.var_e58354164df1c698 ?? 2)) {
    var_957239c53a8147b = data.var_24050ca398f0035b[0];
    var_957239c53a8147b function_dda92e5e52815f46(0);
    data.var_24050ca398f0035b = arrayremove(data.var_24050ca398f0035b, var_957239c53a8147b);
  }
}

function private function_980c80fce5c43540(weapon_name) {
  data = function_30fe75a7d047474f();
  data.var_9e67629c55e126b9 = -1;

  while(true) {
    self waittill(#"weapon_fired", weapon, var_eb6b972a202a0301, var_7aba160c59dd114b, server_time);

    if((weapon.basename ?? "") == weapon_name && weapon.isalternate && weapon.type == "bullet") {
      if(server_time == data.var_9e67629c55e126b9) {
        continue;
      }

      data.var_9e67629c55e126b9 = server_time;

      if(data.var_100d3ff729063068) {
        function_93591513280bed6d(weapon);
        thread function_9636a38d5f29f36d("fireflyww_overload");
      }
    }

    waitframe();
  }
}

function private function_80fac4b4e2140d45(weapon_name) {
  data = function_30fe75a7d047474f();
  data.var_3c31e8277948f206 = 0;

  while(true) {
    if(self isreloading()) {
      if(!data.var_3c31e8277948f206) {
        data.var_3c31e8277948f206 = 1;
        thread function_6675c4cfd0ef61e0(weapon_name);
      }

      waitframe();
      continue;
    }

    data.var_3c31e8277948f206 = 0;
    self waittill(#"reload_start");
  }
}

function private function_9118bc662bf7289d() {
  var_ff8660614263732d = level.var_60c1394e69f02bab.var_f2c4e1253303bede ?? 1;

  if(utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_speedcola")) {
    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"speedcola_classic_formula")) {
      var_ff8660614263732d *= getdvarfloat(@ "hash_855fb39cd1353312", 0.5);
    } else {
      var_ff8660614263732d *= getdvarfloat(@ "hash_a9a3cfa5bab0ad6b", 0.7);
    }
  }

  return var_ff8660614263732d;
}

function private function_6675c4cfd0ef61e0(weapon_name) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon("stop_monitor_" + weapon_name + "_state");
  self endon(#"weapon_fired");
  self endon(#"melee_fired");
  wait function_9118bc662bf7289d();
  data = function_30fe75a7d047474f();

  if(self.currentweapon.basename != weapon_name) {
    return;
  }

  var_d9885159568a1399 = 0;

  foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
    if(isDefined(var_6340de0fa276cd8) && !var_6340de0fa276cd8.var_2ad511590a4f71c1) {
      var_d9885159568a1399 = 1;
      break;
    }
  }

  childthread function_4b396e997a3479da();

  if(data.var_c59e56a170572af9 > 0) {
    var_c59e56a170572af9 = data.var_c59e56a170572af9;
    data.var_c59e56a170572af9 = 0;
    var_d9885159568a1399 = 1;
  }

  if(isnumber(var_c59e56a170572af9)) {
    thread function_5bf9e25adcf5cd49(var_c59e56a170572af9, self.currentweapon);
  }
}

function private function_4b396e997a3479da(var_32d40f2754480b34) {
  data = function_30fe75a7d047474f();
  data.var_be47beaa43e16b32 = undefined;

  while(data.var_cbe730c624b3fc11.size > 0) {
    foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
      if(isDefined(var_6340de0fa276cd8) && !var_6340de0fa276cd8.var_2ad511590a4f71c1) {
        var_6340de0fa276cd8.var_2ad511590a4f71c1 = 1;
        var_6340de0fa276cd8 thread function_3b6d546f3899c8cd(0, self.currentweapon);
        data.var_cbe730c624b3fc11 = arrayremove(data.var_cbe730c624b3fc11, var_6340de0fa276cd8);
        break;
      }
    }

    wait_time = level.var_60c1394e69f02bab.var_8e1cb193ae553ee0 ?? 0.2;
    wait wait_time;
  }

  if(!var_32d40f2754480b34 && !data.var_be47beaa43e16b32) {
    thread function_9636a38d5f29f36d("fireflyww_spike_recall");
  }
}

function private function_3b6d546f3899c8cd(wait_time, weapon_object, var_5262caaa19a27fe6 = 0) {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  wait wait_time;

  if(isDefined(self)) {
    if(var_5262caaa19a27fe6) {
      script_model = self;
    } else {
      script_model = function_312858579fed8dea(self);
    }

    player = self.owner;

    if(player) {
      if(script_model isscriptable()) {
        script_model utility::function_7c10ea82c1e305b8("vfx", player function_b6759d5040e13258("trail"));
        script_model utility::function_7c10ea82c1e305b8("fx_aux", player function_b6759d5040e13258("back_trace"));

        if(script_model.impact_fx && script_model.impact_fx isscriptableinstance()) {
          script_model.impact_fx utility::function_7c10ea82c1e305b8("impact", player function_b6759d5040e13258("impact_decal_death"));
          script_model.impact_fx utility::function_32b24db3127bff40("impact_floor", "off");
          script_model.impact_fx utility::delaycall(10, &freescriptable);
        }
      }

      player function_ee1bc18c858fbf68(script_model, 0);
      script_model thread function_b46ae87d622ca49b(player, weapon_object, self.var_26e785d5f230c3c3);
    }
  }
}

function private function_b46ae87d622ca49b(owner, weapon_object, var_26e785d5f230c3c3) {
  level endon(#"game_ended");
  self endon(#"death");
  travel_time = level.var_60c1394e69f02bab.var_1213342b0ba595bb ?? 0.5;
  destination = function_ce437aa15730b74f(owner);

  if(isDefined(destination)) {
    thread function_1764371df02fc41c(travel_time, owner);
    thread function_3122e668cbf566aa(owner);
    level thread function_f41321946425d113(self, self.origin, destination, travel_time * 0.5, owner, var_26e785d5f230c3c3, weapon_object);
    thread function_768c2519f0fda4d1(destination, travel_time, gettime());
    self waittill(#"movedone");

    if(owner && isalive(owner)) {
      owner function_d9faa7ba86765c04(weapon_object, level.var_60c1394e69f02bab.var_86ecc59db88c9f10 ?? 1);
    }

    waitframe();

    if(isDefined(self)) {
      self delete();
    }

    return;
  }

  thread function_a37a744a04a7b209();
}

function private function_1764371df02fc41c(var_d2f2e2bc1f91f993, owner) {
  self endon(#"death");
  self endon(#"movedone");
  frame_duration = level.framedurationseconds ?? 0.05;

  while(var_d2f2e2bc1f91f993 > 0) {
    end_point = function_ce437aa15730b74f(owner);

    if(!isDefined(end_point)) {
      thread function_a37a744a04a7b209(frame_duration);
      break;
    }

    self moveTo(end_point, var_d2f2e2bc1f91f993);
    wait frame_duration;
    var_d2f2e2bc1f91f993 -= frame_duration;
  }
}

function private function_3122e668cbf566aa(owner) {
  self endon(#"death");
  owner endon(#"death_or_disconnect");
  var_b6db665dffb89c19 = 0.1;

  while(true) {
    end_point = function_ce437aa15730b74f(owner);

    if(!isvector(end_point)) {
      break;
    }

    direction_vector = vectorNormalize(self.origin - end_point);
    target_angles = vectortoangles(direction_vector);

    if(!isDefined(self.var_ecd964171fdc14ae) || anglesdelta(self.var_ecd964171fdc14ae, target_angles) > 1) {
      self rotateTo(target_angles, var_b6db665dffb89c19 * 0.9);
      self.var_ecd964171fdc14ae = target_angles;
    }

    wait var_b6db665dffb89c19;
  }
}

function private function_ce437aa15730b74f(owner) {
  if(!isalive(owner)) {
    return;
  }

  if(owner getcamerathirdperson()) {
    var_82f0fb6dc1c89261 = owner gettagorigin("tag_flash", 1);
  } else {
    var_93de29beb2a976c1 = level.var_60c1394e69f02bab.var_174f007fc88bf308 ?? (18, -2, -4);
    target_position = rotatevector(var_93de29beb2a976c1, owner getplayerangles());
    var_82f0fb6dc1c89261 = owner getvieworigin() + target_position;
  }

  if(!isDefined(var_82f0fb6dc1c89261)) {
    var_82f0fb6dc1c89261 = owner getcentroid();
  }

  return var_82f0fb6dc1c89261;
}

function private function_f41321946425d113(script_model, start, end, wait_time, owner, var_d4c46d65bedd5f9f, weapon_object) {
  level endon(#"game_ended");
  owner endon(#"death_or_disconnect");
  wait wait_time;
  destination = function_ce437aa15730b74f(owner);

  if(isDefined(destination)) {
    end = destination;
  }

  hit_count = script_model.hit_count ?? 0;
  var_7560c98f0977e6f4 = [owner];
  var_ef2ead7c33552119 = level.var_60c1394e69f02bab.var_46832807e43a7308 ?? 1;

  if(isagent(var_d4c46d65bedd5f9f) && isalive(var_d4c46d65bedd5f9f)) {
    stun_duration = level.var_60c1394e69f02bab.var_6b71bd2951eccdb8 ?? 1;

    if(var_d4c46d65bedd5f9f.aicategory == "normal" && !var_d4c46d65bedd5f9f zombie_knockdown::function_19d6107cb6bdff5c()) {
      var_d4c46d65bedd5f9f zombie_knockdown::function_6fc167d4a3590991(var_d4c46d65bedd5f9f.origin);
    } else if(var_d4c46d65bedd5f9f.aicategory == "special" && !var_d4c46d65bedd5f9f zombie_knockdown::function_19d6107cb6bdff5c()) {
      if(var_d4c46d65bedd5f9f zombie_stun::is_stunned()) {
        var_d4c46d65bedd5f9f zombie_knockdown::function_6fc167d4a3590991(var_d4c46d65bedd5f9f.origin);
      } else {
        var_d4c46d65bedd5f9f zombie_stun::stun_ai(stun_duration);
      }
    } else if((var_d4c46d65bedd5f9f.aicategory == "elite" || var_d4c46d65bedd5f9f.aicategory == "hvt") && !var_d4c46d65bedd5f9f zombie_knockdown::function_19d6107cb6bdff5c()) {
      if(var_d4c46d65bedd5f9f zombie_stun::is_stunned()) {
        if(isnumber(var_d4c46d65bedd5f9f._blackboard.zombieStunEndTime)) {
          var_33ee523ea17a69c5 = utility::function_6f5d2e1f1ff70482(var_d4c46d65bedd5f9f._blackboard.zombieStunEndTime - gettime());
        } else {
          var_33ee523ea17a69c5 = 0;
        }

        if(var_33ee523ea17a69c5 > 1) {
          var_d4c46d65bedd5f9f zombie_knockdown::function_6fc167d4a3590991(var_d4c46d65bedd5f9f.origin);
        } else {
          var_d4c46d65bedd5f9f zombie_stun::stun_ai(stun_duration + var_33ee523ea17a69c5);
        }
      } else {
        var_d4c46d65bedd5f9f zombie_stun::stun_ai(stun_duration);
      }
    }

    var_d4c46d65bedd5f9f dodamage(var_ef2ead7c33552119, start, owner, undefined, undefined, weapon_object);
    var_7560c98f0977e6f4[var_7560c98f0977e6f4.size] = var_d4c46d65bedd5f9f;
    hit_count++;
  }

  trace = trace::sphere_trace_get_all_results(start, end, 16, var_7560c98f0977e6f4, undefined, undefined, 1);
  hit_count = function_84188f3d8fc324c1(trace, hit_count, var_ef2ead7c33552119, start, owner, weapon_object);

  if(hit_count > 0) {
    var_f288afb4572c3cdc = namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(owner, level.var_b3bbee3f7fb27588, hit_count * 5);

    if(var_f288afb4572c3cdc) {
      data = owner function_30fe75a7d047474f();
      data.var_be47beaa43e16b32 = 1;
      owner thread function_9636a38d5f29f36d("fireflyww_life_steal");
      owner thread function_1ddca3b97638423a();
    }
  }
}

function private function_84188f3d8fc324c1(trace, hit_count, var_ef2ead7c33552119, start, owner, weapon_object) {
  zombies = [];

  foreach(trace_result in trace) {
    if(isai(trace_result["entity"]) && isalive(trace_result["entity"]) && !isDefined(trace_result["entity"].var_bd22ba6c600a23a3) && isDefined(trace_result["entity"].aicategory)) {
      if(trace_result["entity"] val::get("damage")) {
        zombies[zombies.size] = trace_result["entity"];
      }
    }
  }

  while(true) {
    if(zombies.size < 1 || hit_count >= (level.var_60c1394e69f02bab.var_40f0980a5fdc6c4d ?? 3)) {
      break;
    }

    zombie = owner utility::function_4113d68e8e0a401f(zombies);

    if(isDefined(zombie)) {
      hit_count++;
      zombie dodamage(var_ef2ead7c33552119, start, owner, undefined, undefined, weapon_object);
      zombies = arrayremove(zombies, zombie);
      continue;
    }

    break;
  }

  return hit_count;
}

function private function_1ddca3b97638423a() {
  self notify(#"hash_277c12f4255fc80a");
  self endon(#"hash_277c12f4255fc80a");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  utility::function_32b24db3127bff40("lightray_fx", "on");
  wait 2;
  utility::function_32b24db3127bff40("lightray_fx", "off");
}

function private function_768c2519f0fda4d1(destination, var_8e7de9e9153f086, var_d1cc9f0ea63c7a1) {
  level endon(#"game_ended");
  self endon(#"death");
  var_8158e5850ee48ccf = 0;
  var_6ece156fff17f17b = arraycombine(level.var_76c45cae2094c966, powerups::function_8ee77fc699f9d8c3().active_powerups);
  var_6ece156fff17f17b = function_5713d46873b29625(var_6ece156fff17f17b);
  var_51d97ffc4467e4de = getentitylessscriptablearray(undefined, undefined, self.origin, 40);

  if(function_7c6ce62e500be23e(var_51d97ffc4467e4de)) {
    var_8158e5850ee48ccf++;

    if(var_8158e5850ee48ccf >= (level.var_60c1394e69f02bab.var_57caf24e25bac3a7 ?? 1)) {
      return;
    }
  }

  while(true) {
    foreach(var_5bde1adc9ae7913b in var_6ece156fff17f17b) {
      if(!isDefined(var_5bde1adc9ae7913b) || var_5bde1adc9ae7913b.var_3542eed684e39d18 || distancesquared(self.origin, var_5bde1adc9ae7913b.origin) > squared(40)) {
        continue;
      }

      if(var_5bde1adc9ae7913b.disable_dragged) {
        continue;
      }

      if(!var_5bde1adc9ae7913b val::get("allow_secondary_attack_damage")) {
        continue;
      }

      move_time = var_8e7de9e9153f086 - utility::function_6f5d2e1f1ff70482(gettime() - var_d1cc9f0ea63c7a1);
      move_time = clamp(move_time, 0.05, 10);

      if(isent(var_5bde1adc9ae7913b)) {
        if(var_5bde1adc9ae7913b islinked()) {
          var_5bde1adc9ae7913b unlink();
        }

        var_5bde1adc9ae7913b thread function_bd9bc87dd83c6ae5(move_time, self.owner);
        var_5bde1adc9ae7913b utility::ent_flag_clear("fireflyww_is_retrieved");
        var_5bde1adc9ae7913b.var_3542eed684e39d18 = 1;
        var_8158e5850ee48ccf++;
      } else if(var_5bde1adc9ae7913b isscriptableinstance()) {
        if(isDefined(var_5bde1adc9ae7913b.linkedparent)) {
          var_5bde1adc9ae7913b utility::scriptable_clearparententity();
        }

        tag_origin = utility::spawn_model("tag_origin");
        tag_origin.origin = self.origin;
        tag_origin.angles = self.angles;
        var_5bde1adc9ae7913b.tag_origin = tag_origin;
        var_5bde1adc9ae7913b utility::scriptable_setparententity(tag_origin);
        tag_origin thread function_bd9bc87dd83c6ae5(move_time, self.owner);
        var_5bde1adc9ae7913b utility::ent_flag_clear("fireflyww_is_retrieved");
        var_5bde1adc9ae7913b.var_3542eed684e39d18 = 1;
        var_8158e5850ee48ccf++;
      }

      if(var_5bde1adc9ae7913b.var_3542eed684e39d18) {
        if(isDefined(var_5bde1adc9ae7913b.mesh_mdl)) {
          var_5bde1adc9ae7913b.mesh_mdl thread function_bd9bc87dd83c6ae5(move_time, self.owner);
        }

        var_5bde1adc9ae7913b thread function_24705499d4836eef(move_time, self.owner);
      }

      if(var_8158e5850ee48ccf >= (level.var_60c1394e69f02bab.var_57caf24e25bac3a7 ?? 1)) {
        return;
      }
    }

    throttle::throttle_wait_in_queue(level.fireflyww_retrievable_throttle, self);
  }
}

function private function_7c6ce62e500be23e(var_51d97ffc4467e4de) {
  if(!isPlayer(self.owner)) {
    return false;
  }

  foreach(scriptable in var_51d97ffc4467e4de) {
    if(!isDefined(scriptable)) {
      continue;
    }

    if(scriptable.var_66f56a71f5cd80d7 && self.owner[[scriptable.var_66f56a71f5cd80d7]](scriptable)) {
      return true;
    }
  }

  return false;
}

function private function_bd9bc87dd83c6ae5(var_d524330523e6df2d, owner) {
  self endon(#"death");
  self endon(#"movedone");
  frame_duration = level.framedurationseconds ?? 0.05;
  var_d2f2e2bc1f91f993 = var_d524330523e6df2d;

  while(var_d2f2e2bc1f91f993 > 0) {
    end_point = function_ce437aa15730b74f(owner);

    if(!isDefined(end_point)) {
      break;
    }

    self moveTo(end_point, var_d2f2e2bc1f91f993);
    var_d2f2e2bc1f91f993 -= frame_duration;
    wait frame_duration;
  }
}

function private function_24705499d4836eef(move_time, player) {
  self endon(#"death");
  wait move_time + 0.1;
  params = {};
  params.object = self;
  params.player = player;
  callback::callback("mq_time_grabbed", params);
  ground_pos = utility::drop_to_ground(self.origin, 10, undefined, undefined, level.var_60c1394e69f02bab.var_273e986469da1458 ?? undefined);
  time = distance(ground_pos, self.origin) / 100;
  time = clamp(time, 0.05, 10);

  if(isDefined(self.item)) {
    self.item common_item::function_725abd79805e767e();
  }

  if(isent(self)) {
    if(self islinked()) {
      self unlink();
    }

    self moveTo(ground_pos, time);
  } else if(self isscriptableinstance()) {
    if(self.linkedparent.owner) {
      utility::scriptable_clearparententity();
    }

    if(self.tag_origin) {
      tag_origin = self.tag_origin;
    } else {
      tag_origin = utility::spawn_model("tag_origin");
      tag_origin.origin = self.origin;
      tag_origin.angles = self.angles;
      utility::scriptable_setparententity(tag_origin);
    }

    tag_origin moveTo(ground_pos, time);
    utility::delaythread(time, &function_205f3a140d97afb5, tag_origin);
  }

  if(isDefined(self.mesh_mdl)) {
    self.mesh_mdl moveTo(ground_pos, time);
  }

  wait time + 0.1;
  utility::ent_flag_set("fireflyww_is_retrieved");
  self.var_3542eed684e39d18 = 0;
}

function private function_205f3a140d97afb5(tag_origin) {
  if(isDefined(self)) {
    utility::scriptable_clearparententity();
  }

  if(isDefined(tag_origin)) {
    if(tag_origin islinked()) {
      if(isDefined(self)) {
        common_item::function_725abd79805e767e();
      }

      tag_origin unlink();
    }

    tag_origin delete();
  }
}

function private function_b190a58d96c55ce6(params) {
  if(isDefined(params.item)) {
    if(isDefined(params.spawnoptions.var_f35b5b18b029c493) && !params.spawnoptions.var_f35b5b18b029c493) {
      return;
    }

    item = params.item;
    item endon(#"death");

    while(true) {
      waitframe();

      if(!isDefined(item)) {
        return;
      }

      if(item function_ef43fd0a946e1594()) {
        break;
      }
    }

    wait 0.5;
    function_6bad73e13df6963b(item);
  }
}

function private function_6bad73e13df6963b(entity) {
  level.var_76c45cae2094c966 = function_5713d46873b29625(level.var_76c45cae2094c966);
  level.var_76c45cae2094c966 = arraycombineunique(level.var_76c45cae2094c966, [entity]);
}

function private function_b5b50fd05d69ab45(weapon_name) {
  level endon(#"game_ended");
  assert(isDefined(level.var_60c1394e69f02bab.var_6e45d8cfdf28c3c), "<dev string:xcd>");
  assert(isDefined(level.var_60c1394e69f02bab.var_f84704015fb997f), "<dev string:xfb>");
  var_3c7648720e2ce6ea = squared(level.var_60c1394e69f02bab.var_6e45d8cfdf28c3c);
  var_9bd2856ecabeb3e1 = squared(level.var_60c1394e69f02bab.var_6e45d8cfdf28c3c - level.var_60c1394e69f02bab.var_f84704015fb997f);

  while(true) {
    foreach(player in level.players) {
      data = player function_30fe75a7d047474f();
      var_588548377381f051 = 0;
      var_9cbf2752e43f39d2 = 0;
      var_7d582793e6d013c2 = 0;

      if(isarray(data.var_cbe730c624b3fc11)) {
        foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
          if(isDefined(var_6340de0fa276cd8) && !var_6340de0fa276cd8.var_2ad511590a4f71c1) {
            if(var_6340de0fa276cd8.var_c29d8da28257782b && var_6340de0fa276cd8.var_26e785d5f230c3c3) {
              if(var_6340de0fa276cd8.var_26e785d5f230c3c3.classname == "script_origin") {
                var_6340de0fa276cd8.var_26e785d5f230c3c3 delete();
              }

              if(var_6340de0fa276cd8 islinked()) {
                var_6340de0fa276cd8 unlink();
              }

              var_6340de0fa276cd8.var_26e785d5f230c3c3 = undefined;
            }

            var_8b99aa939cecd287 = distancesquared(player.origin, var_6340de0fa276cd8.origin);

            if(var_8b99aa939cecd287 > var_9bd2856ecabeb3e1 && var_8b99aa939cecd287 <= var_3c7648720e2ce6ea) {
              var_7d582793e6d013c2 = 1;
              var_6340de0fa276cd8.script_model utility::function_32b24db3127bff40("sound", "disappear_warning_loop");
              continue;
            }

            if(var_8b99aa939cecd287 > var_3c7648720e2ce6ea) {
              var_6340de0fa276cd8 thread function_51f7588d370b248d();
              continue;
            }

            var_6340de0fa276cd8.script_model utility::function_32b24db3127bff40("sound", "off");
          }
        }

        data.var_cbe730c624b3fc11 = function_5713d46873b29625(data.var_cbe730c624b3fc11);
        var_1397c0cd1c2d400 = 0;

        foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
          if(!var_6340de0fa276cd8.var_2ad511590a4f71c1 && !var_6340de0fa276cd8.losing) {
            var_1397c0cd1c2d400++;
          }
        }

        if(var_1397c0cd1c2d400 > 0) {
          var_588548377381f051 = 1;

          if(player bgb::is_enabled("stock_option") || player bgb::is_enabled("free_fire")) {
            var_9cbf2752e43f39d2 = 1;
          }
        }

        if(var_1397c0cd1c2d400 > 9) {
          var_c37d23922413876 = var_1397c0cd1c2d400 - 9;

          foreach(var_ab85e333d7ea3be0 in player getweaponslistprimaries()) {
            if(var_ab85e333d7ea3be0.basename == level.var_b3bbee3f7fb27588) {
              ww = var_ab85e333d7ea3be0;
              break;
            }
          }

          if(ww) {
            foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
              if(!var_6340de0fa276cd8.var_2ad511590a4f71c1 && !var_6340de0fa276cd8.losing) {
                var_6340de0fa276cd8 thread function_51f7588d370b248d();
                var_c37d23922413876--;

                if(var_c37d23922413876 <= 0) {
                  break;
                }
              }
            }
          }
        }
      }

      if(var_7d582793e6d013c2) {
        player utility::ent_flag_set("fireflyww_oob_warning_key");
      } else {
        player utility::ent_flag_clear("fireflyww_oob_warning_key");
      }

      if(player getcurrentweapon().basename == weapon_name) {
        player val::set(weapon_name, "allow_reload_without_reserve_ammo", var_588548377381f051);
        player val::set(weapon_name, "allow_reload_when_clip_full", var_9cbf2752e43f39d2);
      }

      waitframe();
    }

    wait 0.5;
  }
}

function private function_2001d28351c368ee() {
  data = function_30fe75a7d047474f();

  if(isarray(data.var_cbe730c624b3fc11)) {
    foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
      if(var_6340de0fa276cd8 && !var_6340de0fa276cd8.losing && !var_6340de0fa276cd8.var_2ad511590a4f71c1) {
        var_6340de0fa276cd8 thread function_51f7588d370b248d();
      }

      waitframe();
    }

    data.var_cbe730c624b3fc11 = function_5713d46873b29625(data.var_cbe730c624b3fc11);
  }
}

function private function_51f7588d370b248d() {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  self.losing = 1;
  script_model = function_312858579fed8dea(self);

  if(isDefined(self.owner)) {
    self.owner function_ee1bc18c858fbf68(script_model, 0);
  }

  if(isDefined(script_model)) {
    script_model thread function_a37a744a04a7b209();

    if(script_model.impact_fx && script_model.impact_fx isscriptableinstance()) {
      script_model.impact_fx freescriptable();
    }
  }
}

function private function_312858579fed8dea(grenade) {
  model = grenade.script_model;
  model.owner = grenade.owner;

  if(grenade.script_model) {
    grenade.script_model unlink();
  }

  if(grenade.var_26e785d5f230c3c3.classname == "script_origin") {
    grenade.var_26e785d5f230c3c3 delete();
    grenade.var_26e785d5f230c3c3 = undefined;
  }

  if(grenade islinked()) {
    grenade unlink();
  }

  if(isDefined(grenade)) {
    grenade delete();
  }

  return model;
}

function private function_a37a744a04a7b209(var_dd778033ae1cf585 = 0.8, var_bc6f751b2a6c4554 = 0) {
  level endon(#"game_ended");
  self endon(#"death");

  if(self isscriptable()) {
    if(var_bc6f751b2a6c4554) {
      utility::function_7c10ea82c1e305b8("sound", "lost_warning");
    } else {
      utility::function_7c10ea82c1e305b8("sound", "disappear_warning");
    }

    state = "oob";

    if(isPlayer(self.owner)) {
      state = self.owner function_b6759d5040e13258("oob");
    }

    utility::function_7c10ea82c1e305b8("vfx", state);
  }

  wait var_dd778033ae1cf585;
  self delete();
}

function private on_add_pap_attachments(params, weapon_name) {
  if(!isweapon(params.weapon) || params.weapon.basename != weapon_name) {
    return;
  }

  if(params.weapon canuseattachment("sat_rec_ww_firefly_pap")) {
    index = function_89071df683def548(params.attachments, "sat_rec_ww_firefly");

    if(isDefined(index)) {
      var_fd98dfe6f63a2c95 = params.var_f1614eef81f0bdd2["sat_rec_ww_firefly"];
      params.attachments[index] = undefined;
      params.attachments = function_5713d46873b29625(params.attachments);
      params.attachments[params.attachments.size] = "sat_rec_ww_firefly_pap";
      params.var_f1614eef81f0bdd2["sat_rec_ww_firefly_pap"] = var_fd98dfe6f63a2c95;
      params.var_f1614eef81f0bdd2["sat_rec_ww_firefly"] = undefined;
    }
  }

  assert(level.var_60c1394e69f02bab.var_8617ebba787217fa, "<dev string:x11f>");
  var_6c5a26999a4c3442 = level.var_60c1394e69f02bab.var_8617ebba787217fa ?? "none";

  if(params.weapon canuseattachment(var_6c5a26999a4c3442)) {
    index = function_89071df683def548(params.attachments, var_6c5a26999a4c3442);

    if(!isDefined(index)) {
      params.attachments[params.attachments.size] = var_6c5a26999a4c3442;
      params.var_f1614eef81f0bdd2[var_6c5a26999a4c3442] = 0;
    }

    if(isPlayer(self)) {
      key = "fireflyww_pap_tutorial_message_has_displayed";

      if(!utility::ent_flag(key)) {
        utility::ent_flag_set(key);
        thread ww_shared::show_hud_tutorial_message(&"zm_sat_firefly/zm_ww_firefly_tutorial_message_pack");
      }
    }
  }

  if(isPlayer(self)) {
    function_2001d28351c368ee();
  }
}

function private function_89071df683def548(attachments, target) {
  foreach(index, name in attachments) {
    if(name == target) {
      return index;
    }
  }
}

function private function_f352e84e52df9704(weapon_name, var_100d3ff729063068) {
  self notify(#"hash_a8c0d3453b72e980");
  self endon(#"hash_a8c0d3453b72e980");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait 1;

  if(!var_100d3ff729063068) {
    if(!level.var_f301f415610b1eef) {
      weapon_obj = weapon::buildweapon(weapon_name, ["sat_rec_ww_firefly_pap"]);
      var_799eca1b8dedac8d = function_2535619d314c1099(weapon_obj, (self.origin ?? (0, 0, 0)) + (0, 0, -100000), (0, 0, 0));
      level.var_f301f415610b1eef = var_799eca1b8dedac8d;
    }

    return;
  }

  if(level.var_f301f415610b1eef) {
    level.var_f301f415610b1eef delete();
    level.var_f301f415610b1eef = undefined;
  }
}

function private function_b711d8e6dc0f228c(weapon_name) {
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"hash_69562b0de38a064f", param);

    switch (param) {
      case 1:
        function_3f3f920227bb39a2(weapon_name);
        break;
      case 2:
        function_cb8d848c67a23493();
        break;
      default:
        break;
    }
  }
}

function private function_3f3f920227bb39a2(weapon_name) {
  thread function_3984ea3bccac9b33(weapon_name);
  utility::function_32b24db3127bff40("fireflyww_charge", "start");
}

function private function_cb8d848c67a23493() {
  self notify(#"hash_f3fbb9bbcddeed13");

  if(utility::function_9f2c41c1dcc8c94("fireflyww_charge", "start")) {
    utility::function_32b24db3127bff40("fireflyww_charge", "end");
  }

  data = function_30fe75a7d047474f();

  if(isarray(data.var_cbe730c624b3fc11)) {
    foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
      if(var_6340de0fa276cd8.script_model && var_6340de0fa276cd8.script_model isscriptable()) {
        if(var_6340de0fa276cd8.script_model utility::function_9f2c41c1dcc8c94("fx_aux", function_b6759d5040e13258("overheat_glow"))) {
          var_6340de0fa276cd8.script_model utility::function_7c10ea82c1e305b8("fx_aux", "off");
        }
      }
    }
  }
}

function private function_3984ea3bccac9b33(weapon_name) {
  self notify(#"hash_c943d196ad7a0325");
  self endon(#"hash_c943d196ad7a0325");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon("stop_monitor_" + weapon_name + "_state");
  self endon(#"hash_f3fbb9bbcddeed13");
  wait 0.2;
  data = function_30fe75a7d047474f();

  if(isarray(data.var_cbe730c624b3fc11)) {
    foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
      if(var_6340de0fa276cd8 && !var_6340de0fa276cd8.var_2ad511590a4f71c1 && var_6340de0fa276cd8.script_model && var_6340de0fa276cd8.script_model isscriptable()) {
        var_6340de0fa276cd8.script_model utility::function_7c10ea82c1e305b8("fx_aux", function_b6759d5040e13258("overheat_glow"));
        wait level.var_60c1394e69f02bab.var_c846d848385ef67b ?? 0.2;
      }
    }
  }
}

function private function_93591513280bed6d(weapon_object) {
  data = function_30fe75a7d047474f();
  var_2cbc1bcdaf650f3 = [];
  var_a3fe9e4c0dc1f2e0 = [];

  foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
    if(isDefined(var_6340de0fa276cd8)) {
      if(var_6340de0fa276cd8.var_2ad511590a4f71c1) {
        var_2cbc1bcdaf650f3[var_2cbc1bcdaf650f3.size] = var_6340de0fa276cd8;
        continue;
      }

      var_a3fe9e4c0dc1f2e0[var_a3fe9e4c0dc1f2e0.size] = var_6340de0fa276cd8;
    }
  }

  data.var_cbe730c624b3fc11 = var_2cbc1bcdaf650f3;
  wait_time = 0;

  foreach(var_13929c74c198f67d in var_a3fe9e4c0dc1f2e0) {
    var_13929c74c198f67d thread function_f5bb115ffa28f1ac(self, weapon_object, wait_time);
    wait_time += level.var_60c1394e69f02bab.var_c846d848385ef67b ?? 0.2;
  }
}

function private function_f5bb115ffa28f1ac(owner, weapon_object, wait_time) {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");
  wait wait_time;

  if(self.script_model) {
    owner function_ee1bc18c858fbf68(self.script_model, 0);
    self.script_model.owner = owner;
    script_model = self.script_model;
  }

  if(self.var_26e785d5f230c3c3.classname == "script_origin") {
    self.var_26e785d5f230c3c3 delete();
    self.var_26e785d5f230c3c3 = undefined;
  }

  if(self islinked()) {
    self unlink();
  }

  if(self.normal) {
    self.origin += self.normal * 5;
  }

  waitframe();

  if(script_model) {
    script_model thread function_3b6d546f3899c8cd(0, weapon_object, 1);
  }

  self detonate(owner);
}

function private function_d9faa7ba86765c04(weapon, var_86f495575b9f5bec, var_2a94a031109f86be = 1) {
  var_e1a80df47c1ad541 = self getweaponammoclip(weapon);
  var_e8bf1fc3923add59 = self getweaponammostock(weapon);
  clip_size = weaponclipsize(weapon);

  if(var_2a94a031109f86be) {
    var_9c80f053f91acee6 = var_e1a80df47c1ad541 + var_86f495575b9f5bec;

    if(var_9c80f053f91acee6 > clip_size) {
      var_4f5666059082fbac = var_e8bf1fc3923add59 + var_9c80f053f91acee6 - clip_size;
      var_9c80f053f91acee6 = clip_size;
    } else {
      var_4f5666059082fbac = var_e8bf1fc3923add59;
    }
  } else {
    var_4f5666059082fbac = var_e8bf1fc3923add59 + var_86f495575b9f5bec;

    if(var_4f5666059082fbac < 0) {
      var_9c80f053f91acee6 = var_e1a80df47c1ad541 + var_4f5666059082fbac;
      var_4f5666059082fbac = 0;
    } else {
      var_9c80f053f91acee6 = var_e1a80df47c1ad541;
    }
  }

  self setweaponammoclip(weapon, var_9c80f053f91acee6);
  self setweaponammostock(weapon, var_4f5666059082fbac);
}

function private function_5bf9e25adcf5cd49(var_abd239ccb2b4db77, weapon) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait level.var_60c1394e69f02bab.var_85e2a24d113862c4 ?? 3;
  function_d9faa7ba86765c04(weapon, var_abd239ccb2b4db77);
}

function private function_176013519395df42(params, weapon_name) {
  key = "fireflyww_tutorial_message_has_displayed";

  if(isweapon(params.item.weaponobj) && params.item.weaponobj.basename == weapon_name) {
    if(!utility::ent_flag(key)) {
      utility::ent_flag_set(key);
      thread ww_shared::show_hud_tutorial_message(&"zm_sat_firefly/zm_ww_firefly_tutorial_message");
    }
  }
}

function private function_ed4ce628fa86f6ff(params, weapon_name) {
  if(isDefined(params) && isweapon(params.weaponobj) && params.weaponobj.basename == weapon_name) {
    function_2001d28351c368ee();
  }
}

function private function_28dd81801939eaf5(weapon_name) {
  while(true) {
    var_ff3a12b664dfe9e1 = ww_shared::function_3f47706f13684728(weapon_name);

    if(!isDefined(var_ff3a12b664dfe9e1.var_845c4e66931a5ce3) || !isDefined(var_ff3a12b664dfe9e1.var_bc3ad5120bbdf8ea)) {
      waitframe();
      continue;
    }

    if(utility::function_9f2c41c1dcc8c94(var_ff3a12b664dfe9e1.var_845c4e66931a5ce3, var_ff3a12b664dfe9e1.var_bc3ad5120bbdf8ea)) {
      function_e778826deef19fdd(weapon_name);
    } else {
      utility::function_32b24db3127bff40("fireflyww_ball", "off");
      utility::function_32b24db3127bff40("fireflyww_ammo_counter", "0");
    }

    waitframe();
  }
}

function private function_e778826deef19fdd(weapon_name) {
  weapon = self getcurrentweapon();
  var_619172d691bed7c8 = "off";

  if(weapon.basename == weapon_name) {
    var_e1a80df47c1ad541 = self getweaponammoclip(weapon);
    clip_size = weaponclipsize(weapon);
    data = function_30fe75a7d047474f();
    assert(clip_size <= 8, "<dev string:x15e>");

    if(self isshooting() && !self ismeleeing()) {
      var_619172d691bed7c8 = "muzzle";
    } else if(data.var_57ec789ffc9c902a) {
      var_619172d691bed7c8 = "off";
    } else if(var_e1a80df47c1ad541 == clip_size) {
      var_619172d691bed7c8 = "full";
    } else if(var_e1a80df47c1ad541 > (data.var_100d3ff729063068 ? 2 : 1)) {
      var_619172d691bed7c8 = "medium";
    } else {
      var_619172d691bed7c8 = "low";
    }

    var_619172d691bed7c8 = function_b6759d5040e13258(var_619172d691bed7c8);
    data.var_57ec789ffc9c902a = self function_985124b0e1e74f2e();
  }

  utility::function_32b24db3127bff40("fireflyww_ball", var_619172d691bed7c8);
  utility::function_32b24db3127bff40("fireflyww_ammo_counter", var_e1a80df47c1ad541 + "");
}

function private function_a9f2d40d4d39a73e(weapon_name) {
  var_ff3a12b664dfe9e1 = ww_shared::function_3f47706f13684728(weapon_name);

  while(true) {
    if(var_ff3a12b664dfe9e1.var_845c4e66931a5ce3) {
      if(function_167413dc0cd8b032()) {
        var_ff3a12b664dfe9e1.var_bc3ad5120bbdf8ea = function_b6759d5040e13258("on_no_vfx");
      } else {
        var_ff3a12b664dfe9e1.var_bc3ad5120bbdf8ea = function_b6759d5040e13258("on");
      }
    }

    waitframe();
  }
}

function private function_167413dc0cd8b032() {
  return self.var_1136ead1ffb2b240 || self.var_57e070f1c0cc4a5f || self.var_57e071f1c0cc4c92 || self.var_57e072f1c0cc4ec5 || self.var_92e4552d4ab5f9c4;
}

function private function_e6402db87b49f2cb() {
  self notify(#"hash_40f87796dde20b02");
  self endon(#"hash_40f87796dde20b02");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    utility::ent_flag_wait("fireflyww_oob_warning_key");
    self playrumblelooponentity("low_highfreq");

    while(utility::ent_flag("fireflyww_oob_warning_key")) {
      waitframe();
    }

    self stoprumble("low_highfreq");
  }
}

function private function_6b97d913c0a08aa9(weapon_name) {
  data = function_30fe75a7d047474f();

  while(true) {
    while(!self attackButtonPressed()) {
      waitframe();
    }

    weapon = self getcurrentweapon();

    if(weapon.basename == weapon_name) {
      var_e1a80df47c1ad541 = self getweaponammoclip(weapon);
      clip_size = weaponclipsize(weapon);
      var_fa4fcf7237c5d96a = 1;

      if(isnumber(data.var_18114bbb17ed3fbc)) {
        var_fa4fcf7237c5d96a = data.var_18114bbb17ed3fbc + 1000 < gettime();
      }

      if(var_e1a80df47c1ad541 == 0 && clip_size > 0 && var_fa4fcf7237c5d96a && !self adsButtonPressed(1) && !self function_a942012f2fc410bf() && !self isreloading() && !self ismeleeing() && !self isswitchingweapon() && !self function_7d9f109338409783()) {
        self forcereloading();
      }
    }

    while(self attackButtonPressed()) {
      waitframe();
    }
  }
}

function private function_30fe75a7d047474f() {
  assert(isPlayer(self), "<dev string:x1c3>");

  if(!isDefined(self.var_3399bcd249d18630)) {
    self.var_3399bcd249d18630 = spawnStruct();
    thread function_e6402db87b49f2cb();
  }

  return self.var_3399bcd249d18630;
}

function private function_bd73336417b102ab(var_171375003ab4aa0a) {
  assert(isPlayer(self), "<dev string:x1c3>");
  data = function_30fe75a7d047474f();

  if(!isarray(data.var_bc962cbda5262a7)) {
    data.var_bc962cbda5262a7 = [];
  }

  var_7017ea038b8731ce = data.var_bc962cbda5262a7[var_171375003ab4aa0a];

  if(!isDefined(var_7017ea038b8731ce)) {
    var_7017ea038b8731ce = {
      #var_164183d729ab3306: []
    };
    data.var_bc962cbda5262a7[var_171375003ab4aa0a] = var_7017ea038b8731ce;
  }

  return var_7017ea038b8731ce;
}

function private function_b6759d5040e13258(str) {
  return function_30fe75a7d047474f().var_100d3ff729063068 ? str + "_pap" : str;
}

function private delay_endon(string) {
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
}

function private function_c9a5cb5fd98eb173(var_6f3f386a3d775f35) {
  dot = vectordot(var_6f3f386a3d775f35, (0, 0, 1));
  return !(dot >= 0.96593 || dot <= -0.96593 && dot > -1);
}

function private function_39a977fdccaa2ab(var_6f3f386a3d775f35) {
  dot = vectordot(var_6f3f386a3d775f35, (0, 0, 1));
  return dot >= 0.96593;
}

function private on_player_connect(params, weapon_name) {
  level endon(#"game_ended");
  callback::add(#"player_used_item", &function_176013519395df42, weapon_name);
  callback::add(#"player_item_drop", &function_ed4ce628fa86f6ff, weapon_name);
}

function private on_player_disconnect(params) {
  level endon(#"game_ended");
  data = self.var_3399bcd249d18630;

  if(isarray(data.var_cbe730c624b3fc11)) {
    foreach(var_6340de0fa276cd8 in data.var_cbe730c624b3fc11) {
      if(isDefined(var_6340de0fa276cd8)) {
        var_6340de0fa276cd8 thread function_51f7588d370b248d();
      }

      waitframe();
    }
  }
}

function private function_34b4f27d58fcf9d4(weapon_obj) {
  return weapon_obj.basename == level.var_b3bbee3f7fb27588;
}

function private function_35876afbe54a862b() {
  devgui::function_9082edeb5db93280("<dev string:x1f7>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x210>", "<dev string:x223>", &function_7440046d54e60878, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x236>", "<dev string:x24d>", &function_55d229363b326774, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x25d>", "<dev string:x279>", &function_fb92595d90a0cb5e, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x28e>", "<dev string:x2a8>", &function_1b45dd2e3785f597, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_7440046d54e60878() {
  weapon_name = utility::function_d0cb6b33aff40a94(#"necrofluid_gauntlet");
  var_ee72e39a7ee4cbdf = makeweapon(weapon_name);
  assert(isDefined(var_ee72e39a7ee4cbdf.weaponcustomsettings), "<dev string:x5d>");

  if(!level.var_711bfea0c027544d) {
    level.var_711bfea0c027544d = 1;
    level.var_60c1394e69f02bab.var_40f0980a5fdc6c4d = 1;
  } else {
    level.var_711bfea0c027544d = 0;
    level.var_60c1394e69f02bab.var_40f0980a5fdc6c4d = var_ee72e39a7ee4cbdf.weaponcustomsettings.var_40f872a4c5a36615;
  }

  if(level.var_711bfea0c027544d) {
    iprintlnbold("<dev string:x2bb>");
    return;
  }

  iprintlnbold("<dev string:x2da>");
}

function private function_55d229363b326774() {
  if(!level.var_2a9e3ab1023b750d) {
    level.var_2a9e3ab1023b750d = 1;
    weapon_name = utility::function_d0cb6b33aff40a94(#"necrofluid_gauntlet");

    foreach(player in level.players) {
      if(player isweaponsenabled() && isweapon(player.currentweapon) && player.currentweapon.basename == weapon_name) {
        player thread function_575029c9ccd7e3f7();
        break;
      }
    }
  } else {
    level.var_2a9e3ab1023b750d = 0;
    level notify(#"hash_cf82c3aae02337a0");
  }

  if(level.var_2a9e3ab1023b750d) {
    iprintlnbold("<dev string:x2f8>");
    return;
  }

  iprintlnbold("<dev string:x318>");
}

function private function_575029c9ccd7e3f7() {
  self notify(#"hash_c3d375ff37665b9e");
  self endon(#"hash_c3d375ff37665b9e");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"hash_cf82c3aae02337a0");
  var_4a7e7733c0309baf = squared(2000);
  var_cd913912a2962ba6 = -50;
  var_db9ac5441d91f5cb = self.origin + anglesToForward(self.angles) * 80;
  var_db9ac5441d91f5cb = (var_db9ac5441d91f5cb[0], var_db9ac5441d91f5cb[1], self.origin[2]);
  array = [];

  for(i = 0; i < 8; i++) {
    new_position = var_db9ac5441d91f5cb - anglesToForward(self.angles) * i * var_cd913912a2962ba6;
    array[i] = new_position;
  }

  var_772501ce9a0c24da = 5;

  while(true) {
    zombies = getaiarray("<dev string:x337>");
    count = 0;

    foreach(zombie in zombies) {
      if(count >= 8) {
        break;
      }

      if(!isalive(zombie)) {
        continue;
      }

      if(distancesquared(self.origin, zombie.origin) >= var_4a7e7733c0309baf) {
        continue;
      }

      zombie setOrigin(array[count]);
      zombie zombie_stun::stun_ai(var_772501ce9a0c24da);
      count++;
    }

    wait var_772501ce9a0c24da + 0.01;
  }
}

function private function_fb92595d90a0cb5e() {
  devgui::function_3f8a26ec96988e80("<dev string:x348>", @ "hash_6784d7888dccf093");
}

function private function_1b45dd2e3785f597() {
  devgui::function_3f8a26ec96988e80("<dev string:x365>", @ "hash_a17c9eea5c534809");
}

# /