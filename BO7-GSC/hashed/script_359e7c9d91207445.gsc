/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_359e7c9d91207445.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\time_travel.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using script_3b6eb865087dc118;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_eb2390cd97be6a19;

function private autoexec __init__system__() {
  system::register(#"hash_17965b67cef6e218", undefined, undefined, &init);
}

function init() {
  if(!getdvarint(@ "hash_70ef86ad43e08120", 0) && !level.var_8a98c33a6b47db4a) {
    return;
  }

  if(game_utility::getgametype() == "zm_rb_r_mod_survival") {
    return;
  }

  if(!getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    level utility::flag_wait_or_timeout("cursed_mode_validation_set", 120);
  }

  if(!level.var_49d838013a096e6c && !getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    return;
  }

  if(!level.var_49d838013a096e6c && !getdvarint(@ "hash_307752bc7a505a1f", 0)) {
    return;
  }

  level utility::waittill_notify_or_timeout("relic_level_set", 15);
  level callback::add("on_round_start", &function_5aea60ff18d0f508);

  switch (level.var_7b4a8d359bf67f40) {
    case 0:
      function_487f9e5930842a56();
      logstring("[R_MOD] Mantis Relic EE's unlocked successfully, Tier 0");
      break;
    case 1:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      logstring("[R_MOD] Mantis Relic EE's unlocked successfully, Tier 1");
      break;
    case 2:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      function_162ad694402905d0();
      logstring("[R_MOD] Mantis Relic EE's unlocked successfully, Tier 2");
      break;
    case 3:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      function_162ad694402905d0();
      logstring("[R_MOD] Mantis Relic EE's unlocked successfully, Tier 3");
      break;
  }

  level._effect[#"hash_f035928178dab68c"] = loadfxasset("vfx_sat_gameplay_zm_cr_sc_trail_red");
  level._effect[#"zombie_impact"] = loadfxasset("vfx_sat_gameplay_zm_cr_sc_impact_red");
  level._effect[#"hash_74ca791dfa90abb"] = loadfxasset("vfx_t10_gameplay_zm_loot_trail_legendary");
  level._effect[#"hash_9730ce00b10db603"] = loadfxasset("vfx_sat_zm_mantis_rh_tb");
  level callback::add(#"hash_cc320162d769daec", &function_f7f8879b0284af5c);
  level callback::add(#"hash_1c0d5271eaecb02d", &function_1ddd99ce98d6dab8);
}

function function_f7f8879b0284af5c(params) {
  level utility::flag_set("relic_challenge_active");
}

function function_5aea60ff18d0f508(params) {
  round_number = params.roundnumber;

  if(round_number == 40) {
    function_9c595ed2d99d1855();
    level callback::remove("on_round_start", &function_5aea60ff18d0f508);
  }

  if(round_number >= 40 && zm_save::function_1dda3554974a999e()) {
    function_9c595ed2d99d1855();
    level callback::remove("on_round_start", &function_5aea60ff18d0f508);
  }
}

function function_1ddd99ce98d6dab8(params) {
  var_2cec3a304ac8ac34 = params.var_2cec3a304ac8ac34;
  level utility::flag_clear("relic_challenge_active");

  switch (var_2cec3a304ac8ac34) {
    case % "hash_5fd98af539578121":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "hash_349c69bd2c8f6c8e":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "hash_4f62ab03d511d66f":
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

  iprintlnbold("<dev string:x24>");
}

function function_487f9e5930842a56() {
  level.var_75bf2da38140da13 = 0;
  level callback::add("on_turned", &function_5fa2bc0256019094);
  level thread function_f2a6f8b334b98d5a();
}

function function_463fd72850c2f91b() {
  var_35e6808cb66974be = getEnt("ghc_td", "targetname");
  level.var_5f1d37d166a6b528 = utility::getStruct("cl_st");
  level.var_dd457299360ba346 = utility::getStruct("c_md");
  level.var_6a9f2c98e2864ab9 = utility::getStruct("cl_ld");
  level.var_a54368d8a875e7d4 = utility::getStruct("s_lc");
  level.var_64b4c2bb8eb81f63 = utility::getStruct("s_l_st");
  level.var_fc15d11ae4a829cd = utility::getStruct("tb_f");
  var_35e6808cb66974be thread function_4b280c807104e2ac();
  level.var_58a4da601dd05ca0 = spawnscriptable("zm_sat_cr_dirt", level.var_a54368d8a875e7d4.origin, level.var_a54368d8a875e7d4.angles);
  level.var_4246bd156b46ed76 = spawnscriptable("zm_sat_cr_dirt", level.var_fc15d11ae4a829cd.origin, level.var_fc15d11ae4a829cd.angles);
}

function function_162ad694402905d0() {
  level callback::add("mrp_appeared", &magicbox_used);
  var_7b3932ea9b26fbdf = utility::getStruct("fn_mb");
  var_171f68751d3f3f59 = utility::getStruct("pn_mb");
  level.var_f8e01a3e6c352dbd = spawnscriptable("zm_sat_cr_mb_burnt", var_7b3932ea9b26fbdf.origin, var_7b3932ea9b26fbdf.angles);
  level.var_95fc474b1a5731af = spawnscriptable("zm_sat_cr_mb", var_171f68751d3f3f59.origin, var_171f68751d3f3f59.angles);
  function_924ec9fff49632fe();
}

function function_9c595ed2d99d1855() {
  var_104813398f93fa7e = getEnt("g_tv", "targetname");
  var_104813398f93fa7e thread function_51a393fc78a1a250();
}

function function_5fa2bc0256019094(params) {
  timeline = namespace_45988aed0166403c::function_c81048da0a68bc6e();

  if(timeline.name != "past") {
    return;
  }

  if(self.subclass == "zombie_methone") {
    utility::waittill_notify_or_timeout("hound_petting", 45);

    if(self.var_6dab35a4bddd36f == 1) {
      var_502f7fbc83c06e0b = zm_round_spawning::function_45bd2c072cb4631a();

      if(var_502f7fbc83c06e0b.size <= 1) {
        level.var_75bf2da38140da13++;
        level callback::remove("on_turned", &function_5fa2bc0256019094);
        function_9cd3179dcd60f78a();
      }
    }
  }
}

function private function_f2a6f8b334b98d5a() {
  self notify(#"hash_fb2889fa2773fe0e");
  self endon(#"hash_fb2889fa2773fe0e");
  level utility::waittill_notify_and_time("dawg_pet", 0.5);
  timeline = namespace_45988aed0166403c::function_c81048da0a68bc6e();

  if(timeline.name != "future") {
    return;
  }

  level.var_75bf2da38140da13++;
  function_9cd3179dcd60f78a();
}

function function_9cd3179dcd60f78a() {
  if(level.var_75bf2da38140da13 == 2 && !level utility::flag("dog_portal_spawned")) {
    level thread function_f0455727c434a739();
    Relic = % "hash_5fd98af539578121";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
    level utility::flag_set("gp_already_spawned");
    level utility::flag_set("dog_portal_spawned");
  }
}

function function_4b280c807104e2ac() {
  self endon(#"death");

  while(isDefined(self)) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(eattacker)) {
      if(smeansofdeath == "MOD_EXPLOSION" || smeansofdeath == "MOD_GRENADE_SPLASH" && !level utility::flag("collar_spawned")) {
        level utility::flag_set("collar_spawned");
        level.COLLAR = utility::spawn_model("sat_zm_h_col", level.var_5f1d37d166a6b528.origin);
        level.COLLAR hudoutlineenable("outline_depth_orange");
        playFXOnTag(level._effect[#"hash_74ca791dfa90abb"], level.COLLAR, "tag_origin");
        waitframe();
        level.COLLAR utility::function_8001268940441423(level.var_5f1d37d166a6b528.origin, level.var_6a9f2c98e2864ab9.origin, level.var_dd457299360ba346.origin, 1.5, undefined, 1);
        stopFXOnTag(level._effect[#"hash_74ca791dfa90abb"], level.COLLAR, "tag_origin");
        playFXOnTag(level._effect[#"hash_9730ce00b10db603"], level.COLLAR, "tag_origin");
        level.COLLAR thread function_6a702464aa958016(1.5, 1, 1);
        level.var_5ddacc73202f970a = zm_quest::function_91f9590e98d57ff6(level.var_6a9f2c98e2864ab9.origin, &function_33eb8c4874328be9, &function_b60bef3622294d1d, "small");
      }
    }
  }
}

function function_b60bef3622294d1d(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_33eb8c4874328be9(player) {
  level endon(#"game_ended");
  playsoundatpos(level.COLLAR.origin, #"hash_8913f5c173c756c0");
  level.COLLAR delete();
  level.var_5ddacc73202f970a freescriptable();
  level utility::flag_set("collar_collected");
  player utility::ent_flag_set("collar_owner");
  level callback::add("on_turned", &function_52f68ff549179771);

  if(utility::percent_chance(50)) {
    overlord::playevent("twins_notso_1", level.players, 1);
  } else {
    overlord::playevent("twins_notso_2", level.players, 1);
  }

  level.var_21920135eb0f324b = utility::getStruct("hh_b");
}

function function_52f68ff549179771(params) {
  timeline = namespace_45988aed0166403c::function_c81048da0a68bc6e();

  if(timeline.name == "future") {
    return;
  }

  if(self.subclass == "zombie_methone" && params.attacker utility::ent_flag("collar_owner") && !level utility::flag("fluffy_turned")) {
    level utility::flag_set("fluffy_turned");
    function_823c45fac6251062();
    function_265d57ecf850b4ed();
  }
}

function function_823c45fac6251062() {
  namespace_659599414270bd0a::function_80623a2279a4d888();
  val::set(#"fluffy", "ignoreall", 1);
  val::set(#"fluffy", "ignoreme", 1);
  val::set(#"fluffy", "ignore_ai_collision", 1);
  val::set(#"fluffy", "disallow_knockdown", 1);
  val::set(#"fluffy", "disallow_stun", 1);
  val::set(#"fluffy", "disallow_slow", 1);
  val::set(#"fluffy", "damage", 0);
  val::set(#"fluffy", "death", 0);
  val::set(#"fluffy", "collide_with_ai_allies", 0);
  val::set(#"fluffy", "script_pushable_by_ai", 0);
  val::set(#"fluffy", "script_pushable", 0);
  val::set(#"fluffy", "ignore_cleanup", 1);
  utility::callsharedfunc(#"ai", #"hash_d1ade7b3c059cba9", "fluffy", 1);
  self function_7f8988ce63c1623d(0);
  self.var_923fd785fff9159b = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.var_772c1d46c61305f8 = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.no_powerups = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_4c6bafc08a0d4692 = 1;

  if(isDefined(self._blackboard)) {
    self._blackboard.var_ea5eb773cb969ee1 = 0;
    self._blackboard.var_1b77d9c7d397d112 = undefined;
  }

  foreach(effects in self.status_effects) {
    foreach(effect in effects) {
      effect.end_time = gettime();
    }
  }

  self function_54d3d4ceb3d0bc90();

  if(self.active_attractors.size > 0) {
    foreach(attractor in self.active_attractors) {
      zombie_attractor_manager::function_dcfb4c31f1d97cd2(attractor);
    }
  }
}

function function_e9ddfcde3bc36f85(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_526744f3baab7461(player) {
  level endon(#"game_ended");
  level.var_f9eb442fe53b74d freescriptable();
  playsoundatpos(level.var_8b26b532c1f78652.origin, #"hash_8913f5c173c756c0");
  level.var_8b26b532c1f78652 delete();
  wait 1;
  level.var_6a4650454c5238f3 kill();
  level utility::flag_set("ball_collected");
}

function function_265d57ecf850b4ed() {
  self function_9dd2ab67d1a87a77(0);
  self setbtgoalpos(2, level.var_21920135eb0f324b.origin);
  level.var_97980c2d6eb348c8 = utility::spawn_model("tag_origin", level.var_21920135eb0f324b.origin, level.var_21920135eb0f324b.angles);

  while(true) {
    dis = distancesquared(self.var_5e0be30a5816a64d, level.var_21920135eb0f324b.origin);

    sphere(level.var_21920135eb0f324b.origin, 15, (1, 0, 0), 0, 50);

    if(dis <= squared(5)) {
      level.var_58a4da601dd05ca0 setscriptablepartstate("fx", "dig");
      thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("dig", "hellhound_dig_complete", level.var_21920135eb0f324b.origin, level.var_21920135eb0f324b.angles, undefined);
      utility::function_32b24db3127bff40("digging", "digging_on");
      thread function_7ccf1e10d6fcd9c7(level.var_a54368d8a875e7d4, self);
      self waittill(#"hellhound_dig_complete");
      playFXOnTag(level._effect[#"hash_9730ce00b10db603"], level.var_8b26b532c1f78652, "tag_origin");
      utility::function_32b24db3127bff40("digging", "digging_off");
      level.var_58a4da601dd05ca0 setscriptablepartstate("fx", "off");
      self function_786bb6aa1b76c7ee("petting", 1);
      break;
    }

    wait 0.1;
  }
}

function function_7ccf1e10d6fcd9c7(struct, var_62f538f25aff1d94) {
  level.var_8b26b532c1f78652 = spawn("script_model", level.var_64b4c2bb8eb81f63.origin);
  level.var_8b26b532c1f78652.angles = level.var_64b4c2bb8eb81f63.angles;
  level.var_8b26b532c1f78652 setscale(1.3);
  level.var_8b26b532c1f78652 setModel("sat_zm_d_b");
  level.var_8b26b532c1f78652 hudoutlineenable("outline_depth_orange");
  level.var_8b26b532c1f78652 linkTo(var_62f538f25aff1d94, "j_tongue_5", (-1, 2.5, -2.15), (0, 0, 0));
  level.var_6a4650454c5238f3 = var_62f538f25aff1d94;
  wait 2;
  level.var_f9eb442fe53b74d = zm_quest::function_91f9590e98d57ff6(level.var_8b26b532c1f78652.origin, &function_526744f3baab7461, &function_e9ddfcde3bc36f85, "medium");
}

function function_51a393fc78a1a250() {
  self endon(#"death");

  while(self) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) && level utility::flag("ball_collected") && level utility::flag("collar_collected")) {
      if(ent.inlaststand && !level utility::flag("tomb_raised")) {
        level utility::flag_set("tomb_raised");
        level thread function_38c4a2e8b4437008(self);
        break;
      }
    }
  }
}

function function_38c4a2e8b4437008(var_104813398f93fa7e) {
  var_104813398f93fa7e delete();
  level.var_4bcc18652ab67c94 = utility::getStruct("tb_st");
  level.var_fc15d11ae4a829cd = utility::getStruct("tb_f");
  level.var_4246bd156b46ed76 setscriptablepartstate("fx", "on");
  var_58360e7f9a6bb728 = utility::spawn_model("sat_zm_tb_cm", level.var_4bcc18652ab67c94.origin);
  var_58360e7f9a6bb728 rotateTo(level.var_fc15d11ae4a829cd.angles, 0.1);
  var_58360e7f9a6bb728 moveTo(level.var_fc15d11ae4a829cd.origin, 5, 1);
  wait 2;
  level.var_4246bd156b46ed76 freescriptable();
  level.var_2ef2c63ed7b74edf = zm_quest::function_91f9590e98d57ff6(level.var_fc15d11ae4a829cd.origin, &function_f1707155058f3e4c, &function_38c0ab2163d19628, "small");
}

function function_38c0ab2163d19628(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_f1707155058f3e4c(player) {
  level endon(#"game_ended");
  level.var_2ef2c63ed7b74edf freescriptable();
  var_af303c74703b246d = utility::getStruct("b_pl");
  var_f552adf629937039 = utility::getStruct("c_pl");
  utility::spawn_model("sat_zm_d_b", var_af303c74703b246d.origin, var_af303c74703b246d.angles);
  utility::spawn_model("sat_zm_h_col", var_f552adf629937039.origin, var_f552adf629937039.angles);
  function_f989e8a825ef70e9();
}

function function_f989e8a825ef70e9() {
  level thread function_f0455727c434a739();
  Relic = % "hash_349c69bd2c8f6c8e";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
  level utility::flag_set("yp_already_spawned");
  level utility::flag_set("tomb_portal_spawned");
}

function private function_6a702464aa958016(bobspeed, var_72aed9155bce2622, var_d48e0d459055ebb1) {
  self endon(#"death");
  level endon(#"game_ended");
  self movez(5, 0.1);
  self waittill(#"movedone");
  move_dir = 1;
  var_fa4972d870c3e4ba = bobspeed * 0.25;

  while(isDefined(self)) {
    self movez(7 * move_dir, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    self waittill(#"movedone");
    move_dir *= -1;
  }
}

function magicbox_used(params) {
  level.magicbox = params.var_349a0723ed9ac19c;
  level.var_134f2718fee99021 = params.var_b76d7e40e851276e;
  function_e2ced7e5f3fb71f5(level.magicbox, level.var_134f2718fee99021);
}

function function_e2ced7e5f3fb71f5(box, var_b76d7e40e851276e) {
  level endon(#"game_ended");
  timeline = namespace_45988aed0166403c::function_c81048da0a68bc6e();

  if(timeline.name == "future" && level utility::flag("future_peeks_collected")) {
    return;
  }

  if(timeline.name == "past" && level utility::flag("past_peeks_collected")) {
    return;
  }

  if(level utility::flag("past_peeks_collected") && level utility::flag("future_peeks_collected")) {
    level callback::remove("mrp_appeared", &magicbox_used);
    return;
  }

  while(var_b76d7e40e851276e) {
    var_be95a5b22ecbbe0d = getplayersinradius(box.origin, 500, undefined, 1);

    foreach(player in var_be95a5b22ecbbe0d) {
      if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_paris_favor")) {
        continue;
      }

      player.var_a8e5d12ea2d63c16 = &function_d89fd1eb9decfe90;
      player.var_80c1277513dbdb66 = 1;
    }

    foreach(player in level.players) {
      if(!player.var_80c1277513dbdb66) {
        player.var_a8e5d12ea2d63c16 = undefined;
      }

      player.var_80c1277513dbdb66 = 0;
    }

    waitframe();
  }

  foreach(player in level.players) {
    player.var_80c1277513dbdb66 = 0;
    player.var_a8e5d12ea2d63c16 = undefined;
  }
}

function function_eb060d754ae0f5ee(params) {
  if(level.var_b76d7e40e851276e) {
    self.var_a8e5d12ea2d63c16 = &function_d89fd1eb9decfe90;
  }
}

function private function_d89fd1eb9decfe90(var_14b6c53c0e75e7e6) {
  if(!var_14b6c53c0e75e7e6) {
    return;
  }

  self.var_a8e5d12ea2d63c16 = undefined;
  var_f69849d5a547cb4a = var_14b6c53c0e75e7e6.origin;
  v_angles = var_14b6c53c0e75e7e6.angles;
  var_14b6c53c0e75e7e6 setscriptablepartstate("animation", "idle_to_attack");
  var_14b6c53c0e75e7e6 setscriptablepartstate("particle", "attack");
  targetpos = level.var_b76d7e40e851276e.origin;
  var_929d0623891294a1 = distance2dsquared(targetpos, var_14b6c53c0e75e7e6.origin);
  attacktime = var_929d0623891294a1 / 360000;
  attacktime *= attacktime;
  attacktime = clamp(attacktime, 0.2, 2);
  var_9f11e6ceea53353d = attacktime + 0.15;
  launchorigin = var_14b6c53c0e75e7e6.origin;
  rotatetoangle = vectortoangles(targetpos - var_14b6c53c0e75e7e6.origin);
  rotatetoangle = (rotatetoangle[0] + 45, rotatetoangle[1], rotatetoangle[2]);

  for(i = 0; i < 2; i++) {
    playsoundatpos(var_14b6c53c0e75e7e6.origin, "eqp_fug_mary_paris_mrpeeks_dash");
    var_14b6c53c0e75e7e6 rotateTo(rotatetoangle, 0.3, 0.1);
    var_14b6c53c0e75e7e6 moveTo(targetpos, attacktime, 0.2);
    wait var_9f11e6ceea53353d;

    if(i == 1) {
      level.var_215b0c1d0a1d9560 = utility::spawn_model(level.var_b76d7e40e851276e.model, level.var_b76d7e40e851276e.origin, level.var_b76d7e40e851276e.angles);
      waitframe();

      if(level.var_215b0c1d0a1d9560) {
        level.var_215b0c1d0a1d9560 linkTo(var_14b6c53c0e75e7e6, "tag_origin", (0, 0, 50), (0, 0, 0));

        foreach(player in level.players) {
          level.var_b76d7e40e851276e hidefromplayer(player);
        }
      }
    }

    var_14b6c53c0e75e7e6 setscriptablepartstate("animation", "attack_to_idle");
    var_14b6c53c0e75e7e6 rotateTo(v_angles, 0.3, 0.1);
    var_14b6c53c0e75e7e6 moveTo(var_f69849d5a547cb4a, attacktime, 0.2);
    wait var_9f11e6ceea53353d;

    if(level.var_215b0c1d0a1d9560) {
      level.var_215b0c1d0a1d9560 unlink();
      level thread function_f97bf4aab9d3e479(level.var_215b0c1d0a1d9560, var_14b6c53c0e75e7e6);
    }
  }
}

function function_f97bf4aab9d3e479(var_b76d7e40e851276e, var_6f4618584f6e4079) {
  level endon(#"game_ended");
  var_3e3a31cf1e363aa4 = var_6f4618584f6e4079.origin;
  var_b5a2c70fcc55acf1 = spawnscriptable("zm_sat_cr_mrp_pop", var_6f4618584f6e4079.origin, var_6f4618584f6e4079.angles);

  while(var_6f4618584f6e4079) {
    var_b76d7e40e851276e rotateYaw(360, 0.25);
    waitframe();
  }

  if(var_b5a2c70fcc55acf1) {
    var_b5a2c70fcc55acf1 setscriptablepartstate("vfx", "on");
  }

  var_f593d75f3d29112c = utility::drop_to_ground(var_3e3a31cf1e363aa4);
  var_b76d7e40e851276e moveTo(var_f593d75f3d29112c + (0, 0, 15), 0.25);
  level.var_1fe4f850be155459 = zm_quest::function_91f9590e98d57ff6(var_b76d7e40e851276e.origin, &function_1fe4f850be155459, &function_5521eb4548efbc72, "small");
}

function function_1fe4f850be155459(player) {
  if(level.var_1fe4f850be155459) {
    level.var_1fe4f850be155459 freescriptable();
  }

  if(level.var_215b0c1d0a1d9560) {
    level.var_215b0c1d0a1d9560 delete();
  }

  timeline = namespace_45988aed0166403c::function_c81048da0a68bc6e();

  if(timeline.name == "future") {
    level utility::flag_set("future_peeks_collected");
  }

  if(timeline.name == "past") {
    level utility::flag_set("past_peeks_collected");
  }
}

function function_5521eb4548efbc72(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_924ec9fff49632fe() {
  level.var_c03b1e2b31b749e8 = zm_quest::function_91f9590e98d57ff6(level.var_f8e01a3e6c352dbd.origin, &function_a784f8bc529f608c, &function_485ef08fbc1e3653, "small");
  level.var_63f21429b4669816 = zm_quest::function_91f9590e98d57ff6(level.var_95fc474b1a5731af.origin, &function_dac0a8b40105cafe, &function_485ef08fbc1e3653, "small");
}

function function_485ef08fbc1e3653(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_a784f8bc529f608c(player) {
  if(level utility::flag("past_peeks_collected")) {
    level.var_c03b1e2b31b749e8 freescriptable();
    var_78de1c7c1da1a51 = utility::getStruct("fn_mb_mrp");
    level.var_fb6bc4d59996a142 = utility::spawn_model("wm_ob_mrp", var_78de1c7c1da1a51.origin, var_78de1c7c1da1a51.angles);
    level utility::flag_set("fmp_set");
    function_af6216f92fbef87d();
  }
}

function function_dac0a8b40105cafe(player) {
  if(level utility::flag("future_peeks_collected")) {
    level.var_63f21429b4669816 freescriptable();
    var_af2a480f82c5d257 = utility::getStruct("pn_mb_mrp");
    level.var_4f7daa235921d3d9 = utility::spawn_model("wm_ob_mrp", var_af2a480f82c5d257.origin, var_af2a480f82c5d257.angles);
    level utility::flag_set("pmp_set");
    function_af6216f92fbef87d();
  }
}

function function_af6216f92fbef87d() {
  if(level utility::flag("fmp_set") && level utility::flag("pmp_set")) {
    level callback::add("on_round_start", &function_ef3b132886a20ad9);
  }
}

function function_ef3b132886a20ad9(params) {
  round_number = params.roundnumber;
  timeline = namespace_45988aed0166403c::function_c81048da0a68bc6e();

  if(round_number >= 60 && !level utility::flag("weapon_spawned")) {
    level utility::flag_set("weapon_spawned");
    level callback::add(#"hash_73183322369e0f9c", &function_3ad03166e0349ec4);

    if(timeline.name == "future") {
      level.var_4f7daa235921d3d9 delete();
      level.var_95fc474b1a5731af setscriptablepartstate("door", "open");
      level.var_95fc474b1a5731af setscriptablepartstate("vfx", "on");
      level.var_95fc474b1a5731af setscriptablepartstate("flag", "up");
      level.var_18805b5df2cf1fa8 = utility::getStruct("pn_k");
      var_8a61d4195b4b6e64 = getscriptbundle("itemspawnentry:zm_sat_item_weapon_me_knife_ultra_quest");
      spawnoptions = common_item::function_bc5ff2958b71a708(level.var_18805b5df2cf1fa8.origin, level.var_18805b5df2cf1fa8.angles);
      spawnoptions.var_fd47e835523b473f = 1;
      spawnoptions.critical = 1;
      var_e9466b2243af41c = item_weapon::function_b960bc85ea91de14(var_8a61d4195b4b6e64, spawnoptions);
      var_e9466b2243af41c.var_2a27dc5facdab653 = 1;
      var_e9466b2243af41c.struct = level.var_18805b5df2cf1fa8;
      var_e9466b2243af41c.var_3546f709e76066ce = level.var_95fc474b1a5731af;
      var_e9466b2243af41c.var_56ab385d7c53156b = 1;
      level.var_2a27dc5facdab653 = var_e9466b2243af41c;
      level callback::add("timetravel_done", &function_1d9d8c9d5fbf841b);
      level callback::remove("on_round_start", &function_ef3b132886a20ad9);
    }

    if(timeline.name == "past") {
      level.var_fb6bc4d59996a142 delete();
      level.var_f8e01a3e6c352dbd setscriptablepartstate("door", "open");
      level.var_f8e01a3e6c352dbd setscriptablepartstate("vfx", "on");
      level.var_f8e01a3e6c352dbd setscriptablepartstate("flag", "up");
      level.var_98e7df2b13a4c623 = utility::getStruct("fn_k");
      var_8a61d4195b4b6e64 = getscriptbundle("itemspawnentry:zm_sat_item_weapon_me_knife_ultra_quest");
      spawnoptions = common_item::function_bc5ff2958b71a708(level.var_98e7df2b13a4c623.origin, level.var_98e7df2b13a4c623.angles);
      spawnoptions.var_fd47e835523b473f = 1;
      spawnoptions.critical = 1;
      var_e9466b2243af41c = item_weapon::function_b960bc85ea91de14(var_8a61d4195b4b6e64, spawnoptions);
      var_e9466b2243af41c.var_2a27dc5facdab653 = 1;
      var_e9466b2243af41c.struct = level.var_98e7df2b13a4c623;
      var_e9466b2243af41c.var_3546f709e76066ce = level.var_f8e01a3e6c352dbd;
      level.var_2a27dc5facdab653 = var_e9466b2243af41c;
      level callback::add("timetravel_done", &function_1d9d8c9d5fbf841b);
      level callback::remove("on_round_start", &function_ef3b132886a20ad9);
    }
  }
}

function function_3ad03166e0349ec4(params) {
  knife = params.item;
  struct = knife.origin;
  var_3546f709e76066ce = knife.var_3546f709e76066ce;

  if(params.item == level.var_2a27dc5facdab653 && !level utility::flag("knife_pickedup")) {
    level utility::flag_set("knife_pickedup");
    timeline = namespace_45988aed0166403c::function_c81048da0a68bc6e();
    self.var_2a27dc5facdab653 = 1;
    level.var_2a27dc5facdab653 = params.item.weaponobj;
    function_7f0f8dacc7c86563(timeline, struct, var_3546f709e76066ce);
    level callback::add(#"player_item_drop", &knife_drop);
    return;
  }

  if(params.item.var_2a27dc5facdab653 && level utility::flag("knife_pickedup")) {
    self.var_2a27dc5facdab653 = 1;
    level callback::add(#"player_item_drop", &knife_drop);
  }
}

function knife_drop(params) {
  if(self.var_2a27dc5facdab653 && params.weaponobj.ismelee) {
    self.var_2a27dc5facdab653 = 0;
    params.item.var_2a27dc5facdab653 = 1;
    level callback::remove(#"player_item_drop", &knife_drop);
  }
}

function function_7f0f8dacc7c86563(timeline, struct, var_3546f709e76066ce) {
  if(timeline.name == "past") {
    var_d75033f34db4981e = utility::getStructArray("zone_culdesac_3_p", "target");
    var_eda1a9fb707dc5c = var_d75033f34db4981e[1];
  }

  if(timeline.name == "future") {
    var_d75033f34db4981e = utility::getStructArray("zone_culdesac_3_f", "target");
    var_eda1a9fb707dc5c = var_d75033f34db4981e[3];
  }

  round_number = zm_round_logic::function_c00961f92fc28240();

  if(!level utility::flag("mimic_spawned")) {
    level utility::flag_set("mimic_spawned");
    Mimic = agent_manager::spawn_agent("zombie_mimic_emp", var_eda1a9fb707dc5c.origin, (0, 0, 0), "team_two_hundred");
    waitframe();

    if(Mimic) {
      Mimic setscriptablepartstate("mouth", "mouth_red");
    }

    struct_params = spawnStruct();
    struct_params.var_3546f709e76066ce = var_3546f709e76066ce;
    struct_params.struct = struct;
    struct_params.timeline = timeline;

    if(!level callback::exists("on_zombie_ai_killed", &function_c7cc0d848a893687, struct_params)) {
      level callback::add("on_zombie_ai_killed", &function_c7cc0d848a893687, struct_params);
    }

    if(!level callback::exists("timetravel_done", &function_822b5642b4c4993d)) {
      level callback::add("timetravel_done", &function_822b5642b4c4993d);
    }

    if(isDefined(Mimic)) {
      Mimic.var_eefa301859152d7e = 1;
      Mimic.no_powerups = 1;
      Mimic zombie_utils::function_b9f07a39b299f9d6(round_number);
      Mimic.ignore_enemy_count = 1;
      Mimic.var_a13bed1ac47e1b2c = 1;
      Mimic.var_33d9fb83f023e633 = 1;

      if(isDefined(var_eda1a9fb707dc5c.script_animation)) {
        Mimic thread zone_spawner::function_ce10e453e7f7bb8e(var_eda1a9fb707dc5c.zone);
      }

      level.var_46d92b16c522612d = Mimic;
    }
  }
}

function function_1d9d8c9d5fbf841b(params) {
  timeline = namespace_45988aed0166403c::function_c81048da0a68bc6e();

  if(level utility::flag("weapon_spawned")) {
    if(timeline.name == "future") {
      if(level.var_4f7daa235921d3d9) {
        level.var_4f7daa235921d3d9 delete();
        level.var_95fc474b1a5731af setscriptablepartstate("flag", "up");
        level.var_95fc474b1a5731af setscriptablepartstate("door", "open");
        level.var_95fc474b1a5731af setscriptablepartstate("vfx", "on");
        level.var_18805b5df2cf1fa8 = utility::getStruct("pn_k");
        level callback::remove("timetravel_done", &function_1d9d8c9d5fbf841b);
      }
    }

    if(timeline.name == "past") {
      if(level.var_fb6bc4d59996a142) {
        level.var_f8e01a3e6c352dbd setscriptablepartstate("flag", "up");
        level.var_f8e01a3e6c352dbd setscriptablepartstate("door", "open");
        level.var_f8e01a3e6c352dbd setscriptablepartstate("vfx", "on");
        level.var_fb6bc4d59996a142 delete();
        level.var_98e7df2b13a4c623 = utility::getStruct("fn_k");
        level callback::remove("timetravel_done", &function_1d9d8c9d5fbf841b);
      }
    }
  }
}

function function_822b5642b4c4993d(params) {
  if(level.var_46d92b16c522612d) {
    level.var_46d92b16c522612d kill();
  }
}

function function_c7cc0d848a893687(params, struct_params) {
  if(self.subclass == "zombie_mimic_emp" && self.var_eefa301859152d7e) {
    if(isPlayer(params.eattacker) && params.eattacker.var_2a27dc5facdab653) {
      if(params.smeansofdeath == "MOD_MELEE" && params.objweapon.basename == "sat_me_knife_mp") {
        level callback::remove("on_zombie_ai_killed", &function_c7cc0d848a893687, struct_params);
        charge_fx(self getcentroid(), struct_params.struct);
        level.var_f8e01a3e6c352dbd setscriptablepartstate("vfx", "despawn");
        level.var_95fc474b1a5731af setscriptablepartstate("vfx", "despawn");
        level.var_f8e01a3e6c352dbd setscriptablepartstate("door", "closed");
        level.var_95fc474b1a5731af setscriptablepartstate("door", "closed");
        level.var_f8e01a3e6c352dbd setscriptablepartstate("flag", "down");
        level.var_95fc474b1a5731af setscriptablepartstate("flag", "down");
        function_f94fd9d84e73685e();
        level.var_46d92b16c522612d = undefined;

        if(!level callback::exists("on_round_start", &function_12f2821da468fdc)) {
          level callback::remove("on_round_start", &function_12f2821da468fdc);
        }

        return;
      }
    }

    level.fail_round = zm_round_logic::function_c00961f92fc28240();
    level.var_2e4ffe5ac236269c = struct_params.timeline;

    if(!level callback::exists("on_round_start", &function_12f2821da468fdc)) {
      level callback::add("on_round_start", &function_12f2821da468fdc);
    }

    level utility::flag_clear("mimic_spawned");
    level.var_46d92b16c522612d = undefined;
  }
}

function charge_fx(v_start, v_end) {
  var_e91f73c41c7d1c26 = utility::spawn_model("tag_origin", v_start);
  var_ea4390d6e94b544 = utility::spawn_model("tag_origin", v_end);
  playFXOnTag(level._effect[#"hash_f035928178dab68c"], var_e91f73c41c7d1c26, "tag_origin");
  n_time = distance2d(v_start, v_end) / 200;
  var_e91f73c41c7d1c26 utility::function_8001268940441423(v_start, v_end, v_start + (0, 0, 48), n_time, 0, 1);
  playFXOnTag(level._effect[#"zombie_impact"], var_ea4390d6e94b544, "tag_origin");
  var_e91f73c41c7d1c26 delete();
}

function function_12f2821da468fdc(params) {
  round_number = zm_round_logic::function_c00961f92fc28240();
  timeline = namespace_45988aed0166403c::function_c81048da0a68bc6e();

  if(timeline != level.var_2e4ffe5ac236269c) {
    if(round_number > level.fail_round) {
      switch (timeline.name) {
        case #"hash_c72ecd84b20c267d":
          function_7f0f8dacc7c86563(timeline, level.var_18805b5df2cf1fa8.origin, level.var_95fc474b1a5731af);
          break;
        case #"hash_af2e8fb2786941f6":
          function_7f0f8dacc7c86563(timeline, level.var_98e7df2b13a4c623.origin, level.var_f8e01a3e6c352dbd);
          break;
      }
    }
  }
}

function function_f94fd9d84e73685e() {
  level thread function_f0455727c434a739();
  Relic = % "hash_4f62ab03d511d66f";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
  level.var_f8e01a3e6c352dbd setscriptablepartstate("vfx", "off");
  level.var_95fc474b1a5731af setscriptablepartstate("vfx", "off");
  level.var_f8e01a3e6c352dbd setscriptablepartstate("door", "off");
  level.var_95fc474b1a5731af setscriptablepartstate("door", "off");
  level.var_f8e01a3e6c352dbd setscriptablepartstate("flag", "down");
  level.var_95fc474b1a5731af setscriptablepartstate("flag", "start");
  level utility::flag_set("rp_already_spawned");
}