/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2647a0ca0d08b252.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\relics\zm_relic_ruby_ee_challenges_cs.gsc;
#using scripts\mp\common\weapons\manglercannon_torpedo.gsc;
#using script_3b6eb865087dc118;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_994f9022278cfdb2;

function private autoexec __init__system__() {
  system::register(#"hash_1b0aa5a29e632ef8", undefined, undefined, &init);
}

function init() {
  level thread function_487f9e5930842a56();
  level thread function_523a23e69578db9();

  if(!getdvarint(@ "hash_70ef86ad43e08120", 0) && !level.var_8a98c33a6b47db4a) {
    return;
  }

  if(game_utility::getgametype() == "zm_rb_r_mod_survival") {
    return;
  }

  if(getdvarint(@ "hash_7df78affc339b8c1", 0)) {
    level.var_7b4a8d359bf67f40 = getdvarint(@ "hash_7df78affc339b8c1", 0);
  }

  utility::waittill_any_timeout(5, "create_script_initialized");
  namespace_4441ddcf612a5f3d::main();

  if(!getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    level utility::flag_wait("cursed_mode_validation_set");
  }

  if(!level.var_f504cb20a9eeb54c && !getdvarint(@ "hash_307752bc7a505a1f", 0)) {
    return;
  }

  callback::add("on_round_start", &function_5aea60ff18d0f508);
  level utility::waittill_notify_or_timeout("relic_level_set", 15);
  callback::add(#"player_disconnect", &function_d9d0158e81d7faff);
  callback::add(#"on_ai_killed", &function_3d12d833cd3013a5);
  level.var_c10d45874a2c870c = spawnStruct();
  level.var_5969aa136b0589a3 = spawnStruct();

  switch (level.var_7b4a8d359bf67f40) {
    case 0:
      logstring("[R_MOD] Ruby Relic EE's unlocked successfully, Tier 0");
      break;
    case 1:
      function_463fd72850c2f91b();
      logstring("[R_MOD] Ruby Relic EE's unlocked successfully, Tier 1");
      break;
    case 2:
      function_463fd72850c2f91b();
      function_162ad694402905d0();
      logstring("[R_MOD] Ruby Relic EE's unlocked successfully, Tier 2");
      break;
    case 3:
      function_463fd72850c2f91b();
      function_162ad694402905d0();
      logstring("[R_MOD] Ruby Relic EE's unlocked successfully, Tier 3");
      break;
  }

  level utility::flag_set("tiers_set_up");
  callback::add(#"hash_cc320162d769daec", &function_f7f8879b0284af5c);
  callback::add(#"hash_1c0d5271eaecb02d", &function_1ddd99ce98d6dab8);
}

function function_487f9e5930842a56() {
  level utility::flag_wait("begin_round_logic");
  callback::add("zm_packed_weapon", &function_f4aaafa4b2210106);
  level.var_55fbb2436dabc4d4 = spawnStruct();
  level.var_55fbb2436dabc4d4.var_ff0f641bec59264e = [];
  level.var_55fbb2436dabc4d4.var_4346057b7787551 = 0;
  var_73f4c13f84d8d629 = utility::getStructArray("relic_light");

  foreach(var_158ef68da1e46a9c in var_73f4c13f84d8d629) {
    var_b6f3beb42c346cb3 = spawnscriptable(%"zm_relic_light", var_158ef68da1e46a9c.origin, var_158ef68da1e46a9c.angles);
    var_b6f3beb42c346cb3 utility::function_7c10ea82c1e305b8("model", "visible_off");
    var_b6f3beb42c346cb3.s_fx = utility::getStruct(var_158ef68da1e46a9c.target);
    var_b6f3beb42c346cb3.var_8a93c8d541818cdf = spawnscriptable(%"zm_relic_ruby_fx", var_b6f3beb42c346cb3.s_fx.origin, var_b6f3beb42c346cb3.s_fx.angles);
    level.var_55fbb2436dabc4d4.var_ff0f641bec59264e[level.var_55fbb2436dabc4d4.var_ff0f641bec59264e.size] = var_b6f3beb42c346cb3;
  }
}

function function_463fd72850c2f91b() {
  level.var_7a7698fb0ab518d0 = 0;
}

function function_162ad694402905d0() {
  callback::add(#"hash_9456270bf9577eb1", &function_dfad5b6c1ee3db1c);
  callback::add("damage_point", &function_5d031a8b3fa6cb3f);
  callback::add("mangler_torpedo", &function_bd198523a4a60caf);
  function_95954bbe0f0575a0();
}

function function_5aea60ff18d0f508(params) {
  round_number = params.roundnumber;

  if(round_number == 1 && getdvarint(@ "hash_7ad9d584428c1799", 0)) {
    level thread function_722147ca0a41401d();
  }

  switch (round_number) {
    case 20:
      function_cbd9dd3a226ed4ff();
      break;
    case 40:
      function_9c595ed2d99d1855();
      break;
    case 60:
      function_e79f0c1a2068c143();
      break;
    default:
      break;
  }

  if(round_number > 20 && zm_save::function_1dda3554974a999e()) {
    level utility::flag_wait("tiers_set_up");
    function_69fcd5bba8fd8309(round_number);
  }
}

function function_69fcd5bba8fd8309(round) {
  if(zm_save::function_1dda3554974a999e()) {
    if(round > 20) {
      function_cbd9dd3a226ed4ff();
    }

    if(round > 40) {
      function_9c595ed2d99d1855();
    }

    if(round > 60) {
      function_e79f0c1a2068c143();
    }
  }
}

function function_cbd9dd3a226ed4ff() {
  if(!level utility::flag("rr_20_set")) {
    level utility::flag_set("rr_20_set");
    level thread function_60480f634311b6bc();
    callback::add("on_zombie_ai_spawned", &function_103b067c96cd259a);

    if(getdvarint(@ "hash_d40bd27a15ee64c6", 0)) {
      level thread function_84614dbf2381b5ff();
      return;
    }

    level thread function_70b60f81f566a2fe();
  }
}

function function_9c595ed2d99d1855() {
  if(level.var_7b4a8d359bf67f40 >= 1 && !level utility::flag("rr_40_set")) {
    level utility::flag_set("rr_40_set");
    callback::add(#"player_spawned", &function_b39a479cbbedc8c4);
    level utility::flag_set("tier_1_start");

    foreach(player in level.players) {
      player thread function_5ad5a2e26f9fcf58();
    }
  }
}

function function_e79f0c1a2068c143() {
  if(level.var_7b4a8d359bf67f40 >= 2 && !level utility::flag("rr_60_set")) {
    level utility::flag_set("rr_60_set");
    function_1450033ed3d8ba37();
    vehicle_lights();
    function_3a8ab5907195d76a();
  }
}

function function_60480f634311b6bc() {
  level endon(#"lighted", #"relic_gong");

  while(true) {
    level waittill(#"on_round_start");
    var_6761390ea63cd7c0 = level.var_a009ab14ee0d3223.var_5c8829ccd69f3862;
    level.var_2d4868a946491c81 = undefined;
    level.var_5b64fd1d9acccb9b = 0;
    level.var_6e2cdbdcebdfc095 = randomintrange(int(var_6761390ea63cd7c0 * 0.25), int(var_6761390ea63cd7c0 * 0.85));
    level waittill(#"on_round_end");
  }
}

function function_103b067c96cd259a(sparams) {
  if(level utility::flag("relic_gong")) {
    return;
  }

  if(!isDefined(level.var_5b64fd1d9acccb9b) || !isDefined(level.var_6e2cdbdcebdfc095)) {
    return;
  }

  level.var_5b64fd1d9acccb9b++;

  if(level.var_5b64fd1d9acccb9b >= level.var_6e2cdbdcebdfc095 && !isDefined(level.var_2d4868a946491c81) && issubstr(self.subclass, "zombie_base")) {
    waitframe();

    if(isalive(self)) {
      level.var_2d4868a946491c81 = self;
      level.var_2d4868a946491c81 val::set("lightning_rod", "ignore_cleanup", 1);
      level.var_2d4868a946491c81 val::set("lightning_rod", "allow_brot", 0);
      level.var_2d4868a946491c81 val::set("lightning_rod", "w_mod_ignore_target", 1);
      level.var_2d4868a946491c81 thread function_87ae4d29566df919();
      level.var_2d4868a946491c81 thread function_1e79c644dfffb98b();
      level.var_2d4868a946491c81 thread function_11d6544da55030a7();

      level.var_2d4868a946491c81 thread function_c6a858a2b2943227("<dev string:x24>");
    }
  }
}

function function_87ae4d29566df919() {
  if(isalive(self)) {
    var_183e3c55af745e92 = self gettagorigin("j_spine4");
    var_b97a165f6cc2fb4f = anglestoup(self.angles) * 6 + anglesToForward(self.angles) * 5.5 + (7, 0, 0);
    level.rod = utility::spawn_model(%"t10_zm_weather_machine_rod_incline", var_183e3c55af745e92, self gettagangles("j_spine4"));
    level.rod linkTo(self, "j_spine4", var_b97a165f6cc2fb4f, (0, 0, 165));
  }
}

function function_11d6544da55030a7() {
  self waittill(#"death");

  if(isDefined(level.rod)) {
    level.rod delete();
  }
}

function function_1e79c644dfffb98b() {
  self endon(#"death");

  while(true) {
    if(utility::ent_flag("tesla_storm_stunned") && utility::ent_flag("deadwire_stunned")) {
      foreach(var_690412702b27d969 in level.var_55fbb2436dabc4d4.var_ff0f641bec59264e) {
        if(distance2dsquared(self.origin, var_690412702b27d969.origin) <= 90000 && !isDefined(var_690412702b27d969.var_a515bff8517cf408)) {
          var_690412702b27d969.var_a515bff8517cf408 = 1;
          var_e7f85f435c67c36c = utility::spawn_model("tag_origin", self getcentroid());
          var_e7f85f435c67c36c.var_8a93c8d541818cdf = spawnscriptable(%"zm_relic_ruby_fx", var_e7f85f435c67c36c.origin, var_e7f85f435c67c36c.angles);
          var_e7f85f435c67c36c.var_8a93c8d541818cdf utility::function_7c10ea82c1e305b8("vfx", "electric_arc");
          var_e7f85f435c67c36c.var_8a93c8d541818cdf utility::scriptable_setparententity(var_e7f85f435c67c36c);
          var_e7f85f435c67c36c thread function_91ff44d9f8d7e766(var_690412702b27d969);
        }
      }
    }

    wait 0.1;
  }
}

function function_91ff44d9f8d7e766(var_690412702b27d969) {
  self endon(#"death");
  self moveTo(var_690412702b27d969.var_8a93c8d541818cdf.origin, 1);
  self waittill(#"movedone");
  waitframe();
  var_690412702b27d969 utility::function_7c10ea82c1e305b8("model", "visible_on");
  var_690412702b27d969.var_8a93c8d541818cdf utility::function_7c10ea82c1e305b8("vfx", "light_bulb");
  level.var_55fbb2436dabc4d4.var_4346057b7787551++;

  if(level.var_55fbb2436dabc4d4.var_4346057b7787551 == 3) {
    level utility::flag_set("relic_gong");
    level utility::flag_set("gp_already_spawned");
    Relic = % "hash_4ad482a5c6749cc4";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
  }

  wait 3;
  self.var_8a93c8d541818cdf freescriptable();
  waitframe();
  self delete();
}

function function_70b60f81f566a2fe() {
  var_72b2c2196f81c629 = utility::getStructArray("relic_weapon");
  var_259cae2937df2cc8 = utility::array_random(var_72b2c2196f81c629).origin;
  var_944deecc7a4cdd82 = ["atlas", "orion", "timir"];
  var_e753b61483e2e431 = utility::array_random(var_944deecc7a4cdd82);
  var_8a61d4195b4b6e64 = getscriptbundle("itemspawnentry:zm_sat_item_weapon_pi_" + var_e753b61483e2e431);
  spawnoptions = common_item::function_bc5ff2958b71a708(var_259cae2937df2cc8);
  spawnoptions.var_fd47e835523b473f = 1;
  var_eb999eafdc7b2526 = item_weapon::function_b960bc85ea91de14(var_8a61d4195b4b6e64, spawnoptions);
  level.var_b4057300f920fa1e = var_eb999eafdc7b2526;
  callback::add(#"hash_73183322369e0f9c", &function_1e82ef459f135b2e);

  var_eb999eafdc7b2526 thread function_c6a858a2b2943227("<dev string:x2c>");
}

function function_84614dbf2381b5ff() {
  var_72b2c2196f81c629 = utility::getStructArray("relic_weapon");
  var_944deecc7a4cdd82 = ["atlas", "orion", "timir"];
  var_e753b61483e2e431 = utility::array_random(var_944deecc7a4cdd82);

  foreach(var_fe68cd50dcda7fdc in var_72b2c2196f81c629) {
    var_8a61d4195b4b6e64 = getscriptbundle("itemspawnentry:zm_sat_item_weapon_pi_" + var_e753b61483e2e431);
    spawnoptions = common_item::function_bc5ff2958b71a708(var_fe68cd50dcda7fdc.origin);
    spawnoptions.var_fd47e835523b473f = 1;
    var_eb999eafdc7b2526 = item_weapon::function_b960bc85ea91de14(var_8a61d4195b4b6e64, spawnoptions);
  }
}

function private function_1e82ef459f135b2e(params) {
  if(params.item == level.var_b4057300f920fa1e) {
    if(!isDefined(self.var_5ffe066648a00cfc)) {
      level.var_b4057300f920fa1e = params.item.weaponobj;
      level.var_9d95a9c9def732bf = 0;
      self.var_5ffe066648a00cfc = 1;
      level.var_80c60aa32151eb2b = zm_utility::get_round_number();
      thread function_595a0d151a920dc8();
      level notify(#"hash_c30ba20273ca2096");
    }
  }
}

function function_f4aaafa4b2210106(params) {
  if(level.var_b4057300f920fa1e === params.var_39044599845b54cf) {
    level.var_b4057300f920fa1e = params.var_101633ed971732ba;
  }
}

function function_595a0d151a920dc8() {
  level endon(#"gp_already_spawned");
  self endon(#"disconnect");

  while(true) {
    level waittill(#"on_round_end");

    if(level utility::flag("kills_reached")) {
      Relic = % "hash_26b2c58051238ef2";
      index = level.var_c4ffb30e278ebec8[Relic].portalindex;
      namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
      level utility::flag_set("gp_already_spawned");
      continue;
    }

    level.var_9d95a9c9def732bf = 0;
  }
}

function function_d9d0158e81d7faff(params) {
  if(isDefined(self.var_5ffe066648a00cfc)) {
    function_70b60f81f566a2fe();
  }
}

function function_eac8ed41579e05db(params) {
  if(isDefined(self.var_5ffe066648a00cfc)) {
    self.var_5ffe066648a00cfc = undefined;
    function_70b60f81f566a2fe();
  }
}

function function_3d12d833cd3013a5(params) {
  if(self.subclass === "zombie_galileo" && level utility::flag("tier_1_start") && !level utility::flag("oscar")) {
    if(params.eattacker utility::ent_flag("perk_m_mod_active") && params.smeansofdeath == "MOD_MELEE" && isDefined(params.eattacker.var_4fd5ac47a9bd8c18.var_ae7d8f34f27e6eea) && self == params.eattacker.var_4fd5ac47a9bd8c18.var_ae7d8f34f27e6eea) {
      level utility::flag_set("oscar");
      level utility::flag_set("yp_already_spawned");
      Relic = % "hash_6621215695339627";
      index = level.var_c4ffb30e278ebec8[Relic].portalindex;
      namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
    }
  }

  if(params.sweapon == level.var_b4057300f920fa1e) {
    level.var_9d95a9c9def732bf++;

    iprintlnbold("<dev string:x39>" + level.var_9d95a9c9def732bf);

    if(level.var_9d95a9c9def732bf == level.var_80c60aa32151eb2b) {
      if(!level utility::flag("kills_reached")) {
        level utility::flag_set("kills_reached");
      }
    } else if(level.var_9d95a9c9def732bf > level.var_80c60aa32151eb2b) {
      level utility::flag_clear("kills_reached");
    }
  }

  if(isDefined(self.var_c8488e44c410e61d) && params.einflictor.equipmentref == "equip_c4") {
    level.var_7a7698fb0ab518d0++;
  }

  if(params.sweapon.basename === "energy_mine" && isDefined(level.var_ac9b61eba7ce9ea3)) {
    if(distance2dsquared(self.origin, level.var_ac9b61eba7ce9ea3.origin) <= squared(level.var_ac9b61eba7ce9ea3.radius)) {
      level utility::flag_set("jump_start");
    }
  }
}

function function_b39a479cbbedc8c4(params) {
  thread function_5ad5a2e26f9fcf58();
}

function function_5ad5a2e26f9fcf58() {
  self notify(#"hash_6e15458a2a687536");
  self endon(#"hash_6e15458a2a687536");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"detonate");

    if(self.c4s.size === 3) {
      level.var_7a7698fb0ab518d0 = 0;
      var_61ea3e11674ae4d7 = [];

      foreach(c4 in self.c4s) {
        var_61ea3e11674ae4d7[var_61ea3e11674ae4d7.size] = c4.origin;
      }

      level thread function_35c4f3affdb366a5(var_61ea3e11674ae4d7);
    }
  }
}

function function_35c4f3affdb366a5(var_61ea3e11674ae4d7) {
  s_center = utility::getStruct("explosive_center");
  a_zombies = getaiarrayinradius(s_center.origin, 2000, "team_two_hundred");

  foreach(zombie in a_zombies) {
    if(function_18b5b72a42ab6361(var_61ea3e11674ae4d7, zombie.origin) && distance2dsquared(s_center.origin, zombie.origin) <= squared(s_center.radius)) {
      zombie thread function_2fe8df6fd8c61df();
    }
  }

  wait 1;

  if(level.var_7a7698fb0ab518d0 > 6 && !level utility::flag("triangulated")) {
    level utility::flag_set("triangulated");
    level utility::flag_set("yp_already_spawned");
    Relic = % "hash_15105deb10ab92fe";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
  }
}

function function_2fe8df6fd8c61df() {
  self endon(#"death");
  self.var_c8488e44c410e61d = 1;
  wait 1;

  if(isalive(self)) {
    self.var_c8488e44c410e61d = undefined;
  }
}

function function_18b5b72a42ab6361(var_4f85c97845977a05, var_408e0c7d8bfc99ad) {
  InvalidOpCode(0x83, var_408e0c7d8bfc99ad[0], var_408e0c7d8bfc99ad[1]);
}

function function_523a23e69578db9() {
  level utility::flag_wait("begin_round_logic");
  var_bc586237ba42baa2 = utility::getStructArray("explosive_vertex");

  for(i = 0; i < var_bc586237ba42baa2.size; i++) {
    var_b95aaaf193171fc = spawnscriptable(%"zm_relic_ruby_fx", var_bc586237ba42baa2[i].origin + (0, 0, 0.5), var_bc586237ba42baa2[i].angles);
    var_b95aaaf193171fc thread function_a848f8d50a0c3a2d(i + 1);
  }
}

function function_a848f8d50a0c3a2d(n_index) {
  level endon(#"game_ended");
  utility::function_7c10ea82c1e305b8("vfx", "mars_hint_" + n_index);
  level utility::flag_wait("triangulated");
  self freescriptable();
}

function function_95954bbe0f0575a0() {
  level.var_5969aa136b0589a3.var_a73c5b0a90e5e8de = utility::getStructArray("relic_wax");
  level.var_5969aa136b0589a3.var_f62b600c884c1b84 = [];
  level.var_5969aa136b0589a3.var_2794b85ffa8d9be = [];
  level.var_5969aa136b0589a3.var_2795985ffa8f888 = [];
  level.var_5969aa136b0589a3.var_2863b85ffb6cb13 = [];
  level.var_5969aa136b0589a3.var_2864d85ffb6f2a9 = [];

  foreach(var_caab5a17fd498f25 in level.var_5969aa136b0589a3.var_a73c5b0a90e5e8de) {
    Candle = spawnscriptable(%"zm_relic_ruby_candle", var_caab5a17fd498f25.origin, var_caab5a17fd498f25.angles);
    Candle utility::function_7c10ea82c1e305b8("visibility", "visible");
    level.var_5969aa136b0589a3.var_f62b600c884c1b84[level.var_5969aa136b0589a3.var_f62b600c884c1b84.size] = Candle;

    if(var_caab5a17fd498f25.script_noteworthy == "nw") {
      level.var_5969aa136b0589a3.var_2794b85ffa8d9be[level.var_5969aa136b0589a3.var_2794b85ffa8d9be.size] = Candle;
      Candle.str_dir = "nw";
      continue;
    }

    if(var_caab5a17fd498f25.script_noteworthy == "ne") {
      level.var_5969aa136b0589a3.var_2795985ffa8f888[level.var_5969aa136b0589a3.var_2795985ffa8f888.size] = Candle;
      Candle.str_dir = "ne";
      continue;
    }

    if(var_caab5a17fd498f25.script_noteworthy == "se") {
      level.var_5969aa136b0589a3.var_2864d85ffb6f2a9[level.var_5969aa136b0589a3.var_2864d85ffb6f2a9.size] = Candle;
      Candle.str_dir = "se";
      continue;
    }

    level.var_5969aa136b0589a3.var_2863b85ffb6cb13[level.var_5969aa136b0589a3.var_2863b85ffb6cb13.size] = Candle;
    Candle.str_dir = "sw";
  }
}

function function_1450033ed3d8ba37() {
  level.var_5969aa136b0589a3.var_efa20c98cd837878 = [];
  var_63aad46727cb6dcb = utility::array_random(level.var_5969aa136b0589a3.var_2794b85ffa8d9be);
  var_63aad46727cb6dcb utility::function_7c10ea82c1e305b8("vfx", "on");
  level.var_5969aa136b0589a3.var_efa20c98cd837878[level.var_5969aa136b0589a3.var_efa20c98cd837878.size] = var_63aad46727cb6dcb;
  var_63aae66727cb9561 = utility::array_random(level.var_5969aa136b0589a3.var_2795985ffa8f888);
  var_63aae66727cb9561 utility::function_7c10ea82c1e305b8("vfx", "on");
  level.var_5969aa136b0589a3.var_efa20c98cd837878[level.var_5969aa136b0589a3.var_efa20c98cd837878.size] = var_63aae66727cb9561;
  var_63e4c467280bf886 = utility::array_random(level.var_5969aa136b0589a3.var_2863b85ffb6cb13);
  var_63e4c467280bf886 utility::function_7c10ea82c1e305b8("vfx", "on");
  level.var_5969aa136b0589a3.var_efa20c98cd837878[level.var_5969aa136b0589a3.var_efa20c98cd837878.size] = var_63e4c467280bf886;
  var_63e4d267280c1750 = utility::array_random(level.var_5969aa136b0589a3.var_2864d85ffb6f2a9);
  var_63e4d267280c1750 utility::function_7c10ea82c1e305b8("vfx", "on");
  level.var_5969aa136b0589a3.var_efa20c98cd837878[level.var_5969aa136b0589a3.var_efa20c98cd837878.size] = var_63e4d267280c1750;
}

function vehicle_lights() {
  level.var_ac9b61eba7ce9ea3 = utility::getStruct("jump_start_loc");
  level.var_5969aa136b0589a3.var_ef5669bc916c8697 = [];
  var_8ea12a9905cfe7f3 = utility::getStruct("relic_h_l");
  var_8ea1489905d029ed = utility::getStruct("relic_h_r");
  var_20e4e89971764c8d = utility::getStruct("relic_b_l");
  var_20e4ca9971760a93 = utility::getStruct("relic_b_r");
  light = spawnscriptable(%"zm_relic_ruby_fx", var_8ea12a9905cfe7f3.origin, var_8ea12a9905cfe7f3.angles);
  light.str_dir = var_8ea12a9905cfe7f3.script_noteworthy;
  level.var_5969aa136b0589a3.var_ef5669bc916c8697[level.var_5969aa136b0589a3.var_ef5669bc916c8697.size] = light;
  light = spawnscriptable(%"zm_relic_ruby_fx", var_8ea1489905d029ed.origin, var_8ea1489905d029ed.angles);
  light.str_dir = var_8ea1489905d029ed.script_noteworthy;
  level.var_5969aa136b0589a3.var_ef5669bc916c8697[level.var_5969aa136b0589a3.var_ef5669bc916c8697.size] = light;
  light = spawnscriptable(%"zm_relic_ruby_fx", var_20e4e89971764c8d.origin, var_20e4e89971764c8d.angles);
  light.str_dir = var_20e4e89971764c8d.script_noteworthy;
  level.var_5969aa136b0589a3.var_ef5669bc916c8697[level.var_5969aa136b0589a3.var_ef5669bc916c8697.size] = light;
  light = spawnscriptable(%"zm_relic_ruby_fx", var_20e4ca9971760a93.origin, var_20e4ca9971760a93.angles);
  light.str_dir = var_20e4ca9971760a93.script_noteworthy;
  level.var_5969aa136b0589a3.var_ef5669bc916c8697[level.var_5969aa136b0589a3.var_ef5669bc916c8697.size] = light;

  foreach(light in level.var_5969aa136b0589a3.var_ef5669bc916c8697) {
    if(light.str_dir == "nw") {
      light.var_415d9bdeb635453e = "headlight_l";
      continue;
    }

    if(light.str_dir == "ne") {
      light.var_415d9bdeb635453e = "headlight_r";
      continue;
    }

    if(light.str_dir == "sw") {
      light.var_415d9bdeb635453e = "brakelight_l";
      continue;
    }

    light.var_415d9bdeb635453e = "brakelight_r";
  }
}

function function_3a8ab5907195d76a() {
  level.var_5969aa136b0589a3.var_efa20c98cd837878 = arrayrandomize(level.var_5969aa136b0589a3.var_efa20c98cd837878);
  level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0 = [];
  level.var_5969aa136b0589a3.var_a2b7729b78ef1ef2 = 0;

  for(i = 0; i < level.var_5969aa136b0589a3.var_efa20c98cd837878.size; i++) {
    foreach(light in level.var_5969aa136b0589a3.var_ef5669bc916c8697) {
      if(light.str_dir == level.var_5969aa136b0589a3.var_efa20c98cd837878[i].str_dir) {
        level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0[i] = light;
      }
    }
  }

  level.var_5969aa136b0589a3 thread function_c8fe87253d61a3e();
}

function function_c8fe87253d61a3e() {
  self endon(#"extinguished");
  level utility::flag_wait("jump_start");
  wait 1;

  foreach(light in level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0) {
    light thread function_a17744b147982f06();
  }

  wait 1;

  while(true) {
    for(i = 0; i < level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0.size; i++) {
      level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0[i] utility::function_7c10ea82c1e305b8("vfx", level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0[i].var_415d9bdeb635453e);
      wait 2;
      level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0[i] utility::function_7c10ea82c1e305b8("vfx", "off");
      wait 2;

      if(i == level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0.size - 1) {
        foreach(light in level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0) {
          light thread function_a17744b147982f06();
        }

        wait 3;
      }
    }
  }
}

function lights_off() {
  wait 1;

  foreach(light in level.var_5969aa136b0589a3.var_d5bf6d06be8ffaf0) {
    light utility::function_7c10ea82c1e305b8("vfx", "off");
  }
}

function function_a17744b147982f06() {
  self endon(#"extinguished");

  for(i = 0; i < 3; i++) {
    utility::function_7c10ea82c1e305b8("vfx", self.var_415d9bdeb635453e);
    wait 0.25;
    utility::function_7c10ea82c1e305b8("vfx", "off");
    wait 0.25;
  }
}

function function_dfad5b6c1ee3db1c(params) {
  if(level utility::flag("candles")) {
    return;
  }

  foreach(Candle in level.var_5969aa136b0589a3.var_efa20c98cd837878) {
    if(distance2dsquared(Candle.origin, self.origin) <= 90000 && !Candle utility::function_9f2c41c1dcc8c94("vfx", "off")) {
      Candle utility::function_7c10ea82c1e305b8("vfx", "off");
      level.var_5969aa136b0589a3.var_a2b7729b78ef1ef2++;

      if(Candle.str_dir === level.var_5969aa136b0589a3.var_efa20c98cd837878[0].str_dir) {
        level.var_5969aa136b0589a3.var_efa20c98cd837878 = arrayremove(level.var_5969aa136b0589a3.var_efa20c98cd837878, Candle);
      }

      if(level.var_5969aa136b0589a3.var_a2b7729b78ef1ef2 == 4) {
        level.var_5969aa136b0589a3 notify(#"extinguished");

        if(!level.var_5969aa136b0589a3.var_efa20c98cd837878.size) {
          level utility::flag_set("candles");
          level utility::flag_set("rp_already_spawned");
          Relic = % "hash_5073e0f3120a904f";
          index = level.var_c4ffb30e278ebec8[Relic].portalindex;
          namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
          continue;
        }

        lights_off();
        level waittill(#"on_round_start");
        function_1450033ed3d8ba37();
        function_3a8ab5907195d76a();
      }
    }
  }
}

function function_bd198523a4a60caf(params) {
  if(level utility::flag("mangler_cannon") || !level utility::flag("rr_60_set")) {
    return;
  }

  params.torpedo endon(#"death");
  params.torpedo_owner endon(#"death");
  var_cfed68b2a2cacd4f = utility::getStruct("mars_portal_pos");

  while(true) {
    if(distancesquared(var_cfed68b2a2cacd4f.origin, params.torpedo.origin) <= 10000 && !isDefined(level.var_af10d433c30b14e9)) {
      level.var_af10d433c30b14e9 = 1;
      params.torpedo_owner thread function_93f2c20c3bd2d73c(params.torpedo);
    }

    wait 0.1;
  }
}

function function_5d031a8b3fa6cb3f(params) {
  if(level utility::flag("mangler_cannon") || !level utility::flag("rr_60_set")) {
    return;
  }

  if(isDefined(self.var_633fc819494a843f)) {
    a_zombies = getaiarrayinradius(params.origin, 100, "team_two_hundred");

    for(i = 0; i < a_zombies.size; i++) {
      if(issubstr(a_zombies[i].subclass, "zombie_base")) {
        a_zombies[i] kill(params.origin, self);

        if(!level utility::flag("mangler_cannon")) {
          level utility::flag_set("mangler_cannon");
          level utility::flag_set("rp_already_spawned");
          Relic = % "hash_5a6c4616b6e7c93e";
          index = level.var_c4ffb30e278ebec8[Relic].portalindex;
          namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
        }
      }

      waitframe();
    }
  }

  self.var_633fc819494a843f = undefined;
}

function function_93f2c20c3bd2d73c(torpedo) {
  self notify(#"hash_81ecfcdee3d33a9");
  self endon(#"hash_81ecfcdee3d33a9");
  self endon(#"death_or_disconnect");
  torpedo delete();
  wait 20;
  zone = zone_manager::function_90e5c3e2272b0130(self.origin);

  if(zone.zone_name == "zone_orrery_lower" || zone.zone_name == "zone_orrery" || zone.zone_name == "zone_orrery_upper_floor" || zone.zone_name == "zone_orrery_close_to_courtyard") {
    self.var_633fc819494a843f = 1;
    var_f59f629951d5c376 = utility::getStruct("cannon_source");
    torpedo_pos = var_f59f629951d5c376.origin;
    launch_direction = vectorNormalize(self.origin - var_f59f629951d5c376.origin);
    target = self;
    target_pos = self.origin + (0, 0, 40);
    detonationdist = 24;
    velocity = 700;
    moveintervaltime = 0.1;
    maxrange = 1500;
    var_f4b133aee924c98a = 20;
    torpedoradius = 60;
    blastradius = 100;
    var_563b2433865c9509 = 200;
    var_5618163386362e87 = 500;
    var_19c5437e89b71a4f = 1000;
    stun_elites = 1;
    var_deed69668835b4ea = 1;
    var_77f0ce30fc0a0636 = 1;
    manglercannon_torpedo::mangler_cannon_shoot_torpedo(torpedo_pos, launch_direction, target, target_pos, detonationdist, velocity, moveintervaltime, maxrange, var_f4b133aee924c98a, torpedoradius, blastradius, 1000, 1000, var_563b2433865c9509, var_5618163386362e87, var_19c5437e89b71a4f, stun_elites, var_deed69668835b4ea, var_77f0ce30fc0a0636, "t10_la_mangler_cannon_mp", "tag_origin_mangler_cannon_torpedo");
  }

  level.var_af10d433c30b14e9 = undefined;
}

function function_f7f8879b0284af5c(params) {
  level utility::flag_set("relic_challenge_active");
}

function function_1ddd99ce98d6dab8(params) {
  var_2cec3a304ac8ac34 = params.var_2cec3a304ac8ac34;
  level utility::flag_clear("relic_challenge_active");

  switch (var_2cec3a304ac8ac34) {
    case % "hash_4ad482a5c6749cc4":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "hash_26b2c58051238ef2":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "hash_6621215695339627":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "hash_15105deb10ab92fe":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "hash_5073e0f3120a904f":
      level utility::flag_clear("rp_already_spawned");
      break;
    case % "hash_5a6c4616b6e7c93e":
      level utility::flag_clear("rp_already_spawned");
      break;
    default:
      break;
  }
}

function function_f0455727c434a739() {
  foreach(player in level.players) {
    player playlocalsound("evt_relic_challenge_unlocked_mrpeeks_stinger");
  }

  iprintlnbold("<dev string:x41>");
}

function function_c6a858a2b2943227(str_endon) {
  level endon(#"game_ended", str_endon);
  self endon(#"death");

  while(true) {
    sphere(self.origin, 64, (1, 0, 0), 0, 1);
    wait 1;
  }
}

function function_722147ca0a41401d() {
  Relic = % "hash_4ad482a5c6749cc4";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
  Relic = % "hash_26b2c58051238ef2";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
  Relic = % "hash_6621215695339627";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
  Relic = % "hash_15105deb10ab92fe";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
  Relic = % "hash_5073e0f3120a904f";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
  Relic = % "hash_5a6c4616b6e7c93e";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
}