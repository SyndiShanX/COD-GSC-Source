/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1aa6bb542ef735d5.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\inventory_utility;
#using scripts\zm\systems\zm_round_spawning;
#using scripts\zm\systems\zone_manager;

#namespace namespace_49c1208de77acd5e;

function private autoexec __init__system__() {
  system::register(#"hash_e496814dd66ca0ed", undefined, undefined, &post_init);
}

function post_init() {
  level utility::flag_wait("begin_round_logic");
  level.var_4b87ada4484ec4cd = utility::getStructArray("loot_buddy_chompy", "targetname");

  if(!isDefined(level.var_4b87ada4484ec4cd)) {
    return;
  }

  level._effect["chompy_eliminate_equipment"] = loadfxasset("vfx_sat_zm_chompy_equipment_cleaned");
  function_33d19beffcb581d2();
  level callback::add("zm_exfil_started", &on_exfil_start);

  function_351d7d070e44d5c3();
}

function function_33d19beffcb581d2() {
  level.var_9e882472caa078f1 = ["molotov_zm", "frag_grenade_zm", "c4_zm", "semtex_zm", "combataxe_zm", "thermobaric_grenade_zm", "impact_grenade_zm", "monkey_bomb_zm", "cluster_grenade_zm", "concussion_grenade_zm", "gas_grenade_zm", "decoy_grenade_zm", "shock_stick_zm", "blackhole_bomb_zm", "mini_sentry_zm", "smart_seeker_zm", "smoke_grenade_mp"];
  level.var_69fdad347dd6817 = [];

  foreach(var_e426f2ff3205dffa in level.var_4b87ada4484ec4cd) {
    var_b1f7abe865a9033e = spawnscriptable("zm_sat_loot_chompy", var_e426f2ff3205dffa.origin, var_e426f2ff3205dffa.angles);
    var_b1f7abe865a9033e.zone = var_e426f2ff3205dffa.script_noteworthy;
    createnavobstaclebybounds(var_b1f7abe865a9033e.origin, (16, 16, 80), var_b1f7abe865a9033e.angles);
    level.var_69fdad347dd6817[level.var_69fdad347dd6817.size] = var_b1f7abe865a9033e;
    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", var_b1f7abe865a9033e, "icon");
    var_b1f7abe865a9033e setscriptablepartstate("health", "ignore_damage");

    if(game_utility::function_21211f3255f8ea58()) {
      var_b1f7abe865a9033e function_e8a3c5ac1b1d8459();
      continue;
    }

    if(utility::issharedfuncdefined(#"zombie", #"hash_97112e568b19682e")) {
      if(utility::callsharedfunc(#"zombie", #"hash_97112e568b19682e", var_b1f7abe865a9033e)) {
        var_b1f7abe865a9033e function_e8a3c5ac1b1d8459();
      }
    }
  }

  level.var_8883146a5000bc64 = throttle::throttle_initialize("zm_chompy_grenade_throttle", 1, level.framedurationseconds);
  level callback::add(#"player_weapon_change", &function_bf20cb8e6472c74f);
  level callback::add(#"grenade_fire", &function_53c7d7c6d68a5fc7);
  level callback::add("on_round_start", &on_round_start);
  scriptable::scriptable_adddamagedcallback(&function_b714aae6360c812a);
}

function function_bf20cb8e6472c74f(params) {
  if(!isDefined(params.lastweapon)) {
    return;
  }

  noaltweapon = params.lastweapon getnoaltweapon();

  if(noaltweapon.hasalternate) {
    if(params.lastweapon.isalternate) {
      self.var_76663d7dcc4df0b0 = 1;
      return;
    }

    self.var_76663d7dcc4df0b0 = 0;
  }
}

function function_53c7d7c6d68a5fc7(params) {
  if(!function_4963515c86cea010(params.grenade.weapon_name)) {
    return;
  }

  throttle::throttle_wait_in_queue(level.var_8883146a5000bc64, params.grenade);

  foreach(var_b1f7abe865a9033e in level.var_69fdad347dd6817) {
    if(!var_b1f7abe865a9033e.activated || !var_b1f7abe865a9033e.opened || var_b1f7abe865a9033e.used) {
      continue;
    }

    if(distance2dsquared(var_b1f7abe865a9033e.origin, self.origin) < 262144) {
      var_b1f7abe865a9033e thread function_b3c13d915e5dbc36(params.grenade);
    }
  }
}

function on_round_start(params) {
  roundnumber = params.roundnumber;

  if(zm_round_spawning::function_2aca523b730669ad(roundnumber)) {
    foreach(var_b1f7abe865a9033e in level.var_69fdad347dd6817) {
      if(!var_b1f7abe865a9033e.var_efab5a538fe3db7a && (var_b1f7abe865a9033e.activated == 1 || var_b1f7abe865a9033e.opened == 1)) {
        var_b1f7abe865a9033e function_6f252837a1cc87ac();
      }
    }

    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    foreach(var_b1f7abe865a9033e in level.var_69fdad347dd6817) {
      if(!var_b1f7abe865a9033e.activated && !utility::flag("exfil_active")) {
        var_b1f7abe865a9033e function_e8a3c5ac1b1d8459();
      }
    }

    return;
  }

  var_238eebc7e714d0b = utility::array_randomize(level.var_69fdad347dd6817);

  foreach(var_b1f7abe865a9033e in var_238eebc7e714d0b) {
    if(var_b1f7abe865a9033e.activated) {
      continue;
    }

    if(zone_manager::function_65305a611c6226d9(var_b1f7abe865a9033e.origin)) {
      var_b1f7abe865a9033e function_e8a3c5ac1b1d8459();
      break;
    }
  }
}

function on_exfil_start(params) {
  foreach(var_b1f7abe865a9033e in level.var_69fdad347dd6817) {
    if(!var_b1f7abe865a9033e.var_efab5a538fe3db7a && (var_b1f7abe865a9033e.activated == 1 || var_b1f7abe865a9033e.opened == 1)) {
      var_b1f7abe865a9033e function_6f252837a1cc87ac();
    }
  }
}

function function_b714aae6360c812a(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "zm_sat_loot_chompy" || !instance.activated || instance.var_efab5a538fe3db7a) {
    return;
  }

  if(smeansofdeath == "MOD_MELEE" && !instance.opened) {
    if(isPlayer(eattacker)) {
      eattacker damagefeedback::updatehitmarker("standard");
    }

    instance notify(#"hash_a1a288c1bde021c6");
    instance function_2ea3d5778c6eaee5();
    instance setscriptablepartstate("anim", "open");
    instance.opened = 1;
    instance.used = 0;
    instance thread function_6346ec74bef623d3();
    instance setscriptablepartstate("use_part", "on");

    if(!isDefined(instance.interact)) {
      instance.interact = interaction::function_2558ae94964fd952(instance, &function_af0a7215db834ce8, &function_af0a7215db834ce8, undefined, &function_15c56fc6e1a34ce0);
    }

    return;
  }
}

function function_e8a3c5ac1b1d8459() {
  self setscriptablepartstate("health", "damage_detect");
  self setscriptablepartstate("simple_fx", "activated_fx");
  self.activated = 1;
  self.var_d349ac8663aa19b = 0;
  thread function_a5c54f118c495175();
}

function function_6f252837a1cc87ac() {
  waitframe();
  self setscriptablepartstate("health", "ignore_damage");
  self setscriptablepartstate("use_part", "off");
  self setscriptablepartstate("simple_fx", "idle");
  self notify(#"deactivated");

  if(self.opened) {
    self setscriptablepartstate("anim", "close");
  }

  self.var_efab5a538fe3db7a = 0;
  self.activated = 0;
  self.opened = 0;
}

function function_a5c54f118c495175() {
  level endon(#"game_ended");
  self endon(#"hash_a1a288c1bde021c6");
  self endon(#"deactivated");

  while(true) {
    self setscriptablepartstate("anim", "activated");
    thread function_980521dc3382201d();
    wait 1;
    self setscriptablepartstate("anim", "idle");
    wait randomintrange(2, 5);
  }
}

function function_980521dc3382201d() {
  corpses = function_955f614470e71cb2(self.origin, 32);

  if(corpses.size > 0) {
    physicsexplosionsphere(self.origin, 32, 0, 400, 0);

    level thread utility::draw_circle(self.origin, 32, (1, 0, 0), 1, 0, 100);
  }
}

function private function_2ea3d5778c6eaee5() {
  var_b1f7abe865a9033e = self;
  var_b73bdedd7cd65409 = getentarrayinradius("grenade", #classname, self.origin, 512, 1);

  if(getdvarint(@ "hash_37e54606b97511fa", 0) == 1) {
    cylinder(var_b1f7abe865a9033e.origin, var_b1f7abe865a9033e.origin + anglestoup(var_b1f7abe865a9033e.angles) * 54, 9, (1, 0, 0), 0, 300);
  }

  foreach(var_dcee11752ff222a4 in var_b73bdedd7cd65409) {
    if(!function_4963515c86cea010(var_dcee11752ff222a4.weapon_name)) {
      if(getdvarint(@ "hash_37e54606b97511fa", 0) == 1) {
        sphere(var_dcee11752ff222a4.origin, 5, (0, 1, 0), 0, 300);
      }

      continue;
    }

    if(!function_59dc630086abfed1(var_dcee11752ff222a4)) {
      if(getdvarint(@ "hash_37e54606b97511fa", 0) == 1) {
        sphere(var_dcee11752ff222a4.origin, 5, (0, 1, 0), 0, 300);
      }

      continue;
    }

    if(getdvarint(@ "hash_37e54606b97511fa", 0) == 1) {
      sphere(var_dcee11752ff222a4.origin, 5, (1, 0, 0), 0, 300);
    }

    playFX(level._effect["chompy_eliminate_equipment"], var_dcee11752ff222a4.origin);
    var_dcee11752ff222a4 delete();
  }
}

function private function_b3c13d915e5dbc36(var_c1c4dea3a061fc8) {
  self notify("3ed35897312704fb");
  self endon("3ed35897312704fb");
  level endon(#"game_ended");
  self endon(#"deactivated");
  self endon(#"hash_dcc68a18feeaa230");

  while(true) {
    if(self.used) {
      return;
    }

    if(getdvarint(@ "hash_368a6e0fe7edb03e", 0) == 1) {
      var_c7f790315f401806 = anglestoup(self.angles);
      cylinder(self.origin, self.origin + var_c7f790315f401806 * 54, 9, (0, 0, 1), 1, 2);
    }

    if(function_59dc630086abfed1(var_c1c4dea3a061fc8)) {
      thread function_bfef5604dedd17a3(var_c1c4dea3a061fc8);
      return;
    }

    waitframe();
  }
}

function private function_59dc630086abfed1(var_dcee11752ff222a4) {
  var_b1f7abe865a9033e = self;

  if(!var_dcee11752ff222a4) {
    return false;
  }

  var_9c5b0cd6aae27e2f = anglestoup(var_b1f7abe865a9033e.angles);
  var_2ecc40091a72ad1d = vectordot(var_dcee11752ff222a4.origin - var_b1f7abe865a9033e.origin, var_9c5b0cd6aae27e2f);

  if(getdvarint(@ "hash_368a6e0fe7edb03e", 0) == 1) {
    frames = 1000;
    line(var_b1f7abe865a9033e.origin, var_b1f7abe865a9033e.origin + var_9c5b0cd6aae27e2f * 54, (0, 0, 1), 1, 1, frames);
  }

  if(var_2ecc40091a72ad1d < 0 || var_2ecc40091a72ad1d > 54) {
    if(getdvarint(@ "hash_368a6e0fe7edb03e", 0) == 1) {
      color = (1, 0, 0.5);
      sphere(var_dcee11752ff222a4.origin, 2, color, 1, frames);
      var_51d9d9bd2ee1d437 = var_dcee11752ff222a4.origin - var_9c5b0cd6aae27e2f * var_2ecc40091a72ad1d;
      line(var_dcee11752ff222a4.origin, var_51d9d9bd2ee1d437 + var_9c5b0cd6aae27e2f * 54, color, 1, 1, frames);
      print3d(var_dcee11752ff222a4.origin, "<dev string:x24>" + var_2ecc40091a72ad1d - 54, color, 1, 0.1, frames);
    }

    return false;
  }

  var_ba3be218434b6076 = vectorfromlinetopoint(var_b1f7abe865a9033e.origin, var_b1f7abe865a9033e.origin + var_9c5b0cd6aae27e2f, var_dcee11752ff222a4.origin);
  var_78ed1c717233a899 = lengthsquared(var_ba3be218434b6076);

  if(var_dcee11752ff222a4.weapon_name == "sat_mini_sentry_zm") {
    if(var_78ed1c717233a899 >= 486) {
      function_bb1876276197a304(var_dcee11752ff222a4, 486, var_ba3be218434b6076, frames);

      return false;
    }
  } else if(var_78ed1c717233a899 >= 81) {
    function_bb1876276197a304(var_dcee11752ff222a4, 81, var_ba3be218434b6076, frames);

    return false;
  }

  if(getdvarint(@ "hash_368a6e0fe7edb03e", 0) == 1) {
    sphere(var_dcee11752ff222a4.origin, 2, (0, 1, 0), 1, frames);
  }

  return true;
}

function private function_bb1876276197a304(var_dcee11752ff222a4, var_1911387ae3f2e612, var_ba3be218434b6076, frames) {
  if(!(getdvarint(@ "hash_368a6e0fe7edb03e", 0) == 1)) {
    return;
  }

  var_16da5606ff2c94f4 = var_1911387ae3f2e612;

  if(var_1911387ae3f2e612 >= 0.001) {
    var_16da5606ff2c94f4 = sqrt(var_1911387ae3f2e612);
  }

  color = (1, 0.5, 0);
  sphere(var_dcee11752ff222a4.origin, 2, color, 1, frames);
  var_f5b64c15aa4502e7 = length(var_ba3be218434b6076);
  diff = var_f5b64c15aa4502e7 - var_16da5606ff2c94f4;
  line(var_dcee11752ff222a4.origin, var_dcee11752ff222a4.origin - var_ba3be218434b6076 * diff / var_f5b64c15aa4502e7, color, 1, 1, frames);
  print3d(var_dcee11752ff222a4.origin, "<dev string:x27>" + diff, color, 1, 0.2, frames);
}

function function_bfef5604dedd17a3(ent) {
  self notify(#"hash_dcc68a18feeaa230");
  params = spawnStruct();
  params.var_b1f7abe865a9033e = self;
  params.var_84d654062e17327a = ent.weapon_name;
  params.player = ent.owner;
  level callback::callback(#"hash_9bb2110cc1b3cb2e", params);

  if(isDefined(ent.turret)) {
    ent.turret delete();
  }

  ent delete();
  self setscriptablepartstate("simple_fx", "toss_in");

  if(utility::ent_flag("skip_next_reward_drop")) {
    return;
  }

  self.used = 1;
  var_968b316ee1723e27 = function_30c6d7096006ff9b(params.var_84d654062e17327a);
  thread spawn_rewards(var_968b316ee1723e27, params.player, "zm_round_reward_bundle_zm_loot_destruction_creature_equipment");
}

function function_6346ec74bef623d3() {
  level endon(#"game_ended");
  self endon(#"deactivated");
  self endon(#"hash_dcc68a18feeaa230");
  wait getdvarint(@ "hash_7f9e3e283a784374", 30);
  thread function_6f252837a1cc87ac();
}

function function_15c56fc6e1a34ce0(interact, player) {
  if(!interact.opened || interact.used || player.var_e39ecdb6e8092826 || function_454ad6026e12d2cd(player)) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(!isDefined(var_295895888d177f83)) {
    var_295895888d177f83 = &"shared_hintstrings/buddy_chompy_use";
  }

  var_77ff59aa4d0ca501 = 1;
  var_695fec64770ec0dc = &"";
  return {
    #interactable: var_77ff59aa4d0ca501, #aux_text: var_695fec64770ec0dc, #icon: "sat_ui_icon_zm_loot_devouring_creature", #buttoncallout: &"shared_hintstrings/buddy_chompy_button", #description: var_295895888d177f83, #title: &"shared_hintstrings/buddy_chompy_title", #type: "HINT_BUTTON"};
}

function function_454ad6026e12d2cd(player) {
  current_weapon = player getcurrentweapon();
  return isDefined(current_weapon) && issubstr(current_weapon.basename, "_me_") || issubstr(current_weapon.basename, "_fists_") || issubstr(current_weapon.basename, "_ks_");
}

function function_af0a7215db834ce8(player) {
  if(player.var_e39ecdb6e8092826 || function_454ad6026e12d2cd(player) || self.used) {
    return;
  }

  function_e8ee978f3a23841e(player);
}

function function_e8ee978f3a23841e(player) {
  current_weapon = player getcurrentweapon();

  if(!isDefined(current_weapon)) {
    return;
  }

  var_24992e7ee72f0c82 = current_weapon getnoaltweapon();

  if(!var_24992e7ee72f0c82) {
    assert("<dev string:x2a>");
    return;
  }

  if(var_24992e7ee72f0c82.basename == "sat_ww_firefly_zm" || var_24992e7ee72f0c82.basename == "t10_la_mangler_cannon_mp") {
    return;
  }

  self.used = 1;
  self notify(#"hash_dcc68a18feeaa230");
  var_968b316ee1723e27 = player item_weapon::function_fb81bd2fe070faa6(var_24992e7ee72f0c82);
  player item_weapon::function_d5633f7b51532440({
    #var_5156a93210ad2807: 1, #dontdrop: 1, #weapon: var_24992e7ee72f0c82
  });
  var_3df86f0b126863ab = player getweaponslistprimaries();
  var_f2d094db5b2934f3 = 0;
  params = spawnStruct();
  params.player = player;
  params.var_b1f7abe865a9033e = self;
  params.weapon_rarity = var_968b316ee1723e27;
  params.weapon = var_24992e7ee72f0c82;
  level callback::callback("chompy_eats_weapon", params);

  foreach(weapon in var_3df86f0b126863ab) {
    if(isDefined(weapon.basename) && !issubstr(weapon.basename, "_me_") && weapon.isalternate == istrue(player.var_76663d7dcc4df0b0)) {
      var_f2d094db5b2934f3 = 1;
      player inventory_utility::_switchtoweapon(weapon);
      break;
    }
  }

  if(!var_f2d094db5b2934f3) {
    player inventory_utility::_switchtoweapon(player.var_cc1262e66dbb1c79);
  }

  itembundlename = item_weapon::function_3da93a43aae4473d(var_24992e7ee72f0c82.basename, var_968b316ee1723e27);

  if(!isDefined(itembundlename)) {
    return;
  }

  item_bundle = getscriptbundlefieldvalues(itembundlename, [#"ref", #"subtype", #"rarity", #"scriptable"]);
  subtype = isDefined(item_bundle.subtype) && item_bundle.subtype != "" ? item_bundle.subtype : " ";
  var_990db5582ab12a24 = subtype == "ww" ? "legendary_noww" : undefined;
  thread spawn_rewards(var_968b316ee1723e27, player, "zm_round_reward_bundle_zm_loot_destruction_creature_weapon", var_990db5582ab12a24);
  playsoundatpos(self.origin, "evt_zm_loot_chompy_buddy_weapon_feed");
}

function spawn_rewards(var_968b316ee1723e27, player, var_9de7955acb0bdf5, var_990db5582ab12a24) {
  level endon(#"game_ended");
  self.var_efab5a538fe3db7a = 1;

  if(!isDefined(var_990db5582ab12a24)) {
    var_990db5582ab12a24 = ["common", "uncommon", "rare", "epic", "legendary", "wonder_weapon"][var_968b316ee1723e27];
  }

  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1(var_9de7955acb0bdf5, var_990db5582ab12a24);
  function_2ef053681478d508(var_8b5270de14dff72e);
}

function function_2ef053681478d508(var_8b5270de14dff72e) {
  level endon(#"game_ended");
  self endon(#"deactivated");
  drop_point = vectorNormalize(anglesToForward(self.angles)) * 50 + self.origin;

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];

    if(!isDefined(var_c46478ea26ca5613)) {
      continue;
    }

    itembundle = getscriptbundle(var_c46478ea26ca5613);
    assert(isDefined(itembundle), "<dev string:x44>" + getxhashsourcename(var_c46478ea26ca5613) + "<dev string:x77>");

    if(!isDefined(itembundle)) {
      continue;
    }

    drop_point = utility::function_7afe366c29a77c34(drop_point, 16);
    drop_point = utility::drop_to_ground(drop_point + (0, 0, 100), 100);

    if(itembundle.subtype == "ww") {
      self setscriptablepartstate("anim", "spit");
      wait 0.7;
      var_c11a9fdca5ec018d = common_item::function_47324f290423b2d1(itembundle, self.origin + (0, 0, 40), drop_point);
    } else {
      self setscriptablepartstate("anim", "spit");
      wait 0.7;
      var_c11a9fdca5ec018d = common_item::function_47324f290423b2d1(itembundle, self.origin + (0, 0, 40), drop_point);
    }

    wait 0.5;
    self setscriptablepartstate("anim", "idle");
    waitframe();
  }

  self.var_d349ac8663aa19b++;

  if(game_utility::function_21211f3255f8ea58()) {
    thread function_48e493dcc4bdcea6();
    return;
  }

  if(self.var_d349ac8663aa19b < getdvarint(@ "hash_37a7f3b97e04d313", 3)) {
    thread function_48e493dcc4bdcea6();
    return;
  }

  thread function_6f252837a1cc87ac();
}

function function_48e493dcc4bdcea6() {
  self setscriptablepartstate("health", "ignore_damage");
  self setscriptablepartstate("simple_fx", "idle");
  self notify(#"deactivated");

  if(self.opened) {
    self setscriptablepartstate("anim", "close");
  }

  self.var_efab5a538fe3db7a = 0;
  self.opened = 0;
  wait 3;
  self setscriptablepartstate("health", "damage_detect");
  thread function_a5c54f118c495175();
}

function function_4963515c86cea010(var_84d654062e17327a) {
  foreach(var_3723bdd790e2c332 in level.var_9e882472caa078f1) {
    if(issubstr(var_84d654062e17327a, var_3723bdd790e2c332)) {
      return true;
    }
  }

  return false;
}

function function_30c6d7096006ff9b(var_84d654062e17327a) {
  switch (var_84d654062e17327a) {
    case #"hash_194d3b2ed5e653f":
    case #"hash_44530a27aa4e5f44":
    case #"hash_561c8b746e410ccb":
    case #"hash_6ce1a0215875502b":
    case #"hash_97ea2681ba9bc629":
    case #"hash_a6f18a9bef96c440":
    case #"hash_b582765f5ca52859":
      return 0;
    case #"hash_15bfd734161777":
    case #"hash_3d75f593b48f3177":
    case #"hash_4c57d6c06d26f709":
    case #"hash_b89d39c917928224":
    case #"hash_c1db04d50cf2cdce":
    case #"hash_c55c1a8a6b7fe6ab":
    case #"hash_d29391c45c0cfd69":
    case #"hash_ff1dcda62f5d6430":
      return 1;
    case #"hash_601c9e67f8e4e0a6":
      return 2;
    case #"hash_99a952a970bfa5e4":
      return 3;
    default:
      break;
  }

  return 0;
}

function function_351d7d070e44d5c3() {
  devgui::function_9082edeb5db93280("<dev string:x79>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x96>", "<dev string:x96>", &function_4c27fb4116a5a872);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xae>", "<dev string:xbf>", &function_260cc0469bc4bfb2);
  devgui::function_77df7fe7dd273e10();
}

function function_4c27fb4116a5a872() {
  foreach(var_b1f7abe865a9033e in level.var_69fdad347dd6817) {
    if(var_b1f7abe865a9033e.activated) {
      continue;
    }

    if(zone_manager::function_65305a611c6226d9(var_b1f7abe865a9033e.origin)) {
      var_b1f7abe865a9033e function_e8a3c5ac1b1d8459();
    }
  }
}

function private function_260cc0469bc4bfb2() {
  setDvar(@ "scr_devgui_cmd", "<dev string:xd7>");
  wait 1;
  function_4c27fb4116a5a872();
  wait 1;
  me = level.players[0];
  me setOrigin((4443.8, -2656.6, 278.2));
  me setplayerangles((46, 40, 0));
  setDvar(@ "scr_give_equipment", "<dev string:xfd>");
}

# /