/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\weapons\weap_scarabww.gsc
*******************************************************/

#using script_16ea1b94f0f381b3;
#using script_2b51dca51198db31;
#using script_2bf5529af94c9a0;
#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\asm\shared\mp\utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vortex;
#using scripts\common\weapon;

#namespace namespace_fb063fc109fff64c;

function private autoexec __init__system__() {
  system::register(#"hash_d25b94fffab7a80d", undefined, undefined, &post_main);
}

function private post_main() {
  level.var_78bdb114a72d9a2d = "sat_ww_scarab_zm";
  level.var_bb86f909f16d89ed = throttle::throttle_initialize_gate("scarabww_cyclone_damage", 4, level.framedurationseconds);
  utility::registersharedfunc(#"hash_d25b94fffab7a80d", #"hash_6630991317bcc3af", &function_3a1514a781375202);
  level callback::add(#"player_weapon_change", &function_3c926a15e6e1148f);
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add(#"player_disconnect", &on_player_disconnect);
  level callback::add("on_add_pap_attachments", &on_add_pap_attachments);
  level zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  level.var_f7d8c385fccc43b4[level.var_78bdb114a72d9a2d] = &function_2b25fa189903b103;

  if(!isDefined(level.var_86f911ce75014794)) {
    level.var_86f911ce75014794 = [];
  }

  level.var_86f911ce75014794[level.var_78bdb114a72d9a2d] = 1;

  function_7de2f05f7973b400();
}

function private function_3c926a15e6e1148f(params) {
  data = function_3bede3ad1d4e9c56();

  if(params.weapon.basename == level.var_78bdb114a72d9a2d) {
    if(!isDefined(level.var_de756d7c848630ae)) {
      level.var_de756d7c848630ae = params.weapon.weaponcustomsettings;
    }

    data.var_a31cef6d558955fe = weapon::isakimbo(params.weapon);
    data.var_100d3ff729063068 = utility::callsharedfunc(#"zombie", #"get_pap_level", params.weapon) > 0;
    thread ww_shared::function_3472b693f638483a(level.var_78bdb114a72d9a2d, "scarabww_ambient", function_b6759d5040e13258("on"), "off");
    self notify("stop_monitor_" + level.var_78bdb114a72d9a2d + "_state");
    thread function_4045b358af908c75(params);
    return;
  }

  self notify("stop_monitor_" + level.var_78bdb114a72d9a2d + "_state");
  thread ww_shared::function_50a43e11790d1a15(level.var_78bdb114a72d9a2d, "scarabww_ambient", "off");
  function_bee9462110cdda2b(data);
  data.var_90c60637afa7a0fc = undefined;
  data.var_c703adc98942f6a = undefined;
  data.var_cead3fa3a6f574c = undefined;
  data.var_dfa7a53acb72d9a = undefined;
}

function private function_4045b358af908c75(params) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon("stop_monitor_" + level.var_78bdb114a72d9a2d + "_state");
  childthread function_d4ba237422e15ba4();
  childthread function_b711d8e6dc0f228c();
  childthread function_981bbd22dba7bd3c();
  childthread function_a5a0b916f8c7f75c();
}

function private function_a5a0b916f8c7f75c() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon("stop_monitor_" + level.var_78bdb114a72d9a2d + "_state");

  while(true) {
    self waittill(#"melee_fired", weapon);

    if(!self || !isweapon(weapon) || weapon.basename != level.var_78bdb114a72d9a2d) {
      continue;
    }

    thread function_7df699544369a338(weapon);
  }
}

function private function_7df699544369a338(weapon) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait 0.12;

  if(!self) {
    return;
  }

  playerforward = anglesToForward(self getplayerangles());
  eye_pos = self getEye();
  trace_start = eye_pos + playerforward * 0;
  trace_end = eye_pos + playerforward * 50;
  trace = trace::sphere_trace_get_all_results(trace_start, trace_end, 15, self, undefined, undefined, 0);
  zombies = [];

  foreach(trace_result in trace) {
    target = trace_result["entity"];

    if(isai(target) && isalive(target) && target.team != self.team && !target zombie_utils::function_bf1464d09f4e4b40()) {
      target.var_c6000e806abe67cf = trace_result["position"];
      zombies[zombies.size] = target;
    }
  }

  if(zombies.size <= 0) {
    return;
  }

  zombies = utility::get_array_of_closest(self.origin, zombies);
  var_f792509d72a84f58 = function_f6df392ced26d8e3(zombies);

  if(!isai(var_f792509d72a84f58) || !isalive(var_f792509d72a84f58)) {
    return;
  }

  hit_position = var_f792509d72a84f58.var_c6000e806abe67cf;
  var_6c41e8e873b7594e = weapon function_a7bd968152df51af();
  var_f792509d72a84f58 dodamage(var_6c41e8e873b7594e, hit_position, self, self, "MOD_MELEE", weapon);
}

function private function_f6df392ced26d8e3(array) {
  closest_dot = -1;
  closest_object = undefined;
  forward = anglesToForward(self getplayerangles());
  eye_pos = self getEye();

  foreach(object in array) {
    dir = vectorNormalize((object gettagorigin("j_spine4", 1) ?? object.origin) - eye_pos);
    dot = vectordot(forward, dir);

    if(dot >= closest_dot) {
      closest_dot = dot;
      closest_object = object;
    }
  }

  return closest_object;
}

function private function_2b25fa189903b103(dmg_struct) {
  idamage = dmg_struct.idamage;

  if(isPlayer(dmg_struct.eattacker) && dmg_struct.smeansofdeath == "MOD_MELEE") {
    var_951c89546ec50477 = dmg_struct.eattacker utility::callsharedfunc(#"zombie", #"get_pap_level", dmg_struct.objweapon);

    if(var_951c89546ec50477) {
      idamage *= zombie_damage::function_dcee44724d9edddd(dmg_struct.objweapon, var_951c89546ec50477);
    }
  }

  return idamage;
}

function private function_d4ba237422e15ba4() {
  while(true) {
    self waittill(#"missile_fire", projectile, weapon, hand);

    if(!(isDefined(projectile) && isDefined(weapon)) || weapon.basename != level.var_78bdb114a72d9a2d) {
      continue;
    }

    function_532cd9c2e3aa4787(projectile, hand);

    if(projectile.var_d8a553fa3d6d8003) {
      continue;
    }

    projectile.var_d8a553fa3d6d8003 = 1;
    projectile.var_e936ea68537e7723 = function_75a813c26ede499d(projectile, projectile.birthtime);
    projectile thread function_b56b9dc4beab6efc(self, projectile.birthtime);
    projectile thread function_ed94b371ea03ceff(self);
    projectile thread function_60a61bf3fa6336fb(self, weapon);
    projectile thread function_10700076c9984d5a(self, weapon);
  }
}

function private function_532cd9c2e3aa4787(projectile, hand) {
  if(!projectile) {
    return;
  }

  if(hand != "left" && hand != "right") {
    return;
  }

  if(!isDefined(projectile.var_3ab61d710d58e276)) {
    projectile.var_3ab61d710d58e276 = [];
  }

  if(isDefined(function_f02c63b99c9614c9(projectile.var_3ab61d710d58e276, hand))) {
    return;
  }

  if(projectile.var_3ab61d710d58e276.size >= 2) {
    return;
  }

  projectile.var_3ab61d710d58e276[projectile.var_3ab61d710d58e276.size] = hand;
}

function private function_e5336f1e98c75fbb(projectile) {
  if(!projectile.var_3ab61d710d58e276) {
    return;
  }

  if(projectile.var_3ab61d710d58e276.size != 1) {
    return;
  }

  return projectile.var_3ab61d710d58e276[0];
}

function private on_player_connect(_) {
  callback::add(#"player_used_item", &function_176013519395df42);
}

function private on_player_disconnect(_) {
  function_cc1109ea94e5bf00();
}

function private function_176013519395df42(params) {
  key = "scarabww_tutorial_message_has_displayed";

  if(isweapon(params.item.weaponobj) && params.item.weaponobj.basename == level.var_78bdb114a72d9a2d) {
    if(!utility::ent_flag(key)) {
      utility::ent_flag_set(key);
      thread ww_shared::show_hud_tutorial_message(&"ZM_SAT_SCARAB/ZM_WW_SCARAB_TUTORIAL_MESSAGE");
    }
  }
}

function private on_add_pap_attachments(params) {
  if(!isweapon(params.weapon) || params.weapon.basename != level.var_78bdb114a72d9a2d) {
    return;
  }

  if(params.weapon canuseattachment("sat_rec_ww_scarab_pap")) {
    index = function_f02c63b99c9614c9(params.attachments, "sat_rec_ww_scarab");

    if(isDefined(index)) {
      var_fd98dfe6f63a2c95 = params.var_f1614eef81f0bdd2["sat_rec_ww_scarab"];
      params.attachments[index] = undefined;
      params.attachments = function_5713d46873b29625(params.attachments);
      params.attachments[params.attachments.size] = "sat_rec_ww_scarab_pap";
      params.var_f1614eef81f0bdd2["sat_rec_ww_scarab_pap"] = var_fd98dfe6f63a2c95;
      params.var_f1614eef81f0bdd2["sat_rec_ww_scarab"] = undefined;
    }
  }

  key = "scarabww_pap_tutorial_message_has_displayed";

  if(!utility::ent_flag(key)) {
    utility::ent_flag_set(key);
    thread ww_shared::show_hud_tutorial_message(&"ZM_SAT_SCARAB/ZM_WW_SCARAB_TUTORIAL_MESSAGE_PACK");
  }
}

function private function_b56b9dc4beab6efc(attacker, birth_time) {
  level endon(#"game_ended");
  attacker endon(#"death_or_disconnect");
  var_fbe9702d040a448c = function_75a813c26ede499d(self, birth_time);
  self waittill(#"death");
  data = attacker function_3bede3ad1d4e9c56();

  if(!function_b390af29ffb94c8b(data, var_fbe9702d040a448c) && (data.var_5dd514afcc452e82 ?? 0) > 0) {
    function_8ddbe3bdebda3d2(data, self);
    function_b77c7c5e365524ca(data);
  }

  if(isarray(data.var_bc962cbda5262a7) && isDefined(data.var_bc962cbda5262a7[birth_time])) {
    data.var_bc962cbda5262a7[birth_time].var_66151cc039d2151 = undefined;
    data.var_bc962cbda5262a7[birth_time].var_546b525470d474ab = undefined;
    data.var_bc962cbda5262a7[birth_time] = undefined;
  }
}

function private function_ed94b371ea03ceff(attacker) {
  self endon(#"death");
  var_96044cf289b656b5 = 0.5;
  best_target = attacker function_76d5cf445049f2d8(level.var_de756d7c848630ae.targetingcone.var_3640250d967365f5 ?? 128, level.var_de756d7c848630ae.targetingcone.var_358e2569cd831daf ?? 45, level.var_de756d7c848630ae.targetingcone.var_ebf360a417d19929 ?? 20);

  if(!isDefined(best_target)) {
    best_target = attacker function_76d5cf445049f2d8(level.var_de756d7c848630ae.targetingcone.var_ba298ddb11650ccc ?? 1500, level.var_de756d7c848630ae.targetingcone.var_b150c4e2e3a3b3b6 ?? 15, level.var_de756d7c848630ae.targetingcone.var_822305aaa3d71a8 ?? 8);
  }

  if(best_target && isalive(best_target)) {
    var_8f041f9a543db548 = function_35cc058e686cc5a8(best_target);
    var_96044cf289b656b5 = distance(self.origin, var_8f041f9a543db548) / 1600;
    childthread function_5470cd11c6d76819(best_target);
  }

  utility::waittill_any_timeout(var_96044cf289b656b5, "missile_stuck", "missile_impact");
  self notify(#"hash_6fe15783776fceed");

  if(self) {
    self missile_cleartarget();
  }
}

function private function_35cc058e686cc5a8(target) {
  var_8f041f9a543db548 = target function_67eee6a093a84cb0();
  var_b8cf93d628dc2e35 = rotatevectorinverted(var_8f041f9a543db548 - target.origin, target.angles);
  self missile_settargetEnt(target, var_b8cf93d628dc2e35);
  return var_8f041f9a543db548;
}

function private function_5470cd11c6d76819(target) {
  self endon(#"hash_6fe15783776fceed");

  while(true) {
    waitframe();
    waitframe();

    if(!isalive(target)) {
      return;
    }

    function_35cc058e686cc5a8(target);
  }
}

function private function_76d5cf445049f2d8(radius, var_da54665328401646, var_34c6c71bc7270e10) {
  var_da54665328401646 = min(var_da54665328401646, 89);
  var_34c6c71bc7270e10 = min(var_34c6c71bc7270e10, 89);
  var_f86585b177386a52 = self getvieworigin();
  var_9f3b32e1a46f3c50 = self getgunangles();
  var_de5d31923d1d6bd = anglesToForward(var_9f3b32e1a46f3c50);
  var_c27a732dc4eaccd2 = anglestoright(var_9f3b32e1a46f3c50);
  var_79e093e60ab7659d = anglestoup(var_9f3b32e1a46f3c50);
  var_a9230a9277528281 = getaiarrayinradius(self.origin, radius);
  var_e298aaf449401ece = tan(var_da54665328401646);
  var_59064e16b3482850 = tan(var_34c6c71bc7270e10);
  best_target = undefined;
  var_56f8085dbc86ff85 = -1;
  var_59c0e1ec2b42d42c = 999999999;

  foreach(ai in var_a9230a9277528281) {
    if(!ai getcandamage() || ai.invulnerable) {
      continue;
    }

    end_origin = ai function_67eee6a093a84cb0();
    var_7d504b4c2b816122 = vectorNormalize(end_origin - var_f86585b177386a52);
    var_8139ab4f9447f8d2 = vectordot(var_de5d31923d1d6bd, var_7d504b4c2b816122);

    if(!function_83fb186191acc35a(var_7d504b4c2b816122, var_8139ab4f9447f8d2, var_c27a732dc4eaccd2, var_79e093e60ab7659d, var_e298aaf449401ece, var_59064e16b3482850)) {
      continue;
    }

    if(!utility::can_trace_to_ai(var_f86585b177386a52, ai)) {
      continue;
    }

    var_2d8ee4bd3b02b538 = var_8139ab4f9447f8d2;

    if(var_2d8ee4bd3b02b538 > var_56f8085dbc86ff85 + 0.0001) {
      var_56f8085dbc86ff85 = var_2d8ee4bd3b02b538;
      var_59c0e1ec2b42d42c = distancesquared(self.origin, ai.origin);
      best_target = ai;
      continue;
    }

    if(abs(var_2d8ee4bd3b02b538 - var_56f8085dbc86ff85) <= 0.0001) {
      dist_squared = distancesquared(self.origin, ai.origin);

      if(dist_squared >= var_59c0e1ec2b42d42c) {
        continue;
      }

      var_59c0e1ec2b42d42c = dist_squared;
      best_target = ai;
    }
  }

  return best_target;
}

function private function_83fb186191acc35a(var_7d504b4c2b816122, var_c5bd4c08173f1057, var_c27a732dc4eaccd2, var_79e093e60ab7659d, var_e298aaf449401ece, var_59064e16b3482850) {
  if(var_c5bd4c08173f1057 <= 0) {
    return false;
  }

  var_460a5d54505d1630 = vectordot(var_7d504b4c2b816122, var_c27a732dc4eaccd2);
  var_303b406b11171e87 = vectordot(var_7d504b4c2b816122, var_79e093e60ab7659d);

  if(abs(var_460a5d54505d1630) > var_c5bd4c08173f1057 * var_e298aaf449401ece) {
    return false;
  }

  if(abs(var_303b406b11171e87) > var_c5bd4c08173f1057 * var_59064e16b3482850) {
    return false;
  }

  return true;
}

function private function_17fdfda41f9aa95a(dmg_struct) {
  if(dmg_struct.sweapon.basename == level.var_78bdb114a72d9a2d) {
    if(self.cyclone_kill) {
      dmg_struct.var_d20799805edf0194 = 1;
    }

    if(isnumber(dmg_struct.einflictor.birthtime) && isPlayer(dmg_struct.eattacker)) {
      attacker = dmg_struct.eattacker;
      data = attacker function_3bede3ad1d4e9c56();
      function_8998cfa9b1d75620(dmg_struct);

      if((data.var_5dd514afcc452e82 ?? 0) > 0 && gettime() - (data.var_d7cc26528a76e456 ?? 0) > 1000) {
        function_bee9462110cdda2b(data);
      }

      if((data.var_5dd514afcc452e82 ?? 0) > 0 && !function_adaebf17ce17d987(data, dmg_struct.einflictor)) {
        spawn_pos = utility::drop_to_ground(dmg_struct.einflictor.origin, 0);
        attacker function_f002904d7078410f(data, dmg_struct.sweapon, dmg_struct.einflictor, spawn_pos);
      }

      info = {
        #victim: self, #vdir: dmg_struct.vdir, #partname: dmg_struct.partname, #shitloc: dmg_struct.shitloc
      };
      var_7017ea038b8731ce = attacker function_df01e237496f3e04(dmg_struct.einflictor.birthtime);

      if(!isDefined(var_7017ea038b8731ce.var_66151cc039d2151)) {
        var_7017ea038b8731ce.var_66151cc039d2151 = [];
      }

      var_7017ea038b8731ce.var_66151cc039d2151[var_7017ea038b8731ce.var_66151cc039d2151.size] = info;
    }
  }

  return dmg_struct.idamage;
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

    self.var_79235a3229fa27 = (self.var_79235a3229fa27 ?? 0) + 1;
    var_54103559cf64368b = self.var_79235a3229fa27 >= 5;
    var_7017ea038b8731ce = attacker function_df01e237496f3e04(self.birthtime);

    if(var_7017ea038b8731ce.var_546b525470d474ab && !var_7017ea038b8731ce.var_546b525470d474ab.var_9093d7db187499fc) {
      function_464b42b4655b29ad(var_7017ea038b8731ce);
    }

    if(!isalive(ai)) {
      var_474320c0f46048f0 = undefined;

      foreach(info in var_7017ea038b8731ce.var_66151cc039d2151) {
        if(ai == info.victim) {
          var_474320c0f46048f0 = info;
          break;
        }
      }

      if(!var_474320c0f46048f0) {
        if(var_54103559cf64368b) {
          thread destroy_projectile();
          return;
        }

        continue;
      }

      if(!var_54103559cf64368b && function_bb679325bcb070fc(ai.subclass) && function_3a0144540bf0f272(ai, var_474320c0f46048f0, attacker)) {
        continue;
      }

      thread function_9291f5d4eff972b8(ai, var_474320c0f46048f0);
    }

    if(var_54103559cf64368b) {
      thread destroy_projectile();
      return;
    }
  }
}

function private function_8998cfa9b1d75620(dmg_struct) {
  if(dmg_struct.idamage > 0 && dmg_struct.smeansofdeath == "MOD_RIFLE_BULLET") {
    if(isvector(dmg_struct.vpoint) && isvector(dmg_struct.vdir) && dmg_struct.eattacker) {
      impact_fx = spawnscriptable("scriptable_ww_scarab_impact", dmg_struct.vpoint, vectortoangles(dmg_struct.vdir * -1));
      impact_fx utility::function_7c10ea82c1e305b8("impact", dmg_struct.eattacker function_b6759d5040e13258("on"));
      impact_fx utility::delaycall(3, &freescriptable);
      return;
    }

    if(self tagexists("j_spine4") && dmg_struct.eattacker) {
      impact_fx = spawnscriptable("scriptable_ww_scarab_impact", self gettagorigin("j_spine4"), self gettagangles("j_spine4"));
      impact_fx utility::function_7c10ea82c1e305b8("impact", dmg_struct.eattacker function_b6759d5040e13258("on"));
      impact_fx utility::delaycall(3, &freescriptable);
    }
  }
}

function private function_3a0144540bf0f272(ai, var_474320c0f46048f0, attacker) {
  level endon(#"game_ended");
  self endon(#"death");
  attacker endon(#"death_or_disconnect");
  var_7017ea038b8731ce = attacker function_df01e237496f3e04(self.birthtime);
  corpse = ai getcorpseentity();

  if(!corpse || ai.noragdoll || corpse.noragdoll) {
    return false;
  }

  hitloc = function_38baa36248321bc3(var_474320c0f46048f0);
  bone = var_474320c0f46048f0.partname;

  if(!var_474320c0f46048f0.partname || !corpse tagexists(var_474320c0f46048f0.partname)) {
    if(corpse tagexists("j_spineupper")) {
      bone = "j_spineupper";
    } else {
      return false;
    }
  }

  var_3fa0c305f3daa4a9 = function_2a29adec03d24da9(ai, attacker);

  if(!var_3fa0c305f3daa4a9 || !function_c9a5cb5fd98eb173(var_3fa0c305f3daa4a9["normal"])) {
    return false;
  }

  corpse endon(#"death");
  corpse function_dd258a3da9a2b4a1(86400);
  corpse startragdoll();
  waittillframeend();

  if(!corpse) {
    return false;
  }

  mover = utility::spawn_tag_origin(corpse.origin + (0, 0, 24), corpse.angles);
  constraint = spawnragdollconstraint(corpse, hitloc, bone, (0, 0, 0), 0);

  if(!constraint) {
    mover delete();
    return false;
  }

  constraint.origin = mover.origin;
  constraint.angles = mover.angles;
  constraint linkTo(mover);
  mover.corpse = corpse;
  mover.constraint = constraint;
  mover.projectile = self;
  mover.var_a4bbc7b2b25613f2 = self.origin;
  mover.var_9e74ae92548de1ab = level.var_de756d7c848630ae.var_d53d14e827a2ec44 ?? 450;
  var_7017ea038b8731ce.var_546b525470d474ab = mover;
  self.var_b049b96734ceb32d = 1;
  mover thread function_2df79f707720badd(attacker);
  return true;
}

function private function_2a29adec03d24da9(ai, attacker) {
  var_cfb5dc6e8df2500f = level.var_de756d7c848630ae.var_d53d14e827a2ec44 ?? 450;
  trace_end = self.origin + var_cfb5dc6e8df2500f * anglesToForward(self.angles);
  var_fbcb9eadd0ebaa63 = trace::ray_trace_get_all_results(self.origin, trace_end, [ai, attacker]);

  foreach(result in var_fbcb9eadd0ebaa63) {
    if(result && result["hittype"] == "hittype_world") {
      return result;
    }
  }
}

function private function_464b42b4655b29ad(var_7017ea038b8731ce) {
  mover = var_7017ea038b8731ce.var_546b525470d474ab;
  var_7017ea038b8731ce.var_546b525470d474ab = undefined;

  if(mover) {
    mover function_dda92e5e52815f46();
    mover delete();
  }

  self.var_b049b96734ceb32d = 0;
}

function private function_2df79f707720badd(attacker) {
  level endon(#"game_ended");
  self endon(#"death");
  frame_duration = level.framedurationseconds ?? 0.05;
  var_ec3e076c643b4104 = squared(self.var_9e74ae92548de1ab ?? 450);

  while(true) {
    if(self.var_9093d7db187499fc) {
      break;
    }

    if(self.projectile.origin && distancesquared(self.projectile.origin, self.var_a4bbc7b2b25613f2 ?? self.projectile.origin) <= var_ec3e076c643b4104) {
      self moveTo(self.projectile.origin, frame_duration);
    } else {
      function_dda92e5e52815f46();

      if(self.projectile) {
        self.projectile.var_b049b96734ceb32d = 0;
      }

      break;
    }

    wait frame_duration;
  }

  if(self.var_9093d7db187499fc) {
    self moveTo(self.var_9093d7db187499fc, frame_duration);
    self waittill(#"movedone");
    attacker function_f8822a9a8511677(self);
    return;
  }

  function_dda92e5e52815f46();

  if(self.projectile) {
    self.projectile.var_b049b96734ceb32d = 0;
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

function private function_dda92e5e52815f46() {
  if(self.corpse) {
    self.corpse function_dd258a3da9a2b4a1(20);
    self.corpse = undefined;
  }

  if(self.constraint) {
    if(self.constraint islinked()) {
      self.constraint unlink();
    }

    self.constraint delete();
    self.constraint = undefined;
  }

  if(self.var_d190148b9958bc93) {
    self.var_d190148b9958bc93 thread function_94c3c48942485882();
    self.var_d190148b9958bc93 = undefined;
  }
}

function private function_f8822a9a8511677(var_89ed6c8b5f2e12c3) {
  if(!isDefined(self)) {
    return;
  }

  data = function_3bede3ad1d4e9c56();

  if(!isDefined(data.var_24050ca398f0035b)) {
    data.var_24050ca398f0035b = [];
  }

  if(!isDefined(data.var_24050ca398f0035b)) {
    data.var_24050ca398f0035b = [];
  }

  data.var_24050ca398f0035b[data.var_24050ca398f0035b.size] = var_89ed6c8b5f2e12c3;

  while(data.var_24050ca398f0035b.size > (level.var_de756d7c848630ae.var_32276ce537cb8174 ?? 2)) {
    var_957239c53a8147b = data.var_24050ca398f0035b[0];
    var_957239c53a8147b function_dda92e5e52815f46();
    data.var_24050ca398f0035b = arrayremove(data.var_24050ca398f0035b, var_957239c53a8147b);
    var_957239c53a8147b delete();
  }
}

function private function_9291f5d4eff972b8(ai, var_474320c0f46048f0) {
  level endon(#"game_ended");
  self endon(#"death");
  corpse = ai getcorpseentity();

  if(!isDefined(corpse) || corpse.noragdoll || ai.noragdoll) {
    return;
  }

  vdir = var_474320c0f46048f0.vdir ?? (0, 0, 0);

  if(vdir[2] < 0) {
    vdir = (vdir[0], vdir[1], 0);
    vdir = vectorNormalize(vdir);
  }

  var_12bed86b076c8833 = clamp(vdir[0] * 5000, -8000, 8000);
  var_12bed76b076c8600 = clamp(vdir[1] * 5000, -8000, 8000);
  var_12beda6b076c8c99 = clamp((vdir[2] + 150) * 1500, 0, 4000);
  v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
  corpse startragdollfromimpact(function_38baa36248321bc3(var_474320c0f46048f0), v_launch);
}

function private function_38baa36248321bc3(info) {
  if(info.shitloc && info.shitloc != "none") {
    return info.shitloc;
  }

  hitloc = function_434d62cf72c4827(info.partname);

  if(hitloc) {
    return hitloc;
  }

  hitlocs = ["head", "left_arm_upper", "right_arm_upper", "left_leg_upper", "right_leg_upper"];
  index = randomintrange(0, hitlocs.size);
  return hitlocs[index];
}

function private function_434d62cf72c4827(partname) {
  if(!level.var_b3bc9eadfee90984) {
    map = [];
    map[#"j_head"] = "head";
    map[#"j_neck"] = "neck";
    map[#"j_neck2"] = "neck";
    map[#"hash_d7380f9cbc886f22"] = "neck";
    map[#"j_mainroot"] = "torso_lower";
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
    level.var_b3bc9eadfee90984 = map;
  }

  return level.var_b3bc9eadfee90984[partname];
}

function private function_10700076c9984d5a(attacker, weapon) {
  self endon(#"hash_f9b16b9a03ce09cd");
  childthread delay_endon("death");
  attacker endon(#"death_or_disconnect");
  self waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);
  data = attacker function_3bede3ad1d4e9c56();

  if(!function_adaebf17ce17d987(data, self)) {
    function_1a39433470613685(attacker, weapon, position, normal);
  }

  arrow = spawnscriptable("scriptable_ww_scarab_arrow", position, self.angles);
  arrow.var_a9f760232ff2f27c = arrow function_e60210d780aa34f1(weapon.variantid, attacker function_b6759d5040e13258("on"));
  arrow utility::function_7c10ea82c1e305b8("vfx", attacker function_b6759d5040e13258("on"));
  arrow.var_2dcd672a752f782c = attacker function_b6759d5040e13258("out");
  impact_fx = spawnscriptable("scriptable_ww_scarab_impact", position, vectortoangles(normal));
  impact_fx utility::function_7c10ea82c1e305b8("impact", attacker function_b6759d5040e13258("on"));
  impact_fx utility::delaycall(3, &freescriptable);

  if(self.var_b049b96734ceb32d && function_c9a5cb5fd98eb173(normal)) {
    var_7017ea038b8731ce = attacker function_df01e237496f3e04(self.birthtime);

    if(var_7017ea038b8731ce.var_546b525470d474ab) {
      var_7017ea038b8731ce.var_546b525470d474ab.var_9093d7db187499fc = position + normal * 8;
      var_7017ea038b8731ce.var_546b525470d474ab.var_d190148b9958bc93 = arrow;
    }
  } else if(arrow) {
    arrow thread function_3b05a8f2cdc18960();
  }

  waittillframeend();

  if(self) {
    self delete();
  }
}

function private function_e60210d780aa34f1(variant_id, state) {
  part = "" + (variant_id ?? 0);

  if(!self getscriptablehaspart(part) || !self getscriptableparthasstate(part, state)) {
    part = "0";
  }

  utility::function_7c10ea82c1e305b8(part, state);
  return part;
}

function private function_3b05a8f2cdc18960() {
  level endon(#"game_ended");
  self endon(#"death");
  wait 3;
  function_94c3c48942485882();
}

function private function_94c3c48942485882() {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_963f6941e9ea5a20) {
    return;
  }

  self.var_963f6941e9ea5a20 = 1;
  utility::function_7c10ea82c1e305b8("vfx", self.var_2dcd672a752f782c ?? "out");
  wait 0.2;
  utility::function_7c10ea82c1e305b8(self.var_a9f760232ff2f27c, "off");
  wait 2.8;

  if(self) {
    self freescriptable();
  }
}

function private function_cb9824c8362a2055(start_pos, end_pos) {
  var_56ef6b553eeebefd = navtrace(start_pos, end_pos, undefined, 1);
  return var_56ef6b553eeebefd["fraction"] >= 1;
}

function private function_af5dce77769c7b02(impact_position) {
  scriptables = getentitylessscriptablearray(undefined, undefined, impact_position, 64);

  foreach(scriptable in scriptables) {
    if(scriptable.var_674f590d538943ad) {
      return true;
    }
  }

  return false;
}

function private function_1a39433470613685(attacker, weapon, impact_position, normal) {
  if(!isPlayer(attacker) || !isweapon(weapon)) {
    return;
  }

  data = attacker function_3bede3ad1d4e9c56();

  if((data.var_5dd514afcc452e82 ?? 0) > 0 && gettime() - (data.var_d7cc26528a76e456 ?? 0) > 1000) {
    function_bee9462110cdda2b(data);
  }

  if(function_adaebf17ce17d987(data, self)) {
    return;
  }

  if((data.var_5dd514afcc452e82 ?? 0) <= 0) {
    return;
  }

  var_6b297a8b3c91d24 = level.var_de756d7c848630ae.var_7492114341e7c11c ?? 64;
  var_d2a25abba3c5b525 = squared(var_6b297a8b3c91d24);
  spawn_pos = getclosestpointonnavmesh(impact_position);

  if(!isDefined(spawn_pos)) {
    return;
  }

  var_dc87de49f78bdc0f = function_af5dce77769c7b02(impact_position);

  if(distancesquared(impact_position, spawn_pos) > var_d2a25abba3c5b525 && !var_dc87de49f78bdc0f) {
    return;
  }

  if(normal && !var_dc87de49f78bdc0f) {
    trace_start = impact_position + normal * 20;
    trace_start = getclosestpointonnavmesh(trace_start) ?? trace_start;

    if(distancesquared(trace_start, spawn_pos) >= 1 && !function_cb9824c8362a2055(trace_start, spawn_pos)) {
      return;
    }
  }

  attacker function_f002904d7078410f(data, weapon, self, spawn_pos);
}

function private destroy_projectile() {
  waittillframeend();

  if(self) {
    self delete();
  }
}

function private function_b711d8e6dc0f228c() {
  while(true) {
    self waittill(#"hash_69562b0de38a064f", param);

    switch (param) {
      case 0:
      case 1:
        function_1af6c640206661d4();
        break;
      case 2:
        function_e075f230141cb405();
        break;
      default:
        break;
    }
  }
}

function private function_1af6c640206661d4() {
  data = function_3bede3ad1d4e9c56();
  weapon = self getcurrentweapon();

  if(!isweapon(weapon) || weapon.basename != level.var_78bdb114a72d9a2d) {
    return;
  }

  if(data.var_a31cef6d558955fe) {
    if(!isnumber(data.var_90c60637afa7a0fc) && self attackButtonPressed()) {
      data.var_90c60637afa7a0fc = gettime();
      data.var_c703adc98942f6a = function_a9cd21f3a734079e(weapon, "left");
    }

    if(!isnumber(data.var_cead3fa3a6f574c) && self adsButtonPressed(1)) {
      data.var_cead3fa3a6f574c = gettime();
      data.var_dfa7a53acb72d9a = function_a9cd21f3a734079e(weapon, "right");
    }

    return;
  }

  data.var_90c60637afa7a0fc = gettime();
  data.var_c703adc98942f6a = function_a9cd21f3a734079e(weapon);
}

function private function_e075f230141cb405() {
  data = function_3bede3ad1d4e9c56();

  if(self reloadbuttonPressed()) {
    function_9ebcc80b128d0b7c(data);
    return;
  }

  var_7d74cd593b2909c7 = 0;
  var_4d2139df1419f617 = 0;

  if(data.var_a31cef6d558955fe) {
    if(!self attackButtonPressed() && function_56c9264f11b60c29(data.var_90c60637afa7a0fc)) {
      var_7d74cd593b2909c7 = 1;
    }

    if(!self adsButtonPressed(1) && function_56c9264f11b60c29(data.var_cead3fa3a6f574c)) {
      var_4d2139df1419f617 = 1;
    }
  } else if(function_56c9264f11b60c29(data.var_90c60637afa7a0fc)) {
    var_7d74cd593b2909c7 = 1;
  }

  if(var_7d74cd593b2909c7 || var_4d2139df1419f617) {
    if((data.var_5dd514afcc452e82 ?? 0) <= 0 || gettime() - (data.var_d7cc26528a76e456 ?? 0) > 1000) {
      function_bee9462110cdda2b(data);
    }

    if(var_7d74cd593b2909c7) {
      function_cf207369cbea161d(data, function_69a05143f20ee5c0(data), data.var_c703adc98942f6a);
    }

    if(var_4d2139df1419f617) {
      function_cf207369cbea161d(data, "right", data.var_dfa7a53acb72d9a);
    }
  }

  if(data.var_a31cef6d558955fe) {
    if(!self attackButtonPressed()) {
      data.var_90c60637afa7a0fc = undefined;
      data.var_c703adc98942f6a = undefined;
    }

    if(!self adsButtonPressed(1)) {
      data.var_cead3fa3a6f574c = undefined;
      data.var_dfa7a53acb72d9a = undefined;
    }

    return;
  }

  data.var_90c60637afa7a0fc = undefined;
  data.var_c703adc98942f6a = undefined;
}

function private function_981bbd22dba7bd3c() {
  while(true) {
    waitframe();

    if(!self reloadbuttonPressed()) {
      continue;
    }

    data = function_3bede3ad1d4e9c56();

    if(!isnumber(data.var_90c60637afa7a0fc) && !isnumber(data.var_cead3fa3a6f574c)) {
      continue;
    }

    function_9ebcc80b128d0b7c(data);
  }
}

function private function_9ebcc80b128d0b7c(data) {
  data.var_90c60637afa7a0fc = undefined;
  data.var_c703adc98942f6a = undefined;
  data.var_cead3fa3a6f574c = undefined;
  data.var_dfa7a53acb72d9a = undefined;
  function_bee9462110cdda2b(data);
}

function private function_8b9a615d788c52ac(CYCLONE) {
  if(!self || !CYCLONE) {
    return;
  }

  var_163f8d11629e6225 = throttle::function_793863e476bf1524(level.var_bb86f909f16d89ed);

  if(!self || !CYCLONE) {
    return;
  }

  return var_163f8d11629e6225;
}

function private function_e7549be0850f8b3(CYCLONE, weapon) {
  level endon(#"game_ended");
  self.var_f631ee8355e6e83a = 0;

  if(!CYCLONE) {
    return;
  }

  var_d169f69c34663ee3 = level.var_de756d7c848630ae.var_51e9c113ff980764 ?? 3;
  var_b3311583a07b28b9 = level.var_de756d7c848630ae.var_236e4e29c0419de2 ?? 0.5;
  pap_level = utility::callsharedfunc(#"zombie", #"get_pap_level", weapon);
  var_8561d8b4eef76fbb = level.var_de756d7c848630ae.var_7732433c5d9e32f9 ?? 48;
  var_34be26cc648d066e = level.var_de756d7c848630ae.var_abf3a56a7d07e7dc ?? 100;
  var_5454f57201136c19 = level.var_de756d7c848630ae.var_abf3a56a7d07e7dc ?? 300;
  var_2cb9fba4482b9d09 = var_5454f57201136c19;
  var_7aba347f533600c8 = var_5454f57201136c19 * (zombie_damage::function_dcee44724d9edddd(weapon, pap_level) ?? 1);

  switch (pap_level) {
    case 1:
      var_2cb9fba4482b9d09 = var_5454f57201136c19 * (level.var_de756d7c848630ae.var_ca639bea06a2ae29 ?? 1);
      break;
    case 2:
      var_2cb9fba4482b9d09 = var_5454f57201136c19 * (level.var_de756d7c848630ae.var_5789a88ca518c5fc ?? 2);
      break;
    case 3:
      var_2cb9fba4482b9d09 = var_5454f57201136c19 * (level.var_de756d7c848630ae.var_c7a34100c2fd824f ?? 4);
      break;
    case 4:
      var_2cb9fba4482b9d09 = var_5454f57201136c19 * (level.var_de756d7c848630ae.var_74f8208cac2bf93a ?? 7);
      break;
    default:
      break;
  }

  wait 0.35;

  while(var_d169f69c34663ee3 > 0) {
    var_14154705f7f16fec = gettime();

    if(!self) {
      break;
    }

    if(CYCLONE.var_cfb11de0d6c22510) {
      break;
    }

    var_37a0dbe2bdc3e74d = undefined;
    var_e060bfda0eb47376 = level.var_de756d7c848630ae.var_66e103cc7b206fad ?? 96;
    var_97ec5efe5e70f6b0 = squared(var_e060bfda0eb47376);
    scriptables = getentitylessscriptablearray(undefined, undefined, CYCLONE.origin + (0, 0, var_e060bfda0eb47376 / 2), var_e060bfda0eb47376);

    foreach(scriptable in scriptables) {
      scriptable scriptabledodamage(var_34be26cc648d066e, CYCLONE, self, undefined, undefined, "MOD_SPECIAL_KILL", weapon);
    }

    var_9ec6366ca5c51885 = damage_utility::function_cf1c753aefa70ea1(self.team);

    foreach(ent in var_9ec6366ca5c51885) {
      if(!isent(ent)) {
        continue;
      }

      if(!ent.var_1355a2eee0e45cf0) {
        continue;
      }

      if(distancesquared(ent.origin, CYCLONE.origin) <= squared(var_e060bfda0eb47376 * 3)) {
        ent dodamage(var_34be26cc648d066e, CYCLONE.origin, self, CYCLONE, "MOD_SPECIAL_KILL", weapon, undefined, undefined, 65536);
      }
    }

    zombies = getaiarrayinradius(CYCLONE.origin, var_8561d8b4eef76fbb * 4, "team_two_hundred");
    zombies = sortbydistance(zombies, CYCLONE.origin);
    var_3d4e031ab8575b3e = 0;

    foreach(zombie in zombies) {
      if(!isalive(zombie)) {
        continue;
      }

      var_27d5fe6c1ffb85ff = zombie.origin;

      if(distancesquared(var_27d5fe6c1ffb85ff, CYCLONE.origin) > var_97ec5efe5e70f6b0) {
        if(!var_37a0dbe2bdc3e74d) {
          var_37a0dbe2bdc3e74d = var_27d5fe6c1ffb85ff;
        }

        if(!var_3d4e031ab8575b3e) {
          break;
        }

        continue;
      }

      if(zombie.var_2bd1a7d96fc4b2c5 == CYCLONE) {
        if(!var_37a0dbe2bdc3e74d) {
          var_37a0dbe2bdc3e74d = var_27d5fe6c1ffb85ff;
        }

        continue;
      }

      var_163f8d11629e6225 = function_8b9a615d788c52ac(CYCLONE);

      if(var_163f8d11629e6225 === undefined) {
        break;
      }

      if(var_163f8d11629e6225) {
        var_3d4e031ab8575b3e = 1;
      }

      if(!isalive(zombie)) {
        continue;
      }

      var_27d5fe6c1ffb85ff = zombie.origin;

      if(distancesquared(var_27d5fe6c1ffb85ff, CYCLONE.origin) > var_97ec5efe5e70f6b0) {
        continue;
      }

      var_d5b503e8ecf40a7a = 0;
      var_9eda6aa717a37a88 = zombie.health - var_7aba347f533600c8 <= 0;

      if((CYCLONE.var_403f8f68de591461 ?? 0) >= (level.var_de756d7c848630ae.var_bba21acde1e31806 ?? 4) && var_9eda6aa717a37a88) {
        zombie.forceannihilate = 1;
        var_d5b503e8ecf40a7a = 1;
      }

      if(!zombie.var_2bd1a7d96fc4b2c5 && !var_d5b503e8ecf40a7a && var_9eda6aa717a37a88 && zombie function_94c2de0ecdfa3fd5() && zombie function_5aa9f640bb0e3c71()) {
        zombie.var_2bd1a7d96fc4b2c5 = CYCLONE;
        CYCLONE.var_403f8f68de591461 = (CYCLONE.var_403f8f68de591461 ?? 0) + 1;
        childthread function_6f4896026afdf5b9(zombie, CYCLONE, weapon, var_2cb9fba4482b9d09, var_d169f69c34663ee3);
        continue;
      }

      zombie dodamage(var_2cb9fba4482b9d09, CYCLONE.origin, self, undefined, "MOD_SPECIAL_KILL", weapon, undefined, undefined, 65536);

      if(isalive(zombie)) {
        zombie effect_slow::slow("scarabww_slow", level.var_de756d7c848630ae.var_8fbf3c413337b5c7 ?? 0.2, var_b3311583a07b28b9 + 0.1, self);

        if(!var_37a0dbe2bdc3e74d) {
          var_37a0dbe2bdc3e74d = var_27d5fe6c1ffb85ff;
        }

        continue;
      }

      zombie utility::ent_flag_set("cyclone_kill");
    }

    if(!self || !CYCLONE) {
      break;
    }

    if(!isDefined(var_37a0dbe2bdc3e74d)) {
      var_37a0dbe2bdc3e74d = CYCLONE.origin + (randomintrange(var_e060bfda0eb47376 * -1, var_e060bfda0eb47376), randomfloatrange(var_e060bfda0eb47376 * -1, var_e060bfda0eb47376), 0);
    }

    var_6d7d592c30e3569d = getclosestpointonnavmesh(var_37a0dbe2bdc3e74d);

    if(var_6d7d592c30e3569d) {
      var_37a0dbe2bdc3e74d = var_6d7d592c30e3569d;
    }

    move_distance = distance(CYCLONE.origin, var_37a0dbe2bdc3e74d);

    if(move_distance >= 1 && function_cb9824c8362a2055(CYCLONE.origin, var_37a0dbe2bdc3e74d)) {
      move_time = move_distance / var_8561d8b4eef76fbb;
      CYCLONE moveTo(var_37a0dbe2bdc3e74d, move_time);
    }

    var_6919710483ca32aa = (gettime() - var_14154705f7f16fec) * 0.001;

    if(var_6919710483ca32aa < var_b3311583a07b28b9) {
      wait var_b3311583a07b28b9 - var_6919710483ca32aa;
      var_6919710483ca32aa = var_b3311583a07b28b9;
    }

    var_d169f69c34663ee3 -= var_6919710483ca32aa;
  }

  if(CYCLONE && !CYCLONE.var_cfb11de0d6c22510) {
    playworldsound(CYCLONE.origin + (0, 0, 75), #"hash_f59d17e393281a03");

    if(self) {
      CYCLONE utility::function_7c10ea82c1e305b8("cyclone", function_b6759d5040e13258("out"));
    }

    CYCLONE utility::delaycall(2, &delete);
  }
}

function private function_6f4896026afdf5b9(zombie, CYCLONE, weapon, var_2cb9fba4482b9d09, var_dcc8a5c93a2d31d1) {
  if(!isalive(zombie) || !CYCLONE) {
    function_daeccc89929c8456(zombie, CYCLONE);
    return;
  }

  if(!isalive(self)) {
    zombie dodamage(var_2cb9fba4482b9d09, CYCLONE.origin, self, undefined, "MOD_SPECIAL_KILL", weapon, undefined, undefined, 65536);
    function_daeccc89929c8456(zombie, CYCLONE);
    return;
  }

  var_2955579f743afa59 = level.var_de756d7c848630ae.var_512c11db332fdc9c ?? 48;
  var_4276f44908197ae6 = squared(var_2955579f743afa59);
  var_497021c454a580b9 = {
    #var_83e3debba79e4480: zombie getentitynumber(), #spawn_time: gettime(), #owner_num: self getentitynumber()
  };
  var_9212474d6d48bfb6 = gettime() + var_dcc8a5c93a2d31d1 * 1000;

  while(isalive(self) && isalive(zombie) && CYCLONE && gettime() < var_9212474d6d48bfb6 && distancesquared(zombie getcentroid(), CYCLONE.origin) > var_4276f44908197ae6) {
    pull_origin = CYCLONE.origin;
    var_acefecea26e4c38d = utility::drop_to_ground(pull_origin, 0);
    vortex_height = max(pull_origin[2] - var_acefecea26e4c38d[2], 0);
    vortex_payload = {
      #mode: "blackhole", #height: vortex_height
    };
    zombie vortex::function_34fd2b2cf9be7c91("blackhole", var_497021c454a580b9, pull_origin, var_2955579f743afa59, vortex_payload);
    waitframe();
  }

  if(zombie) {
    zombie vortex::function_e21a69b0888bd12a("blackhole", var_497021c454a580b9, 0);
  }

  if(!isalive(self) && isalive(zombie) && CYCLONE) {
    zombie dodamage(var_2cb9fba4482b9d09, CYCLONE.origin, self, undefined, "MOD_SPECIAL_KILL", weapon, undefined, undefined, 65536);
    function_daeccc89929c8456(zombie, CYCLONE);
    return;
  }

  var_62f677738c988ae = isalive(self) && isalive(zombie) && CYCLONE && gettime() >= var_9212474d6d48bfb6;

  if(var_62f677738c988ae) {
    zombie dodamage(var_2cb9fba4482b9d09, CYCLONE.origin, self, undefined, "MOD_SPECIAL_KILL", weapon, undefined, undefined, 65536);

    if(!isalive(zombie)) {
      zombie utility::ent_flag_set("cyclone_kill");
    }

    function_daeccc89929c8456(zombie, CYCLONE);
    return;
  }

  var_c471509a63d419d8 = 0;

  if(isalive(self) && isalive(zombie) && CYCLONE && gettime() < var_9212474d6d48bfb6) {
    var_c471509a63d419d8 = 1;
    var_c8938749af7ab1d0 = "scarabww_cyclone_twirling_complete_" + zombie getentitynumber() + "_" + gettime();
    var_5b4d58dad490b73b = var_c8938749af7ab1d0 + "_abort";
    zombie thread function_13ada875e639428a(self, var_c8938749af7ab1d0, var_5b4d58dad490b73b);
    zombie thread function_f640333d06d84c99(self, var_c8938749af7ab1d0, var_5b4d58dad490b73b);
    zombie thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("scarab_cyclone_spin", "scarabww_cyclone_twirling_done", undefined, undefined, "scarabww_cyclone_animating");
    var_4fe1673a2c032904 = max((var_9212474d6d48bfb6 - gettime()) * 0.001, level.framedurationseconds);
    utility::waittill_any_timeout_no_endon_death(var_4fe1673a2c032904, var_c8938749af7ab1d0);

    if(zombie) {
      zombie notify(var_5b4d58dad490b73b);
    }
  }

  if(isalive(zombie) && var_c471509a63d419d8) {
    zombie.forceannihilate = 1;
    damage_origin = CYCLONE ? CYCLONE.origin : zombie.origin;
    var_d0a04e175f8e28df = isalive(self) ? self : undefined;
    zombie dodamage(zombie.maxhealth, damage_origin, var_d0a04e175f8e28df, CYCLONE, "MOD_SPECIAL_KILL", weapon, undefined, undefined, 1073807360);

    if(!isalive(zombie)) {
      zombie utility::ent_flag_set("cyclone_kill");
    }
  }

  function_daeccc89929c8456(zombie, CYCLONE);
}

function private function_13ada875e639428a(player, var_c8938749af7ab1d0, var_5b4d58dad490b73b) {
  self endon(#"death");
  self endon(var_5b4d58dad490b73b);
  self waittill(#"scarabww_cyclone_twirling_done");

  if(player) {
    player notify(var_c8938749af7ab1d0);
  }
}

function private function_f640333d06d84c99(player, var_c8938749af7ab1d0, var_5b4d58dad490b73b) {
  self endon(var_5b4d58dad490b73b);
  self waittill(#"death");

  if(player) {
    player notify(var_c8938749af7ab1d0);
  }
}

function private function_daeccc89929c8456(zombie, CYCLONE) {
  if(zombie) {
    zombie.var_2bd1a7d96fc4b2c5 = undefined;
  }

  if(CYCLONE) {
    CYCLONE.var_403f8f68de591461 = max((CYCLONE.var_403f8f68de591461 ?? 1) - 1, 0);
  }
}

function private function_94c2de0ecdfa3fd5() {
  return function_bb679325bcb070fc(self.subclass) && utility::function_4c656524ecb504d6("scarab_cyclone_spin");
}

function private function_5aa9f640bb0e3c71() {
  return self.var_19238dbcc969affa && self.var_5927d2279779cec0 && val::get("allow_secondary_attack_damage");
}

function function_3a1514a781375202(var_506fb5f70cf3bee7) {
  if(isstruct(var_506fb5f70cf3bee7)) {
    einflictor = var_506fb5f70cf3bee7.einflictor;
  } else {
    einflictor = var_506fb5f70cf3bee7;
  }

  if(einflictor.model == "xmodel_ww_scarab_cyclone") {
    return true;
  }

  return false;
}

function private function_cc1109ea94e5bf00() {
  if(!self) {
    return;
  }

  data = function_3bede3ad1d4e9c56();

  if(!data.var_24050ca398f0035b) {
    return;
  }

  foreach(var_89ed6c8b5f2e12c3 in data.var_24050ca398f0035b) {
    if(var_89ed6c8b5f2e12c3) {
      var_89ed6c8b5f2e12c3 function_dda92e5e52815f46();
      var_89ed6c8b5f2e12c3 delete();
    }
  }

  data.var_24050ca398f0035b = [];
}

function private function_3bede3ad1d4e9c56() {
  assert(isPlayer(self), "<dev string:x24>");

  if(!isDefined(self.var_785a725840d3e1f)) {
    self.var_785a725840d3e1f = {};
  }

  return self.var_785a725840d3e1f;
}

function private function_33b191773590b1cb(attacker, data, spawn_pos) {
  if(isPlayer(attacker) && (data.var_875ad57b11925918 ?? 0) > 0) {
    spawn_pos += anglestoright(attacker.angles) * 24;
    spawn_pos = utility::drop_to_ground(spawn_pos, 0);
  }

  return spawn_pos;
}

function private function_bee9462110cdda2b(data) {
  data.var_5dd514afcc452e82 = 0;
  data.var_d7cc26528a76e456 = 0;
  data.var_875ad57b11925918 = 0;
  data.var_11b5d4d736bd40da = "left";
  data.var_ad02f13723840236 = [];
}

function private function_75a813c26ede499d(projectile, birth_time) {
  if(!isDefined(projectile)) {
    return;
  }

  if(isDefined(projectile.var_e936ea68537e7723)) {
    return projectile.var_e936ea68537e7723;
  }

  ent_num = projectile getentitynumber();
  key = "ent_" + ent_num;

  if(isnumber(birth_time)) {
    key += "_bt_" + birth_time;
  }

  return key;
}

function private function_b390af29ffb94c8b(data, var_fbe9702d040a448c) {
  if(!isDefined(var_fbe9702d040a448c)) {
    return false;
  }

  if(!isDefined(data.var_4a6e7c66f9d2ca4b)) {
    data.var_4a6e7c66f9d2ca4b = [];
  }

  return data.var_4a6e7c66f9d2ca4b[var_fbe9702d040a448c] ?? 0;
}

function private function_adaebf17ce17d987(data, projectile) {
  if(!isDefined(projectile)) {
    return false;
  }

  var_fbe9702d040a448c = function_75a813c26ede499d(projectile, projectile.birthtime);
  return function_b390af29ffb94c8b(data, var_fbe9702d040a448c);
}

function private function_8ddbe3bdebda3d2(data, projectile) {
  if(!isDefined(projectile)) {
    return;
  }

  var_fbe9702d040a448c = function_75a813c26ede499d(projectile, projectile.birthtime);

  if(!isDefined(data.var_4a6e7c66f9d2ca4b)) {
    data.var_4a6e7c66f9d2ca4b = [];
  }

  if(isDefined(var_fbe9702d040a448c)) {
    data.var_4a6e7c66f9d2ca4b[var_fbe9702d040a448c] = 1;
  }
}

function private function_69a05143f20ee5c0(data) {
  if(data.var_a31cef6d558955fe) {
    return "left";
  }
}

function private function_b6759d5040e13258(str) {
  return function_3bede3ad1d4e9c56().var_100d3ff729063068 ? str + "_pap" : str;
}

function private function_a9cd21f3a734079e(weapon, hand = undefined) {
  if(!isweapon(weapon)) {
    return 0;
  }

  if(hand) {
    return self getweaponammoclip(weapon, hand);
  }

  return self getweaponammoclip(weapon);
}

function private function_d881e619f671cd82(weapon, hand = undefined) {
  if(!isweapon(weapon)) {
    return false;
  }

  var_e1a80df47c1ad541 = function_a9cd21f3a734079e(weapon, hand);
  var_9c80f053f91acee6 = max(var_e1a80df47c1ad541 - 3, 0);

  if(hand) {
    self setweaponammoclip(weapon, var_9c80f053f91acee6, hand);
  } else {
    self setweaponammoclip(weapon, var_9c80f053f91acee6);
  }

  return true;
}

function private function_cf207369cbea161d(data, hand, var_a76a0a7966d973b8) {
  if(!isDefined(data.var_ad02f13723840236)) {
    data.var_ad02f13723840236 = [];
  }

  if(data.var_ad02f13723840236.size >= 2) {
    data.var_5dd514afcc452e82 = data.var_ad02f13723840236.size;
    data.var_d7cc26528a76e456 = gettime();
    return;
  }

  token = {
    #var_a76a0a7966d973b8: var_a76a0a7966d973b8, #hand: hand
  };
  data.var_ad02f13723840236[data.var_ad02f13723840236.size] = token;
  data.var_5dd514afcc452e82 = data.var_ad02f13723840236.size;
  data.var_d7cc26528a76e456 = gettime();
}

function private function_b77c7c5e365524ca(data) {
  if(!isDefined(data.var_ad02f13723840236)) {
    data.var_ad02f13723840236 = [];
  }

  data.var_ad02f13723840236 = function_5713d46873b29625(data.var_ad02f13723840236);

  if(!data.var_ad02f13723840236.size) {
    data.var_5dd514afcc452e82 = 0;
    return;
  }

  token = data.var_ad02f13723840236[0];
  data.var_ad02f13723840236[0] = undefined;
  function_cdc669dbc8ea2101(data.var_ad02f13723840236);
  data.var_5dd514afcc452e82 = data.var_ad02f13723840236.size;
  return token;
}

function private function_66fe5bea38269428(weapon, var_cc2e2ff36ef9f919 = undefined) {
  data = function_3bede3ad1d4e9c56();

  if(!isDefined(data.var_ad02f13723840236)) {
    data.var_ad02f13723840236 = [];
  }

  data.var_ad02f13723840236 = function_5713d46873b29625(data.var_ad02f13723840236);

  if(!data.var_ad02f13723840236.size) {
    data.var_5dd514afcc452e82 = 0;
    return;
  }

  var_2bfd1e98bd556afb = undefined;

  if(var_cc2e2ff36ef9f919) {
    for(i = 0; i < data.var_ad02f13723840236.size; i++) {
      token = data.var_ad02f13723840236[i];

      if(token && token.hand == var_cc2e2ff36ef9f919) {
        var_2bfd1e98bd556afb = i;
        break;
      }
    }
  }

  if(!isDefined(var_2bfd1e98bd556afb)) {
    var_2bfd1e98bd556afb = 0;
    best_score = -999999;
    var_3c22fc7c281e07d2 = data.var_11b5d4d736bd40da ?? "left";

    for(i = 0; i < data.var_ad02f13723840236.size; i++) {
      token = data.var_ad02f13723840236[i];

      if(!isDefined(token)) {
        continue;
      }

      score = 0;

      if(isDefined(token.hand) && isweapon(weapon) && weapon::isakimbo(weapon)) {
        var_e1a80df47c1ad541 = self getweaponammoclip(weapon, token.hand);
        score = token.var_a76a0a7966d973b8 - var_e1a80df47c1ad541;
      }

      if(score > best_score) {
        var_2bfd1e98bd556afb = i;
        best_score = score;
        continue;
      }

      if(score == best_score && isDefined(token.hand) && token.hand == var_3c22fc7c281e07d2) {
        var_2bfd1e98bd556afb = i;
      }
    }
  }

  token = data.var_ad02f13723840236[var_2bfd1e98bd556afb];
  data.var_ad02f13723840236[var_2bfd1e98bd556afb] = undefined;

  if(isint(var_2bfd1e98bd556afb)) {
    function_cdc669dbc8ea2101(data.var_ad02f13723840236);
  }

  data.var_5dd514afcc452e82 = data.var_ad02f13723840236.size;
  return token;
}

function private function_406f94f46c89554d(data, weapon, projectile) {
  if(!isweapon(weapon)) {
    return 0;
  }

  var_cc2e2ff36ef9f919 = function_e5336f1e98c75fbb(projectile);
  token = function_66fe5bea38269428(weapon, var_cc2e2ff36ef9f919);

  if(!token) {
    return 0;
  }

  function_8ddbe3bdebda3d2(data, projectile);
  var_80d16d16542a1867 = var_cc2e2ff36ef9f919 ?? token.hand;

  if(var_80d16d16542a1867 == "left") {
    data.var_11b5d4d736bd40da = "right";
  } else if(var_80d16d16542a1867 == "right") {
    data.var_11b5d4d736bd40da = "left";
  }

  Consumed = function_d881e619f671cd82(weapon, var_80d16d16542a1867);
  return Consumed;
}

function private function_f002904d7078410f(data, weapon, projectile, spawn_pos) {
  if(!isDefined(spawn_pos)) {
    return false;
  }

  spawn_pos = function_33b191773590b1cb(self, data, spawn_pos);
  CYCLONE = utility::spawn_model("xmodel_ww_scarab_cyclone", spawn_pos);

  if(!CYCLONE) {
    return false;
  }

  CYCLONE utility::function_7c10ea82c1e305b8("cyclone", function_b6759d5040e13258("loop"));

  if(!function_406f94f46c89554d(data, weapon, projectile)) {
    CYCLONE delete();
    return false;
  }

  data.var_875ad57b11925918 = (data.var_875ad57b11925918 ?? 0) + 1;
  thread function_e7549be0850f8b3(CYCLONE, weapon);
  return true;
}

function private function_df01e237496f3e04(var_171375003ab4aa0a) {
  assert(isPlayer(self), "<dev string:x24>");
  data = function_3bede3ad1d4e9c56();

  if(!isDefined(data.var_bc962cbda5262a7)) {
    data.var_bc962cbda5262a7 = [];
  }

  var_7017ea038b8731ce = data.var_bc962cbda5262a7[var_171375003ab4aa0a];

  if(!isDefined(var_7017ea038b8731ce)) {
    var_7017ea038b8731ce = {
      #var_546b525470d474ab: undefined, #var_66151cc039d2151: []
    };
    data.var_bc962cbda5262a7[var_171375003ab4aa0a] = var_7017ea038b8731ce;
  }

  return var_7017ea038b8731ce;
}

function private function_e5a5e58d8622d4ad() {
  if(self tagexists("j_spineupper")) {
    pos = self gettagorigin("j_spineupper");
  } else {
    pos = self getcentroid();
  }

  return pos;
}

function private function_67eee6a093a84cb0() {
  var_b06402a8618aa361 = self.var_6cd3687f6622091c;

  if(var_b06402a8618aa361 && self tagexists(var_b06402a8618aa361)) {
    return self gettagorigin(var_b06402a8618aa361);
  }

  return function_e5a5e58d8622d4ad();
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

function private function_56c9264f11b60c29(var_968b9336a9be44eb) {
  return var_968b9336a9be44eb && gettime() - var_968b9336a9be44eb >= (level.var_de756d7c848630ae.var_1d9e97f328d5e7be ?? 1000);
}

function private function_bb679325bcb070fc(subclass) {
  return issubstr(subclass, "zombie_base");
}

function function_26efc39c293acff8(var_1d7b5c6239f9814d = 1) {
  assert(isPlayer(self), "<dev string:x24>");
  current_weapon = self getcurrentweapon();

  if(current_weapon && current_weapon.basename == level.var_78bdb114a72d9a2d) {
    var_a604ff24fb5c90bd = weapon::isakimbo(current_weapon);

    if(var_1d7b5c6239f9814d && !var_a604ff24fb5c90bd) {
      new_weapon = current_weapon withattachment("sat_stock_akimbo_ww_scarab");
    } else if(!var_1d7b5c6239f9814d && var_a604ff24fb5c90bd) {
      new_weapon = current_weapon withoutattachment("sat_stock_akimbo_ww_scarab");
    } else {
      return;
    }

    if(new_weapon) {
      inventory_utility::_takeweapon(current_weapon);
      inventory_utility::_giveweapon(new_weapon);
      self setweaponammoclip(new_weapon, weaponclipsize(new_weapon));
      self setweaponammostock(new_weapon, weaponmaxammo(new_weapon));
      inventory_utility::_switchtoweaponimmediate(new_weapon);
    }
  }
}

function private function_7de2f05f7973b400() {
  devgui::function_9082edeb5db93280("<dev string:x58>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x70>", "<dev string:x8b>", &function_1ae41bfb2b2141bd);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xa7>", "<dev string:xc7>", &function_8504a49b45fc4053, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_1ae41bfb2b2141bd() {
  foreach(player in level.players) {
    if(player isweaponsenabled() && isweapon(player.currentweapon) && player.currentweapon.basename == level.var_78bdb114a72d9a2d) {
      var_a31cef6d558955fe = weapon::isakimbo(player.currentweapon);
      player function_26efc39c293acff8(!var_a31cef6d558955fe);
    }
  }
}

function private function_8504a49b45fc4053() {
  while(true) {
    foreach(player in level.players) {
      if(player isweaponsenabled() && isweapon(player.currentweapon) && player.currentweapon.basename == level.var_78bdb114a72d9a2d) {
        player function_bc7f55297d2b010f();
      }
    }

    wait 0.05;
  }
}

function private function_bc7f55297d2b010f() {
  var_f86585b177386a52 = self getvieworigin();
  var_9f3b32e1a46f3c50 = self getgunangles();
  function_28cb92c2743cc44e(var_f86585b177386a52, var_9f3b32e1a46f3c50, level.var_de756d7c848630ae.targetingcone.var_3640250d967365f5 ?? 128, level.var_de756d7c848630ae.targetingcone.var_358e2569cd831daf ?? 45, level.var_de756d7c848630ae.targetingcone.var_ebf360a417d19929 ?? 20, (1, 1, 0));
  function_28cb92c2743cc44e(var_f86585b177386a52, var_9f3b32e1a46f3c50, level.var_de756d7c848630ae.targetingcone.var_ba298ddb11650ccc ?? 1500, level.var_de756d7c848630ae.targetingcone.var_b150c4e2e3a3b3b6 ?? 15, level.var_de756d7c848630ae.targetingcone.var_822305aaa3d71a8 ?? 8, (1, 0, 0));
}

function private function_28cb92c2743cc44e(origin, angles, length, var_da54665328401646, var_34c6c71bc7270e10, color) {
  var_da54665328401646 = min(var_da54665328401646, 89);
  var_34c6c71bc7270e10 = min(var_34c6c71bc7270e10, 89);
  forward = anglesToForward(angles);
  right = anglestoright(angles);
  up = anglestoup(angles);
  var_7f34180df115288 = length * tan(var_da54665328401646);
  half_height = length * tan(var_34c6c71bc7270e10);
  var_84491c60356af939 = origin + forward * length;
  top_left = var_84491c60356af939 + up * half_height - right * var_7f34180df115288;
  var_cbc37654855d47d0 = var_84491c60356af939 + up * half_height + right * var_7f34180df115288;
  var_1a87568ff5acc69f = var_84491c60356af939 - up * half_height - right * var_7f34180df115288;
  bottom_right = var_84491c60356af939 - up * half_height + right * var_7f34180df115288;
  line(origin, top_left, color, 1, 0, 1);
  line(origin, var_cbc37654855d47d0, color, 1, 0, 1);
  line(origin, var_1a87568ff5acc69f, color, 1, 0, 1);
  line(origin, bottom_right, color, 1, 0, 1);
  line(top_left, var_cbc37654855d47d0, color, 1, 0, 1);
  line(var_cbc37654855d47d0, bottom_right, color, 1, 0, 1);
  line(bottom_right, var_1a87568ff5acc69f, color, 1, 0, 1);
  line(var_1a87568ff5acc69f, top_left, color, 1, 0, 1);
}

# /