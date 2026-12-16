/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_707daae07e6d6aa2.gsc
**********************************************/

#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\zm\systems\zm_interaction.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_437ee0f94301721b;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_bdb08507b3b7b94;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_566139a8e395eed9;

function private autoexec __init__system__() {
  system::register(#"hash_c93b066908ad2fe2", undefined, undefined, &post_main);
}

function post_main() {
  devgui_init();

  level.var_74c3446ac11e2e48 = spawnStruct();
  level.var_74c3446ac11e2e48.var_afee42d70fbda038 = [];
  level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6 = 0;
  level.var_74c3446ac11e2e48.phase = 0;
  level.var_74c3446ac11e2e48.settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");

  if(isDefined(level.var_74c3446ac11e2e48.settings.attackvfx)) {
    utility::add_fx("uranus_attack_vfx", level.var_74c3446ac11e2e48.settings.attackvfx);
  }

  utility::registersharedfunc(#"zombie_uranus", #"hash_199a328db2c1dad8", &function_d69134577a9907d1);
  utility::registersharedfunc(#"zombie_uranus", #"hash_8887c4db58a529ab", &function_4228592c771bd37a);
  utility::registersharedfunc(#"zombie_uranus", #"hash_371e97b7a78e876a", &function_ba27593621ddc243);
  utility::registersharedfunc(#"zombie_uranus", #"hash_6729f1b420f75832", &function_eaa93b0c71e43ae1);
  utility::registersharedfunc(#"zombie_uranus", #"hash_567859af2c010066", &function_2449679c445361f7);
  level callback::add(#"hash_7d96b0fd9c6eff63", &function_860df8baec719184);
}

function private function_860df8baec719184(params) {
  function_28d3f05a6fe4ac36(params.phase);
}

function function_66fae7465989fbaf(target) {
  level.var_74c3446ac11e2e48.attackTarget = target;
}

function function_4228592c771bd37a(pos, angles = (0, 0, 0)) {
  panel = spawnStruct();
  panel.origin = pos;
  panel.interact = interaction::register_interact(pos, 100, &function_4bd4299ccbed660a, &function_e2a186fa2ab8a7fc);
  panel.interact sethintonobstruction("show");
  panel.interact setusableenabled(0);
  panel.activated = 0;
  level.var_74c3446ac11e2e48.panel = panel;
  return panel;
}

function function_66c910fa1a8a9948(usable) {
  if(level.var_74c3446ac11e2e48.panel) {
    level.var_74c3446ac11e2e48.panel.activated = usable;
    level.var_74c3446ac11e2e48.panel.interact setusableenabled(usable);
  }
}

function function_4bd4299ccbed660a(player) {
  if(self.inuse) {
    return;
  }

  self.inuse = 1;
  player thread zm_interaction::function_307c21197e0798d4(&"zm_sat_ruby/uranus_interact");
  player zm_quest::function_eb3a5a6c3f4f3ba6({
    #var_d7c6a535c5ff30e1: "using_panel"});
  interacttime = level.var_74c3446ac11e2e48.settings.var_7362c1ce8c187904[level.players.size - 1].var_14b5e7fc1bb5e093;
  result = player zm_interaction::function_df340931f1a0fe6e(interacttime, self, self.var_cfb168905b4e59ca, 1, self, 1);
  player zm_interaction::function_54d885543db575f3(player, self);

  if(isDefined(player.var_a0de55e36be21b7a)) {
    player zm_interaction::function_7c7ed762cd4d0333();
  }

  player zm_quest::function_b94186b3fb991490({
    #var_d7c6a535c5ff30e1: "using_panel"});
  self.inuse = 0;
  callback::callback(#"hash_7226f74302044718", {
    #phase: level.var_74c3446ac11e2e48.phase, #player: player
  });
  var_792a627ef3759f04 = undefined;

  if(result) {
    function_66c910fa1a8a9948(0);
    level.var_a883d7b6fcb3e35c.boss utility::callsharedfunc(#"zombie_uranus", #"hash_1347e30f12e31225");
    zm_quest::function_317ab028e5aff982();

    if(level.var_74c3446ac11e2e48.phase >= 3) {
      utility::callsharedfunc(#"zombie_uranus", #"hash_8488c9e136de573a");
      var_3cffc47ac6e3de5a = getdvarfloat(@ "hash_f52c9aa5874404af", 5);

      if(var_3cffc47ac6e3de5a > 0) {
        utility::delaycall(var_3cffc47ac6e3de5a, &function_9e3317bb2411131e);
      }

      player thread zm_vo::function_8c1a12974bd11f01(#"hash_af545bafd963f60d", #"bc_flavor_player_positive");
    } else {
      level thread function_da72e4541aff25c8();
      player thread zm_vo::function_8c1a12974bd11f01(#"hash_947b3a4d82946a67");
    }

    boss = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");

    if(isDefined(boss)) {
      duration = 5;

      foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
        if(tower is_activated() && !tower function_31854a9e29e8d2d()) {
          tower function_bec96dda8cc2d724();
          tower thread function_89b4f7ef9bd60711(boss, duration);
          var_792a627ef3759f04 = tower;
        }
      }
    }
  }

  if(var_792a627ef3759f04) {
    var_792a627ef3759f04 thread function_973f22048fea7ba9();
  }

  return result;
}

function function_9e3317bb2411131e() {
  URANUS = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");

  if(isalive(URANUS)) {
    URANUS kill();
  }
}

function function_973f22048fea7ba9() {
  level endon(#"game_ended");
  URANUS = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");

  if(!isalive(URANUS)) {
    return;
  }

  utility::waittill_notify_or_timeout("tower_attack_finished", 5);

  if(!isalive(URANUS)) {
    function_2449679c445361f7();
    return;
  }

  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");

  if(settings.phase_list.size <= 0) {
    return;
  }

  var_6bcaa76eb96d52d4 = 1 - URANUS.phase / settings.phase_list.size;

  if(!URANUS.var_d80c95ed2d8f820d && URANUS.health > 0 && URANUS.health <= URANUS.maxhealth * var_6bcaa76eb96d52d4) {
    URANUS utility::callsharedfunc(#"zombie_uranus", #"hash_886d275d9bbb29e3", URANUS.phase + 1);
  }
}

function private function_28d3f05a6fe4ac36(phase) {
  level.var_74c3446ac11e2e48.phase = phase;
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");

  foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
    activate = phase >= settings.phase_list.size || tower.index == phase - 1;
    tower function_b3c4c38b51b0bd48();
    tower function_eaa93b0c71e43ae1(activate);
  }
}

function function_e2a186fa2ab8a7fc(interact, player) {
  if(!player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/platform_button", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_da72e4541aff25c8() {
  var_6066f968991c18d7 = 7;
  zombies = getaiarrayinradius(function_2c47559bb164982e(), 2000, "team_two_hundred");

  foreach(zombie in zombies) {
    if(isalive(zombie) && zombie.aicategory != "boss") {
      if(utility::cointoss()) {
        zombie kill();
        continue;
      }

      zombie namespace_f4f7019540228268::stun("deadwire", var_6066f968991c18d7, undefined, "shocked_on", undefined, "electrical");
      zombie utility::function_7c10ea82c1e305b8("shocked", "shocked_on");
    }
  }

  wait var_6066f968991c18d7;
  level.var_a883d7b6fcb3e35c.boss utility::callsharedfunc(#"zombie_uranus", #"hash_c381381c8d11497b");

  foreach(zombie in zombies) {
    if(isalive(zombie) && zombie.aicategory != "boss") {
      zombie utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
    }
  }
}

function private function_2c47559bb164982e() {
  if(level.var_74c3446ac11e2e48.var_5f95ecc7f26e8872) {
    return level.var_74c3446ac11e2e48.var_5f95ecc7f26e8872;
  }

  middle = (0, 0, 0);

  foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
    middle += tower.origin;
  }

  middle *= 1 / level.var_74c3446ac11e2e48.var_afee42d70fbda038.size;
  level.var_74c3446ac11e2e48.var_5f95ecc7f26e8872 = middle;
  return middle;
}

function private function_bec96dda8cc2d724() {
  self.sbl utility::function_32b24db3127bff40("emp", "on");
}

function function_ba27593621ddc243(pos, angles = (0, 0, 0)) {
  tower = spawnscriptable("sat_zm_mars_defence_cannons_scriptable", pos, angles);

  if(tower) {
    function_d69134577a9907d1(tower);
  }
}

function function_d69134577a9907d1(scriptable) {
  tower = spawnStruct();
  tower.origin = scriptable.origin;
  tower.sbl = scriptable;
  tower.var_e5ee8c7965d17033 = spawn("script_model", tower.origin + (0, 0, 435));
  tower.var_e5ee8c7965d17033 setModel("tag_origin");
  level.var_74c3446ac11e2e48.var_afee42d70fbda038[level.var_74c3446ac11e2e48.var_afee42d70fbda038.size] = tower;
  tower.index = level.var_74c3446ac11e2e48.var_afee42d70fbda038.size - 1;

  if(!level callback::exists(#"on_ai_killed", &function_ee4767ee694660eb)) {
    level callback::add(#"on_ai_killed", &function_ee4767ee694660eb);
  }

  tower function_eaa93b0c71e43ae1(0);
  return tower;
}

function function_eaa93b0c71e43ae1(activate) {
  self.activated = activate;
  self.sbl utility::function_32b24db3127bff40("charge", "inactive");
}

function function_2449679c445361f7() {
  foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
    tower function_eaa93b0c71e43ae1(0);
    tower.sbl utility::function_32b24db3127bff40("charge", "inactive");
  }

  function_66c910fa1a8a9948(0);
}

function is_activated() {
  return self.activated;
}

function function_31854a9e29e8d2d() {
  return self.attacking;
}

function function_ee4767ee694660eb(params) {
  if(function_e6086e82698d92a5()) {
    return;
  }

  enemy = self;

  if(enemy.aicategory == "normal" && enemy.team == zm_utility::function_bd2c15d9f0354e97() && isPlayer(params.eattacker)) {
    var_13b0b7d526fc8ab1 = -1;

    foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
      if(tower is_activated()) {
        distsq = distance2dsquared(enemy.origin, tower.origin);

        if(distsq > 9000000) {
          continue;
        }

        if(distsq < var_13b0b7d526fc8ab1 || var_13b0b7d526fc8ab1 < 0) {
          var_13b0b7d526fc8ab1 = distsq;
          var_58c836e5d354940a = tower;
        }
      }
    }

    if(isDefined(var_58c836e5d354940a)) {
      var_58c836e5d354940a thread function_e97adef989aafe5d(enemy);

      if(!utility::flag("first_soul_vo_played")) {
        utility::flag_set("first_soul_vo_played");
        params.eattacker zm_vo::function_8c1a12974bd11f01(#"hash_fd0dbb8361814d6b", #"bc_flavor_player_positive");
      }
    }
  }
}

function function_e97adef989aafe5d(enemy) {
  level endon(#"game_ended");
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  pos = enemy.origin + (0, 0, 50);
  soulent = utility::spawn_model(settings.soulmodel, pos);
  soulent utility::function_32b24db3127bff40("soul", "vfx_on");
  movetime = getdvarfloat(@ "hash_e263f7d82063d670", 2);
  acc = getdvarfloat(@ "hash_42e5e3d2e8758dd2", 0.5);
  var_9e4eb890a9ba1cab = self.sbl gettagorigin("j_cannon_top", 1) ?? self.sbl.origin + (0, 0, 435);
  deltaheight = var_9e4eb890a9ba1cab[2] - soulent.origin[2];
  var_ae7a2c8322c53ce2 = (0, 0, 1);
  var_e9a06f889a2d5d02 = getdvarfloat(@ "hash_cf54d93de5c7921e", 0.1);
  var_bcb7c1079939679c = getdvarfloat(@ "hash_6c7c5f77a9f80b40", 0.5);

  if(deltaheight > 0) {
    var_96e81673dd3580eb = soulent.origin + var_ae7a2c8322c53ce2 * randomfloatrange(deltaheight * var_e9a06f889a2d5d02, deltaheight * var_bcb7c1079939679c);
  } else {
    var_96e81673dd3580eb = soulent.origin + var_ae7a2c8322c53ce2 * randomfloatrange(deltaheight * var_bcb7c1079939679c, deltaheight * var_e9a06f889a2d5d02);
  }

  soulent thread utility::function_8001268940441423(soulent.origin, var_9e4eb890a9ba1cab, var_96e81673dd3580eb, movetime, 0);
  wait movetime;
  soulent utility::function_32b24db3127bff40("soul", "vfx_off");
  soulent delete();
  function_f3b326d40298072f(1);
}

function private function_89b4f7ef9bd60711(boss, duration, damageoverride) {
  self notify(#"hash_bafc2227385941d9");
  self endon(#"hash_bafc2227385941d9");
  level endon(#"game_ended");
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  interval = 0.5;
  var_7eb8a9c170d18d26 = (damageoverride ?? boss.maxhealth) / settings.phase_list.size + 1000;
  var_fbcd8c1bea9ed66a = duration / interval;
  var_c34e70407fadd0ac = 0;
  attacker = self.var_e5ee8c7965d17033;
  self.attacking = 1;

  if(self.sbl tagexists("j_cannon_top")) {
    self.var_e5ee8c7965d17033.origin = self.sbl gettagorigin("j_cannon_top");
  }

  damage = var_7eb8a9c170d18d26 / duration / interval;
  self.sbl utility::function_32b24db3127bff40("beam", "charge");
  tag = self.index == 0 ? "tag_laser_weak_le" : "tag_laser_weak_ri";
  hitent = utility::spawn_model(settings.var_90cf7bf03220eeec);
  hitent linkTo(boss, tag, (0, 0, 0), (0, 0, 0));
  attackvfx = playfxontagsbetweenclients(utility::getfx("uranus_attack_vfx"), attacker, "tag_origin", hitent, "tag_origin");
  attackvfx utility::delaycall(duration ?? 5, &delete);
  hitent utility::delaycall(duration ?? 5, &delete);
  hitent utility::function_32b24db3127bff40("tower_beam", "impact");
  boss zombie_uranus::function_deeec13fa9a25427();
  var_cdcbf96fc2d0074b = 0;
  interval = utility::function_4b74c15943231980(interval);

  while(var_c34e70407fadd0ac < var_fbcd8c1bea9ed66a && isalive(boss)) {
    if(var_cdcbf96fc2d0074b <= gettime()) {
      boss val::set(#"zombie_uranus", "damage", 1);
      boss dodamage(damage, attacker.origin, attacker, undefined, "MOD_PROJECTILE", undefined, hitent.origin);
      boss val::set(#"zombie_uranus", "damage", 0);
      var_c34e70407fadd0ac++;
      var_cdcbf96fc2d0074b = gettime() + interval;
    }

    waitframe();
  }

  self.sbl utility::function_32b24db3127bff40("beam", "beam_off");

  if(isalive(boss)) {
    boss zombie_uranus::function_7292c874e8f51c30();
  }

  self.attacking = 0;
  self notify(#"tower_attack_finished");
}

function function_586f0dbb1a81827f(phase) {
  var_4d63a9d334f56280 = getdvarint(@ "hash_197a53e38e40f561", 0);

  if(var_4d63a9d334f56280 > 0) {
    return var_4d63a9d334f56280;
  }

  phase = maxint(1, phase);

  if(phase <= level.var_74c3446ac11e2e48.settings.phase_list.size) {
    var_f39f1c22e65b53b = level.var_74c3446ac11e2e48.settings.phase_list[phase - 1];
    playercount = level.players.size;
    return (var_f39f1c22e65b53b.var_e9fe33047720af8f[playercount - 1].var_d379d381c2756707 ?? 0);
  }

  assertmsg("<dev string:x24>" + phase);
  return 0;
}

function function_e6086e82698d92a5(lv = 3) {
  ratio = lv / 3;
  return level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6 >= function_586f0dbb1a81827f(level.var_74c3446ac11e2e48.phase) * ratio;
}

function function_f3b326d40298072f(var_6042eb1a5c0824b8) {
  charged = 0;
  var_cc85abf7cb54f31c = level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6;
  level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6 += var_6042eb1a5c0824b8;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_9f49b2a045ece8ae(level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6, 1, #"hash_7364a14bf3558dcf", #"boss_1");
  }

  var_3167c82754999d32 = function_586f0dbb1a81827f(level.var_74c3446ac11e2e48.phase);

  if(level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6 >= var_3167c82754999d32 && !level.var_74c3446ac11e2e48.panel.activated) {
    foreach(player in level.players) {
      player thread zm_utility::function_9cf333522f114129(0.5, 0.5);
    }

    charged = 1;
    function_66c910fa1a8a9948(1);
    level thread zm_quest::function_d5ef98341fd6a057([#"hash_b1edba3fa3447cce"]);
    thread zm_quest::update_guidance([[level.var_74c3446ac11e2e48.panel]], #"hash_7364a14bf3558dcf", #"boss_2");
  }

  var_f16fe947fa07ef4a = undefined;

  if(!charged) {
    var_23fefa0d25c9f9f = int(var_3167c82754999d32 * 0.33);
    var_6685e9d7d83f5a1 = int(var_3167c82754999d32 * 0.66);

    if(var_cc85abf7cb54f31c < var_23fefa0d25c9f9f && level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6 >= var_23fefa0d25c9f9f) {
      var_f16fe947fa07ef4a = "charge_33";
    } else if(var_cc85abf7cb54f31c < var_6685e9d7d83f5a1 && level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6 >= var_6685e9d7d83f5a1) {
      var_f16fe947fa07ef4a = "charge_66";
    }
  } else if(var_cc85abf7cb54f31c < var_3167c82754999d32) {
    var_f16fe947fa07ef4a = "full_charge";
  }

  foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
    if(tower is_activated()) {
      tower thread function_1d2b4b2c4d123659(var_f16fe947fa07ef4a);
    }
  }
}

function function_1d2b4b2c4d123659(var_f16fe947fa07ef4a) {
  level endon(#"game_ended");
  self endon(#"death");
  tower = self;

  if(var_f16fe947fa07ef4a) {
    tower.sbl utility::function_32b24db3127bff40("charge", var_f16fe947fa07ef4a);
  }

  if(tower.sbl getscriptableparthasstate("soul_cage", "collected")) {
    tower.sbl utility::function_32b24db3127bff40("soul_cage", "collected");
  }
}

function function_b3c4c38b51b0bd48() {
  level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6 = 0;

  foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
    tower.sbl utility::function_32b24db3127bff40("charge", "inactive");
  }

  function_66c910fa1a8a9948(0);
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x43>" + "<dev string:x67>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6e>", "<dev string:x80>", &function_42f64ff5fbfe8063, 1, 10);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x96>", "<dev string:xa2>", &function_b3c4c38b51b0bd48, 1, 11);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xae>", "<dev string:xbf>", &function_973c0af3685b68eb, 1, 12);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd6>", "<dev string:xe8>", &function_6730df8ed445c3e9, 1, 13);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x106>", "<dev string:x119>", &function_aef5d15d079a32af, undefined, 14);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12c>", "<dev string:x13f>", &function_aef5d25d079a34e2, undefined, 15);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x152>", "<dev string:x165>", &function_aef5d35d079a3715, undefined, 16);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x178>", "<dev string:x188>", &function_1a631f0438305c7, 1, 17);
  devgui::function_77df7fe7dd273e10();

  if(getdvarint(@ "hash_43ec95d261472638")) {
    thread function_bfc9f2bc0ffeb6a8();
  }
}

function function_42f64ff5fbfe8063() {
  boss = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");

  if(boss.var_d80c95ed2d8f820d) {
    return;
  }

  function_f3b326d40298072f(int(function_586f0dbb1a81827f(level.var_74c3446ac11e2e48.phase) * 0.33) + 1);
}

function function_973c0af3685b68eb() {
  if(!getdvarint(@ "hash_43ec95d261472638")) {
    setDvar(@ "hash_43ec95d261472638", 1);
    thread function_bfc9f2bc0ffeb6a8();
    return;
  }

  setDvar(@ "hash_43ec95d261472638", 0);
}

function private function_bfc9f2bc0ffeb6a8() {
  self notify(#"hash_42822ae36cf5f318");
  self endon(#"hash_42822ae36cf5f318");
  level endon(#"game_ended");

  while(true) {
    if(isDefined(level.var_74c3446ac11e2e48)) {
      break;
    }

    wait 1;
  }

  while(getdvarint(@ "hash_43ec95d261472638")) {
    if(isDefined(level.var_74c3446ac11e2e48.panel)) {
      function_6a6ce32bf2c4b967(level.var_74c3446ac11e2e48.panel);
    }

    foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
      function_6a6ce32bf2c4b967(tower);

      if(tower.var_e5ee8c7965d17033) {
        sphere(tower.var_e5ee8c7965d17033.origin, 50, (1, 0, 0), 0, 1);
      }

      sphere(tower.sbl gettagorigin("<dev string:x198>"), 30, (0, 1, 0), 0, 1);
    }

    waitframe();
  }
}

function private function_6a6ce32bf2c4b967(target) {
  var_10a59a83bff9e5cb = 75;
  yoffset = 16;
  var_f112889ffa2e04b6 = function_586f0dbb1a81827f(level.var_74c3446ac11e2e48.phase);
  z = var_10a59a83bff9e5cb;
  print3d(target.origin + (0, 0, z), "<dev string:x1a5>" + level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6 + "<dev string:x1ad>" + var_f112889ffa2e04b6, (1, 1, 1), 1);
  z += yoffset;
  print3d(target.origin + (0, 0, z), "<dev string:x1b1>" + target is_activated(), (1, 1, 1), 1);
  z += yoffset;
  print3d(target.origin + (0, 0, z), "<dev string:x1bd>" + level.var_74c3446ac11e2e48.phase, (1, 1, 1), 1);
  z += yoffset;
}

function function_aef5d15d079a32af() {
  boss = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");
  boss namespace_9cd089cdedbfd3bd::function_28d3f05a6fe4ac36(1);
  level.var_74c3446ac11e2e48.var_afee42d70fbda038[0] function_bec96dda8cc2d724();
  level.var_74c3446ac11e2e48.var_afee42d70fbda038[0] thread function_89b4f7ef9bd60711(boss, 5, 1000);
}

function function_aef5d25d079a34e2() {
  boss = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");
  boss namespace_9cd089cdedbfd3bd::function_28d3f05a6fe4ac36(2);
  level.var_74c3446ac11e2e48.var_afee42d70fbda038[1] function_bec96dda8cc2d724();
  level.var_74c3446ac11e2e48.var_afee42d70fbda038[1] thread function_89b4f7ef9bd60711(boss, 5, 1000);
}

function function_aef5d35d079a3715() {
  boss = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");
  boss namespace_9cd089cdedbfd3bd::function_28d3f05a6fe4ac36(3);
  level.var_74c3446ac11e2e48.var_afee42d70fbda038[0] function_bec96dda8cc2d724();
  level.var_74c3446ac11e2e48.var_afee42d70fbda038[0] thread function_89b4f7ef9bd60711(boss, 5, 1000);
  level.var_74c3446ac11e2e48.var_afee42d70fbda038[1] function_bec96dda8cc2d724();
  level.var_74c3446ac11e2e48.var_afee42d70fbda038[1] thread function_89b4f7ef9bd60711(boss, 5, 1000);
}

function function_6730df8ed445c3e9() {
  level.var_74c3446ac11e2e48.var_c7c7d038bad87bd6 = 0;

  foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
    if(tower is_activated()) {
      tower function_eaa93b0c71e43ae1(0);
      continue;
    }

    tower function_eaa93b0c71e43ae1(1);
  }
}

function function_1a631f0438305c7() {
  URANUS = level.var_144986768358085e;
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
  origin = devgui::function_97024c0a6d1256a6();

  foreach(tower in level.var_74c3446ac11e2e48.var_afee42d70fbda038) {
    if(tower is_activated()) {
      tower thread function_e97adef989aafe5d({
        #origin: origin
      });
    }
  }
}

# /