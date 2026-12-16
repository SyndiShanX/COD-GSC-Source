/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_625f59792195812a.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_734dce84c468439b;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_1f63d6589a1549df;

function private autoexec __init__system__() {
  system::register(#"hash_a01cfb0950aec38", undefined, undefined, &init);
}

function init() {
  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0)) {
    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    return;
  }

  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("zm_sat_firefly_bear_attack_quest_cs_completed");
  level.var_bb4b56f9cc1be508 = zm_quest::get_quest(#"hash_a6217f7c54f7fe9b");
  zm_quest::register_quest_step(#"hash_a6217f7c54f7fe9b", #"hash_7bf1f5bbad9889b9", &function_ef944b4fcd6e3ff6, &function_9f9c1fcde9ffba51);
  zm_quest::register_quest_step(#"hash_a6217f7c54f7fe9b", #"fight_bear", &function_ef944a4fcd6e3dc3, &function_9f9c1ccde9ffb3b8);
  zm_quest::function_3c363613c60958f5("progressing_bear_attack_quest");
  level thread function_c0e23fc19d2b148b();

  function_1a807ce802e64642();

  foreach(player in level.players) {
    player thread function_19c3c7340a3e821c();
  }

  level callback::add(#"player_connect", &on_player_connect);
  level callback::add(#"player_disconnect", &on_player_disconnect);
  level callback::add(#"player_spawned", &on_player_spawned);
  level callback::add(#"player_death", &on_player_death);
  level callback::add(#"player_laststand", &function_b1a70274e9508a18);
  utility::registersharedfunc(#"zombie", #"hash_f2c6034e2393f380", &function_c1e1f34bb4201be8);
  level callback::add("on_zombie_callisto_spawned", &function_3b3d490804dd22c0);
  level callback::add("on_zombie_callisto_hvt_spawned", &function_3b3d490804dd22c0);
}

function on_player_connect(params) {
  thread function_19c3c7340a3e821c();
}

function private function_19c3c7340a3e821c() {
  self notify(#"hash_c5c4e4de5bfa31f8");
  self endon(#"hash_c5c4e4de5bfa31f8");
  level endon(#"game_ended");
  self endon(#"disconnect");
  level utility::flag_wait("scriptables_ready");
  callback::add("quest_item_used", &function_f23d0a8e2ac87e2a);
}

function on_player_spawned(params) {
  self setclientomnvar("ui_zm_is_bear_attack_quest", 0);
  self setclientomnvar("ui_zm_is_bear_attack_quest_show_loadout", 0);
}

function on_player_disconnect(params) {
  if(self == level.var_1594719c34b1023e) {
    function_6a6256365df2ce46();
  }
}

function on_player_death(params) {
  if(self == level.var_1594719c34b1023e) {
    self.var_77bdf680e20d4bd0 = undefined;
    function_6a6256365df2ce46();
  }
}

function function_b1a70274e9508a18(params) {
  if(self == level.var_1594719c34b1023e) {
    self.var_bf82e408b7a0e3c3 = 1;
  }
}

function private function_6a6256365df2ce46() {
  level notify(#"ba_ee_quit");
}

function private function_c0e23fc19d2b148b() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  level thread zm_quest::start_quest(#"hash_a6217f7c54f7fe9b");
}

function private function_1cbf20f9abdca7c8() {
  var_878fda9024f931 = utility::getStruct("sq_bear_attack_chest", "targetname");
  level.var_e6245e0757444937 = spawnscriptable(%"zm_sat_firefly_bear_attack_ee_lootcrate", var_878fda9024f931.origin, var_878fda9024f931.angles);
}

function private function_ef944b4fcd6e3ff6(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level function_783c27c8fc276848();
  level utility::flag_wait("bear_attack_step_1_complete");
  level utility::flag_set("ee_zone_enabled");
}

function private function_9f9c1fcde9ffba51(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {}
}

function private function_ef944a4fcd6e3dc3(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  level utility::flag_wait("bear_attack_step_2_complete");
}

function private function_9f9c1ccde9ffb3b8(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level thread function_8c5cf128438ca8e0();
    level utility::flag_set("bear_attack_step_2_complete");
  }
}

function function_783c27c8fc276848() {
  var_da3dc0acbb9dc02b = utility::getStructArray("ba_ee_1st_fp_loc", "script_noteworthy");
  var_95589b00cad826c8 = var_da3dc0acbb9dc02b[randomint(var_da3dc0acbb9dc02b.size)];
  function_76072dfc104a8c3c(var_95589b00cad826c8);
}

function function_76072dfc104a8c3c(spawn_loc) {
  var_8c8d9a2f96844a34 = utility::spawn_model(%"zm_sat_firefly_bear_attack_bear_print", spawn_loc.origin, spawn_loc.angles);
  var_8c8d9a2f96844a34 utility::function_32b24db3127bff40("footprint", "on");
  var_8c8d9a2f96844a34 thread function_8faf49348d94aa57();
  spawn_loc thread function_310efe09561f4b4();
}

function private function_329c5685277f2b79(step) {
  self notify(#"hash_6a8ea6ea6bcb7f16");
  self endon(#"hash_6a8ea6ea6bcb7f16");
  level endon(#"game_ended");
  self endon(#"death");
  level utility::flag_wait(step);
  self delete();
}

function function_310efe09561f4b4() {
  level endon(#"game_ended");
  level endon(#"bear_attack_step_1_complete");
  trigger = spawn("trigger_radius", self.origin, undefined, 50, 30);

  if(getdvarint(@ "hash_70b7a86a04bb47d0", 0)) {
    trigger thread function_95d30d11e48221bb();
  }

  trigger thread function_329c5685277f2b79("bear_attack_step_1_complete");

  while(true) {
    trigger waittill(#"trigger", player);

    if(isPlayer(player) && player hasperk("specialty_death_perception") && !player.var_e39ecdb6e8092826 && zm_quest::function_f98968f17772726c(1)) {
      if(isDefined(self.target)) {
        var_de836d7c3a111ddf = utility::getStruct(self.target, "targetname");
        function_76072dfc104a8c3c(var_de836d7c3a111ddf);
      } else if(!utility::flag("ee_zone_enabled")) {
        level thread function_dfdcff6a77b90d4a(player);
        level.var_708fb6ee27af1c9f = self;
        level utility::flag_set("bear_attack_step_1_complete");
      }

      break;
    }
  }

  trigger delete();
}

function function_8faf49348d94aa57() {
  level endon(#"game_ended");
  self endon(#"death");
  var_ddbff7b53796e636 = 2250000;

  while(!level.var_facc520a72b71b43) {
    foreach(player in level.players) {
      if(player hasperk("specialty_death_perception") && distance2dsquared(player.origin, self.origin) < var_ddbff7b53796e636) {
        self showtoplayer(player);
        continue;
      }

      self hidefromplayer(player);
    }

    wait 2;
  }

  self delete();
}

function function_dfdcff6a77b90d4a(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");

  if(level.var_facc520a72b71b43) {
    return;
  }

  level.var_facc520a72b71b43 = 1;
  player val::set("ba_ee", "show_hud", 0);
  player val::set("ba_ee", "ignoreme", 1);
  player val::set("ba_ee", "killstreaks", 0);
  player val::set("ba_ee", "show_compass", 0);
  player player::hideminimap(1);
  player notify(#"progressing_bear_attack_quest");
  level utility::flag_set("progressing_bear_attack_quest");

  if(player.var_7c12ff1f16e900ce) {
    player utility::callsharedfunc(#"europa", #"hash_461d60a67b99be95");
    player.var_7c12ff1f16e900ce utility::callsharedfunc(#"europa", #"hash_128edca9c946949c");
  }

  player thread utility::callsharedfunc(#"mutant_injection", #"hash_a5f95a84b4e1bbaf", 1);
  var_8563f78ee162b40e = utility::getStruct("sq_bear_attack_player_cave_spawn_loc", "targetname");
  assert(isDefined(var_8563f78ee162b40e) && isDefined(player));
  var_8563f78ee162b40e thread scene::pre_stream_play(1.5, [player], "shot_010", "sat_cin_zm_vig_plr_dth_callisto_01");
  level namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 1.5);

  foreach(sceneobjectdata in var_8563f78ee162b40e.scenedata.sceneobjectdata) {
    if(isagent(sceneobjectdata.entity)) {
      sceneobjectdata.entity val::set("ba_ee_scene_actor", "show_healthbar", 0);
    }
  }

  level thread function_5810051a4cac60b1(player);
  player setOrigin(var_8563f78ee162b40e.origin);
  player setplayerangles(var_8563f78ee162b40e.angles);
  var_96fc86ab5b8e7890 = var_8563f78ee162b40e scene::function_b3c7b792a7a154fa("shot_010");
  assert(var_96fc86ab5b8e7890 > 3);
  player val::set("ba_ee", "ignoreme", 0);
  waitframe();
  level namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 0, 1.5);
  player function_538d84f484f623f();
  wait var_96fc86ab5b8e7890 - 3;
  level thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 1.5);
  player playsoundtoplayer("evt_zm_firefly_ee_bear_attack_transition_in", player);
  player utility::function_32b24db3127bff40("bear_attack_fx", "on");
  pbgpostfxbundlestart(player, "sat_zm_firefly_bear_hallucination");
  level thread function_6251089029a12d03();
  player playsoundtoplayer("evt_zm_firefly_ee_bear_attack_transition_in", player);
  wait 1.5;
  level namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 0, 1.5);
  player setclientomnvar("ui_zm_is_bear_attack_quest", 1);
  player setclientomnvar("ui_zm_is_bear_attack_quest_show_loadout", 0);

  if(player zm_vo::function_c8eac744bb525580()) {
    player thread function_18557325262e89f(#"hash_4094b053e1ae1b52");
  }
}

function function_6251089029a12d03() {
  level endon(#"game_ended");
  var_20b927231b75f2ce = utility::getStruct("sq_bear_attack_bear_cave_spawn_loc", "targetname");
  assert(isDefined(var_20b927231b75f2ce.origin));

  if(zm_round_logic::function_c00961f92fc28240() <= 27) {
    round_number = 27;
  } else if(zm_round_logic::function_c00961f92fc28240() >= 30) {
    round_number = 30;
  } else {
    round_number = zm_round_logic::function_c00961f92fc28240();
  }

  var_c82c6d9cbe2d7ae4 = undefined;
  var_7fddd291a646eb9a = 5;
  var_385c77d9859710a3 = 15;
  var_b8313b3a65a15baf = 2;
  var_4eb74f56ee6fce9c = 0;
  var_4bd5cc34252313f1 = 0;
  ai_type = subclass_to_aitype_map::function_427ae77ce1056e01("zombie_callisto_hvt", ["stam_zm_sat_firefly_callisto_melee"]);

  while(var_4bd5cc34252313f1 < var_385c77d9859710a3) {
    while(var_4eb74f56ee6fce9c < var_7fddd291a646eb9a) {
      var_1e193eb0ea750f13 = zm_utility::function_cf67225ad7a03071();

      if(var_1e193eb0ea750f13 >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
        zm_utility::function_71d7c0e7375ef487(1, ["normal"]);
      }

      var_c82c6d9cbe2d7ae4 = agent_manager::spawn_agent(ai_type, var_20b927231b75f2ce.origin);

      if(var_c82c6d9cbe2d7ae4) {
        break;
      }

      waitframe();
      var_4eb74f56ee6fce9c++;
    }

    if(var_c82c6d9cbe2d7ae4) {
      var_c82c6d9cbe2d7ae4 callback::add(#"on_ai_killed", &function_cd667a5266c3908b);
      var_c82c6d9cbe2d7ae4 zombie_utils::function_b9f07a39b299f9d6(round_number);
      var_c82c6d9cbe2d7ae4.var_a13bed1ac47e1b2c = 1;
      var_c82c6d9cbe2d7ae4.no_powerups = 1;
      var_c82c6d9cbe2d7ae4.var_15598d8e493afe88 = 1;
      var_c82c6d9cbe2d7ae4.var_772c1d46c61305f8 = 1;
      var_c82c6d9cbe2d7ae4.var_825b17c932865df = 1;
      var_c82c6d9cbe2d7ae4.var_7ee152b43c7188e1 = 1;
      var_c82c6d9cbe2d7ae4.ignore_enemy_count = 1;
      var_c82c6d9cbe2d7ae4.var_3398539ec080ceec = 1;
      var_c82c6d9cbe2d7ae4 thread function_48791d0d94badaa8();
      return;
    }

    wait var_b8313b3a65a15baf;
    var_4bd5cc34252313f1++;
  }

  assert(isDefined(var_c82c6d9cbe2d7ae4), "<dev string:x24>" + ai_type + "<dev string:x4b>" + var_20b927231b75f2ce.origin + "<dev string:x5b>");
  function_6a6256365df2ce46();
}

function function_cd667a5266c3908b(var_6f88a6bfefadea5e) {
  callback::remove(#"on_ai_killed", &function_cd667a5266c3908b);
  level thread function_a7885da8c2445eaa(self);

  if(isPlayer(var_6f88a6bfefadea5e.eattacker)) {
    var_6f88a6bfefadea5e.eattacker thread function_18557325262e89f(#"hash_13b78fbe5266065e", #"bc_flavor_player_positive", 2);
  }
}

function function_18557325262e89f(var_8984c1f1eeea88ec, var_1c360473c4174a43, delay) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(delay > 0) {
    wait delay;
  }

  if(self && !self.var_ffd22ab3381d687f) {
    self.var_ffd22ab3381d687f = 1;
    played = zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec, var_1c360473c4174a43);

    if(played) {
      wait 2;
    }

    if(self) {
      self.var_ffd22ab3381d687f = undefined;
    }
  }
}

function take_weapons() {
  if(self.var_488d504451d7ae6) {
    return;
  }

  weaplist = self getweaponslistprimaries();

  if(weaplist.size > 1) {
    var_601e02a7a3cf108f = spawnStruct();
    var_601e02a7a3cf108f.lastweaponobj = self getcurrentweapon();
    var_601e02a7a3cf108f.var_1dada9372a229a6b = [];
    meleeoverrideweapon = self getweaponmeleeslot();

    foreach(weap in weaplist) {
      if(!weapon::function_6b74ecd475e99b4(weap) || weapon::isfistsonly(weap)) {
        if(!weap.isalternate && item_weapon::function_46d840bd6268e2ce(weap)) {
          var_e6eaf06d3a46fe9a = spawnStruct();
          var_e6eaf06d3a46fe9a.weaponobj = weap;
          var_e6eaf06d3a46fe9a.clipammo = self getweaponammoclip(weap);

          if(weapon::isakimbo(weap)) {
            var_e6eaf06d3a46fe9a.var_4bb7da71c7543f45 = self getweaponammoclip(weap, "left");
          }

          var_e6eaf06d3a46fe9a.stockammo = self getweaponammostock(weap);
          var_e6eaf06d3a46fe9a.pap_level = pack_a_punch::get_pap_level(weap);
          var_e6eaf06d3a46fe9a.rarity = item_weapon::function_fb81bd2fe070faa6(weap);
          var_e6eaf06d3a46fe9a.ammo_mod = ammo_mod::get_ammo_mod_name(weap);
          var_601e02a7a3cf108f.var_1dada9372a229a6b[var_601e02a7a3cf108f.var_1dada9372a229a6b.size] = var_e6eaf06d3a46fe9a;
        }

        item_weapon::function_9e7275fa51ace996(weap, "fireflybearee_takeweapons");
        item_weapon::function_d5633f7b51532440({
          #var_5156a93210ad2807: 1, #dontdrop: 1, #weapon: weap
        });
      }
    }
  }

  if(isDefined(var_601e02a7a3cf108f)) {
    self switchtoweaponimmediate(meleeoverrideweapon);
    weapon::fixupplayerweapons(self, meleeoverrideweapon);
    self.var_488d504451d7ae6 = var_601e02a7a3cf108f;
  }
}

function function_f12453e0ba4752f9() {
  if(isDefined(self) && isDefined(self.var_488d504451d7ae6)) {
    var_601e02a7a3cf108f = self.var_488d504451d7ae6;

    if(isDefined(var_601e02a7a3cf108f.var_1dada9372a229a6b)) {
      foreach(var_e6eaf06d3a46fe9a in var_601e02a7a3cf108f.var_1dada9372a229a6b) {
        item_weapon::function_35910aac16378fec(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.clipammo, var_e6eaf06d3a46fe9a.stockammo);
        item_weapon::function_d6a514964e1e7f2c(var_e6eaf06d3a46fe9a.weaponobj);

        if(var_e6eaf06d3a46fe9a.pap_level > 0) {
          pack_a_punch::function_3f3b9cdbb4843e45(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.pap_level, 1);
        }

        item_weapon::function_40e1cbd0e1f47d1a(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.rarity, 1);

        if(var_e6eaf06d3a46fe9a.ammo_mod) {
          ammo_mod::add_ammo_mod_to_weapon(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.ammo_mod, 1);
        }

        if(weapon::isakimbo(var_e6eaf06d3a46fe9a.weaponobj) && var_e6eaf06d3a46fe9a.var_4bb7da71c7543f45 >= 0) {
          self setweaponammoclip(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.var_4bb7da71c7543f45, "left");
        }

        if(var_601e02a7a3cf108f.lastweaponobj == var_e6eaf06d3a46fe9a.weaponobj) {
          self switchtoweaponimmediate(var_e6eaf06d3a46fe9a.weaponobj);
        }

        weapon::fixupplayerweapons(self, var_e6eaf06d3a46fe9a.weaponobj);
      }
    }

    self.var_488d504451d7ae6 = undefined;
  }
}

function function_28c5beea4cab6ef() {
  ref = equipment_mp::getcurrentequipment("secondary");
  currammo = equipment_mp::getequipmentammo(ref);
  self.var_c2e2c8266481ba98 = spawnStruct();
  self.var_c2e2c8266481ba98.ref = ref;
  self.var_c2e2c8266481ba98.ammo = currammo;
  equipment_mp::takeequipment("secondary");
  ref = equipment_mp::getcurrentequipment("primary");
  currammo = equipment_mp::getequipmentammo(ref);
  self.var_a7836a0eda410c5 = spawnStruct();
  self.var_a7836a0eda410c5.ref = ref;
  self.var_a7836a0eda410c5.ammo = currammo;
  equipment_mp::takeequipment("primary");
}

function function_c9b7b8b6a96da40d() {
  if(isDefined(self.var_c2e2c8266481ba98)) {
    equipment_mp::giveequipment(self.var_c2e2c8266481ba98.ref, "secondary");
    equipment_mp::setequipmentammo(self.var_c2e2c8266481ba98.ref, self.var_c2e2c8266481ba98.ammo);
    self.var_c2e2c8266481ba98 = undefined;
  }

  if(isDefined(self.var_a7836a0eda410c5)) {
    equipment_mp::giveequipment(self.var_a7836a0eda410c5.ref, "primary");
    equipment_mp::setequipmentammo(self.var_a7836a0eda410c5.ref, self.var_a7836a0eda410c5.ammo);
    self.var_a7836a0eda410c5 = undefined;
  }
}

function function_232bcd7d0725d19e(player) {
  var_1dada9372a229a6b = player.var_488d504451d7ae6.var_1dada9372a229a6b;
  tactical = player.var_c2e2c8266481ba98;
  lethal = player.var_a7836a0eda410c5;
  var_11c2017681e0cc8f = utility::getStruct("sq_bear_attack_center_cave", "targetname");
  level.var_adb5242473540b9f = [];

  if(var_1dada9372a229a6b) {
    offset = (10, 10, 0);
    loc = var_11c2017681e0cc8f.origin;

    foreach(weap in var_1dada9372a229a6b) {
      var_65b17f942cc05f3c = function_2535619d314c1099(weap.weaponobj, loc, var_11c2017681e0cc8f.angles);

      if(var_65b17f942cc05f3c) {
        level.var_adb5242473540b9f[level.var_adb5242473540b9f.size] = var_65b17f942cc05f3c;
        loc += offset;
      }
    }
  }

  if(tactical) {
    offset = (-8, 12, 0);
    spawnoptions = common_item::function_65c7b093a7001815(var_11c2017681e0cc8f.origin + offset, var_11c2017681e0cc8f.angles);
    bundlename = common_item_database::function_a4f0a21951180013(tactical.ref);

    if(bundlename) {
      var_65b17f942cc05f3c = common_item::function_61c2c0251e742ffd(bundlename, tactical.ammo, spawnoptions);

      if(var_65b17f942cc05f3c) {
        var_65b17f942cc05f3c disablescriptableplayeruse(player);
        level.var_adb5242473540b9f[level.var_adb5242473540b9f.size] = var_65b17f942cc05f3c;
      }
    }
  }

  if(lethal) {
    offset = (-7, -5, 0);
    spawnoptions = common_item::function_65c7b093a7001815(var_11c2017681e0cc8f.origin + offset, var_11c2017681e0cc8f.angles);
    bundlename = common_item_database::function_a4f0a21951180013(lethal.ref);

    if(bundlename) {
      var_65b17f942cc05f3c = common_item::function_61c2c0251e742ffd(bundlename, lethal.ammo, spawnoptions);

      if(var_65b17f942cc05f3c) {
        var_65b17f942cc05f3c disablescriptableplayeruse(player);
        level.var_adb5242473540b9f[level.var_adb5242473540b9f.size] = var_65b17f942cc05f3c;
      }
    }
  }

  var_11c2017681e0cc8f.interact = interaction::register_interact(var_11c2017681e0cc8f.origin + (0, 0, 25), 360, &function_fc20b517a58d1f62);
  var_11c2017681e0cc8f.interact thread function_329c5685277f2b79("bear_attack_step_2_complete");
  level.var_99c85650c66eb361 = spawnscriptable(%"zm_sat_firefly_bear_attack_loadout_sign_fx", var_11c2017681e0cc8f.origin);
  level.var_99c85650c66eb361 setscriptablepartstate("vfx", "on");
}

function function_fc20b517a58d1f62(player) {
  player setclientomnvar("ui_zm_is_bear_attack_quest", 0);
  player setclientomnvar("ui_zm_is_bear_attack_quest_show_loadout", 1);
  player function_17a61640a7d3926f(0);
  self delete();
}

function private function_17a61640a7d3926f(var_99b13162d2894d8d = 1) {
  thread function_f12453e0ba4752f9();
  function_c9b7b8b6a96da40d();

  if(self.var_d126f6884cde162) {
    foreach(str_perk in self.var_d126f6884cde162) {
      zombie_perks::give_perk(str_perk);
    }

    self.var_d126f6884cde162 = undefined;
  }

  if(self.var_77bdf680e20d4bd0 && var_99b13162d2894d8d) {
    laststand::function_39844c1e879cc048(self.var_77bdf680e20d4bd0);
    self.var_77bdf680e20d4bd0 = undefined;
  }

  level function_8362151845277b87();
}

function private function_8362151845277b87() {
  if(level.var_adb5242473540b9f) {
    foreach(weap in level.var_adb5242473540b9f) {
      if(isent(weap)) {
        weap delete();
        continue;
      }

      common_item::function_869d7676e359a627(weap);
    }

    level.var_adb5242473540b9f = undefined;
  }

  if(level.var_99c85650c66eb361) {
    level.var_99c85650c66eb361 freescriptable();
    level.var_99c85650c66eb361 = undefined;
  }
}

function private function_6af2062d7e4581b6() {
  if(level.var_86f79c210c624583) {
    level.var_86f79c210c624583 utility::scriptable_clearparententity();
    level.var_86f79c210c624583 = undefined;
  }

  zm_quest::function_2850bf8c7015dc92(["zone_dempsey"]);
}

function private function_48791d0d94badaa8() {
  level endon(#"game_ended");
  self endon(#"death");
  level waittill(#"ba_ee_quit");
  callback::remove(#"on_ai_killed", &function_cd667a5266c3908b);
  self.var_a13bed1ac47e1b2c = 1;
  wait 3;

  if(self) {
    self kill();
  }
}

function private function_a7885da8c2445eaa(Zursa) {
  level endon(#"game_ended");
  level endon(#"ba_ee_quit");
  var_cdc2faf4e72eed6d = utility::getStruct("ba_ee_necklace_loc", "script_noteworthy");
  goalpos = Zursa getclosestreachablepointonnavmesh(var_cdc2faf4e72eed6d.origin);
  var_fc1e8bf8b231c6cf = Zursa findpath(Zursa.origin, goalpos);

  if(!var_fc1e8bf8b231c6cf) {
    var_fc1e8bf8b231c6cf = [goalpos];
  }

  var_e326444a645f5101 = Zursa.origin;
  var_c803a0fe15be8930 = Zursa.var_b10805eed71e3ca4;
  var_af0d1f6413d6365a = utility::spawn_model("tag_origin", var_e326444a645f5101);
  var_249bfe4a3b688439 = (0, 0, 20);
  wait 6;
  var_b6f300009163a299 = spawnscriptable(%"zm_sat_firefly_dmps_ee_wisp", var_e326444a645f5101 + var_249bfe4a3b688439);
  var_b6f300009163a299 thread function_af408d5d9a4a7d13();
  var_b6f300009163a299 utility::scriptable_setparententity(var_af0d1f6413d6365a);
  var_b6f300009163a299 setscriptablepartstate("base", "spawn");
  wait 0.5;

  if(var_b6f300009163a299) {
    var_b6f300009163a299 setscriptablepartstate("base", "hide");
    var_b6f300009163a299 setscriptablepartstate("trail", "on");
  }

  p1 = var_e326444a645f5101;

  foreach(p in var_fc1e8bf8b231c6cf) {
    if(var_af0d1f6413d6365a) {
      start_pos = p1 + var_249bfe4a3b688439;
      end_pos = p + var_249bfe4a3b688439;
      var_af0d1f6413d6365a thread zm_quest::function_b8743f5a9219cf9b(start_pos, end_pos, undefined, -1, 0.08, 0, 2, undefined, undefined, 0);
      var_af0d1f6413d6365a waittill(#"curve_done");
      p1 = p;
    }
  }

  if(var_b6f300009163a299) {
    var_b6f300009163a299 setscriptablepartstate("trail", "off");
    var_b6f300009163a299 setscriptablepartstate("base", "despawn");
  }

  wait 3;

  if(var_b6f300009163a299) {
    var_b6f300009163a299 utility::scriptable_clearparententity();
    var_b6f300009163a299 freescriptable();
    var_b6f300009163a299 = undefined;
  }

  level utility::flag_set("bear_attack_step_2_complete");

  if(level.var_e6245e0757444937) {
    level.var_e6245e0757444937 utility::function_7c10ea82c1e305b8("model", "opened");
  }

  if(level.var_1594719c34b1023e) {
    var_4cdfafebe4a5fdf6 = utility::getStruct("ba_ee_common_reward_loc", "script_noteworthy");
    var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_bear_attack_ee_rewards", "Default");
    var_96949bd2bcf2a667 = var_8b5270de14dff72e.size > 0 ? 120 / var_8b5270de14dff72e.size : 120;
    v = anglesToForward(var_4cdfafebe4a5fdf6.angles);

    for(i = 0; i < var_8b5270de14dff72e.size; i++) {
      var_c46478ea26ca5613 = var_8b5270de14dff72e[i];
      v2 = rotatevector(v, (0, i * var_96949bd2bcf2a667 - 15, 0));
      drop_point = getrandomnavpoint(var_4cdfafebe4a5fdf6.origin + v2 * 60, 15);
      droppeditem = common_item::function_47324f290423b2d1(var_c46478ea26ca5613, var_4cdfafebe4a5fdf6.origin, drop_point);
      wait 0.1;
    }

    if(var_c803a0fe15be8930) {
      drop_point = getrandomnavpoint(var_cdc2faf4e72eed6d.origin + anglesToForward(var_cdc2faf4e72eed6d.angles) * 40, 25);
      itembundle = getscriptbundle(hashcat(%"itemspawnentry:", "zm_sat_item_firefly_ba_ee_necklace"));
      var_44f836241be552ce = common_item::function_47324f290423b2d1(itembundle, var_cdc2faf4e72eed6d.origin, drop_point);
      level.var_86f79c210c624583 = var_44f836241be552ce;
      var_44f836241be552ce thread function_bb18e7f38d178a0e();
    }
  }

  wait 3;

  if(level.var_e6245e0757444937) {
    level.var_e6245e0757444937 utility::function_7c10ea82c1e305b8("model", "closed");
  }
}

function private function_af408d5d9a4a7d13() {
  level endon(#"game_ended");
  self endon(#"delete");
  self endon(#"death");
  level waittill(#"ba_ee_quit");

  if(self) {
    utility::scriptable_clearparententity();
    self freescriptable();
  }
}

function function_bb18e7f38d178a0e() {
  level endon(#"game_ended");
  self endon(#"death");
  wait 1;
  var_1c52cdb2ef6a5e1a = utility::spawn_model("tag_origin", self.origin, self.angles);
  var_1c52cdb2ef6a5e1a endon(#"deleted");
  var_1c52cdb2ef6a5e1a endon(#"death");
  self.root = var_1c52cdb2ef6a5e1a;
  utility::scriptable_setparententity(var_1c52cdb2ef6a5e1a);

  while(isDefined(var_1c52cdb2ef6a5e1a)) {
    var_1c52cdb2ef6a5e1a movez(5, 1.5, 0.5, 0.5);
    var_1c52cdb2ef6a5e1a waittill(#"movedone");
    var_1c52cdb2ef6a5e1a movez(-5, 1.5, 0.5, 0.5);
    var_1c52cdb2ef6a5e1a waittill(#"movedone");
  }
}

function function_f23d0a8e2ac87e2a(params) {
  if(params.bundle.ref == #"sat_zm_quest_firefly_baq_nl") {
    player = params.player;
    self.var_655852b1b8481deb = 1;
    zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_424eab70253d06b", player getentitynumber());
    zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"sat_zm_quest_firefly_baq_nl", 1, undefined, player);

    if(params.scriptable) {
      params.scriptable utility::scriptable_clearparententity();
    }

    self playSound(#"hash_bbf307c5f516f9ad");
    level notify(#"hash_f7efa0a2ee48023");
  }
}

function private function_3b3d490804dd22c0(params) {
  if(!isDefined(self.var_f3f3b4d926db02c7) || !arraycontains(self.var_f3f3b4d926db02c7, &function_4caf5b9134c00a31)) {
    zombie_utils::function_dfae6a5bd222c586(&function_4caf5b9134c00a31);
  }
}

function function_8c5cf128438ca8e0() {
  level endon(#"game_ended");
  entitynumber = zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_424eab70253d06b");

  if(isDefined(entitynumber) && zm_save::function_1dda3554974a999e()) {
    while(level.players.size <= 0) {
      waitframe();
    }

    foreach(player in level.players) {
      if(entitynumber == player getentitynumber()) {
        player.var_655852b1b8481deb = 1;
        zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"sat_zm_quest_firefly_baq_nl", 1, undefined, player);
        return;
      }
    }
  }
}

function function_5810051a4cac60b1(player) {
  level endon(#"game_ended");
  level function_1cbf20f9abdca7c8();
  level.var_1594719c34b1023e = player;
  zone_manager::function_b59ce32b3b1a7b17("zone_dempsey", 1);
  zone_spawner::function_2ce7db1d59b307d8("zone_dempsey");
  zm_quest::function_d7216beb89a22329();

  if(player) {
    player.var_d126f6884cde162 = player zombie_perks::function_dd0c371138c3ae0d();
    player thread zombie_perks::function_89001bef9994a3cb(1);
    player take_weapons();
    player function_28c5beea4cab6ef();
    player.var_77bdf680e20d4bd0 = player laststand::function_7072b516e6cffb7c();
    player laststand::function_39844c1e879cc048(0);
    level function_232bcd7d0725d19e(player);
  }

  wait 7;

  if(player) {
    player utility::function_32b24db3127bff40("bear_attack_fx", "off");
    player utility::function_32b24db3127bff40("bear_attack_fx", "end");
    pbgpostfxbundleend(player, "sat_zm_firefly_bear_hallucination");
  }

  level thread function_40dc0828b6f3ed65();
  level thread function_37703cac746613b8(player);
  level thread function_909961cbc79a72a();

  if(level.var_1594719c34b1023e) {
    level waittill(#"ba_ee_quit");
  }

  level.var_1594719c34b1023e = undefined;
  zm_quest::function_d04a18ed4295a8cd();

  if(player) {
    level namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 1.5);
    player playsoundtoplayer("evt_zm_firefly_ee_bear_attack_transition_out", player);
    player thread function_90a1131e6a4f7a9d(15);
    player setOrigin(level.var_708fb6ee27af1c9f.origin);
    player setplayerangles(level.var_708fb6ee27af1c9f.angles);
    player player::showminimap();
    level namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 0, 1.5);
    player val::reset_all("ba_ee");
  }

  if(level.var_e6245e0757444937) {
    level.var_e6245e0757444937 freescriptable();
    level.var_e6245e0757444937 = undefined;
  }

  level function_6af2062d7e4581b6();
  level function_8362151845277b87();
  level.var_facc520a72b71b43 = undefined;
  zone_manager::function_b59ce32b3b1a7b17("zone_dempsey", 0);
  zone_spawner::function_8a020f24a3b73c79("zone_dempsey");
  level utility::flag_clear("ee_zone_enabled");
  level utility::flag_clear("progressing_bear_attack_quest");
}

function private function_90a1131e6a4f7a9d(seconds) {
  level endon(#"game_ended");
  self endon(#"death");
  assert(seconds > 0);
  val::set("ba_ee_notarget", "ignoreme", 1);
  wait seconds;
  val::reset_all("ba_ee_notarget");
}

function function_c1e1f34bb4201be8(var_cf76dc3fb1cad198, var_83f3a1e5ce73dec7) {
  points = var_83f3a1e5ce73dec7;

  if(self.var_655852b1b8481deb && var_cf76dc3fb1cad198.smeansofdeath == "MOD_MELEE") {
    points = var_83f3a1e5ce73dec7 * 2;
    var_29c909ac6d76dd4 = points % 10;

    if(var_29c909ac6d76dd4 >= 5) {
      var_29c909ac6d76dd4 = 5;
    } else {
      var_29c909ac6d76dd4 = 0;
    }

    points = int(points / 10) * 10 + var_29c909ac6d76dd4;
  }

  return points;
}

function private function_4caf5b9134c00a31(params) {
  damage = params.idamage;

  if(params.eattacker.var_655852b1b8481deb) {
    damage *= 1.05;
  }

  return damage;
}

function function_538d84f484f623f() {
  if(zm_vo::function_c8eac744bb525580()) {
    thread function_18557325262e89f(#"hash_31ba0536ec5f5ac7");
  }
}

function function_37703cac746613b8(player) {
  if(player) {
    player endon(#"death_or_disconnect");
  }

  level endon(#"game_ended");
  level utility::waittill_any("bear_attack_step_2_complete", "ba_ee_quit");

  if(player) {
    player function_17a61640a7d3926f();
    player val::set("ba_ee", "show_hud", 1);
    player setclientomnvar("ui_zm_is_bear_attack_quest", 0);
    player setclientomnvar("ui_zm_is_bear_attack_quest_show_loadout", 0);
  }
}

function function_909961cbc79a72a() {
  level endon(#"game_ended");
  level waittill(#"bear_attack_step_2_complete");
  wait 30;
  level notify(#"ba_ee_quit");
}

function function_40dc0828b6f3ed65() {
  level endon(#"game_ended");
  level endon(#"ba_ee_quit");
  level endon(#"bear_attack_step_2_complete");
  level utility::flag_wait("mq_waiting_to_commence");
  level thread function_59d2642f4353515e();
}

function function_59d2642f4353515e() {
  level endon(#"game_ended");
  level endon(#"ba_ee_quit");
  level endon(#"bear_attack_step_2_complete");
  wait 300;
  level notify(#"ba_ee_quit");
}

function function_1a807ce802e64642() {
  devgui::function_9082edeb5db93280("<dev string:x6a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7a>", "<dev string:x85>", &function_a185389795c9a8, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x96>", "<dev string:xa7>", &function_6a6256365df2ce46, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb8>", "<dev string:xc6>", &function_38709a153e3b6de2, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_a185389795c9a8() {
  origin = devgui::function_97024c0a6d1256a6();

  if(isDefined(origin)) {
    player = level.players[0];

    if(!isDefined(team)) {
      team = "<dev string:xda>";
    }

    aitype = subclass_to_aitype_map::function_427ae77ce1056e01("<dev string:xeb>", ["<dev string:xff>"]);
    var_c82c6d9cbe2d7ae4 = agent_manager::spawn_agent(aitype, origin);
  }
}

function function_95d30d11e48221bb() {
  self notify(#"hash_3ff0ba4b9bf0dfe");
  self endon(#"hash_3ff0ba4b9bf0dfe");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    color = (0, 1, 0);
    sphere(self.origin, 15, color, 0);
    waitframe();
  }
}

function function_38709a153e3b6de2() {
  level utility::flag_set("<dev string:x122>");
}

# /