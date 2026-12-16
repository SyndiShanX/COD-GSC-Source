/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27ada916a0c173d1.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_2cc5f15200248062;

function private autoexec __init__system__() {
  system::register(#"hash_80c294e7ebb17eeb", undefined, undefined, &post_init);
}

function post_init() {
  if(!getdvarint(@ "hash_1a200a5b437d0133", 0)) {
    return;
  }

  level utility::flag_wait("begin_round_logic");
  level.var_68cc3148fd0b846 = utility::getStructArray("loot_buddy_chompy", "targetname");

  if(!isDefined(level.var_68cc3148fd0b846)) {
    return;
  }

  function_2e7b34fd682fca9b();
  function_396bbbc1ccf59246();
  level callback::add("zm_exfil_started", &on_exfil_start);
  level callback::add("on_round_start", &on_round_start);

  function_fa6155b647f35726();
}

function private function_2e7b34fd682fca9b() {
  level.var_3ad4db72d45d0cfb = ["self_revive", "rarity_upgrade", "pap_upgrade", "perk"];
  level.var_def3ae4df91df01a = [];
  level.var_def3ae4df91df01a[1] = % "itemspawnentry:zm_t10_item_aether_crystal";
  level.var_def3ae4df91df01a[2] = % "itemspawnentry:zm_t10_item_aether_crystal_2";
  level.var_def3ae4df91df01a[3] = % "itemspawnentry:zm_t10_item_aether_crystal_3";
  level.var_a90df52f7134ce0 = [];
  level.var_a90df52f7134ce0[1] = % "itemspawnentry:zm_t10_item_aether_tool";
  level.var_a90df52f7134ce0[2] = % "itemspawnentry:zm_t10_item_aether_tool_2";
  level.var_a90df52f7134ce0[3] = % "itemspawnentry:zm_t10_item_aether_tool_3";
  level.var_a90df52f7134ce0[4] = % "itemspawnentry:zm_t10_item_aether_tool_4";
  level.var_bb0fe744fe894e26 = [{
    #var_827e6c420604dd2: % "itemspawnentry:zm_t10_item_perk_juggernog", #var_1f9051c606e4fd18: "specialty_juggernog"}, {
    #var_827e6c420604dd2: % "itemspawnentry:zm_t10_item_perk_quickrevive", #var_1f9051c606e4fd18: "specialty_quickrevive"}, {
    #var_827e6c420604dd2: % "itemspawnentry:zm_t10_item_perk_speedcola", #var_1f9051c606e4fd18: "specialty_speedcola"}, {
    #var_827e6c420604dd2: % "itemspawnentry:zm_t10_item_perk_staminup", #var_1f9051c606e4fd18: "specialty_staminup"}, {
    #var_827e6c420604dd2: % "itemspawnentry:zm_t10_item_perk_deadshot", #var_1f9051c606e4fd18: "specialty_deadshot"}, {
    #var_827e6c420604dd2: % "itemspawnentry:zm_t10_item_perk_death_perception", #var_1f9051c606e4fd18: "specialty_death_perception"}, {
    #var_827e6c420604dd2: % "itemspawnentry:zm_t10_item_perk_elementalpop", #var_1f9051c606e4fd18: "specialty_elemental_pop"}, {
    #var_827e6c420604dd2: % "hash_35bfcd79fa72f41a", #var_1f9051c606e4fd18: "specialty_phd_flopper"}, {
    #var_827e6c420604dd2: % "itemspawnentry:zm_t10_item_perk_vulture_aid", #var_1f9051c606e4fd18: "specialty_vulture_aid"}, {
    #var_827e6c420604dd2: % "hash_342cb8b7ada6857d", #var_1f9051c606e4fd18: "specialty_m_mod"}, {
    #var_827e6c420604dd2: % "itemspawnentry:zm_t10_item_perk_d_mod", #var_1f9051c606e4fd18: "specialty_d_mod"}, {
    #var_827e6c420604dd2: % "hash_52bfc7ae674793a6", #var_1f9051c606e4fd18: "specialty_w_mod"}, {
    #var_827e6c420604dd2: % "hash_721257799165b90c", #var_1f9051c606e4fd18: "specialty_y_mod"}];
  level.var_2599e0f829182764 = [{
    #var_827e6c420604dd2: % "hash_5057440ef5f9d5aa", #type: "killstreak"}, {
    #var_827e6c420604dd2: % "hash_310827daa6e32831", #type: "killstreak"}, {
    #powerup_ref: "nuke", #type: "powerup"}, {
    #powerup_ref: "insta_kill", #type: "powerup"}, {
    #powerup_ref: "full_power", #type: "powerup"}, {
    #powerup_ref: "full_armor", #type: "powerup"}];
}

function private function_396bbbc1ccf59246() {
  level.var_5cfcd586572f79f4 = [];

  foreach(var_e426f2ff3205dffa in level.var_68cc3148fd0b846) {
    if(getdvarint(@ "hash_4d0a6f6852a2b04e", 0)) {
      CHOMPY = spawnscriptable("zm_sat_loot_chompy_orange", var_e426f2ff3205dffa.origin, var_e426f2ff3205dffa.angles);
    } else {
      CHOMPY = spawnscriptable("zm_sat_loot_chompy", var_e426f2ff3205dffa.origin, var_e426f2ff3205dffa.angles);
    }

    CHOMPY.zone = var_e426f2ff3205dffa.script_noteworthy;
    createnavobstaclebybounds(CHOMPY.origin, (16, 16, 80), CHOMPY.angles);
    level.var_5cfcd586572f79f4[level.var_5cfcd586572f79f4.size] = CHOMPY;
    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", CHOMPY, "icon");
    CHOMPY.activated = 0;
    CHOMPY.var_b7f49f911660ffc0 = 0;

    if(utility::issharedfuncdefined(#"zombie", #"hash_97112e568b19682e")) {
      if(utility::callsharedfunc(#"zombie", #"hash_97112e568b19682e", CHOMPY)) {
        CHOMPY function_8d1bc4bb6f1b1db4();
      }
    }
  }
}

function function_8d1bc4bb6f1b1db4() {
  self setscriptablepartstate("anim", "idle");
  self setscriptablepartstate("simple_fx", "activated_fx");
  self setscriptablepartstate("use_part", "on");
  self setscriptablepartstate("health", "ignore_damage");
  self.activated = 1;
  self.var_b7f49f911660ffc0 = 0;
  self.var_a2e01874fa98712e = 0;
  self.var_7aad9a95e00b08bd = 0;

  if(!isDefined(self.interact)) {
    self.interact = interaction::function_2558ae94964fd952(self, &function_8141d6178c8efcf3, &function_8141d6178c8efcf3, undefined, &function_1f1c903d5d76fac5);
  }
}

function function_83028b18933b2489() {
  waitframe();
  self setscriptablepartstate("use_part", "off");
  self setscriptablepartstate("simple_fx", "idle");
  self setscriptablepartstate("anim", "close");
  self notify(#"deactivated");
  self.activated = 0;
  self.var_b7f49f911660ffc0 = 0;
  self.var_a2e01874fa98712e = 0;
}

function private function_b499825149aa7080() {
  if(!self.var_a2e01874fa98712e) {
    self setscriptablepartstate("anim", "open");
    self.var_a2e01874fa98712e = 1;
  }
}

function private function_48e8fdf4eca665ec() {
  if(self.var_a2e01874fa98712e) {
    self setscriptablepartstate("anim", "close");
    self.var_a2e01874fa98712e = 0;
  }
}

function private function_4e30a2150f126b22() {
  self notify(#"hash_15cf0d90a52d5c56");
  self endon(#"hash_15cf0d90a52d5c56");
  level endon(#"game_ended");
  self endon(#"deactivated");

  while(true) {
    self.var_7aad9a95e00b08bd = 0;
    waitframe();

    if(self.var_7aad9a95e00b08bd <= 0 && !self.var_b7f49f911660ffc0) {
      function_48e8fdf4eca665ec();
    }
  }
}

function on_round_start(params) {
  foreach(CHOMPY in level.var_5cfcd586572f79f4) {
    if(!CHOMPY.activated) {
      if(zone_manager::function_65305a611c6226d9(CHOMPY.origin)) {
        CHOMPY function_8d1bc4bb6f1b1db4();
      }
    }
  }
}

function on_exfil_start(params) {
  foreach(CHOMPY in level.var_5cfcd586572f79f4) {
    if(CHOMPY.activated) {
      CHOMPY function_83028b18933b2489();
    }
  }
}

function private function_1f1c903d5d76fac5(interact, player) {
  if(!interact.activated || interact.var_b7f49f911660ffc0) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  var_bcfe0ed5ba4c9e74 = getdvarint(@ "hash_7eca1e67f54ad5b7", 30000);
  var_1d0ee4635dfe5650 = player currency::function_a1686337d9f29f1f(#"essence", var_bcfe0ed5ba4c9e74);

  if(var_1d0ee4635dfe5650) {
    interact.var_7aad9a95e00b08bd++;
    interact function_b499825149aa7080();
    interact thread function_4e30a2150f126b22();
  }

  hint_data = {
    #interactable: var_1d0ee4635dfe5650, #var_d3e5c3e8160e26e1: var_bcfe0ed5ba4c9e74, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "sat_ui_icon_zm_loot_devouring_creature", #buttoncallout: &"SHARED_HINTSTRINGS/BUDDY_CHOMPY_BUTTON_STORE", #description: &"SHARED_HINTSTRINGS/BUDDY_CHOMPY_USE_STORE", #title: &"shared_hintstrings/buddy_chompy_title", #type: "HINT_BUTTON"};

  if(!var_1d0ee4635dfe5650) {
    hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
  }

  return hint_data;
}

function private function_8141d6178c8efcf3(player) {
  if(self.var_b7f49f911660ffc0 || !self.activated) {
    return;
  }

  var_bcfe0ed5ba4c9e74 = getdvarint(@ "hash_7eca1e67f54ad5b7", 30000);

  if(!player currency::attempt_purchase(#"essence", var_bcfe0ed5ba4c9e74, 0, 0, "store_chompy")) {
    return;
  }

  var_1344b6c6ccd6e526 = function_9cbfc16a88ea71ba(player);
  params = {
    #cost: var_bcfe0ed5ba4c9e74, #currency: #"essence", #var_1344b6c6ccd6e526: var_1344b6c6ccd6e526, #player: player
  };
  player callback::callback(#"hash_e2e09c56a5c74f2f", params);

  if(!isDefined(var_1344b6c6ccd6e526)) {
    iprintlnbold("<dev string:x24>");

    return;
  }

  if(var_1344b6c6ccd6e526.type == "powerup") {
    thread function_d7b30ba9d5c6c0da(var_1344b6c6ccd6e526.powerup_ref);
    return;
  }

  thread function_ab54733b54dc58dd(var_1344b6c6ccd6e526.var_827e6c420604dd2);
}

function private function_f6c19ad3f3501f82() {
  if(!isDefined(level.var_c4ffb30e278ebec8)) {
    return 0;
  }

  var_4446fb7b6b8c9fc2 = level.var_c4ffb30e278ebec8[%"relic:sat_zm_firefly_eta_relic"];

  if(!isDefined(var_4446fb7b6b8c9fc2)) {
    return 0;
  }

  if(!utility::issharedfuncdefined(#"relics", #"hash_9264c89cf44e24ee")) {
    return 0;
  }

  var_aaefeb9f5f446b00 = utility::callsharedfunc(#"relics", #"hash_9264c89cf44e24ee", var_4446fb7b6b8c9fc2.modifiertype);
  return var_aaefeb9f5f446b00;
}

function private function_9cbfc16a88ea71ba(player) {
  if(!function_f6c19ad3f3501f82() && !player laststand::hasselfrevivetoken() && player laststand::function_ed4da7e5751eed47()) {
    return {
      #var_827e6c420604dd2: % "hash_428e5b0816d1da5f", #type: "item"};
  }

  var_af3c1b79dd6e23e1 = [];

  foreach(str_type in level.var_3ad4db72d45d0cfb) {
    if(str_type == "self_revive") {
      continue;
    }

    if(!function_f7eb67c70ec3d825(player, str_type)) {
      continue;
    }

    var_af3c1b79dd6e23e1[var_af3c1b79dd6e23e1.size] = str_type;
  }

  if(var_af3c1b79dd6e23e1.size) {
    var_6807c9e33ab47f53 = var_af3c1b79dd6e23e1[randomint(var_af3c1b79dd6e23e1.size)];
    var_827e6c420604dd2 = function_3698938df41822a3(player, var_6807c9e33ab47f53);

    if(isDefined(var_827e6c420604dd2)) {
      return {
        #var_827e6c420604dd2: var_827e6c420604dd2, #type: "item"};
    }
  }

  return level.var_2599e0f829182764[randomint(level.var_2599e0f829182764.size)];
}

function private function_f7eb67c70ec3d825(player, str_type) {
  switch (str_type) {
    case #"hash_4e20f52fe10f267d":
      weapon = player getcurrentweapon();

      if(!isDefined(weapon) || weapon == level.weaponnone) {
        return 0;
      }

      rarity = player item_weapon::function_fb81bd2fe070faa6(weapon);
      return isDefined(level.var_a90df52f7134ce0[rarity + 1]);
    case #"hash_502c8e1e1f3efad9":
      weapon = player getcurrentweapon();

      if(!isDefined(weapon) || weapon == level.weaponnone) {
        return 0;
      }

      var_951c89546ec50477 = player pack_a_punch::get_pap_level(weapon);
      return isDefined(level.var_def3ae4df91df01a[var_951c89546ec50477 + 1]);
    case #"hash_ab671284a3fc4e3d":
      return !player zombie_perks::function_cda78d45986a51a0();
    default:
      return 1;
  }
}

function private function_3698938df41822a3(player, str_type) {
  switch (str_type) {
    case #"hash_4e20f52fe10f267d":
      weapon = player getcurrentweapon();
      rarity = player item_weapon::function_fb81bd2fe070faa6(weapon);
      return level.var_a90df52f7134ce0[rarity + 1];
    case #"hash_502c8e1e1f3efad9":
      weapon = player getcurrentweapon();
      var_951c89546ec50477 = player pack_a_punch::get_pap_level(weapon);
      return level.var_def3ae4df91df01a[var_951c89546ec50477 + 1];
    case #"hash_ab671284a3fc4e3d":
      return function_28e7eb17efb4db3(player);
    default:
      return;
  }
}

function private function_28e7eb17efb4db3(player) {
  var_7e7633b9ed7c6725 = [];

  foreach(var_331ad6bec3fc00bc in level.var_bb0fe744fe894e26) {
    if(!player zombie_perks::has_perk(var_331ad6bec3fc00bc.var_1f9051c606e4fd18)) {
      var_7e7633b9ed7c6725[var_7e7633b9ed7c6725.size] = var_331ad6bec3fc00bc;
    }
  }

  if(!var_7e7633b9ed7c6725.size) {
    return;
  }

  var_288ea791a2ad1661 = var_7e7633b9ed7c6725[randomint(var_7e7633b9ed7c6725.size)];
  return var_288ea791a2ad1661.var_827e6c420604dd2;
}

function private function_d82578855a2a6cd5() {
  v_forward = anglesToForward(self.angles);
  v_forward = vectorNormalize((v_forward[0], v_forward[1], 0));
  var_fd828251e1d71fb6 = utility::function_5918594658d3ffba(self.origin, 100, -256, 64);

  if(!isDefined(var_fd828251e1d71fb6)) {
    var_fd828251e1d71fb6 = self.origin;
  }

  var_8896755c99862e2c = var_fd828251e1d71fb6 + v_forward * 50;
  v_drop_point = function_1cac9022ed70b162(var_8896755c99862e2c, var_fd828251e1d71fb6);

  if(isDefined(v_drop_point)) {
    return v_drop_point;
  }

  for(var_38628366cb59b29a = 0; var_38628366cb59b29a < 8; var_38628366cb59b29a++) {
    var_13350b55f030f642 = utility::function_7afe366c29a77c34(var_8896755c99862e2c, 16);
    var_13350b55f030f642 = function_1cac9022ed70b162(var_13350b55f030f642, var_fd828251e1d71fb6);

    if(isDefined(var_13350b55f030f642)) {
      return var_13350b55f030f642;
    }
  }

  v_drop_point = function_1cac9022ed70b162(var_fd828251e1d71fb6, var_fd828251e1d71fb6);

  if(isDefined(v_drop_point)) {
    return v_drop_point;
  }

  return utility::drop_to_ground(var_8896755c99862e2c + (0, 0, 100), 100, -256);
}

function private function_1cac9022ed70b162(v_drop_point, var_fd828251e1d71fb6) {
  if(!isDefined(v_drop_point)) {
    return;
  }

  var_92bcaedcd6cb5080 = getclosestpointonnavmesh(v_drop_point);

  if(!isDefined(var_92bcaedcd6cb5080)) {
    return;
  }

  if(!zone_manager::function_65305a611c6226d9(var_92bcaedcd6cb5080)) {
    return;
  }

  if(var_92bcaedcd6cb5080[2] > var_fd828251e1d71fb6[2] + 64) {
    return;
  }

  return var_92bcaedcd6cb5080;
}

function private function_ab54733b54dc58dd(var_827e6c420604dd2) {
  level endon(#"game_ended");
  self endon(#"deactivated");
  self.var_b7f49f911660ffc0 = 1;
  item_bundle = getscriptbundle(var_827e6c420604dd2);
  assert(isDefined(item_bundle), "<dev string:x49>");

  if(!isDefined(item_bundle)) {
    self.var_b7f49f911660ffc0 = 0;
    return;
  }

  drop_point = function_d82578855a2a6cd5();
  self setscriptablepartstate("anim", "spit");
  wait 0.7;
  common_item::function_47324f290423b2d1(item_bundle, self.origin + (0, 0, 40), drop_point);
  self setscriptablepartstate("anim", "close");
  self setscriptablepartstate("simple_fx", "idle");
  self.var_a2e01874fa98712e = 0;
  wait 3;
  self setscriptablepartstate("simple_fx", "activated_fx");
  self.var_b7f49f911660ffc0 = 0;
}

function private function_d7b30ba9d5c6c0da(var_2d247aabbbe83e4c) {
  level endon(#"game_ended");
  self endon(#"deactivated");
  self.var_b7f49f911660ffc0 = 1;
  drop_point = function_d82578855a2a6cd5();
  self setscriptablepartstate("anim", "spit");
  wait 0.7;
  powerups::function_7275e99e3c9ca9a2(var_2d247aabbbe83e4c, drop_point, "store_chompy");
  self setscriptablepartstate("anim", "close");
  self setscriptablepartstate("simple_fx", "idle");
  self.var_a2e01874fa98712e = 0;
  wait 3;
  self setscriptablepartstate("simple_fx", "activated_fx");
  self.var_b7f49f911660ffc0 = 0;
}

function private function_fa6155b647f35726() {
  devgui::function_9082edeb5db93280("<dev string:x6a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x87>", "<dev string:x87>", &function_ae6b2d0436493572);
  devgui::function_77df7fe7dd273e10();
}

function function_ae6b2d0436493572() {
  foreach(CHOMPY in level.var_5cfcd586572f79f4) {
    if(CHOMPY.activated) {
      continue;
    }

    if(zone_manager::function_65305a611c6226d9(CHOMPY.origin)) {
      CHOMPY function_8d1bc4bb6f1b1db4();
    }
  }
}

# /