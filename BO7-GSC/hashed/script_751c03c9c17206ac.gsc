/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_751c03c9c17206ac.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_bdb08507b3b7b94;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;

#namespace namespace_bf7a98ad5596fa0e;

function private autoexec __init__system__() {
  system::register(#"hash_9689c06de0241f4d", undefined, &pre_main, undefined);
}

function pre_main() {
  devgui_init();

  var_4d79cafdf38ba43e = utility::getStructArray("ruby_boss_uranus_tower_spawn_pos", "targetname");

  if(var_4d79cafdf38ba43e.size <= 0) {
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (3220, -10020, 2048), #targetname: "ruby_boss_uranus_tower_spawn_pos"});
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (5033, -9976, 2048), #targetname: "ruby_boss_uranus_tower_spawn_pos"});
  }

  var_859d6d5889881c3a = utility::getStructArray("ruby_boss_uranus_toxic_fog_pos", "targetname");

  if(var_859d6d5889881c3a.size <= 0) {
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (3582, -9969, 1860), #targetname: "ruby_boss_uranus_toxic_fog_pos"});
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (3563, -10740, 1860), #targetname: "ruby_boss_uranus_toxic_fog_pos"});
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (4682, -10746, 1860), #targetname: "ruby_boss_uranus_toxic_fog_pos"});
    utility::addstruct({
      #angles: (0, 0, 0), #origin: (4620, -9964, 1860), #targetname: "ruby_boss_uranus_toxic_fog_pos"});
  }

  utility::registersharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1", &function_892c5719cfdeb8bd);
  utility::registersharedfunc(#"zombie_uranus", #"hash_c381381c8d11497b", &function_6791d47c0d2178fe);
  utility::registersharedfunc(#"zombie_uranus", #"hash_1347e30f12e31225", &function_18631629eca705b6);
  utility::registersharedfunc(#"zombie_uranus", #"hash_8488c9e136de573a", &function_414181fdea1fdf23);
  utility::registersharedfunc(#"zombie_uranus", #"hash_82cf0aa52d6d6117", &function_2b8564d4b48a4ed2);
  utility::registersharedfunc(#"zombie_uranus", #"hash_5da8be93e88c8fb", &function_20d967cb20eb00b2);
}

function function_892c5719cfdeb8bd() {
  return level.var_a883d7b6fcb3e35c.boss;
}

function function_20d967cb20eb00b2() {
  if(!level.var_a883d7b6fcb3e35c.var_cc09537c917d4a7) {
    level.var_a883d7b6fcb3e35c.var_cc09537c917d4a7 = utility::getStructArray("ruby_boss_uranus_toxic_fog_pos", "targetname");
  }

  return level.var_a883d7b6fcb3e35c.var_cc09537c917d4a7;
}

function function_2b8564d4b48a4ed2() {
  level endon(#"game_ended");
  var_7d4158f529bad641 = utility::getStructArray("ruby_boss_uranus_spawn_pos", "targetname");

  if(var_7d4158f529bad641.size > 0) {
    var_c8e56c0ac5a214c1 = var_7d4158f529bad641[0];
    level.var_a883d7b6fcb3e35c = spawnStruct();

    while(true) {
      boss = utility::callsharedfunc(#"zombie_uranus", #"hash_f14721ab0299a7f7", var_c8e56c0ac5a214c1.origin, var_c8e56c0ac5a214c1.angles);

      if(!boss) {
        zm_utility::function_71d7c0e7375ef487(1, ["normal"]);
        waitframe();
        continue;
      }

      level.var_a883d7b6fcb3e35c.boss = boss;
      break;
    }

    level.var_a883d7b6fcb3e35c.var_4def85738bdd9da6 = throttle::throttle_initialize("uranus_zombies", 1, level.framedurationseconds ?? 0.1);
  } else {
    assertmsg("<dev string:x24>" + "<dev string:x54>");
    return;
  }

  var_afee42d70fbda038 = getscriptablearray("ruby_boss_uranus_tower_scriptable", #targetname);

  if(var_afee42d70fbda038.size > 0) {
    foreach(tower in var_afee42d70fbda038) {
      utility::callsharedfunc(#"zombie_uranus", #"hash_199a328db2c1dad8", tower);
    }
  } else {
    var_e50e17ecd146b125 = utility::getStructArray("ruby_boss_uranus_tower_spawn_pos", "targetname");

    foreach(towerstruct in var_e50e17ecd146b125) {
      utility::callsharedfunc(#"zombie_uranus", #"hash_371e97b7a78e876a", towerstruct.origin, towerstruct.angles);
    }
  }

  var_b6c5e43c114765c4 = utility::getStructArray("ruby_boss_uranus_panel_interact", "targetname");

  if(var_b6c5e43c114765c4.size > 0) {
    var_971419554aa6e36c = var_b6c5e43c114765c4[0];
    panel = utility::callsharedfunc(#"zombie_uranus", #"hash_8887c4db58a529ab", var_971419554aa6e36c.origin, var_971419554aa6e36c.angles);
    boss utility::callsharedfunc(#"zombie_uranus", #"hash_2daf129ccc22b321", panel.origin);
  }

  boss utility::callsharedfunc(#"zombie_uranus", #"hash_886d275d9bbb29e3", 1);
}

function function_6791d47c0d2178fe() {
  level.var_a883d7b6fcb3e35c.boss thread function_63fd4af482f4d46d();
}

function private function_63fd4af482f4d46d() {
  self notify(#"hash_3c2c0ef109d27641");
  self endon(#"hash_3c2c0ef109d27641");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_50970dbed772e95d");

  if(!isDefined(level.var_a883d7b6fcb3e35c.zombies)) {
    level.var_a883d7b6fcb3e35c.zombies = [];
  }

  self.var_8a4a028d85dfb5c7 = 1;

  while(true) {
    var_f39f1c22e65b53b = function_f0d5f7b216834185();
    var_53a926d2e9598d1f = function_336cba55d420ff18(var_f39f1c22e65b53b);

    if(var_53a926d2e9598d1f > 0 && level.var_a883d7b6fcb3e35c.zombies.size >= var_53a926d2e9598d1f) {
      wait 1;
      continue;
    }

    pos = utility::callsharedfunc(#"zombie_uranus", #"hash_fddaede65cd5e4f5");
    function_fcc576ce75ae207c(pos);
    index = clamp(level.players.size - 1, 0, var_f39f1c22e65b53b.var_e9fe33047720af8f.size - 1);
    interval = var_f39f1c22e65b53b.var_e9fe33047720af8f[index].var_8f17fcdb8088a8c6 ?? 1.5;
    wait interval;
  }
}

function function_f0d5f7b216834185() {
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");

  if(!settings) {
    return;
  }

  index = clamp(level.var_a883d7b6fcb3e35c.boss.phase - 1, 0, settings.phase_list.size - 1);
  var_f39f1c22e65b53b = settings.phase_list[index];
  return var_f39f1c22e65b53b;
}

function function_336cba55d420ff18(var_f39f1c22e65b53b = function_f0d5f7b216834185()) {
  if(!var_f39f1c22e65b53b) {
    return false;
  }

  playercount = level.players.size;
  return var_f39f1c22e65b53b.var_e9fe33047720af8f[playercount - 1].var_8e490e61485c47af ?? 0;
}

function private function_a37424fcd756e3e1(params) {
  callback::remove(#"on_ai_killed", &function_a37424fcd756e3e1);
  level.var_a883d7b6fcb3e35c.zombies = arrayremove(level.var_a883d7b6fcb3e35c.zombies, self);
}

function function_18631629eca705b6() {
  self.var_8a4a028d85dfb5c7 = 0;
  self notify(#"hash_50970dbed772e95d");
}

function function_fcc576ce75ae207c(position) {
  settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");

  if(!settings) {
    return;
  }

  phase = level.var_a883d7b6fcb3e35c.boss.phase ?? 1;
  var_f39f1c22e65b53b = settings.phase_list[phase - 1];

  if(!var_f39f1c22e65b53b) {
    assertmsg("<dev string:x6f>" + phase);
    return;
  }

  zone = zone_manager::function_90e5c3e2272b0130(position);

  if(!zone) {
    return;
  }

  do {
    spawn = utility::random_weighted_struct(var_f39f1c22e65b53b.spawnlist);
    zombie_type = function_b3988325430ce242(spawn.aitype);
  }
  while(zm_utility::function_205b7482cb035d0e(spawn.aitype).size >= spawn.typemax);

  agent = zone_spawner::spawn_agent(zombie_type, {
    #zones: [zone]
  });

  if(!agent) {
    return;
  }

  agent.var_36a117d7034025b8 = 1;
  agent val::set("ruby_boss", "ignore_cleanup", 1);
  agent.no_powerups = 1;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(position);

  if(var_f39f1c22e65b53b.var_ed7bf168779ce9e3) {
    round_difficulty = max(var_f39f1c22e65b53b.var_ed7bf168779ce9e3, round_difficulty);
  }

  agent zombie_utils::function_b9f07a39b299f9d6(round_difficulty + var_f39f1c22e65b53b.var_29e98968a4c9c590);

  if(agent) {
    agent.var_825b17c932865df = 1;
    agent.var_15598d8e493afe88 = 1;
    agent.ignore_enemy_count = 1;
    agent.b_ignore_cleanup = 1;
    agent.var_e7095781f14d8c2d = 1;
    agent.var_50c96a5c56dab386 = &function_80359de0b1587607;
    agent thread zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "ruby_boss", 40);

    if(spawn.var_790754450bafbc7a != "" && spawn.var_9319a7e87de7830f != "") {
      agent utility::function_32b24db3127bff40(spawn.var_790754450bafbc7a, spawn.var_9319a7e87de7830f);
    }

    level.var_a883d7b6fcb3e35c.zombies[level.var_a883d7b6fcb3e35c.zombies.size] = agent;
    agent callback::add(#"on_ai_killed", &function_a37424fcd756e3e1);
  }

  return agent;
}

function private function_80359de0b1587607() {
  var_6e30eb840c024a84 = "zm_sat_ruby_boss_fight_item_list";
  attacker = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.eattacker : undefined;
  var_55f94a869dd7e4d5 = isPlayer(attacker) && attacker armor::function_22290101992e4874() <= 1;

  if(isstartstr(self.subclass, "zombie_base_armored") && var_55f94a869dd7e4d5) {
    var_6e30eb840c024a84 = "zm_sat_ruby_boss_fight_armored_item_list";
  }

  var_16bbbc8e16421337 = {
    #droppos: self.origin, #dropquantity: 1, #droplist: var_6e30eb840c024a84
  };
  return var_16bbbc8e16421337;
}

function function_414181fdea1fdf23() {
  foreach(zombie in getaiarrayinradius(level.var_4cf3138664b652b6.origin, 4000, "team_two_hundred")) {
    throttle::throttle_wait_in_queue(level.var_a883d7b6fcb3e35c.var_4def85738bdd9da6, zombie);

    if(isalive(zombie) && zombie.subclass != "zombie_uranus" && zombie.subclass != "zombie_neptune" && zombie.subclass != "zombie_galileo" && zombie.subclass != "zombie_galileo_drone") {
      zombie kill();
    }
  }

  if(level.var_a883d7b6fcb3e35c) {
    level.var_a883d7b6fcb3e35c.zombies = [];
  }
}

function devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x9f>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc3>", "<dev string:xce>", &function_2b8564d4b48a4ed2, undefined, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe0>", "<dev string:xf5>", &function_a6436f887e6bc7e6, 1, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10a>", "<dev string:x118>", &function_67c8bed4a67e5c0a, 1, 2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x126>", "<dev string:x136>", &function_414181fdea1fdf23, undefined, 3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x146>", "<dev string:x155>", &function_4bfa49038520d452, undefined, 4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x164>", "<dev string:x169>", &function_ba62043dc2423cc2, undefined, 5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x175>", "<dev string:x189>", &function_4b18fdaf3c1ee952);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a8>", "<dev string:x1bf>", &function_19b4c34451bae88e, 1);
  devgui::function_77df7fe7dd273e10();
}

function function_a6436f887e6bc7e6() {
  boss = level.var_a883d7b6fcb3e35c.boss;

  if(!boss) {
    return;
  }

  if(boss.var_8a4a028d85dfb5c7) {
    boss function_18631629eca705b6();
    return;
  }

  boss function_6791d47c0d2178fe();
}

function function_67c8bed4a67e5c0a() {
  if(level.var_a883d7b6fcb3e35c.boss) {
    if(level.var_a883d7b6fcb3e35c.boss zombie_uranus::is_in_combat()) {
      level.var_a883d7b6fcb3e35c.boss utility::callsharedfunc(#"zombie_uranus", #"hash_2bd94f81341013ca");
      return;
    }

    level.var_a883d7b6fcb3e35c.boss utility::callsharedfunc(#"zombie_uranus", #"hash_bb468dfe138a9a08");
  }
}

function function_4bfa49038520d452() {
  boss = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");

  if(isDefined(boss)) {
    settings = utility::callsharedfunc(#"zombie_uranus", #"hash_6a335156d7ce17de");
    phase = boss.phase + 1;

    if(phase > settings.phase_list.size) {
      phase = 1;
    }

    boss.health = int(boss.maxhealth * (1 - (phase - 1) * 0.333));
    boss utility::callsharedfunc(#"zombie_uranus", #"hash_886d275d9bbb29e3", phase);

    foreach(player in level.players) {
      player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(boss.health, boss.maxhealth);
      player namespace_83b3fe93c7a4b9b4::function_db02000f515bd5c6(boss.health);
    }
  }
}

function function_ba62043dc2423cc2() {
  boss = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");

  if(boss && isalive(boss)) {
    boss kill();
  }
}

function function_4b18fdaf3c1ee952() {
  URANUS = utility::callsharedfunc(#"zombie_uranus", #"hash_8aa4e7e3e44dbeb1");

  if(URANUS) {
    level.var_3f6e35b403af11e4.var_79e1a9f832b78fb7 = 1;
    URANUS kill();
    return;
  }

  iprintlnbold("<dev string:x1d6>");
}

function function_19b4c34451bae88e() {
  devgui::function_3f8a26ec96988e80("<dev string:x1ed>", @ "hash_8c90f14a1ea97909");
}

# /