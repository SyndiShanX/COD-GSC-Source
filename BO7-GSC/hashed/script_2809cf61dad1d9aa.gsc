/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2809cf61dad1d9aa.gsc
**********************************************/

#using scripts\common\puzzles\frequency_matching_puzzle.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_208a12cbcccbfa63;
#using scripts\common\interactive_notes.gsc;
#using script_236edd51aea4c314;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\weapons\zm_damage.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_wunderbarrage.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\scripted_weapons.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades_wiley_fox.gsc;
#using script_5efe37e054c73937;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_6549c4611bbb9960;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\damage;
#using scripts\mp\ent_manager;
#using scripts\mp\loot\common_item;

#namespace namespace_179a60483790d55e;

function private autoexec __init__system__() {
  system::register(#"hash_d1612ed5d50da819", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  level.var_41a9e596c74a0cf8 = {
    #var_ae1f10f1861dfc53: getdvarfloat(@ "hash_e4d338dc14987c18", 60), #var_66d4a6fad90da8b8: getdvarfloat(@ "hash_f8681b1a5be66cd1", 30), #var_bb7a5659472aba4: getdvarfloat(@ "hash_25cc31ab1e5cfa0e", 5), #var_299cdcaa0733a3e6: getdvarfloat(@ "hash_a9438d5ce262d920", 60), #var_1b5cc3c51eeeb7ae: getdvarfloat(@ "hash_9730878e31a50cf0", 10), #var_68a50ba962899ecb: getdvarfloat(@ "hash_faef023a0ca2f05", 60), #var_54fe32a14dd169a2: getdvarfloat(@ "hash_8a0ca9051dc254bc", 10), #var_a8850edef41235bc: getdvarint(@ "hash_4c6dc68fb3283c50", 192), #var_c7a084f83b8b0408: getdvarfloat(@ "hash_c4e76185bafdd40a", 8), #var_3b5a3ebf3f26501d: getdvarfloat(@ "hash_92fe1fddd98b47f7", 45), #var_c8d0f8135a134d40: 0
  };

  if(!getdvarint(@ "hash_42aabbfc77596f77", 0)) {
    return;
  }

  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"access_lighthouse", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"collect_crowbar", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"hash_85e38cf4f364aeb8", &function_7d6d5f3ab952bc0b, &function_60062148e78b7470);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"hash_8e7888480232f7c5", &function_7d6d643ab952c70a, &function_60062848e78b83d5);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"collect_transmitter", &function_7d6d653ab952c93d, &function_60062748e78b81a2);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"install_transmitter", &function_7d6d623ab952c2a4, &function_60062648e78b7f6f);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"radio_tower_holdout", &function_7d6d633ab952c4d7, &function_60062548e78b7d3c);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"melt_ascender", &function_20d1719df0abff1b, &function_a2cc1969a5b41b08);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"hash_cba58ffc1e721b8a", &function_20d1729df0ac014e, &function_a2cc1c69a5b421a1);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"hash_6a77ae0bb51c81c", &function_20d1739df0ac0381, &function_a2cc1b69a5b41f6e);
  zm_quest::register_quest_step(#"hash_d1612ed5d50da819", #"collect_wb", &function_7d6d583ab952aca6, &function_60062c48e78b8ca1);
}

function private post_main() {
  level thread function_914ccbd0ea9c9215();
  level thread function_ebfa00c9aea86f13();
  level thread function_f37a346f98a5d5ec();
  level thread function_aa51706f88c55842();
  level thread function_3dfba7d01cd447e2();

  if(!getdvarint(@ "hash_42aabbfc77596f77", 0)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_197b8a55db852955();
  level thread function_8c040619ebdc447e();
  level thread function_e80a8dfb3d5d818d();
  level thread function_8bf80bc9fe07a28b();
  zm_save::function_1f44a48caae2acbf();
  utility::flag_wait("onStartGameTypeFinished");

  debug_init();

  level thread zm_quest::start_quest(#"hash_d1612ed5d50da819");
}

function private function_197b8a55db852955() {
  level endon(#"mq_rm_core");
  utility::flag_wait("pap_step_12");
  wait 60;
  namespace_e495dd30b8e3f508::function_a8b578b47e763d0f("dx_zm_lomn_1rrt_typa_ml1rbrprq");
  utility::flag_set("tyr_request_1");
}

function private function_8c040619ebdc447e() {
  utility::flag_wait("scriptables_ready");
  loc = utility::getStruct("mqmi_crba");
  asset = namespace_e495dd30b8e3f508::function_cfc5f86962c886fd(%"zmloot_sat_locust_quest_bertram");
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: loc.angles, #spawnorigin: loc.origin, #asset: asset
  };
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    item setscriptablepartstate(item function_84ad2f70189ee7c3(), #"hash_b4f06daf7fc95b64");
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_e1b204b85412e1fb", item);
}

function private function_914ccbd0ea9c9215() {
  utility::add_fx("psych_grenade", "vfx_sat_core_equip_gas_grenade");
  utility::flag_wait("scriptables_ready");
  var_1d3ff2557c1c93c2 = utility::getStruct("mqmi_no_ma", "targetname");
  data = namespace_69f464ded04255f4::function_161a77b257f274c8("zm_locust_foundry_cargo_manifest", "interactive_note_paper_secret");
  var_abb4b792dfe8e333 = namespace_69f464ded04255f4::function_304f3f70fc5fed72(data, var_1d3ff2557c1c93c2.origin, var_1d3ff2557c1c93c2.angles);
  var_9c6d40433b8f956b = utility::getStructArray("mqmi_no_lo", "targetname");
  var_2b1b67d02bc41fa = utility::array_random(var_9c6d40433b8f956b);
  types = ["shell", "experiment", "gas", "robot"];
  var_d5535a04646076d5 = randomint(4);

  switch (var_d5535a04646076d5) {
    case 0:
      data = namespace_69f464ded04255f4::function_161a77b257f274c8("zm_locust_swap_none", "interactive_note_paper_secret");
      contents = ["shell", "experiment", "gas", "robot"];
      break;
    case 1:
      data = namespace_69f464ded04255f4::function_161a77b257f274c8("zm_locust_swap_experiment", "interactive_note_paper_secret");
      contents = ["experiment", "shell", "gas", "robot"];
      break;
    case 2:
      data = namespace_69f464ded04255f4::function_161a77b257f274c8("zm_locust_swap_toxic", "interactive_note_paper_secret");
      contents = ["gas", "experiment", "shell", "robot"];
      break;
    case 3:
      data = namespace_69f464ded04255f4::function_161a77b257f274c8("zm_locust_swap_robot", "interactive_note_paper_secret");
      contents = ["robot", "experiment", "gas", "shell"];
      break;
  }

  hint = namespace_69f464ded04255f4::function_304f3f70fc5fed72(data, var_2b1b67d02bc41fa.origin, var_2b1b67d02bc41fa.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_4f875cbcef002a3e", hint);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint_text = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_615dfad92a4b326b");
  }

  crates = [];
  locs = utility::getStructArray("mqmi_cr_lo");
  locs = arrayrandomize(locs);

  foreach(idx, loc in locs) {
    origin = loc.origin;
    angles = loc.angles;
    crate = spawnscriptable(%"sat_zm_prop_roscoe_cargo", (round(origin[0]), round(origin[1]), round(origin[2])), angleclamp180(angles));
    interaction::function_2558ae94964fd952(crate, &function_f48a86467293e5d1, undefined, undefined, hint_text);
    crate.var_56fb883dde88a709 = types[idx];
    crate.contents = contents[idx];
    crate setscriptablepartstate(#"body", crate.var_56fb883dde88a709);
    crates[crates.size] = crate;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_66bc71bf51846d35", crates);
}

function private function_f48a86467293e5d1(player) {
  if(!utility::flag("mq_rm_step_02")) {
    return;
  }

  if(!level.var_41a9e596c74a0cf8.var_c8d0f8135a134d40 && self.contents != "shell") {
    level.var_41a9e596c74a0cf8.var_c8d0f8135a134d40 = 1;
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_negative");
  }

  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self setscriptablepartstate(#"interactable", #"disabled");
  self setscriptablepartstate(#"anim", #"open");
  wait 0.5;

  switch (self.contents) {
    case #"hash_6811bc3f22a2a9e1":
      thread function_ba986bf946616bf1();
      break;
    case #"hash_a64e5eee72269db2":
      thread function_5298f6c32b8dc12c(player);
      break;
    case #"hash_fb36696c0708bf42":
      thread function_79b17b657b805a92(player);
      break;
    case #"hash_c3de03d5b7a72abf":
      thread function_293deaf8dbbba201(player);
      break;
  }
}

function private function_ba986bf946616bf1() {
  var_25e5121dcacdffa4 = self.origin + (0, 0, 62);
  var_eea31e4acb314e2e = self.origin + anglesToForward(self.angles) * 72;
  var_82fb01db4c58032 = (0, 0, 0);
  asset = zm_quest::function_b0a5181ebe7bb905() ? % "hash_74b455ae4dc827ad" : % "zmloot_sat_locust_quest_irving";
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(var_eea31e4acb314e2e, var_25e5121dcacdffa4, var_82fb01db4c58032);
  spawnoptions.var_b8402e625c429a31 = 1;
  spawnoptions.var_23d3495c57d61bdf = 1;
  params = {
    #spawnoptions: spawnoptions, #asset: asset
  };
  item = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);

  if(zm_quest::function_b0a5181ebe7bb905() && utility::flag(#"hash_a8fa833fe3563102")) {
    zm_quest::function_b5d75b34f712db9a();
    item setscriptablepartstate(#"objective", #"enabled");
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_ded897a885bd34ad", item);
  self setscriptablepartstate(#"effects", #"hash_a01f8c52c3eb48ea");
}

function private function_5298f6c32b8dc12c(attacker) {
  utility::function_7c10ea82c1e305b8("effects", "opening_psych");
  thread function_252c38a4ae335b69();
  attacker thread function_e33a540e29cb7afb();
  wait level.var_41a9e596c74a0cf8.var_54fe32a14dd169a2;
  utility::function_7c10ea82c1e305b8("effects", "off");

  if(isalive(attacker)) {
    attacker thread function_d597f9a0427e832d();
  }
}

function private function_d597f9a0427e832d() {
  level endon(#"game_ended");
  self endon(#"death");
  wait level.var_41a9e596c74a0cf8.var_3b5a3ebf3f26501d - level.var_41a9e596c74a0cf8.var_c7a084f83b8b0408;
  level notify(#"hash_5ded9fffe3000f9e");
}

function private function_252c38a4ae335b69() {
  trigger = spawn("trigger_radius", self.origin, 0, level.var_41a9e596c74a0cf8.var_a8850edef41235bc, 128);
  trigger::makeenterexittrigger(trigger, &function_251586b331f57d34, &function_34ffc70197465eb2);
  wait level.var_41a9e596c74a0cf8.var_54fe32a14dd169a2;

  foreach(ent in trigger.triggerenterents) {
    if(isPlayer(ent)) {
      ent thread function_273fa066ac28d3a8();
    }
  }

  trigger delete();
}

function private function_462ece64ba7fee7(trigger) {
  self endon(#"death_or_disconnect");
  self notify(#"gas_modify_blur");
  self endon(#"gas_modify_blur");
  bundle = level.equipment.table["equip_gas_grenade"].bundle;
  shockassetname = bundle.var_b45d254cca07a4d3 ?? % "gas_grenade_heavy_mp";

  if(bundle.gasgrenadepbgpostfxbundle) {
    self[[level.sharedfuncs[#"fullscreenfx"][#"hash_382df7654f0561bd"]]]({
      #postfxbundlename: bundle.gasgrenadepbgpostfxbundle
    }, 1, 1);
  }

  if(bundle.var_1aadfb29005ffaa4) {
    self.var_955518e3fd692fbd = 1;

    if(!isDefined(self.var_221bcd7e6f8830f8)) {
      self.var_221bcd7e6f8830f8 = {};
    }

    self.var_221bcd7e6f8830f8.weapon = trigger.weapon_object;

    foreach(trigger in self.gastriggerstouching) {
      self.var_221bcd7e6f8830f8.attackers[trigger.owner.entnum ?? utility::get_entity_number(trigger.owner)] = trigger.owner;
    }

    var_32dbca3143d9c4a5 = level.sharedfuncs[#"gas_hallucination"][#"hash_fafb93cf2eff0b4b"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](level.equipment.table["equip_gas_grenade"].bundle);
    }
  }

  gas_grenade::function_dcb13d23fa969d90();

  while(true) {
    shellshock_utility_cpmp::_shellshock(shockassetname, #"gas", 0.75, 0);
    wait 0.3;
  }
}

function private function_273fa066ac28d3a8() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_e6a25aa8778bfa1d");
  wait 10;
  bundle = level.equipment.table["equip_gas_grenade"].bundle;

  if(bundle.gasgrenadepbgpostfxbundle) {
    [[level.sharedfuncs[#"fullscreenfx"][#"hash_494b07757cd511a5"]]]({
      #postfxbundlename: bundle.gasgrenadepbgpostfxbundle
    });
  }

  if(bundle.var_1aadfb29005ffaa4) {
    if(!isDefined(self.perks["specialty_hallucination_immunity"])) {
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"gas_hallucination"][#"hash_f00f78b8f103a397"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self[[var_32dbca3143d9c4a5]](level.equipment.table["equip_gas_grenade"].bundle);
      }

      if(!self.var_193dad851d6389a4) {
        var_e5e3f7fdc72e8f26 = level.equipment.table["equip_gas_grenade"].bundle.var_b45d254cca07a4d3;

        if(!var_e5e3f7fdc72e8f26) {
          return;
        }

        shellshock_utility_cpmp::_shellshock(var_e5e3f7fdc72e8f26, #"stun", 0.75, 0, 100);
      }
    }

    self.var_955518e3fd692fbd = undefined;
  }

  self notify(#"gas_modify_blur");
}

function private function_251586b331f57d34(ent, trigger) {
  if(!isDefined(trigger) || !isalive(ent) || !isPlayer(ent) && !isai(ent)) {
    return;
  }

  if(isPlayer(ent)) {
    ent notify(#"hash_e6a25aa8778bfa1d");
    ent thread function_462ece64ba7fee7(trigger);
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"gas_hallucination"][#"hash_fafb93cf2eff0b4b"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      ent[[var_32dbca3143d9c4a5]](level.equipment.table["equip_gas_grenade"].bundle);
    }

    ent thread gas_grenade::function_f45f8371a30fea6b(trigger.owner);
  }
}

function private function_34ffc70197465eb2(ent, trigger) {
  if(!isPlayer(ent)) {
    return;
  }

  ent thread function_273fa066ac28d3a8();
}

function private function_e33a540e29cb7afb() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  level endon(#"hash_5ded9fffe3000f9e");

  while(true) {
    wait level.var_41a9e596c74a0cf8.var_c7a084f83b8b0408;
    thread function_252c38a4ae335b69();
    var_f41251df047d0f82 = spawnscriptable(%"sat_zm_prop_roscoe_curse", self.origin, self.angles);
    var_f41251df047d0f82 setscriptablepartstate("effects", "psych");
    level thread function_67601c8adbb5b5b0(var_f41251df047d0f82);
  }
}

function private function_67601c8adbb5b5b0(var_f41251df047d0f82) {
  level endon(#"game_ended");
  wait level.var_41a9e596c74a0cf8.var_c7a084f83b8b0408;
  var_f41251df047d0f82 freescriptable();
}

function private function_79b17b657b805a92(player) {
  level endon(#"game_ended");
  self endon(#"death");
  self setscriptablepartstate(#"effects", #"hash_f4c8a43580190cb5");
  origin = self.origin + anglesToForward(self.angles) * 64;
  var_f6bdecabc02013f3 = utility::spawn_tag_origin(origin, self.angles);
  var_f6bdecabc02013f3.team = "axis";
  duration = 30;
  trigger = spawn("trigger_radius", self.origin, 0, 128, 96);
  trigger ent_manager::registerspawn(1, &sweepgas);
  trigger.playersintrigger = [];
  trigger.duration = duration;
  trigger.owner = var_f6bdecabc02013f3;
  trigger thread function_7303425977a7eec7(self, var_f6bdecabc02013f3);
  player thread function_562c265afa83870a();
  wait duration;
  self setscriptablepartstate(#"effects", #"off");
  trigger sweepgas();
  var_f6bdecabc02013f3 delete();
}

function private function_7303425977a7eec7(crate, owner) {
  level endon(#"game_ended");
  crate endon(#"death");
  self endon(#"death");
  thread gas_watchtriggerexit();

  for(;;) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) && !arraycontains(self.playersintrigger, ent)) {
      self.playersintrigger[ent getentitynumber()] = ent;
      ent thread gas_onentertrigger(self);
    }
  }
}

function private function_562c265afa83870a() {
  self endon(#"death_or_disconnect");
  thread function_132bcf64079a6c9();
  wait level.var_41a9e596c74a0cf8.var_68a50ba962899ecb;
  level notify(#"hash_3aa609f7a7ed296c");
}

function private function_132bcf64079a6c9() {
  level endon(#"game_ended");
  level endon(#"hash_3aa609f7a7ed296c");
  self endon(#"death_or_disconnect");

  while(true) {
    wait level.var_41a9e596c74a0cf8.var_1b5cc3c51eeeb7ae;
    var_f6bdecabc02013f3 = utility::spawn_tag_origin(self.origin, self.angles);
    var_f6bdecabc02013f3.team = "axis";
    trigger = spawn("trigger_radius", self.origin, 0, 128, 96);
    trigger ent_manager::registerspawn(1, &sweepgas);
    trigger.playersintrigger = [];
    trigger.owner = var_f6bdecabc02013f3;
    trigger.duration = level.var_41a9e596c74a0cf8.var_1b5cc3c51eeeb7ae;
    var_f41251df047d0f82 = spawnscriptable(%"sat_zm_prop_roscoe_curse", self.origin, self.angles);
    var_f41251df047d0f82 setscriptablepartstate("effects", "gas");
    trigger thread function_7303425977a7eec7(self, var_f6bdecabc02013f3);
    trigger thread function_96564834c1a3518e(self, var_f6bdecabc02013f3, var_f41251df047d0f82);
  }
}

function private function_96564834c1a3518e(player, var_f6bdecabc02013f3, var_f41251df047d0f82) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  self endon(#"death");
  wait 10;
  var_f41251df047d0f82 freescriptable();
  var_f6bdecabc02013f3 delete();
  sweepgas();
}

function private function_293deaf8dbbba201(player) {
  level endon(#"game_ended");
  self endon(#"death");
  self setscriptablepartstate(#"effects", #"hash_4edb5d0780bb259f");
  origin = self.origin + anglesToForward(self.angles) * 64;
  var_f6bdecabc02013f3 = utility::spawn_tag_origin(origin, self.angles);
  var_f6bdecabc02013f3.team = "axis";
  duration = 30;
  trigger = spawn("noent_volume_trigger_radius", self.origin, 0, 128, 128);
  trigger thread function_c41e747f4ee53bf0(self, var_f6bdecabc02013f3);
  player thread function_6fa3fd53a5a3bd51();
  wait duration;
  self setscriptablepartstate(#"effects", #"off");
  trigger delete();
  var_f6bdecabc02013f3 delete();
}

function private function_c41e747f4ee53bf0(crate, owner) {
  level endon(#"game_ended");
  crate endon(#"death");
  self endon(#"death");
  shockdata = function_cb7cf10550b2290(owner);

  for(;;) {
    entities = getplayersandaiarrayinradius(crate.origin, 96);

    foreach(ent in entities) {
      if(!ent istouching(self)) {
        continue;
      }

      if(ent utility::callsharedfunc(#"shockstick", #"shockstick_canbehaywire", shockdata, 1)) {
        shockdata thread utility::callsharedfunc(#"shockstick", #"shockstick_applyhaywire", ent, shockdata.weapon, 0);
      }
    }

    wait 0.1;
  }
}

function private function_6fa3fd53a5a3bd51() {
  self endon(#"death_or_disconnect");
  thread function_8d30017d1da527f6();
  wait level.var_41a9e596c74a0cf8.var_299cdcaa0733a3e6;
  level notify(#"hash_3a812e64f6423877");
}

function private function_8d30017d1da527f6() {
  level endon(#"game_ended");
  level endon(#"hash_3a812e64f6423877");
  self endon(#"death_or_disconnect");

  while(true) {
    wait level.var_41a9e596c74a0cf8.var_bb7a5659472aba4;
    var_f6bdecabc02013f3 = utility::spawn_tag_origin(self.origin, self.angles);
    var_f6bdecabc02013f3.team = "axis";
    trigger = spawn("noent_volume_trigger_radius", self.origin, 0, 128, 128);
    trigger thread function_c41e747f4ee53bf0(self, var_f6bdecabc02013f3);
    var_f41251df047d0f82 = spawnscriptable(%"sat_zm_prop_roscoe_curse", self.origin, self.angles);
    var_f41251df047d0f82 setscriptablepartstate("effects", "shock");
    trigger function_a2364bb16d62711d(self, var_f6bdecabc02013f3, var_f41251df047d0f82);
  }
}

function private function_a2364bb16d62711d(player, var_f6bdecabc02013f3, var_f41251df047d0f82) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  self endon(#"death");
  wait level.var_41a9e596c74a0cf8.var_bb7a5659472aba4;
  var_f41251df047d0f82 freescriptable();
  var_f6bdecabc02013f3 delete();
  self delete();
}

function private function_ebfa00c9aea86f13() {
  utility::flag_wait("scriptables_ready");
  var_a24bc6b47517c5d9 = utility::getStruct("mqmi_aa_ch", "script_noteworthy");
  var_a24bc6b47517c5d9 = spawnscriptable(%"sat_zm_prop_harold", var_a24bc6b47517c5d9.origin, var_a24bc6b47517c5d9.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"aa_gun", var_a24bc6b47517c5d9);
  crates = getEntArray("robot_antenna_crate", #targetname);

  foreach(idx, crate in crates) {
    if(!isDefined(crate.script_index)) {
      crate.script_index = idx;
    }

    if(crate.origin[2] <= 222) {
      var_7d0a46b3dd95a61c = utility::spawn_model(%"t10_storage_crate_wood_shipping_01_large_squ_01_locust", crate.origin, crate.angles, undefined, 1.25);
      var_7d0a46b3dd95a61c.targetname = crate.targetname;
      var_7d0a46b3dd95a61c.script_index = idx;
      crate delete();
      break;
    }
  }
}

function private function_f37a346f98a5d5ec() {
  utility::flag_wait("scriptables_ready");
  var_301b99223500fbfc = getEnt("robot_head_antenna_clip", #targetname);
  var_301b99223500fbfc notsolid();
}

function private function_e80a8dfb3d5d818d() {
  utility::flag_wait("scriptables_ready");
  var_d7d08cebd948bfb8 = utility::getStruct("mqmi_tr_de", "targetname");
  var_d7d08cebd948bfb8 = spawnscriptable(%"sat_zm_prop_ichabod_deposit", var_d7d08cebd948bfb8.origin, var_d7d08cebd948bfb8.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_abb4726aa2b36131", var_d7d08cebd948bfb8);
}

function private function_3dfba7d01cd447e2() {
  utility::flag_wait("scriptables_ready");
  var_99b0233524489254 = utility::getStruct("mqmi_to_ic", "targetname");
  var_99b0233524489254 = spawnscriptable(%"sat_zm_prop_percival_ice", var_99b0233524489254.origin, var_99b0233524489254.angles);
  Ice = utility::get_target_ent("radio_tower_ascender");

  if(!isDefined(Ice)) {
    return;
  }

  radio_tower_ascender = getentitylessscriptablearray("scriptable_t10_ascender_zipline_01", "classname", Ice.origin, 250)[0];
  var_7c38b9d1797030cd = getentitylessscriptablearray("scriptable_sat_ascender_zipline_icon_dynamic_zm", #classname, Ice.origin - (0, 0, 64), 128)[0];
  radio_tower_ascender.var_99b0233524489254 = var_99b0233524489254;
  radio_tower_ascender.var_7c38b9d1797030cd = var_7c38b9d1797030cd;
  radio_tower_ascender.Ice = Ice;
  radio_tower_ascender.Ice.health = 1;

  if(getdvarint(@ "hash_42aabbfc77596f77", 0)) {
    radio_tower_ascender.Ice setCanDamage(1);
    radio_tower_ascender.Ice thread damage::monitordamage(radio_tower_ascender.Ice.health, "hitequip", &function_aebdcbb48d049e94, &namespace_e495dd30b8e3f508::function_2220168ba514a45f, 0, undefined, undefined, 0);
    radio_tower_ascender.Ice namespace_b32960bc5245468d::function_3b554181b86df63c(radio_tower_ascender.Ice);
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"radio_tower_ascender", radio_tower_ascender);
  utility::flag_wait("scriptables_ready");
  radio_tower_ascender setscriptablepartstate("top", "off");
  utility::flag_wait("onStartGameTypeFinished");
  radio_tower_ascender.var_99b0233524489254 utility::function_32b24db3127bff40(#"fx", #"ice");
}

function private function_8bf80bc9fe07a28b() {
  utility::flag_wait("scriptables_ready");
  var_d139642dac99917c = utility::getStruct("mqmi_to_pu", "targetname");
  var_d139642dac99917c = spawnscriptable(%"sat_zm_prop_percival", var_d139642dac99917c.origin, var_d139642dac99917c.angles);
  var_d139642dac99917c setscriptablepartstate("body", "disabled");
  var_d139642dac99917c.var_9547be81f3a08454 = level.var_41a9e596c74a0cf8.var_66d4a6fad90da8b8;
  namespace_e495dd30b8e3f508::function_f75fe8d36adc1891(var_d139642dac99917c, &function_e8eab0897dbdb3fe, &function_d7d86acbc6cc1ed7, undefined, &function_88b0a84570ca995, undefined, undefined, var_d139642dac99917c.var_9547be81f3a08454);
  var_d139642dac99917c.var_533d263c23329b50 = 0;
  var_d139642dac99917c function_80711b96bee36c72();
  var_ec82b59cdd178cb1 = utility::getStructArray("mqmi_ba_ta", "targetname");
  var_d139642dac99917c.var_ec82b59cdd178cb1 = [];

  foreach(var_93af170e30431a19 in var_ec82b59cdd178cb1) {
    var_d139642dac99917c.var_ec82b59cdd178cb1[var_93af170e30431a19.script_int] = var_93af170e30431a19;
  }

  var_d139642dac99917c function_fff6283d76d8c51();
  lights = getentitylessscriptablearray(%"sat_zm_prop_light", undefined, (3058, 9580, 1689), 256);
  var_1e83d52607d86d82 = [];
  var_239a3654e1747dee = [];

  if(lights.size > 0) {
    foreach(light in lights) {
      if(light.script_noteworthy == "amplitude") {
        var_1e83d52607d86d82[var_1e83d52607d86d82.size] = light;
        continue;
      }

      if(light.script_noteworthy == "frequency") {
        var_239a3654e1747dee[var_239a3654e1747dee.size] = light;
      }
    }

    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_c01102cf94fd91d6", var_1e83d52607d86d82);
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_38955e6c6cf7717d", var_239a3654e1747dee);
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_3d6e0a3488afa59b", var_d139642dac99917c);
}

function private function_aa51706f88c55842() {
  utility::flag_wait("robot_controllers_init");
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_25f192b7bac57fef", level.var_ef891914a34059d4["secondary"]);
}

function function_80711b96bee36c72() {
  self.freq = 10;
  self.amp = 0.45;
  self.widget = "scripted_widget_frequency_matching_puzzle";
  self.peaks = 0;
  self.rate = 5;
  self.falloff = 0;
  self.perturbation = 0;
  self.allow_exit = 1;
  self.match_frequency = 1;
  self.difficulty = "hard";
  self.time = 1;
  self.param = "Locust";
  self.use_set_frequencies = 1;
  self.use_stick_rotation_controls = 1;
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("zone_changed", &function_a2924fd3a5e566b7);
  utility::flag_wait("mq_rm_step_01");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();
  level callback::remove("zone_changed", &function_a2924fd3a5e566b7);

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rm_step_01");
  }

  profilestop();
}

function private function_a2924fd3a5e566b7(params) {
  if(params.zone_struct.zone_name != "zone_lighthouse_int_puzzle_2") {
    return;
  }

  utility::flag_set("mq_rm_step_01");
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    item = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e1b204b85412e1fb");
    item setscriptablepartstate(item function_84ad2f70189ee7c3(), #"visible");
  }

  level callback::add("quest_item_used", &function_b737e1af0d05ce6d);
  utility::flag_wait("mq_rm_step_02");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rm_step_02");
    zm_quest::function_b57dfe9625966b0b(#"hash_6a85abddd70de8c5", 0, #"Crowbar", 1);
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_e1b204b85412e1fb");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    level thread zm_quest::function_ad7936cf139a7fd7(11, 1, 0);
  }

  profilestop();
}

function private function_b737e1af0d05ce6d(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_bertram" || params.bundle.scriptable == % "hash_34b78bf5c3007673") {
    utility::flag_set("mq_rm_step_02");
    zm_quest::function_b57dfe9625966b0b(#"hash_6a85abddd70de8c5", 0, #"Crowbar", 1);
    zm_quest::function_55fa563df88a2834(#"hash_6a85abddd70de8c5", #"Crowbar", 1, params.player);
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
  }
}

function private function_7d6d5f3ab952bc0b(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level callback::add("quest_item_used", &function_ff492f29ccb83e0);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4f875cbcef002a3e");
    hint callback::add(#"hash_bb5e3173acd63b2", &function_56be0a3d435e3e01);
  }

  utility::flag_wait("mq_rm_step_03");
}

function private function_56be0a3d435e3e01(instance, player) {
  utility::flag_set(#"hash_a8fa833fe3563102");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  callback::remove(#"hash_bb5e3173acd63b2", &function_56be0a3d435e3e01);
}

function private function_60062148e78b7470(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rm_step_03");
    zm_quest::function_b57dfe9625966b0b(#"hash_6a85abddd70de8c5", 0, #"aa_shell", 1);

    if(zm_save::function_1dda3554974a999e()) {
      level thread function_9ab31445a2c13bb4();
    }
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_a8fa833fe3563102");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  level callback::remove("quest_item_used", &function_ff492f29ccb83e0);
  profilestop();
}

function private function_ff492f29ccb83e0(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_irving" || params.bundle.scriptable == % "hash_74b455ae4dc827ad") {
    utility::flag_set("mq_rm_step_03");
    zm_quest::function_b57dfe9625966b0b(#"hash_6a85abddd70de8c5", 0, #"aa_shell", 1);
    zm_quest::function_55fa563df88a2834(#"hash_6a85abddd70de8c5", #"aa_shell", 1, params.player);
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_901d1571ed4bbb10", #"bc_flavor_player_positive");
  }
}

function private function_9ab31445a2c13bb4() {
  utility::flag_wait("loading_screen_fade_out_begin");
  crates = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_66bc71bf51846d35");

  foreach(crate in crates) {
    crate setscriptablepartstate(#"interactable", #"disabled");
    crate setscriptablepartstate(#"anim", #"open");
  }
}

function private function_7d6d643ab952c70a(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_a24bc6b47517c5d9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"aa_gun");
  var_a24bc6b47517c5d9 setscriptablepartstate("usable", "enabled");
  interaction::function_2558ae94964fd952(var_a24bc6b47517c5d9, &function_f6fd7924c8c330fd, undefined, undefined, &function_8bce2cd400eaeb55);
  utility::flag_wait("mq_rm_step_04");
}

function private function_60062848e78b83d5(skipped, var_e4988207ae5366a6) {
  profilestart();
  utility::delaythread(level.framedurationseconds, &namespace_e495dd30b8e3f508::function_a70056d3a99eace5, #"aa_gun");

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rm_step_04");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set(#"hash_a8fa813fe3562d9c");
    }
  }

  level thread function_51857e9f5ef199fe(skipped);
  profilestop();
}

function private function_23bd45476dbbe2b9(params) {
  if(namespace_e625df044ece0a58::function_c531ee6013cf3d72(params, 1, 0)) {
    return self.health;
  }

  return 0;
}

function private function_e87fab490bbe604b(params) {
  thread function_ca5ab329839c898a();
}

function private function_ca5ab329839c898a() {
  self setscriptablepartstate("sfx", "firing");
  var_125ca608c0bde43c = getentitylessscriptablearray("harold_mq", #script_noteworthy);
  var_125ca608c0bde43c[0] setscriptablepartstate("animation", "firing");
  playrumbleonposition("artillery_rumble_heavy", var_125ca608c0bde43c[0].origin);
  earthquakeadvanced(0.5, 0.3, 0.25, 0.75, var_125ca608c0bde43c[0].origin, 768, 1000, 2000);
  wait 0.5;
  var_ec428ca55ae51c0e = ["dx_zm_lomn_1rrt_lvtw_ml1faasha1ln1", "dx_zm_lomn_1rrt_detw_ml1faasha1ln2"];
  var_ec428ba55ae519db = ["dx_zm_lomn_1rrt_detw_ml1faasha2ln1", "dx_zm_lomn_1rrt_lvtw_ml1faasha2ln2"];
  level thread namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db, 0.5);
  utility::flag_set("mq_rm_step_04");
}

function private function_f6fd7924c8c330fd(player) {
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  self setscriptablepartstate("sfx", "loading");
  self setscriptablepartstate("usable", "disabled");
  self setscriptablepartstate("model", "active");
  self.health = 1;
  self.var_af70f02bb9462edd = 1;
  self.var_436fc13baa7377d8 = 1;
  self.var_18d4007b123c953a = 1;
  player thread zm_vo::function_8c1a12974bd11f01(#"hash_5f43313474503703", #"hash_5212ed7ec42f115a");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_a8fa813fe3562d9c");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  namespace_d50fa30cd4ed0709::function_616a001ab0405289(&function_23bd45476dbbe2b9);
  callback::add(#"hash_11e40a4909e138f7", &function_e87fab490bbe604b);
}

function private function_8bce2cd400eaeb55(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_HAROLD_LOAD", #type: "HINT_BUTTON"};
  }

  return {
    #description: &"", #title: &"", #type: "HINT_NOBUTTON"};
}

function private function_51857e9f5ef199fe(skipped) {
  var_70772dd9e9a42dfd = getEnt("robot_head_antenna", #targetname);
  var_11eb63f71273b27d = getentitylessscriptablearray("robot_head_antenna_scriptable", #targetname);
  var_11eb63f71273b27d = var_11eb63f71273b27d[0];
  var_301b99223500fbfc = getEnt("robot_head_antenna_clip", #targetname);
  crates = getEntArray("robot_antenna_crate", #targetname);

  if(!skipped) {
    var_70772dd9e9a42dfd setscriptablepartstate(#"effects", #"damaged");
    playrumbleonposition("artillery_rumble_heavy", var_70772dd9e9a42dfd.origin);
    earthquakeadvanced(0.6, 0.4, 0.25, 0.75, var_70772dd9e9a42dfd.origin, 500, 1000, 2000);
  }

  var_5aee6f8fc7be1ab9 = utility::getStruct("mqmi_ro_at_in_lo");
  interact = spawnscriptable(%"sat_zm_interact_locust", var_5aee6f8fc7be1ab9.origin, var_5aee6f8fc7be1ab9.angles);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_a098c327ff36b16b");
  }

  interaction::function_2558ae94964fd952(interact, &function_b719f6bdccc10a63, undefined, undefined, hint);
  var_8f064ab62a09021f = utility::getStructArray("mqmi_ro_at_lo_lo");
  interact.var_8f064ab62a09021f = utility::array_sort_by_script_index(var_8f064ab62a09021f);
  interact.var_ab7b125b794a9035 = 5;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_7965f9f5155f3727", interact);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  var_7524fdf15974e355 = utility::getStruct("mqmi_an_pa_st");
  var_686e7fd147aeccf3 = [var_7524fdf15974e355];

  while(isDefined(var_7524fdf15974e355.target)) {
    var_7524fdf15974e355 = utility::getStruct(var_7524fdf15974e355.target);
    var_686e7fd147aeccf3[var_686e7fd147aeccf3.size] = var_7524fdf15974e355;
  }

  move_time = !skipped ? 0.25 : level.framedurationseconds;

  foreach(var_91924ab1040d73db in var_686e7fd147aeccf3) {
    var_70772dd9e9a42dfd rotateTo(var_91924ab1040d73db.angles, move_time);
    var_70772dd9e9a42dfd moveTo(var_91924ab1040d73db.origin, move_time);

    if(!skipped && var_91924ab1040d73db.targetname == "antenna_path_end") {
      var_70772dd9e9a42dfd thread function_63889b56c4d62b72(crates);
    }

    var_70772dd9e9a42dfd waittill(#"movedone");
  }

  foreach(player in level.players) {
    if(distance2dsquared(var_70772dd9e9a42dfd.origin, player.origin) <= 3600) {
      player knockback(anglesToForward(var_5aee6f8fc7be1ab9.angles), 550, 0);
    }
  }

  if(!skipped) {
    earthquake(0.35, 0.25, var_70772dd9e9a42dfd.origin, 1250);
  }

  if(crates) {
    utility::array_delete(crates);
  }

  if(interact) {
    interact setscriptablepartstate("interact", "enabled_96");
  }

  var_301b99223500fbfc solid();
}

function private function_63889b56c4d62b72(crates) {
  crates = utility::array_sort_by_script_index(crates);
  var_440dc0317e6c69cb = [];

  for(i = 0; i < crates.size; i++) {
    fx = spawnscriptable("sat_zm_locust_pap_blocker", crates[i].origin, crates[i].angles);
    var_440dc0317e6c69cb[var_440dc0317e6c69cb.size] = fx;
    wait 0.1;
    fx setscriptablepartstate("sat_zm_locust_pap_blocker", "explode");
    crates[i] delete();
  }

  wait 2.5;

  foreach(fx in var_440dc0317e6c69cb) {
    fx freescriptable();
  }
}

function private function_7d6d653ab952c93d(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("mq_rm_step_05");
}

function private function_60062748e78b81a2(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rm_step_05");
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_bec52bfe56bbce14");
    namespace_e495dd30b8e3f508::function_a70056d3a99eace5(#"hash_7965f9f5155f3727");
    zm_quest::function_b57dfe9625966b0b(#"hash_6a85abddd70de8c5", 0, #"transmitter", 1);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_a8fa803fe3562be9");
    utility::flag_set(#"hash_a8fa7f3fe3562a36");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    level callback::add("zone_changed", &function_cc013e40a9171caf);
  }

  level callback::remove("quest_item_used", &function_7de4a7186bdcc032);
  profilestop();
}

function private function_b719f6bdccc10a63(player) {
  self setscriptablepartstate("interact", "default");
  thread function_7d632431d7fbc908(player);
}

function private function_7d632431d7fbc908(player) {
  var_e4f842607274ef86 = self.var_ab7b125b794a9035 * 1.5;
  thread function_e6359cc9a47e66();
  params = {
    #var_c606ae2ef145f67e: &"shared_hintstrings/searching", #use_object: self, #hold_time: var_e4f842607274ef86, #var_d7c6a535c5ff30e1: #"hash_765a12a7527099ad"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);
  self notify(#"hash_94cabf4a1fe4c8c9");

  if(result) {
    self.var_ab7b125b794a9035 = 0;
    thread function_1c874dd120292fb3();
    return;
  }

  wait 1;
  self setscriptablepartstate("interact", "enabled_96");
}

function private function_e6359cc9a47e66() {
  self endon(#"hash_94cabf4a1fe4c8c9");

  while(self.var_ab7b125b794a9035 > 1) {
    wait 1.5;
    self.var_ab7b125b794a9035--;
    thread function_5e98f707debd4b98();
  }
}

function private function_5e98f707debd4b98() {
  var_6b000dd352434b86 = self.var_8f064ab62a09021f[self.var_ab7b125b794a9035];
  spawn_options = common_item::function_f5dfaa3bbdf99a33(var_6b000dd352434b86.origin, self.origin, var_6b000dd352434b86.angles);
  common_item::function_38cde6a6acb68ea6(%"hash_4e41d47793dc99e7", 1, spawn_options);
}

function private function_1c874dd120292fb3() {
  var_6b000dd352434b86 = self.var_8f064ab62a09021f[0];
  params = {
    #spawntype: #"hash_5624a153809c30bc", #toangles: var_6b000dd352434b86.angles, #spawningent: self, #toorigin: var_6b000dd352434b86.origin, #asset: % "zmloot_sat_locust_quest_ichabod"};
  var_9b3ead3091199975 = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_bec52bfe56bbce14", var_9b3ead3091199975);
  level callback::add("quest_item_used", &function_7de4a7186bdcc032);
  utility::delaycall(level.framedurationseconds, &freescriptable);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_a8fa803fe3562be9");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_7de4a7186bdcc032(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_ichabod") {
    zm_quest::function_b57dfe9625966b0b(#"hash_6a85abddd70de8c5", 0, #"transmitter", 1);
    zm_quest::function_55fa563df88a2834(#"hash_6a85abddd70de8c5", #"transmitter", 1, params.player);
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_ed87b9829dff8e36", #"hash_5212ed7ec42f115a");
    utility::flag_set("mq_rm_step_05");
  }
}

function private function_cc013e40a9171caf(params) {
  if(params.zone_struct.zone_name == "zone_robot_head") {
    utility::flag_set(#"hash_a8fa7e3fe3562883");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
      level callback::remove("zone_changed", &function_cc013e40a9171caf);
    }
  }
}

function private function_7d6d623ab952c2a4(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  foreach(player in level.players) {
    player prestreamasset("model", %"sat_locust_zm_ichabod", 1000);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_d47e7a05beac35d2");
  }

  var_d7d08cebd948bfb8 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_abb4726aa2b36131");
  interaction::function_2558ae94964fd952(var_d7d08cebd948bfb8, &function_b97a38da9ad6115, undefined, undefined, hint);
  var_d7d08cebd948bfb8 setscriptablepartstate("usable", "enabled");
  utility::flag_wait("mq_rm_step_06");
}

function private function_60062648e78b7f6f(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rm_step_06");
    var_d7d08cebd948bfb8 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_abb4726aa2b36131");
    var_d7d08cebd948bfb8 setscriptablepartstate("body", "enabled");
    var_d7d08cebd948bfb8 setscriptablepartstate("usable", "disabled");
    var_d7d08cebd948bfb8 setscriptablepartstate("vfx", "off");
    var_d7d08cebd948bfb8 setscriptablepartstate("sfx", "inserted");
    var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");
    var_d139642dac99917c setscriptablepartstate("body", "enabled");
    var_d139642dac99917c setscriptablepartstate("sfx", "power_on");
    var_d139642dac99917c setscriptablepartstate("sfx_loop", "on");
  }

  foreach(player in level.players) {
    player prestreamclear("model");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_clear(#"hash_a8fa8c3fe356404d");
    utility::flag_set(#"hash_a8fa7e3fe3562883");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    level thread zm_quest::function_ad7936cf139a7fd7(12, 1, 0);
    level callback::remove("zone_changed", &function_cc013e40a9171caf);
  }

  profilestop();
}

function private function_b97a38da9ad6115(player) {
  self setscriptablepartstate("usable", "disabled");
  params = {
    #var_c606ae2ef145f67e: &"zm_sat_locust/replacing_transmitter", #use_object: self, #hold_time: 3, #var_d7c6a535c5ff30e1: #"hash_f828f5cfc9805990"};
  result = player zm_quest::function_e4eb2d1c1bd8fc4e(params);

  if(result) {
    utility::flag_set("mq_rm_step_06");
    self setscriptablepartstate("body", "enabled");
    self setscriptablepartstate("vfx", "off");
    self setscriptablepartstate("sfx", "inserted");
    var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");
    var_d139642dac99917c setscriptablepartstate("body", "enabled");
    var_d139642dac99917c setscriptablepartstate("sfx", "power_on");
    var_d139642dac99917c setscriptablepartstate("sfx_loop", "on");
    level thread battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_positive", 0.5);

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_clear(#"hash_a8fa8c3fe356404d");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }

    return;
  }

  utility::delaycall(1, &setscriptablepartstate, "usable", "enabled");
}

function private function_7d6d633ab952c4d7(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  level thread function_e85e7b697593574d();
}

function private function_60062548e78b7d3c(skipped, var_e4988207ae5366a6) {
  profilestart();
  var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rm_step_07");
    var_d139642dac99917c setscriptablepartstate("usable", "disabled");
  }

  profilestop();
}

function private function_e85e7b697593574d() {
  level endon(#"game_ended");
  level endon(#"mq_rm_step_07_c");
  var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");
  var_a50bfc9ff9ea3204 = zm_quest::function_b0a5181ebe7bb905();
  var_dd0f43c146409c70 = var_a50bfc9ff9ea3204 ? 1.5 : 1;
  var_bbcd600b477f18c2 = var_a50bfc9ff9ea3204 ? 3 : 2.5;

  while(true) {
    for(i = var_d139642dac99917c.var_f760bc2ef8df9ccf; i < 2; i++) {
      thread function_5fe6315a03990847("amp", var_d139642dac99917c.var_c60823282e971ebb[i]);
      thread function_5fe6315a03990847("freq", var_d139642dac99917c.var_dd4ec9a0e7aabfe3[i]);
      utility::waittill_multiple("light_amp_done", "light_freq_done");
      wait var_dd0f43c146409c70;
    }

    if(var_a50bfc9ff9ea3204 && !utility::flag(#"hash_a8fa7d3fe35626d0")) {
      utility::flag_set(#"hash_a8fa7d3fe35626d0");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }

    wait var_bbcd600b477f18c2;
  }
}

function private function_5fe6315a03990847(type, var_d0fa654d90bf3c68) {
  level endon(#"game_ended");
  level endon(#"mq_rm_step_07_c");

  if(type == "amp") {
    flag = "light_amp_done";
    lights = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c01102cf94fd91d6");
  } else {
    flag = "light_freq_done";
    lights = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_38955e6c6cf7717d");
  }

  utility::flag_clear(flag);
  var_b7419cfb5ccaa85e = zm_quest::function_b0a5181ebe7bb905() ? 0.5 : 0.25;

  for(i = 0; i < var_d0fa654d90bf3c68; i++) {
    foreach(light in lights) {
      light setscriptablepartstate(#"sat_zm_prop_light", #"light_off");
    }

    wait var_b7419cfb5ccaa85e;

    foreach(light in lights) {
      light setscriptablepartstate(#"sat_zm_prop_light", #"light_on");
    }

    wait var_b7419cfb5ccaa85e;
  }

  utility::flag_set(flag);
}

function private function_20d1719df0abff1b(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("mq_rm_step_07_a");
}

function private function_a2cc1969a5b41b08(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    radio_tower_ascender = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"radio_tower_ascender");
    radio_tower_ascender.Ice function_aebdcbb48d049e94();
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function function_aebdcbb48d049e94(data) {
  radio_tower_ascender = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"radio_tower_ascender");

  if(!isDefined(radio_tower_ascender)) {
    return -1;
  }

  radio_tower_ascender.var_99b0233524489254 setscriptablepartstate("fx", "melt");
  radio_tower_ascender setscriptablepartstate("top", "use");
  radio_tower_ascender.var_7c38b9d1797030cd setscriptablepartstate("icon", "active");
  zone_manager::function_b59ce32b3b1a7b17("zone_foundry_tower", 1);
  utility::flag_set("mq_rm_step_07_a");

  if(isDefined(self)) {
    self delete();
  }
}

function private function_20d1729df0ac014e(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");
  var_d139642dac99917c setscriptablepartstate("usable", "enabled");
  utility::flag_wait("mq_rm_step_07_b");
}

function private function_a2cc1c69a5b421a1(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rm_step_07_b");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set(#"hash_a8fa7d3fe35626d0");
    }

    var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");
    var_d139642dac99917c.var_f760bc2ef8df9ccf = 1;
  }

  profilestop();
}

function private function_3d3a816dac237582() {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_b364a320004f626c = zm_round_logic::function_c00961f92fc28240();
  } else {
    var_b364a320004f626c = max(15, zm_round_logic::function_c00961f92fc28240() + 5);
  }

  var_30085f70fc117162 = utility::getStruct("mqmi_ka_ra_to", "targetname");
  var_8d82cf78be6870d3 = {
    #var_b364a320004f626c: var_b364a320004f626c, #var_30085f70fc117162: var_30085f70fc117162, #var_17701b6cda5a0d3a: "zombie_karkinos", #count: 1
  };
  var_17bde51bbabc4ea6 = namespace_e495dd30b8e3f508::function_16c90682b43cace7(var_8d82cf78be6870d3);
  var_17bde51bbabc4ea6 callback::add("on_zombie_ai_killed", &function_34792857e22e1409);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_8668642c73327031", var_17bde51bbabc4ea6);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_34792857e22e1409(params) {
  var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");
  var_d139642dac99917c.completed = 0;
  var_d139642dac99917c.var_533d263c23329b50 = 0;
  var_d139642dac99917c function_80711b96bee36c72();
  var_d139642dac99917c setscriptablepartstate("body", "enabled");
  var_d139642dac99917c setscriptablepartstate("sfx", "power_on");
  var_d139642dac99917c setscriptablepartstate("sfx_loop", "on");
  var_d139642dac99917c setscriptablepartstate("usable", "enabled");
  var_d139642dac99917c namespace_e495dd30b8e3f508::function_1a3e351820ab994c();
  namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_8668642c73327031");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  utility::flag_set("mq_rm_step_07_b");
}

function private function_20d1739df0ac0381(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(zm_save::function_1dda3554974a999e()) {
    utility::flag_wait("begin_round_logic");
    var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");
    var_d139642dac99917c setscriptablepartstate("usable", "enabled");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_b364a320004f626c = zm_round_logic::function_c00961f92fc28240();
  } else {
    var_b364a320004f626c = max(15, zm_round_logic::function_c00961f92fc28240() + 5);
  }

  var_5b9a86092022ff31 = [zone_manager::function_14488b22d0abde53("zone_foundry_north"), zone_manager::function_14488b22d0abde53("zone_robot_foot"), zone_manager::function_14488b22d0abde53("zone_foundry_comms"), zone_manager::function_14488b22d0abde53("zone_foundry")];
  count = level.players.size > 1 ? 15 : 10;
  params = {
    #var_17701b6cda5a0d3a: "zombie_base", #var_88cfec949544ba31: "sprint", #var_55b4820aa585b4f0: count, #var_aad97459ddb147b7: count, #var_98f23c369371e8ec: 1, #var_1e899b25f3766233: 0, #var_d346909023f61570: var_b364a320004f626c, #var_b364a320004f626c: var_b364a320004f626c, #var_5b9a86092022ff31: var_5b9a86092022ff31, #name: "wave_radio_tower"};
  level thread namespace_e495dd30b8e3f508::function_901a247a61053ba6(params);
  utility::flag_wait("mq_rm_step_07_c");
}

function private function_a2cc1b69a5b41f6e(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("mq_rm_step_07_c");
  }

  if(namespace_e495dd30b8e3f508::function_af18f666095ad854("wave_radio_tower")) {
    namespace_e495dd30b8e3f508::function_19389ef61ee729d0("wave_radio_tower");
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c01102cf94fd91d6")) {
    var_1e83d52607d86d82 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c01102cf94fd91d6");

    foreach(light in var_1e83d52607d86d82) {
      light setscriptablepartstate(#"sat_zm_prop_light", #"light_on");
    }
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_38955e6c6cf7717d")) {
    var_239a3654e1747dee = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_38955e6c6cf7717d");

    foreach(light in var_239a3654e1747dee) {
      light setscriptablepartstate(#"sat_zm_prop_light", #"light_on");
    }
  }

  var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");
  var_d139642dac99917c setscriptablepartstate("usable", "disabled");
  var_d139642dac99917c.var_f760bc2ef8df9ccf = 2;
  var_d7d08cebd948bfb8 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_abb4726aa2b36131");
  var_d7d08cebd948bfb8 setscriptablepartstate("sfx", "communication activating");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function function_a20facf127b471ab() {}

function private function_fff6283d76d8c51() {
  self.var_f760bc2ef8df9ccf = 0;
  function_a9aca96ce894773a();
  self.var_702d33b897b599b2 = [];

  for(i = 0; i < 2; i++) {
    amp = math::lerp_fraction(1, 7, self.var_c60823282e971ebb[i]);
    freq = math::lerp_fraction(1, 8, self.var_dd4ec9a0e7aabfe3[i]);
    var_85446d6fe1c2d7b9 = {
      #freq: freq, #amp: amp
    };
    self.var_702d33b897b599b2[self.var_702d33b897b599b2.size] = var_85446d6fe1c2d7b9;
  }
}

function private function_a9aca96ce894773a() {
  self.var_c60823282e971ebb = [];
  self.var_dd4ec9a0e7aabfe3 = [];

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_eb0b5416404c1cf3 = [4, 2];
    var_eb0b5516404c1f26 = [5, 3];
    var_7e8661062960364b = [1, 6];
    var_7e8662062960387e = [2, 8];
    var_79e0d73b5df17099 = utility::cointoss();
    var_83feaa0e9aa77ec8 = utility::cointoss();
    level.var_41a9e596c74a0cf8.var_ec428ca55ae51c0e = var_79e0d73b5df17099;
    level.var_41a9e596c74a0cf8.var_ec428ba55ae519db = var_83feaa0e9aa77ec8;
    self.var_c60823282e971ebb = [var_eb0b5416404c1cf3[var_79e0d73b5df17099], var_eb0b5516404c1f26[var_83feaa0e9aa77ec8]];
    self.var_dd4ec9a0e7aabfe3 = [var_7e8661062960364b[var_79e0d73b5df17099], var_7e8662062960387e[var_83feaa0e9aa77ec8]];
    return;
  }

  var_64f90d65cb0d2402 = arrayrandomize([1, 2, 3, 4, 5, 6, 7]);
  var_42121c390e9a0e98 = arrayrandomize([1, 2, 3, 4, 5, 6, 7, 8]);

  for(i = 0; i < 2; i++) {
    var_84e69d0100e4b4c8 = var_64f90d65cb0d2402[i];
    var_ec1231eb7cd5d4e0 = var_42121c390e9a0e98[i];
    self.var_c60823282e971ebb[self.var_c60823282e971ebb.size] = var_84e69d0100e4b4c8;
    self.var_dd4ec9a0e7aabfe3[self.var_dd4ec9a0e7aabfe3.size] = var_ec1231eb7cd5d4e0;
  }
}

function private function_cf2ede8ce438b126(player) {
  var_f7cf027cb207538f = self.var_702d33b897b599b2[self.var_f760bc2ef8df9ccf];
  player namespace_1f55da66d893325b::function_4b8de1a9e27d3e0e(var_f7cf027cb207538f.freq, var_f7cf027cb207538f.amp);
}

function private function_fccfffa800d0a2b0() {
  var_c60823282e971ebb = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b").var_c60823282e971ebb;
  var_dd4ec9a0e7aabfe3 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b").var_dd4ec9a0e7aabfe3;
  iprintlnbold("<dev string:x24>" + var_c60823282e971ebb[0] + "<dev string:x2c>" + var_dd4ec9a0e7aabfe3[0] + "<dev string:x33>" + var_c60823282e971ebb[1] + "<dev string:x2c>" + var_dd4ec9a0e7aabfe3[1] + "<dev string:x40>");
}

function private function_a1a98f6fdde18371() {
  var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");
  var_d139642dac99917c.var_9547be81f3a08454 = var_d139642dac99917c.var_9547be81f3a08454 == level.var_41a9e596c74a0cf8.var_66d4a6fad90da8b8 ? level.var_41a9e596c74a0cf8.var_66d4a6fad90da8b8 * 1000 : level.var_41a9e596c74a0cf8.var_66d4a6fad90da8b8;
}

function function_a5e580aeb7e1026a() {}

function private function_e8eab0897dbdb3fe(player) {
  self setscriptablepartstate("usable", "disabled");
  self.var_60a18211288345a4 = player;
  thread function_94747e59b1e54928(player);
  return true;
}

function private function_d7d86acbc6cc1ed7(player) {
  self.var_60a18211288345a4 = undefined;

  if(self.var_d46b85cfdf61574e) {
    self setscriptablepartstate("body", "disabled");
    self setscriptablepartstate("sfx", "shut_down");
    self setscriptablepartstate("sfx_loop", "off");
    self.failed = 1;

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set(#"hash_a8fa8c3fe356404d");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }
  }

  if(!self.completed && !self.failed) {
    utility::delaycall(1, &setscriptablepartstate, "usable", "enabled");
  }
}

function private function_88b0a84570ca995(interact, player) {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/percival_hint", #type: "HINT_BUTTON"};
  }

  return {
    #description: &"", #title: &"", #type: "HINT_NOBUTTON"};
}

function private function_94747e59b1e54928(player) {
  player namespace_1f55da66d893325b::function_29215231924e9130(self.widget, self.freq, self.amp, self.peaks, self.rate, self.falloff, self.perturbation, self.allow_exit, self.match_frequency, self.difficulty, self.time, 0, self.param, self.use_set_frequencies, self.use_stick_rotation_controls);
  function_cf2ede8ce438b126(player);
  thread function_5f0a32915c8d8b15();
  thread function_76c7eb175de354c5();
  thread function_a60225eac90df5be();

  if(!self.var_533d263c23329b50) {
    self.var_533d263c23329b50 = 1;
    thread function_b5304dc1c54d1ace(player);
  }
}

function function_76c7eb175de354c5() {
  self notify(#"hash_40e75ecf389a8ad4");
  self endon(#"hash_40e75ecf389a8ad4");
  level endon(#"game_ended");
  self.var_60a18211288345a4 endon(#"frequency_match_puzzle_timeout");
  self.var_60a18211288345a4 waittill(#"hash_ab6f2341fd1e1df0");
  thread function_ba7f73be6f03400c(self.var_60a18211288345a4);
  namespace_e495dd30b8e3f508::function_d45a8a402f34aabd(self.var_60a18211288345a4);
}

function function_a60225eac90df5be() {
  self notify(#"hash_4925a7c4d9d4eee");
  self endon(#"hash_4925a7c4d9d4eee");
  level endon(#"game_ended");
  self.var_60a18211288345a4 endon(#"hash_ab6f2341fd1e1df0");
  self.var_60a18211288345a4 utility::waittill_any("frequency_match_puzzle_timeout", "frequency_match_puzzle_closed");
  self notify(#"frequency_match_puzzle_closed");
  namespace_e495dd30b8e3f508::function_d45a8a402f34aabd(self.var_60a18211288345a4);
}

function private function_b5304dc1c54d1ace(player) {
  level endon(#"game_ended");
  level endon(#"hash_25e7cd7b02931ba");
  utility::waittill_notify_or_timeout("limited_interact_failed", self.var_9547be81f3a08454);
  level notify(#"hash_f90d2caa29cf52bb");
  self setscriptablepartstate("body", "disabled");
  self setscriptablepartstate("sfx", "shut_down");
  self setscriptablepartstate("sfx_loop", "off");
  function_703de298547ab03b();
}

function private function_703de298547ab03b() {
  level endon(#"game_ended");

  if(self.var_60a18211288345a4) {
    self.var_60a18211288345a4 notify(#"frequency_match_puzzle_timeout");
    level notify(#"frequency_match_puzzle_timeout");
    self.var_60a18211288345a4 namespace_1f55da66d893325b::function_5de683bf6f9d243c(1);
  }

  self.failed = 1;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_set(#"hash_a8fa8c3fe356404d");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  wait level.var_41a9e596c74a0cf8.var_ae1f10f1861dfc53;
  function_79b62e1ba0c349ac();
}

function private function_79b62e1ba0c349ac() {
  self setscriptablepartstate("body", "enabled");
  self setscriptablepartstate("sfx", "power_on");
  self setscriptablepartstate("sfx_loop", "on");
  self setscriptablepartstate("usable", "enabled");
  self.var_533d263c23329b50 = 0;
  self.failed = 0;
  namespace_e495dd30b8e3f508::function_1a3e351820ab994c();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    utility::flag_clear(#"hash_a8fa8c3fe356404d");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_ba7f73be6f03400c(player) {
  level endon(#"game_ended");
  self.completed = 1;
  self.var_f760bc2ef8df9ccf++;
  self setscriptablepartstate("sfx", "success");

  if(!utility::flag("mq_rm_step_07_b")) {
    utility::flag_set("mq_rm_step_07_b");
  }

  switch (self.var_f760bc2ef8df9ccf) {
    case 1:
      var_7a479174b4ae0616 = structcopy(level.var_10efc9d9dc11859a.defaults);
      var_7a479174b4ae0616.var_6ed34c49f5baf418 = 150;
      var_7a479174b4ae0616.var_5e7c18e164f57b3e = 100;
      var_7a479174b4ae0616.var_cc48735c9f8faaca = 2;
      var_7a479174b4ae0616.var_2a1b17b60632a51d = 4;
      var_7a479174b4ae0616.var_c6318ece6fa18364 = 0.75;
      var_7a479174b4ae0616.var_f9c3b05777df4fb3 = var_7a479174b4ae0616.var_6ed34c49f5baf418 * (var_7a479174b4ae0616.var_cc48735c9f8faaca - 2);
      dialogue = !player zm_vo::function_ffbc5f3a740d86ad() ? "dx_zm_lomn_1rrt_typa_ml1casig1" : "dx_zm_lomn_1rrt_typa_ml1casig1pu";
      level namespace_e495dd30b8e3f508::function_a8b578b47e763d0f(dialogue);
      level thread namespace_fd6e7881c1ce461f::function_eeab64c5ad43e1ed(var_7a479174b4ae0616, player, undefined, self.var_ec82b59cdd178cb1[1].origin);
      wait 1;

      if(player) {
        player thread zm_vo::function_8c1a12974bd11f01(#"hash_348eb2e169407495", #"hash_5212ed7ec42f115a");
      }

      break;
    case 2:
      dialogue = !player zm_vo::function_ffbc5f3a740d86ad() ? "dx_zm_lomn_1rrt_typa_ml1casig2" : "dx_zm_lomn_1rrt_typa_ml1casig2pu";
      level namespace_e495dd30b8e3f508::function_a8b578b47e763d0f(dialogue);
      level thread namespace_fd6e7881c1ce461f::function_eeab64c5ad43e1ed(undefined, player, undefined, self.var_ec82b59cdd178cb1[2].origin);
      self.var_9b13ba89d45990d = player;
      break;
    default:
      break;
  }

  thread function_3a079bbd2ba985c1();
}

function private function_3a079bbd2ba985c1() {
  level waittill(#"hash_6f072cd3f4b76a1f");

  if(self.var_f760bc2ef8df9ccf != 2) {
    wait 1;
    self setscriptablepartstate("body", "disabled");
    self setscriptablepartstate("sfx", "shut_down");
    self setscriptablepartstate("sfx_loop", "off");
    function_3d3a816dac237582();
    return;
  }

  dialogue = !self.var_9b13ba89d45990d || !self.var_9b13ba89d45990d zm_vo::function_ffbc5f3a740d86ad() ? "dx_zm_lomn_1rrt_typa_ml1casigscs" : "dx_zm_lomn_1rrt_typa_ml1casigscspu";
  level thread namespace_e495dd30b8e3f508::function_a8b578b47e763d0f(dialogue);
  utility::flag_set("mq_rm_step_07_c");
}

function private function_5f0a32915c8d8b15() {
  self notify(#"hash_7c0daaa6af4ea458");
  self endon(#"hash_7c0daaa6af4ea458");
  level endon(#"game_ended");
  level endon(#"hash_f90d2caa29cf52bb");
  self endon(#"frequency_match_puzzle_closed");
  var_943a0e7a5b7e5f62 = self.var_60a18211288345a4.var_38a5b2e851fe7867;

  while(true) {
    function_398bc9ee922d91fd("radio_puzzle_freq", var_943a0e7a5b7e5f62.var_44d36925a7312a1a);
    function_398bc9ee922d91fd("radio_puzzle_amp", var_943a0e7a5b7e5f62.var_4b6b53fd75a0fa6e);
    wait 0.1;
  }
}

function private function_7d6d583ab952aca6(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  station = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_25f192b7bac57fef");
  station.controller setscriptablepartstate(station.controller function_84ad2f70189ee7c3(), #"visible");
  level callback::add(#"player_item_pickup", &function_d702d3a3b631c7be);
  utility::flag_wait("mq_rm_step_08");
}

function private function_60062c48e78b8ca1(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_25f192b7bac57fef")) {
    station = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_25f192b7bac57fef");
  }

  setomnvar(o "ui_item_bernard_secondary_allowed", 1);
  level.var_6eb19557a84e3314.var_f0aea41dde4e372b = 2;
  level thread namespace_e495dd30b8e3f508::function_f21a15d97f7a2fef(#"hash_1cf6ace19aa81eb4");
  level callback::remove(#"player_item_pickup", &function_d702d3a3b631c7be);

  if(skipped || var_e4988207ae5366a6) {
    if(!var_e4988207ae5366a6) {
      if(station && station.controller && level.player && isalive(level.player)) {
        common_item::function_22b9c8f7c5be4264(station.controller, station.controller function_84ad2f70189ee7c3(), #"visible", level.player, 0);
      }
    } else if(station.controller) {
      station.controller freescriptable();
    }

    level.var_6eb19557a84e3314.var_57e92172af563c97 = 1;
    utility::flag_set("mq_rm_step_08");
    zm_quest::function_b57dfe9625966b0b(#"hash_b92f39da6a91c324", 0, #"robot_controller", 2);
  }

  utility::flag_set("mq_rm_core");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_d702d3a3b631c7be(params) {
  if(params.itembundle.scriptable == % "zmloot_sat_locust_quest_bernard_secondary") {
    level.var_6eb19557a84e3314.var_57e92172af563c97 = 1;
    utility::flag_set("mq_rm_step_08");
    zm_quest::function_b57dfe9625966b0b(#"hash_b92f39da6a91c324", 0, #"robot_controller", 2);
    zm_quest::function_55fa563df88a2834(#"hash_b92f39da6a91c324", #"robot_controller", 2, params.player);
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
  }
}

function __debug() {}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  zm_quest::function_bc99f123a684344f(#"hash_d1612ed5d50da819");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x43>", "<dev string:x5b>", &function_21988422556ff49);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6f>", "<dev string:x86>", &function_11eae50b443dcf25);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x98>", "<dev string:xae>", &function_53b77a087164911d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xbd>", "<dev string:xbd>", &function_fccfffa800d0a2b0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xda>", "<dev string:xda>", &function_a1a98f6fdde18371);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_21988422556ff49() {
  zm_utility::open_sesame();
  var_3fb6e6959465a40a = [#"hash_b92f39da6a91c324", #"hash_709d77ab2b2005c5"];

  foreach(quest in var_3fb6e6959465a40a) {
    if(!zm_quest::function_99235977fdf12feb(quest)) {
      zm_quest = zm_quest::get_quest(quest);

      foreach(step in zm_quest.steps) {
        zm_quest::function_e65609834444650c(step);
      }
    }
  }
}

function private function_11eae50b443dcf25() {
  if(utility::flag("<dev string:xfe>")) {
    utility::flag_clear("<dev string:xfe>");
    return;
  } else {
    utility::flag_set("<dev string:xfe>");
  }

  crates = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_66bc71bf51846d35");

  foreach(crate in crates) {
    debug::sphere(crate, 16, (1, 1, 1), undefined, "<dev string:xfe>");
    debug::print3d(crate, crate.contents, (1, 1, 1), undefined, "<dev string:xfe>", "<dev string:x10a>", 1, 1, 16);
  }
}

function private function_53b77a087164911d() {
  level.players[0] thread function_3ad6e87e72a67bf4();
}

function private function_3ad6e87e72a67bf4() {
  widget = "<dev string:x110>";
  freq = getdvarfloat(@ "hash_9b67d25c4999a6f9", 5);
  amp = getdvarfloat(@ "hash_553c115320d52b37", 0.4);
  peaks = getdvarint(@ "hash_411634c3c5fe1541", 0);
  rate = getdvarfloat(@ "hash_32386642f47d147d", 5);
  falloff = getdvarint(@ "hash_952c72208c56969a", 0);
  perturbation = getdvarfloat(@ "hash_af063f56e2f77dc2", 0);
  allow_exit = 1;
  match_frequency = 1;
  difficulty = getDvar(@ "hash_bc43c7e6420e6716", "<dev string:x13a>");
  time = getdvarfloat(@ "hash_2c622112a9dc546", 1);
  var_194c3ef49c0313d9 = 0;
  param = "<dev string:x141>";
  use_set_frequencies = 1;
  use_stick_rotation_controls = 1;
  namespace_1f55da66d893325b::function_29215231924e9130(widget, freq, amp, peaks, rate, falloff, perturbation, allow_exit, match_frequency, difficulty, time, var_194c3ef49c0313d9, param, use_set_frequencies, use_stick_rotation_controls);
  namespace_1f55da66d893325b::function_4b8de1a9e27d3e0e(0.5, 0.5);
  self waittill(#"frequency_match_puzzle_closed");
}

function gas_onentertrigger(trigger) {
  if(!isDefined(self.gastriggerstouching)) {
    self.gastriggerstouching = [];
  }

  entnum = trigger getentitynumber();
  self.gastriggerstouching[entnum] = trigger;
  self.lastgastouchtime = gettime();
  self notify(#"hash_9292d26860c37712");
  thread gas_grenade::function_5f57379dc2327524(trigger.owner, trigger);
  thread gas_grenade::function_1505269c0f0de5aa(trigger);

  if(self.gastriggerstouching.size >= 1) {
    thread gas_grenade::gas_applyspeedredux();
    thread gas_applyblur();
    thread function_a44651426befb4e2(trigger.owner);
  }

  if(!isDefined(self.loopingcoughaudio)) {
    white_phosphorus::enableloopingcoughaudio(trigger.owner);
  }

  return entnum;
}

function gas_onexittrigger(trigger) {
  triggerid = trigger getentitynumber();
  assert(isDefined(triggerid), "<dev string:x148>");

  if(!isDefined(self.gastriggerstouching)) {
    return;
  }

  self.gastriggerstouching[triggerid] = undefined;
  self.lastgastouchtime = gettime();

  if(self.gastriggerstouching.size == 0) {
    thread function_a72b7cc6cf273c45(trigger);
  }
}

function function_a72b7cc6cf273c45(trigger) {
  self endon(#"hash_9292d26860c37712");
  var_ac255db0656a7936 = trigger.owner.entnum ?? utility::get_entity_number(trigger.owner);
  wait 0.25;

  if(!isDefined(self)) {
    return;
  }

  thread gas_grenade::gas_removespeedredux();
  thread gas_removeblur(var_ac255db0656a7936);
  white_phosphorus::disableloopingcoughaudio();
  self notify(#"gas_exited");
}

function function_5f57379dc2327524(owner, trigger) {
  utility::waittill_any("death_or_disconnect", "last_stand_enter", "start_hallucination_immunity");
  gas_grenade::gas_clear(!player::isreallyalive(self));
}

function gas_watchtriggerexit() {
  self endon(#"death");

  while(true) {
    foreach(id, player in self.playersintrigger) {
      if(!isDefined(player)) {
        self.playersintrigger[id] = undefined;
        continue;
      }

      if(!player player::isreallyalive()) {
        continue;
      }

      if(player istouching(self) && !gas_grenade::function_8de1f4bd0dc11222(player) && !player.var_193dad851d6389a4) {
        continue;
      }

      self.playersintrigger[player getentitynumber()] = undefined;
      player thread gas_onexittrigger(self);
    }

    waitframe();
  }
}

function gas_applyblur() {
  self endon(#"death_or_disconnect");
  self notify(#"gas_modify_blur");
  self endon(#"gas_modify_blur");

  if(isDefined(self.perks["specialty_hallucination_immunity"])) {
    return;
  }

  bundle = level.equipment.table["equip_gas_grenade"].bundle;
  shockassetname = bundle.var_b45d254cca07a4d3;

  if(isDefined(self.gastriggerstouching)) {
    foreach(trigger in self.gastriggerstouching) {
      if(isDefined(trigger) && trigger.owner == self) {
        if(getdvarint(@ "hash_6c7fd12a611ca1e8", 0) == 1) {
          break;
        }

        shockassetname = bundle.gas_grenade_light_shock;
      }
    }
  }

  gas_grenade::function_dcb13d23fa969d90();

  while(true) {
    shellshock_utility_cpmp::_shellshock(shockassetname, #"gas", 0.75, 0);
    wait 0.3;
  }
}

function gas_removeblur(var_ac255db0656a7936) {
  self notify(#"gas_modify_blur");
}

function function_a44651426befb4e2(triggerowner) {
  self endon(#"gas_exited");
  self endon(#"death_or_disconnect");
  var_d11a327929f8b79 = getdvarfloat(@ "hash_2ef09b292af0ff6d", 1);
  var_52d22ca9520a034b = getdvarfloat(@ "hash_e0de3305bf9cea1b", 1.5);

  for(;;) {
    childthread gas_applycough(triggerowner, 1);
    wait randomfloatrange(var_d11a327929f8b79, var_52d22ca9520a034b);
  }
}

function gas_applycough(attacker, fromimpact) {
  var_f51647acde95eb6d = isDefined(self.perks["specialty_gas_grenade_resist"]);
  var_b660048a0793257a = self == attacker;

  if(!var_b660048a0793257a && var_f51647acde95eb6d || self getinairpocket()) {
    return;
  }

  isheavy = 0;

  if(fromimpact) {
    isheavy = 1;
  }

  if(!self.gascoughinprogress || fromimpact) {
    thread gas_queuecough(isheavy);
  }
}

function gas_queuecough(isheavy) {
  self endon(#"death_or_disconnect");
  self endon(#"gas_clear_cough");
  self endon(#"gas_exited");
  self notify(#"hash_bb760103ee0ee43f");
  self endon(#"hash_bb760103ee0ee43f");
  var_458c575e2b8c77cf = gettime() + 1000;

  while(gas_grenade::gas_coughisblocked()) {
    waitframe();
  }

  if(isheavy && gettime() > var_458c575e2b8c77cf) {
    isheavy = 0;
  }

  thread gas_begincoughing(isheavy);
}

function gas_begincoughing(isheavy) {
  self endon(#"death_or_disconnect");
  self endon(#"gas_clear_cough");
  self notify(#"gas_begin_coughing");
  self endon(#"gas_begin_coughing");

  if(!isnullweapon(self getheldoffhand())) {
    childthread gas_grenade::gas_takeheldoffhand();
  }

  self.gascoughinprogress = 1;
  var_af26ed837ee66f07 = scripted_weapons::function_caecacdee1ff27f4(#"gas_cough_light");
  var_4e22443d07a9c648 = scripted_weapons::function_caecacdee1ff27f4(#"gas_cough_heavy");

  if(self hasweapon(var_af26ed837ee66f07)) {
    inventory_utility::_takeweapon(var_af26ed837ee66f07);
  }

  if(self hasweapon(var_4e22443d07a9c648)) {
    inventory_utility::_takeweapon(var_4e22443d07a9c648);
  }

  weaponobj = isheavy ? var_4e22443d07a9c648 : var_af26ed837ee66f07;
  duration = isheavy ? 3.33 : 1.833;
  val::set("gas_grenade", "supers", 0);
  self giveandfireoffhand(weaponobj);
  childthread gas_grenade::gas_monitorcoughweaponfired(weaponobj);
  childthread gas_grenade::gas_monitorcoughweapontaken(weaponobj);
  childthread gas_grenade::gas_monitorcoughduration(duration);
  utility::waittill_any("gas_coughWeaponFired", "gas_coughWeaponTaken", "gas_coughDuration");
  val::reset("gas_grenade", "supers");

  if(self hasweapon(weaponobj)) {
    inventory_utility::_takeweapon(weaponobj);
  }

  self.gascoughinprogress = undefined;
}

function sweepgas() {
  thread gas_destroytrigger();
}

function gas_destroytrigger() {
  if(isDefined(self)) {
    foreach(player in self.playersintrigger) {
      if(!isDefined(player)) {
        continue;
      }

      self.playersintrigger[player getentitynumber()] = undefined;
      player thread gas_onexittrigger(self);
    }
  }

  ent_manager::deregisterspawn();

  if(isDefined(self.badplace)) {
    destroynavobstacle(self.badplace);
  }

  if(isDefined(self)) {
    if(self.owner && self.owner.var_76859c7605be8ce0) {
      self.owner.var_76859c7605be8ce0 = arrayremove(self.owner.var_76859c7605be8ce0, self);
    }

    self delete();
  }

  if(isarray(level.var_9f723c1b2e8c3484)) {
    level.var_9f723c1b2e8c3484 = function_5713d46873b29625(level.var_9f723c1b2e8c3484);
  }
}

function private function_cb7cf10550b2290(attacker) {
  shockdata = spawnStruct();
  shockdata.tableinfo = weapon::getequipmenttableinfo("equip_shockstick");
  shockdata.owner = attacker;
  shockdata.team = attacker.team;
  shockdata.origin = attacker.origin;
  shockdata.weapon = shockdata.tableinfo.objweapon;
  shockdata.tableinfo.var_f3447a3874df563f = 0;
  shockdata.tableinfo.var_9891ed88bcd38fd2 = 1;
  shockdata.tableinfo.var_c6920ebeb7833310 = 1;
  shockdata.tableinfo.var_cd1e9f6afbf90d3a = 1;
  shockdata.tableinfo.bundle.var_f232776b54e76cfa = 0.3;
  shockdata.tableinfo.bundle.var_860545b754d7ecc0 = 2.5;
  shockdata.tableinfo.bundle.var_c8bb02c8c8cd0442 = 30;
  shockdata.tableinfo.bundle.shockstick_tickinterval = 0.2;
  shockdata.tableinfo.bundle.var_4c6cc0f99efbb64f = 1;
  return shockdata;
}