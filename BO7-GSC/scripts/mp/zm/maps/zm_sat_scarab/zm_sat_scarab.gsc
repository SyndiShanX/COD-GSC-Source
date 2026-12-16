/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab.gsc
**************************************************************/

#using script_16ea1b94f0f381b3;
#using script_1dcff6bbe8de311c;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using script_208a12cbcccbfa63;
#using script_2b352aad1f80b92;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_lighting.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_audio.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\perk_machines.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rb.gsc;
#using script_5cd64c17cc1b885e;
#using scripts\mp\zm\systems\zm_round_accelerant.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_fx.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\outofbounds;

#namespace zm_sat_scarab;

function main() {
  namespace_8a8adad94110d5e9::main();
  namespace_4bd7ea240277214e::main();
  namespace_b3c5da2c7e039cea::main();
  namespace_93aa2e7de9b0da90::main();
  load::main();
  compass::setupminimap("compass_map_zm_sat_scarab");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.ttlos_suppressasserts = 1;
  level.var_1d3d915cc555bf38["specialty_quickrevive"] = 1;
  level thread namespace_b390d82c7dc91370::init();

  if(getdvarint(@ "hash_dc3f816c71d724e4") != 1) {
    level thread zm_round_spawning::function_c134fd55f45903e6(%"hash_68de84f921eed684", 1);
  } else {
    level thread zm_round_spawning::function_c134fd55f45903e6(%"hash_6893b01e710ce40", 1);
  }

  namespace_34fc1661493f2405::function_1dd836bc3f4db1e6("specialty_deadshot");
  level.var_7a5a3a48204781da = &function_1c130341719e29f8;
  level callback::add("zone_changed", &function_50102e6d6b9832c9);
  level.var_82a2ecb4e88e12b = 1;
  level.var_e04fc4037b04adbd = 1;

  if(!isDefined(level.kill_border_triggers)) {
    level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  }

  level.var_c8456aef09c0fa08 = 400;
  level.var_4798e0076da78416 = ["hellstorm_missile", "chopper_door_gunner", "toma_strike", "dawg"];
  level.var_82608d37301e46de = ["zone_boss_arena_oubliette_1", "zone_boss_arena_oubliette_2", "zone_boss_arena_oubliette_3", "zone_boss_arena_oubliette_4", "zone_boss_arena_ff", "zone_nexus_interior_core", "zone_ne_temple_exterior_steps", "zone_ne_temple_courtyard", "zone_ne_temple_westwing_exterior", "zone_ne_temple_eastwing_exterior", "zone_ne_temple_mainhall", "zone_ne_temple_finalroom", "zone_ne_temple_westwing", "zone_ne_temple_eastwing", "zone_ne_temple_sideroom", "zone_nw_temple_entrance", "zone_nw_temple_finalroom", "zone_nw_temple_mainhall", "zone_safehouse_interior_upper", "zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_se_temple_entrance", "zone_se_temple_finalroom", "zone_se_temple_mainhall_north", "zone_se_temple_mainhall_south", "zone_blackroom", "zone_sw_temple_finalroom", "zone_sw_temple_secret_space", "zone_sw_temple_sideroom", "zone_sw_temple_sideroom_landing", "zone_sw_temple_sideroom_upper"];
  utility::registersharedfunc(#"hash_d6a81aba98b43cdc", #"hash_81eb587ae514df01", &function_5a94f8cb8437b7e6);
  utility::registersharedfunc(#"zombie_loom", #"hash_46c84f4e79aa1b36", &function_2b8e74824a88e80f);
  level thread function_c1912832a74a5586();
  level thread function_ab6bd42293063986();
  level thread namespace_9f30f5390242b251::function_84fea488c9cd2064();
  level thread function_2b5bf82c690c1e27();
  level function_a9981dab922ea2ef();
  level function_a85bd760c2869d9d();
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"open_map", &function_24e70619111c7c13);

  foreach(subclass in level.var_ca22964f08eacf5c["hvt_large"]) {
    zone_spawner::function_3d210dfed7f384df(subclass, "zone_ne_temple_courtyard_balcony_east");
  }

  level.var_997e716c3f61f90 = 1;
  function_2b6d4c9fbff47215();
  level thread function_d09a9cc575b27e10();
  level thread function_e15850c45bf9bc74();
  level thread function_18d7a0868d0f3dc0();

  if(!getdvarint(@ "hash_133ef07dad4cf03b", 0)) {
    level thread function_d98489584fc89a04();
  }

  scene::function_85b13b837056bc8b(&function_192948c6b590c2a3);
  level thread function_271531e778715fe3();
  createnavbadplacebybounds((-4711.52, 207.79, 1781.31), (128, 128, 64), (0, 0, 0));
}

function private function_271531e778715fe3() {
  utility::flag_wait("doorbuy_init_complete");

  foreach(s_doorbuy in level.a_s_doorbuys) {
    foreach(door in s_doorbuy.doors) {
      if(door.classname == "script_brushmodel" && isDefined(door.var_954ab25ca7274839)) {
        door.var_954ab25ca7274839 freescriptable();
      }
    }
  }
}

function function_192948c6b590c2a3() {
  players = scene::function_5fe163f439457bd0();

  foreach(player in players) {
    player function_5c764e554642cf04();
    player utility::function_7c10ea82c1e305b8("grappling_hook_speed_cam", "off");
  }
}

function private function_2b5bf82c690c1e27() {
  var_7ef1391f06292117 = getEntArray("bf_lift_tile", #targetname);

  foreach(tile in var_7ef1391f06292117) {
    tile hide();
  }
}

function private function_2b6d4c9fbff47215() {
  level.var_e3780a9cdac7c563 = getEntArray("trigger_multiple_fire", #classname);

  foreach(var_c19001eff54b07f5 in level.var_e3780a9cdac7c563) {
    if(!isDefined(var_c19001eff54b07f5)) {
      continue;
    }

    var_c19001eff54b07f5.var_deeec81603b3df0 = 3;

    if(isDefined(var_c19001eff54b07f5.script_damage)) {
      var_c19001eff54b07f5.var_deeec81603b3df0 = var_c19001eff54b07f5.script_damage;
    }

    trigger::makeenterexittrigger(var_c19001eff54b07f5, &function_f445ee64d94ada75, &function_50076a70efad500d, undefined, undefined, &function_ef78df1287ec9847);
  }
}

function function_14c2f6686d9e89d6(origin, radius, height) {
  var_c19001eff54b07f5 = spawn("trigger_radius", origin, 0, radius, height);
  var_c19001eff54b07f5.var_deeec81603b3df0 = 3;
  trigger::makeenterexittrigger(var_c19001eff54b07f5, &function_f445ee64d94ada75, &function_50076a70efad500d, undefined, undefined, &function_ef78df1287ec9847);
  level.var_e3780a9cdac7c563[level.var_e3780a9cdac7c563.size] = var_c19001eff54b07f5;
}

function private function_ef78df1287ec9847(var_9d268d24882ee166, var_c19001eff54b07f5) {
  if(var_c19001eff54b07f5.targetname == "nyxara_uncorrupted" && !utility::flag("nyxara_uncorrupted_fire_enabled")) {
    return true;
  }

  return !isPlayer(var_9d268d24882ee166);
}

function private function_f445ee64d94ada75(player, var_c19001eff54b07f5) {
  var_460a064d46638726 = var_c19001eff54b07f5 getentitynumber();

  if(!isDefined(player.var_f51c96694e9b207c)) {
    player.var_f51c96694e9b207c = [];
  }

  if(!isDefined(player.var_955ed084973dad50)) {
    player.var_955ed084973dad50 = [];
  }

  player.var_f51c96694e9b207c[var_460a064d46638726] = var_c19001eff54b07f5.var_deeec81603b3df0;
  player.var_955ed084973dad50[var_460a064d46638726] = gettime() + 500;

  if(!isDefined(player.var_960924ae2ec5f66f)) {
    player.var_960924ae2ec5f66f = 0;
  }

  player.var_960924ae2ec5f66f++;
  player thread function_5d1f2b48e3f9875c();
}

function private function_50076a70efad500d(player, var_c19001eff54b07f5) {
  var_460a064d46638726 = var_c19001eff54b07f5 getentitynumber();

  if(isDefined(player.var_f51c96694e9b207c[var_460a064d46638726])) {
    player.var_f51c96694e9b207c[var_460a064d46638726] = undefined;
    player.var_955ed084973dad50[var_460a064d46638726] = undefined;

    if(player.var_960924ae2ec5f66f > 0) {
      player.var_960924ae2ec5f66f--;
    }
  }
}

function private function_5d1f2b48e3f9875c() {
  self notify(#"hash_ec2b274a78d7e72");
  self endon(#"hash_ec2b274a78d7e72");
  self endon(#"death", #"disconnect");

  while(self.var_960924ae2ec5f66f > 0) {
    wait 0.25;

    if(!isalive(self)) {
      return;
    }

    total_damage = 0;
    var_79384f9fc2c303c3 = gettime();

    foreach(var_460a064d46638726, damage in self.var_f51c96694e9b207c) {
      if(!isDefined(damage)) {
        continue;
      }

      if(isDefined(self.var_955ed084973dad50[var_460a064d46638726]) && var_79384f9fc2c303c3 < self.var_955ed084973dad50[var_460a064d46638726]) {
        continue;
      }

      total_damage += damage;
    }

    if(total_damage <= 0) {
      continue;
    }

    self dodamage(total_damage, self.origin, self, self, "MOD_FIRE");
  }
}

function private function_ab6bd42293063986() {
  level endon(#"game_ended");

  while(true) {
    var_e7edefffc3e9dfde = getEntArray("ground_drone_unit", #targetname);

    foreach(var_e1df2f98e05dadca in var_e7edefffc3e9dfde) {
      if(!isDefined(var_e1df2f98e05dadca)) {
        continue;
      }

      if(var_e1df2f98e05dadca.var_1588d2d74ee71a65) {
        continue;
      }

      var_e1df2f98e05dadca.var_1588d2d74ee71a65 = 1;
      var_e1df2f98e05dadca thread function_fea0345e814d8d2();
    }

    wait 0.25;
  }
}

function private function_fea0345e814d8d2() {
  self endon(#"death");
  level endon(#"game_ended");
  var_abc3d3d0bde3c822 = 0;

  while(true) {
    if(outofbounds::istouchingoobtrigger()) {
      self dodamage(self.health, self.origin);
      return;
    }

    if(self vehicle_isonground() && !ispointonnavmesh(self.origin, self)) {
      var_abc3d3d0bde3c822 += 0.1;

      if(var_abc3d3d0bde3c822 >= 3) {
        self dodamage(self.health, self.origin);
        return;
      }
    } else {
      var_abc3d3d0bde3c822 = 0;
    }

    wait 0.1;
  }
}

function function_5a94f8cb8437b7e6() {
  if(level utility::flag("power_on")) {
    return true;
  }

  return false;
}

function private function_2b8e74824a88e80f(dmgstruct) {
  if(!isDefined(dmgstruct)) {
    return;
  }

  if(!utility::callsharedfunc(#"hash_d25b94fffab7a80d", #"hash_6630991317bcc3af", dmgstruct)) {
    return;
  }

  dmgstruct.var_11e45b42fe0bdb00 = 1;
  dmgstruct.idamage = (self.var_2b5852f808241817 ?? dmgstruct.idamage) + 1;
  return dmgstruct.idamage;
}

function private function_c1912832a74a5586() {
  utility::flag_wait("doorbuy_init_complete");
  level.var_22c88164c67477ae = [];

  foreach(doorbuy in level.a_s_doorbuys) {
    doorbuy.var_870561c2bbbdb6b7 = 1;
    doorbuy.script_delete = 0;

    foreach(var_8e7a0ec3ea433545 in doorbuy.doors) {
      if(var_8e7a0ec3ea433545.script_noteworthy == "teleport_back_ent_trigger") {
        var_8e7a0ec3ea433545.var_29b8bf859c59528f = 1;
        continue;
      }

      if(var_8e7a0ec3ea433545.var_c582b88cb411c8fe) {
        level.var_22c88164c67477ae[level.var_22c88164c67477ae.size] = var_8e7a0ec3ea433545;
      }
    }
  }
}

function private function_24e70619111c7c13(params) {
  zm_utility::open_sesame();

  if(level.var_b23ac8fd1c2b70e6) {
    foreach(step in level.var_b23ac8fd1c2b70e6.steps) {
      if(!step.completed) {
        level zm_quest::function_e65609834444650c(step, 0);
      }
    }
  } else {
    level function_f5254734e22cd6cc();
  }

  var_c36117ffab455319 = params[0];

  if(var_c36117ffab455319 == "v") {
    level thread namespace_9972523f9872e5a4::function_596128becdf13eca();
    return;
  }

  if(var_c36117ffab455319 == "c") {
    level thread namespace_9972523f9872e5a4::function_15c042a972d1bd3c();
    return;
  }

  level thread namespace_9972523f9872e5a4::function_596128becdf13eca();
  level thread namespace_9972523f9872e5a4::function_15c042a972d1bd3c();
}

function private function_f5254734e22cd6cc() {
  var_41604c028f54cbea = getEntArray("doorbuy_door_nyxara_sideroom_1", #targetname);

  foreach(door in var_41604c028f54cbea) {
    door thread doorbuy::doorbuy_used(undefined, undefined, 1);
  }

  var_41604c028f54cbea = getEntArray("doorbuy_door_19", #targetname);

  foreach(door in var_41604c028f54cbea) {
    door thread doorbuy::doorbuy_used(undefined, undefined, 1);
  }

  var_41604c028f54cbea = getEntArray("doorbuy_door_17", #targetname);

  foreach(door in var_41604c028f54cbea) {
    door thread doorbuy::doorbuy_used(undefined, undefined, 1);
  }

  var_c26362df2b588bdb = getEntArray("me_pillar", #targetname);

  foreach(p in var_c26362df2b588bdb) {
    if(int(p.script_noteworthy) == 5) {
      pillar = p;
      break;
    }
  }

  var_ae6e5a10f90c3550 = getEnt("qo_pillar_platform_clip", #targetname);
  var_102002952a7f1925 = getEntArray("ri_pillar_cylinder", #targetname);
  var_3d12dd80b129b1cc = getEnt("sv_pillar_platform", #targetname);
  pillar.e_mover = utility::spawn_model("tag_origin", var_3d12dd80b129b1cc.origin, var_3d12dd80b129b1cc.angles);
  var_3d12dd80b129b1cc linkTo(pillar.e_mover, "tag_origin");
  origin_offset = pillar.origin - var_3d12dd80b129b1cc.origin;
  angles_offset = pillar.angles - var_3d12dd80b129b1cc.angles;
  pillar linkTo(pillar.e_mover, "tag_origin", origin_offset, angles_offset);

  foreach(cylinder in var_102002952a7f1925) {
    origin_offset = cylinder.origin - var_3d12dd80b129b1cc.origin;
    angles_offset = cylinder.angles - var_3d12dd80b129b1cc.angles;
    cylinder linkTo(pillar.e_mover, "tag_origin", origin_offset, angles_offset);
  }

  var_8b0c1d8a8ff1a6a0 = pillar.origin + (0, 0, -242);
  pillar.e_mover.origin = var_8b0c1d8a8ff1a6a0;
  waitframe();

  if(pillar.var_12aadf5d8bbfdafd) {
    destroynavobstacle(pillar.var_12aadf5d8bbfdafd);
  }

  var_ae6e5a10f90c3550 delete();
  pillar.e_mover delete();
}

function private function_d09a9cc575b27e10() {
  if(!getdvarint(@ "hash_1389eb7dad9f9d83", 0)) {
    level utility::flag_wait("scriptables_ready");
    level function_356e590c649b5f4a();
    return;
  }
}

function function_d98489584fc89a04() {
  level.var_9989f6984bfc467c = [];
  level.var_9989f6984bfc467c = getEntArray("zm_movplat_rh", #targetname);

  if(level.var_9989f6984bfc467c.size == 0) {
    return;
  }

  var_91bed5636f5f050d = getEntArray("m_pltfm_vlm_rh", "targetname");
  var_bc45d2d32752059 = getEntArray("movplat_rh_clip", "targetname");
  var_850a68fff4bebd40 = getEnt("movplat_rh_slipclip", "targetname");

  foreach(v in var_91bed5636f5f050d) {
    owner = function_b21056d585c710d(level.var_9989f6984bfc467c, v.origin, 9999);
    v enablelinkTo();
    v linkTo(owner);
    v.var_9fdd2673a48332d0 = owner;
    owner.var_9a9bc52c5e2db333 = v;
    owner.var_fd1c051943958fd3 = owner.origin + (0, 0, 10);
    owner.var_918464e0d5bece97 = owner.origin - (0, 0, 10);
  }

  foreach(clip in var_bc45d2d32752059) {
    owner = function_b21056d585c710d(level.var_9989f6984bfc467c, clip.origin, 9999);
    clip enablelinkTo();
    clip linkTo(owner);
    clip.var_9fdd2673a48332d0 = owner;
    owner.var_59f931d3a85c740f = clip;
    clip notsolid();
  }

  owner = function_b21056d585c710d(level.var_9989f6984bfc467c, var_850a68fff4bebd40.origin, 9999);
  var_850a68fff4bebd40 enablelinkTo();
  var_850a68fff4bebd40 linkTo(owner);
  var_850a68fff4bebd40.var_9fdd2673a48332d0 = owner;
  owner.var_954e28ef2b10ad82 = var_850a68fff4bebd40;
  var_850a68fff4bebd40 notsolid();

  foreach(platform in level.var_9989f6984bfc467c) {
    platform hide();
  }
}

function private function_356e590c649b5f4a() {
  level thread function_3c45f4b4587cda39();
  var_8c3647c076945ee = utility::getStruct("za_c", "targetname");

  if(!var_8c3647c076945ee) {
    return;
  }

  spawnscriptable(%"hash_7913bfcaf7cfe5e6", var_8c3647c076945ee.origin, var_8c3647c076945ee.angles);
  var_799ddcb6e880925d = utility::getStruct("nm_p", "targetname");
  level function_164546ffa7406fb0("nm_p");

  while(var_799ddcb6e880925d.target) {
    if(var_799ddcb6e880925d.target != "l_p_1") {
      level function_164546ffa7406fb0(var_799ddcb6e880925d.target);
    }

    var_799ddcb6e880925d = utility::getStruct(var_799ddcb6e880925d.target, "targetname");
  }

  level function_164546ffa7406fb0("l_p_1", 1);
  level function_164546ffa7406fb0("l_p_2", 1);
  level function_164546ffa7406fb0("l_p_3", 1);
  var_d7f1307ff21b944d = utility::getStructArray("n_v_s_d", "targetname");

  foreach(var_2d628147f7c01a20 in var_d7f1307ff21b944d) {
    var_16130d7f9fdbedc2 = spawnscriptable(%"hash_7092b5a45e034813", var_2d628147f7c01a20.origin, var_2d628147f7c01a20.angles);
    var_16130d7f9fdbedc2 setscriptablepartstate("body", var_2d628147f7c01a20.script_noteworthy);
  }

  var_befce8ecff3940ea = utility::getStruct("n_c_v", "targetname");
  var_ac215b2610c6fd24 = spawnscriptable(%"hash_1533a771a453d6bb", var_befce8ecff3940ea.origin, var_befce8ecff3940ea.angles);
  var_ac215b2610c6fd24.var_12aadf5d8bbfdafd = createnavobstaclebybounds(var_befce8ecff3940ea.origin, (25, 25, 100), var_befce8ecff3940ea.angles);
  var_29c017a8d2bb94d4 = utility::getStructArray("vn_r_s", "targetname");

  foreach(var_931d66662968d1a3 in var_29c017a8d2bb94d4) {
    spawnscriptable(%"hash_4e5646fa83248a1a", var_931d66662968d1a3.origin, var_931d66662968d1a3.angles);
    handle = spawnscriptable(%"hash_bb577fe849ca21a", var_931d66662968d1a3.origin, var_931d66662968d1a3.angles);
    handle setscriptablepartstate("body", "retract");
  }

  var_c62661ddd89d3f7e = utility::getStruct("bx_d_a", "targetname");
  Anvil = spawnscriptable(%"hash_7337169b493df71f", var_c62661ddd89d3f7e.origin, var_c62661ddd89d3f7e.angles);
  Anvil.var_12aadf5d8bbfdafd = createnavobstaclebybounds(Anvil.origin, (20, 35, 75), Anvil.angles);
  activateworldevent("we_lgt_ww_d_a");
  var_64f8410c1e2fd3a9 = utility::getStruct("kr_a_p_f_b", "targetname");
  spawnscriptable(%"hash_3ddda2b979eeff2e", var_64f8410c1e2fd3a9.origin, var_64f8410c1e2fd3a9.angles);
  var_e02c11d225752ef9 = utility::getStructArray("a_p_c", "targetname");

  foreach(var_9a9b4db57cc54afc in var_e02c11d225752ef9) {
    corpse = spawnscriptable(%"hash_5b9daca962addae6", var_9a9b4db57cc54afc.origin, var_9a9b4db57cc54afc.angles);
    corpse setscriptablepartstate("body", var_9a9b4db57cc54afc.script_noteworthy);
  }

  var_c26362df2b588bdb = getEntArray("me_pillar", #targetname);

  foreach(pillar in var_c26362df2b588bdb) {
    if(int(pillar.script_noteworthy) == 5) {
      pillar.var_12aadf5d8bbfdafd = createnavobstaclebybounds(pillar.origin, (40, 40, 120), pillar.angles);
    }
  }
}

function private function_3c45f4b4587cda39() {
  level utility::flag_wait("ammo_caches_initialized");
  level utility::flag_wait("zone_setup_finished");

  foreach(var_c1431bb87d1ae18f in level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
    ammo_cache = var_c1431bb87d1ae18f.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3;

    if(zone_manager::function_427ae6b3bc10b5ac(ammo_cache.origin, "zone_ne_temple_sideroom")) {
      ammo_cache utility::ent_flag_wait("minimap_floor_setup_complete");
      ammo_cache utility::function_7c10ea82c1e305b8("icon", "disable");
    }
  }
}

function private function_2713edefc4104cfe(var_9237be8dce424762) {
  switch (var_9237be8dce424762) {
    case 1:
      return 3.5;
    case 2:
      return 4;
    case 3:
      return 4;
    case 4:
      return 2.8;
    default:
      return 3.5;
  }
}

function private function_164546ffa7406fb0(targetname, var_704371ed09ad14dc = 0) {
  var_799ddcb6e880925d = utility::getStruct(targetname, "targetname");
  Prism = spawnscriptable(%"hash_1afbc4eea83ff1e1", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles);
  Prism.HOLDER = utility::spawn_model(%"hash_1c5bcc5b65c82ced", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles);
  Prism.HOLDER.Prism = Prism;
  base = spawnscriptable(%"hash_5a8be7c27edb65ca", var_799ddcb6e880925d.origin, var_799ddcb6e880925d.angles);
  base.Prism = Prism;
  Prism.base = base;
  Prism.var_b0c37265004d7765 = Prism.base.origin + anglesToForward(Prism.base.angles) * 17;
  Prism.var_15f69f103ace73b8 = 0;
  Prism.var_1b190e8b7a9cf15e = var_799ddcb6e880925d.angles;

  if(var_799ddcb6e880925d.target2) {
    Prism.var_ae1ce70a6b469c3d = utility::getStruct(var_799ddcb6e880925d.target2, "targetname").origin;
  }

  if(var_799ddcb6e880925d.script_noteworthy) {
    Prism.var_9023b89b428ee699 = int(var_799ddcb6e880925d.script_noteworthy);
  }

  tag_origin = Prism.HOLDER gettagorigin("j_paw");
  tag_angles = Prism.HOLDER gettagangles("j_paw");
  var_31ce0e5f4372e7b8 = rotatevectorinverted(tag_origin - Prism.HOLDER.origin, Prism.HOLDER.angles);
  var_53f9b12fa8ce1fd2 = combineanglesinverted(Prism.HOLDER.angles, tag_angles);
  Prism utility::scriptable_setparententity(Prism.HOLDER, var_31ce0e5f4372e7b8, var_53f9b12fa8ce1fd2);

  if(var_704371ed09ad14dc) {
    Prism setscriptablepartstate("body", "hide");
    Prism.HOLDER scriptmodelplayanim("sat_fxanim_zm_prism_open");
  } else {
    Prism.HOLDER scriptmodelplayanim("sat_fxanim_zm_prism_closed");
  }

  return Prism;
}

function private function_1c130341719e29f8(streakitem, slotnumber) {
  if(isDefined(self.var_b43d27527f482c08) && arraycontains(level.var_4798e0076da78416, streakitem.streakname)) {
    return 0;
  }

  if(isDefined(self.var_163ee79762bc0a64) && arraycontains(level.var_14f114e0c14850f8, streakitem.streakname)) {
    return 0;
  }

  if(streakitem.streakname == "remote_turret" && self.var_b849f592d8c6bc4a) {
    return 0;
  }

  return 1;
}

function private function_50102e6d6b9832c9(params) {
  if(isDefined(params.zone_struct)) {
    if(arraycontains(level.var_82608d37301e46de, params.zone_struct.script_zone_name)) {
      self.var_b43d27527f482c08 = 1;
      return;
    }

    self.var_b43d27527f482c08 = undefined;
  }
}

function function_e15850c45bf9bc74() {
  var_deb694e00c116016 = getEnt("song_ee_clip", "script_noteworthy");

  if(!getdvarint(@ "hash_1389eb7dad9f9d83", 0)) {
    if(var_deb694e00c116016) {
      var_deb694e00c116016 notsolid();
      var_deb694e00c116016 connectpaths();
      var_deb694e00c116016 delete();
    }

    return;
  }

  if(var_deb694e00c116016) {
    var_deb694e00c116016 solid();
    var_deb694e00c116016 disconnectPaths();
  }
}

function private function_18d7a0868d0f3dc0() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("begin_round_logic");
  level.var_4c33e1cd56ccc717 = getEnt("rh_col_coffin", #targetname);

  if(!isDefined(level.var_4c33e1cd56ccc717)) {
    return;
  }

  level.var_4c33e1cd56ccc717 connectpaths();
  level.var_4c33e1cd56ccc717 notsolid();
  level utility::flag_set("rh_col_set");
}

function private function_a9981dab922ea2ef() {
  var_6b72a20e2c1ba745 = [];
  trigger_origin = (-2209, -3995, 2380);
  var_58c34cd4cb486d6b = (0, 79, 0);
  var_c453e4e801d0deb2 = (32, 348, 242);
  trig = spawn("trigger_box", trigger_origin, 16, var_c453e4e801d0deb2, var_c453e4e801d0deb2 + (1, 1, 1));
  trig.angles = var_58c34cd4cb486d6b;
  var_6b72a20e2c1ba745[var_6b72a20e2c1ba745.size] = trig;
  trig = spawn("noent_volume_trigger_radius", (907, -3566, 825), 16, 800, 600);
  trig.targetname = "teleport_back_noent_trigger";
  trigger_origin = (28688, 30408, 1984);
  var_58c34cd4cb486d6b = (0, 35.0003, 0);
  size_min = (1178, 406, 732);
  size_max = (272, 476, 296);
  trig = spawn("noent_volume_trigger_box", trigger_origin, 16, size_min, size_max);
  trig.targetname = "teleport_back_noent_trigger";
  trig.angles = var_58c34cd4cb486d6b;
  trigger_origin = (655, -4034, 2143);
  var_58c34cd4cb486d6b = (0, 8, 0);
  size_min = (64, 314, 80);
  size_max = (114, 364, 262);
  trig = spawn("noent_volume_trigger_box", trigger_origin, 16, size_min, size_max);
  trig.targetname = "teleport_back_noent_trigger";
  trig.angles = var_58c34cd4cb486d6b;

  foreach(volume in var_6b72a20e2c1ba745) {
    level thread namespace_c23a90831c0cb043::function_e4e90dd693e8683d(volume);
  }
}

function private function_a85bd760c2869d9d() {
  trigger = spawn("noent_volume_trigger_radius", (2656, -850, 1420), 0, 180, 96);
  trigger::makeenterexittrigger(trigger, &function_dafa9ea9c3545b68, &function_dafa9ea9c3545b68, undefined, undefined, &function_1b50233535c98047);
}

function private function_1b50233535c98047(var_9d268d24882ee166, trigger) {
  return !(isscriptedagent(var_9d268d24882ee166) && isalive(var_9d268d24882ee166));
}

function private function_dafa9ea9c3545b68(ai, trigger) {
  if(!level.var_af9abd1653f555dd && !ai function_71b6cd2658d98377((2578, -1109, 1451), (2559, -1203, 1451))) {
    level thread function_af9abd1653f555dd();
  }
}

function private function_af9abd1653f555dd() {
  level endon(#"game_ended");
  level.var_af9abd1653f555dd = createnavbadplacebybounds((2580, -1145, 1451), (50, 50, 32), (0, 0, 0));
  wait 0.25;
  destroynavobstacle(level.var_af9abd1653f555dd);
  level.var_af9abd1653f555dd = undefined;
}