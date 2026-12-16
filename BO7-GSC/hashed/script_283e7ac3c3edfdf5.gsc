/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_283e7ac3c3edfdf5.gsc
**********************************************/

#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hud_util;

#namespace namespace_50d6ca75042166d9;

function private autoexec __init__system__() {
  system::register(#"sat_me_elnath", undefined, &init, undefined);
}

function private init() {
  weapon_name = utility::function_d0cb6b33aff40a94(#"sat_me_elnath");

  if(weapon_name) {
    level.var_f2258914ab4cd9f3 = weapon_name;
    level.var_9b2de76a3b9c7579 = utility::function_d0cb6b33aff40a94(#"parry_weapon");
    level callback::add(#"player_weapon_change", &on_weapon_change);
    level callback::add(#"player_connect", &on_player_connect);
    level zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  }
}

function private on_player_connect(params) {
  callback::add(#"hash_652eb614ba902b3d", &function_6108cf3368c55e03);
}

function private on_weapon_change(params) {
  if(!isweapon(params.weapon)) {
    return;
  }

  if(params.weapon.basename == level.var_f2258914ab4cd9f3) {
    if(!isDefined(level.var_a4e28f1c3215d996)) {
      level.var_a4e28f1c3215d996 = params.weapon.weaponcustomsettings ?? {};
    }

    if(!isDefined(level.var_a2ecc40511fa8c49)) {
      level.var_a2ecc40511fa8c49 = utility::function_4b74c15943231980(level.var_a4e28f1c3215d996.var_215803162698b991 ?? 0.1);
    }

    if(!isDefined(level.var_2f56899f694e574)) {
      level.var_2f56899f694e574 = utility::function_4b74c15943231980(level.var_a4e28f1c3215d996.var_52ff1fba29dcd120 ?? 1);
    }

    if(!isDefined(level.var_cf3d1c6c4482a702)) {
      level.var_cf3d1c6c4482a702 = utility::function_4b74c15943231980(level.var_a4e28f1c3215d996.var_888419ce1cc16a80 ?? 2);
    }

    if(!isDefined(level.var_daf8c5485843fda3)) {
      level.var_daf8c5485843fda3 = utility::function_4b74c15943231980(level.var_a4e28f1c3215d996.var_1c4c7ef28c240c95 ?? 2.1);
    }

    thread function_eb0a071c50e36302();
    function_8f132e211a4fe69a();
    return;
  }

  function_5f45b84c79874eb7();
  self notify(#"hash_4013abc9515e4ac9");
}

function private function_eb0a071c50e36302() {
  self notify(#"hash_d9b582a07f1de1b5");
  self endon(#"hash_d9b582a07f1de1b5");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_4013abc9515e4ac9");
  var_81b2621611fe142a = 0;

  while(true) {
    var_ede8a370fcd80c87 = function_f16e63d0b5dbda0c();

    if(var_ede8a370fcd80c87 && !var_81b2621611fe142a && function_ec4f6b86ab4dae0f()) {
      function_f84be52b5f1ca8b9();
    }

    var_81b2621611fe142a = var_ede8a370fcd80c87;
    waitframe();
  }
}

function private function_f84be52b5f1ca8b9() {
  self.var_1d85a8951bda9091 = gettime();
  thread function_fb981a8fc3dd9015();

  thread function_ad9a4e0cdb53b308();

  self giveandfireoffhand(level.var_9b2de76a3b9c7579);
  thread function_4036c8fc566f1763();
}

function private function_4036c8fc566f1763() {
  self endon(#"death_or_disconnect");
  self waittill(#"hash_4013abc9515e4ac9");
  self takeweapon(level.var_9b2de76a3b9c7579);
}

function private function_f16e63d0b5dbda0c() {
  return self meleeButtonPressed(1) && !self attackButtonPressed() && !self ismeleeing() && !self isshooting() && !self function_b0cda4f57c717f39() && !self adsButtonPressed();
}

function private function_ec4f6b86ab4dae0f() {
  if(!self.var_1d85a8951bda9091) {
    return true;
  }

  var_496827d850ac8716 = self.var_1d85a8951bda9091 + level.var_daf8c5485843fda3 + level.var_cf3d1c6c4482a702;

  if(gettime() > var_496827d850ac8716) {
    self.var_1d85a8951bda9091 = undefined;
    return true;
  }

  return false;
}

function private function_fb981a8fc3dd9015() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_57fd3aa281b33927 = 0;
  wait utility::function_6f5d2e1f1ff70482(level.var_a2ecc40511fa8c49);
  self.var_57fd3aa281b33927 = 1;
  wait utility::function_6f5d2e1f1ff70482(max(0, level.var_2f56899f694e574 - level.var_a2ecc40511fa8c49));
  self.var_57fd3aa281b33927 = 0;
}

function private function_6108cf3368c55e03(params) {
  var_40784a32498ead56 = self getcurrentweapon();

  if(!isweapon(var_40784a32498ead56) || var_40784a32498ead56.basename != level.var_f2258914ab4cd9f3) {
    return;
  }

  if(!self.var_57fd3aa281b33927) {
    iprintlnbold("<dev string:x24>");

    return;
  }

  attacker = params.eattacker;
  inflictor = params.einflictor;
  means_of_death = params.smeansofdeath;

  if(means_of_death != "MOD_MELEE" && means_of_death != "MOD_GRENADE") {
    return;
  }

  if(means_of_death == "MOD_GRENADE") {
    if(!function_1c7759bf2375d159(inflictor)) {
      return;
    }

    var_7e5f51205e32cad6 = getmissileowner(inflictor);
    var_c51215b779b5fe59 = self.origin - var_7e5f51205e32cad6.origin;
    vdir = vectorNormalize((var_c51215b779b5fe59[0], var_c51215b779b5fe59[1], 0));
  } else {
    vdir = params.vdamagedir;
  }

  if(!function_26a3218c7299175b(vdir, anglesToForward(self getplayerangles()))) {
    return;
  }

  if(means_of_death == "MOD_MELEE" && isagent(attacker)) {
    category = attacker.aicategory;

    if(category == "normal") {
      stun_duration = level.var_a4e28f1c3215d996.var_ffa9a8acbc7ec773 ?? 2;
      params.idamage = 0;
    } else if(category == "special") {
      stun_duration = level.var_a4e28f1c3215d996.var_bae1bd6821870a3b ?? 1;
      params.idamage = 0;
    }

    if(stun_duration && utility::issharedfuncdefined(#"zombie", #"stunzombie")) {
      attacker[[utility::getsharedfunc(#"zombie", #"stunzombie")]](stun_duration);

      iprintlnbold("<dev string:x4a>");
    }

    return;
  }

  if(means_of_death == "MOD_GRENADE") {
    params.idamage = 0;
    function_4901dcfd7e261150();
  }
}

function private function_4901dcfd7e261150() {
  self notify(#"hash_293589204b658a5");
  self.var_9606da20c1b52a78 = 1;
  thread function_ea7e18a9ca0565ad();
  thread function_8f5570e6121b7e6();
  thread ww_shared::function_3472b693f638483a(level.var_f2258914ab4cd9f3, "me_elnath_charge", "on", "off");

  iprintlnbold("<dev string:x7d>" + (level.var_a4e28f1c3215d996.var_be5faa66532e3d00 ?? 5) + "<dev string:xad>");
}

function private function_ea7e18a9ca0565ad() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_293589204b658a5");
  wait level.var_a4e28f1c3215d996.var_be5faa66532e3d00 ?? 5;
  self.var_9606da20c1b52a78 = 0;
  ww_shared::function_50a43e11790d1a15(level.var_f2258914ab4cd9f3, "me_elnath_charge", "off");
}

function private function_8f5570e6121b7e6() {
  self endon(#"hash_293589204b658a5");
  self waittill(#"death_or_disconnect");

  if(self) {
    function_5f45b84c79874eb7();
  }
}

function private function_5f45b84c79874eb7() {
  self notify(#"hash_293589204b658a5");
  self.var_9606da20c1b52a78 = 0;
  ww_shared::function_50a43e11790d1a15(level.var_f2258914ab4cd9f3, "me_elnath_charge", "off");
}

function private function_17fdfda41f9aa95a(dmg_struct) {
  player = dmg_struct.eattacker;
  idamage = dmg_struct.idamage;

  if(isPlayer(player) && player.var_9606da20c1b52a78 && dmg_struct.sweapon.basename == level.var_f2258914ab4cd9f3) {
    idamage = int(idamage * (level.var_a4e28f1c3215d996.var_28177fb7c15fa646 ?? 2));

    if(!callback::exists("on_zombie_ai_damaged", &function_5bfb63db39ad502b)) {
      callback::add("on_zombie_ai_damaged", &function_5bfb63db39ad502b);
    }

    player function_5f45b84c79874eb7();

    iprintlnbold("<dev string:xb0>");
  }

  dmg_struct.idamage = idamage;
  var_47bc1bd6aada4c9a = dmg_struct.idflags & 1;

  if(!var_47bc1bd6aada4c9a && dmg_struct.idflags & 131072 && dmg_struct.sweapon.basename == level.var_f2258914ab4cd9f3 && isPlayer(player) && isalive(player)) {
    player thread function_fda2461f2b56bf5a(dmg_struct, self);
  }

  function_8998cfa9b1d75620(dmg_struct);
  return idamage;
}

function private function_5bfb63db39ad502b(params) {
  if(params.idamage >= self.health) {
    self.var_34575f1071c85810 = 1;
  }

  if(callback::exists("on_zombie_ai_damaged", &function_5bfb63db39ad502b)) {
    callback::remove("on_zombie_ai_damaged", &function_5bfb63db39ad502b);
  }
}

function private function_fda2461f2b56bf5a(dmg_struct, var_164142d9c29dd703) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_5c8e0156008b3c9d = level.var_a4e28f1c3215d996.var_94a5d07c939e544 ?? 64;
  var_25d8c14953f3f932 = level.var_a4e28f1c3215d996.var_1f9d7ef520317041 ?? 80;
  var_fd15319d4621523a = level.var_a4e28f1c3215d996.var_a3409b738164bdd6 ?? 48;
  var_6733a7b7ad2c1d9d = level.var_a4e28f1c3215d996.var_84c0eec636cab688 ?? 1;
  var_1cbb67ee01fc8fe4 = anglesToForward(self getplayerangles()) * var_5c8e0156008b3c9d + self getEye();
  var_4bb11d45f96aa15d = anglesToForward(self getplayerangles()) * var_25d8c14953f3f932 + self getEye();
  ignore_ents = [self];

  if(isent(var_164142d9c29dd703)) {
    ignore_ents[ignore_ents.size] = var_164142d9c29dd703;
  }

  trace = trace::sphere_trace_get_all_results(var_1cbb67ee01fc8fe4, var_4bb11d45f96aa15d, var_fd15319d4621523a, ignore_ents, undefined, undefined, 1);
  zombies = [];

  foreach(trace_result in trace) {
    entity = trace_result["entity"];

    if(isai(entity) && isalive(entity) && entity.team != self.team && !isDefined(entity.var_bd22ba6c600a23a3) && isDefined(entity.aicategory)) {
      if(entity val::get("damage")) {
        zombies[zombies.size] = entity;
      }
    }
  }

  wait 0.1;
  hit_count = 0;

  while(true) {
    if(zombies.size < 1 || hit_count >= var_6733a7b7ad2c1d9d) {
      break;
    }

    zombie = utility::function_4113d68e8e0a401f(zombies);

    if(zombie && !zombie isragdoll()) {
      zombie.var_34575f1071c85810 = 1;
      hit_count++;
      var_ec1a978aca4d77e7 = zombie tagexists("j_spine4") ? zombie gettagorigin("j_spine4") : zombie getcentroid();
      zombie dodamage(dmg_struct.idamage, var_ec1a978aca4d77e7, self, self, "MOD_MELEE", dmg_struct.sweapon, undefined, undefined, 65537);
      zombies = arrayremove(zombies, zombie);

      if(isalive(zombie)) {
        zombie.var_34575f1071c85810 = 0;
      }

      continue;
    }

    break;
  }
}

function private function_8998cfa9b1d75620(dmg_struct) {
  if(dmg_struct.idamage <= 0 || !isPlayer(dmg_struct.eattacker) || !isweapon(dmg_struct.sweapon) || dmg_struct.sweapon.basename != level.var_f2258914ab4cd9f3) {
    return;
  }

  var_d8c7a0fac844e6b = undefined;

  if(isvector(dmg_struct.vpoint) && isvector(dmg_struct.vdir)) {
    var_d8c7a0fac844e6b = spawnscriptable("scriptable_me_elnath_impact", dmg_struct.vpoint, vectortoangles(dmg_struct.vdir * -1));
  } else if(self tagexists("j_spine4")) {
    var_d8c7a0fac844e6b = spawnscriptable("scriptable_me_elnath_impact", self gettagorigin("j_spine4"), self gettagangles("j_spine4"));
  } else {
    var_d8c7a0fac844e6b = spawnscriptable("scriptable_me_elnath_impact", self getcentroid(), (0, 0, 0));
  }

  if(!var_d8c7a0fac844e6b) {
    return;
  }

  var_d8c7a0fac844e6b utility::function_7c10ea82c1e305b8("impact", function_483d15451cd309f8(dmg_struct));
  var_d8c7a0fac844e6b utility::delaycall(2, &freescriptable);
}

function private function_8f132e211a4fe69a() {
  key = level.var_f2258914ab4cd9f3 + "_tutorial_message_has_displayed";

  if(utility::ent_flag(key)) {
    return;
  }

  utility::ent_flag_set(key);
  thread ww_shared::show_hud_tutorial_message(&"ZM_SAT_HORNET/ME_ELNATH_TUTORIAL_MESSAGE");
}

function private function_483d15451cd309f8(dmg_struct) {
  player = dmg_struct.eattacker;

  if(!isPlayer(player)) {
    return "impact_le";
  }

  variant = clampint(player function_29ce8f3d1f41fe0f(), 0, 2);

  if(dmg_struct.idflags & 131072) {
    switch (variant) {
      case 0:
        return "impact_le";
      case 1:
        return (randomint(2) == 0 ? "impact_le" : "impact_ri");
      case 2:
        return "impact_ri";
    }
  }

  switch (variant) {
    case 0:
    case 1:
      return "impact_le";
    case 2:
      return "impact_ri";
  }

  return "impact_le";
}

function private function_26a3218c7299175b(var_1e19567bf3d441f4, var_c26022f89a4c587d) {
  if(!isvector(var_1e19567bf3d441f4) || !isvector(var_c26022f89a4c587d)) {
    return false;
  }

  var_3f7c685413cc4f63 = vectordot(vectorNormalize(var_1e19567bf3d441f4), vectorNormalize(var_c26022f89a4c587d));
  return var_3f7c685413cc4f63 >= -1 && var_3f7c685413cc4f63 <= -0.6428;
}

function private function_1c7759bf2375d159(inflictor) {
  if(!isvalidmissile(inflictor)) {
    return false;
  }

  Oni = getmissileowner(inflictor);
  return Oni && isagent(Oni) && issubstr(Oni.subclass ?? "", "zombie_orion");
}

function private function_ad9a4e0cdb53b308() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_4013abc9515e4ac9");
  elem = hud_util::createfontstring("<dev string:xd6>", 1.3);
  elem hud_util::setpoint("<dev string:xde>", "<dev string:xde>", 77, -77);
  elem.archived = 0;
  elem.sort = 10;
  elem.showinkillcam = 0;
  thread function_fe665ae80ee86bf2(elem);
  end_time = gettime() + level.var_daf8c5485843fda3;

  while(gettime() < end_time) {
    label = self.var_57fd3aa281b33927 ? "<dev string:xe5>" : "<dev string:xf3>";
    elem setdevtext(label);
    wait 0.2;
  }

  self notify(#"hash_2ce52a597b4547eb");
  elem destroy();
}

function private function_fe665ae80ee86bf2(elem) {
  self endon(#"hash_2ce52a597b4547eb");
  utility::waittill_any("<dev string:x103>", "<dev string:x117>");
  elem destroy();
}

# /