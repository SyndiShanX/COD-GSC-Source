/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\perks\zombie\perk_w_mod.gsc
*********************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\currency.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_734dce84c468439b;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;

#namespace namespace_3b70075e85173edb;

function private autoexec __init__system__() {
  system::register("specialty_w_mod", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_c64d4cde207ebede();
}

function function_c64d4cde207ebede() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_w_mod" + "init_complete");
  level._effect[#"hash_96a40ab1d50a949f"] = loadfxasset("vfx_sat_gameplay_zm_ai_wisp_tea_demon_suck_soul_base_zmb_torso");
  level._effect[#"hash_8f756c5bbf505719"] = level._effect[#"hash_96a40ab1d50a949f"];
  level._effect[#"hash_3075ba01bb1eb658"] = level._effect[#"hash_96a40ab1d50a949f"];
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");

  level thread function_1292b0945a97d195();

  str_currency = currency::function_445f3db498a93435("specialty_w_mod");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_w_mod");
  level thread zombie_perks::function_a01321e09bcca843("specialty_w_mod", str_currency, var_fcb7626c79b3c98f, &function_dea6ec180cb849b7, &function_9868471f53ccd285);
  utility::registersharedfunc(#"w_mod", #"hash_f5a9afab08f0dcea", &function_de79bd3b0e276b33);
  utility::registersharedfunc(#"w_mod", #"hash_f55a11e321b0a83d", &function_83edc9631d14829c);
  utility::registersharedfunc(#"w_mod", #"hash_a187578a9a957570", &function_4445ffadece93a9);
  utility::registersharedfunc(#"w_mod", #"hash_7e27e1ea99105179", &function_c8261e94c9ddb378);
  utility::registersharedfunc(#"w_mod", #"hash_99ea4242fa8d9ae3", &function_2ba31641db668862);
  level utility::flag_set("specialty_w_mod" + "init_complete");
}

function function_8266614527308805(vfxid) {
  level._effect[#"hash_4f5040b8d78e270"] = vfxid;
}

function function_1c2aa29489437190() {
  level._effect[#"hash_4f5040b8d78e270"] = undefined;
}

function function_8b4439e8e8b05190(vfxid) {
  level._effect[#"hash_695af3358a9e5add"] = vfxid;
}

function function_e9cfd9ce98cc289b() {
  level._effect[#"hash_695af3358a9e5add"] = undefined;
}

function function_bde7ad132a5210c7(vfxid) {
  level._effect[#"hash_52a1b0c755c6efca"] = vfxid;
}

function function_1ff2345cd091e1cc() {
  level._effect[#"hash_52a1b0c755c6efca"] = undefined;
}

function private function_ccdaa0a0c98b1c26() {
  return level._effect[#"hash_4f5040b8d78e270"] ?? utility::callsharedfunc(#"zombie", #"hash_b8d2e46cea84f289", self.var_4fd5ac47a9bd8c18.var_7e677f36a8fc83aa, "damage") ?? level._effect[#"hash_96a40ab1d50a949f"];
}

function private function_131c66d613ed8be0() {
  return level._effect[#"hash_52a1b0c755c6efca"] ?? utility::callsharedfunc(#"zombie", #"hash_b8d2e46cea84f289", self.var_4fd5ac47a9bd8c18.var_7e677f36a8fc83aa, "spawn") ?? level._effect[#"hash_8f756c5bbf505719"];
}

function private function_e004d0a963719d1d() {
  return level._effect[#"hash_695af3358a9e5add"] ?? utility::callsharedfunc(#"zombie", #"hash_b8d2e46cea84f289", self.var_4fd5ac47a9bd8c18.var_7e677f36a8fc83aa, "despawn") ?? level._effect[#"hash_3075ba01bb1eb658"];
}

function function_dea6ec180cb849b7() {
  function_e883cae10d830490();
}

function function_9868471f53ccd285(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  function_1fce1a8a18585596();
}

function function_e883cae10d830490() {
  if(level.perkbundles["specialty_w_mod"]) {
    zombie_perks::function_5d65c3d58cc084ec("specialty_w_mod");

    if(!level callback::exists(#"on_ai_killed", &function_7e4e1c6c39fc475d)) {
      level callback::add(#"on_ai_killed", &function_7e4e1c6c39fc475d);
    }

    self.var_77456b5cca824efe = 1;
  }
}

function function_1fce1a8a18585596() {
  if(level.perkbundles["specialty_w_mod"]) {
    zombie_perks::function_25539251d02082("specialty_w_mod");
    level callback::remove(#"on_ai_killed", &function_7e4e1c6c39fc475d);

    if(self) {
      self.var_3f4ab11e0fd7c0e6 = 0;

      if(!(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_savior") && self.var_4fd5ac47a9bd8c18 && player::isinlaststand(self))) {
        if(self.var_4fd5ac47a9bd8c18) {
          self.var_4fd5ac47a9bd8c18 thread function_4445ffadece93a9(self);
        }
      }
    }
  }
}

function private function_7e4e1c6c39fc475d(params) {
  if(!isPlayer(params.eattacker)) {
    return;
  }

  if(level.var_8eb019fd327a4643) {
    return;
  }

  player = params.eattacker;

  if(!player zombie_perks::has_perk("specialty_w_mod")) {
    return;
  }

  if(player.var_4fd5ac47a9bd8c18) {
    return;
  }

  cooldowntime = level.perkbundles["specialty_w_mod"].var_ce1ac47f686dfaf4 ?? 0;

  if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_haste")) {
    cooldowntime -= level.zombie_augments[#"w_mod_haste"].var_e04e5c3533d67c4d ?? 0;
  }

  cooldowntime = utility::function_4b74c15943231980(cooldowntime);
  var_ed3b071518ff386b = player.var_77456b5cca824efe;

  if(level.var_f1c54646e394530) {
    var_e6fd155d8a70433b = level.var_f1c54646e394530;
  }

  if(level.var_1841284cde59f340) {
    var_ed3b071518ff386b = level.var_1841284cde59f340;
  }

  if(!player.var_3f4ab11e0fd7c0e6 || player.var_3f4ab11e0fd7c0e6 && gettime() >= player.var_3f4ab11e0fd7c0e6 + cooldowntime || var_e6fd155d8a70433b) {
    if(!isDefined(player.var_b997ab5ebe9a1057)) {
      player.var_b997ab5ebe9a1057 = 0;
    }

    player.var_b997ab5ebe9a1057++;

    if(player.var_b997ab5ebe9a1057 >= level.perkbundles["specialty_w_mod"].var_76b6fd591d237684 || var_ed3b071518ff386b) {
      player.var_3f4ab11e0fd7c0e6 = gettime();

      iprintlnbold("<dev string:x24>");

      player thread function_d46674d3b5d32438();
      player.var_b997ab5ebe9a1057 = 0;
      player.var_77456b5cca824efe = undefined;
    }
  }
}

function function_d46674d3b5d32438(overrideparams) {
  self notify(#"hash_f78f5b7303458a0c");
  self endon(#"hash_f78f5b7303458a0c");
  scriptable = overrideparams.scriptable ?? level.perkbundles["specialty_w_mod"].var_10289c72a22feea1;
  origin = self getEye() + anglesToForward(self.angles) * 50 + anglestoright(self.angles) * 50;
  angles = self.angles;
  spawn_point = origin;
  wisp = spawnscriptable(scriptable, spawn_point, angles);
  wisp.var_bb035c0551548452 = overrideparams.var_29b893244d6d4008 ?? level.perkbundles["specialty_w_mod"].var_bb035c0551548452;
  wisp.var_1ceaa502bfb4398e = overrideparams.var_c2613e85d84857b ?? level.perkbundles["specialty_w_mod"].var_1ceaa502bfb4398e;
  wisp.var_83e0c7e6434855e5 = overrideparams.var_50e57d8d479062f6 ?? level.perkbundles["specialty_w_mod"].var_83e0c7e6434855e5;
  wisp.var_fbe49475015973ae = overrideparams.var_a7c29cfa649167e0 ?? level.perkbundles["specialty_w_mod"].var_fbe49475015973ae;
  wisp.var_61db20a999482609 = overrideparams.var_1d14185e5468202d ?? level.perkbundles["specialty_w_mod"].var_61db20a999482609;
  wisp.var_c30086d245483308 = overrideparams.var_d7fa33d8c5c34c60 ?? level.perkbundles["specialty_w_mod"].var_c30086d245483308;
  wisp.var_4e6632480cfff133 = overrideparams.var_7892c5262ff4f631 ?? level.perkbundles["specialty_w_mod"].var_4e6632480cfff133;
  wisp.var_bb063e46d21339cf = overrideparams.var_fdb6168f1d68ffcf ?? level.perkbundles["specialty_w_mod"].var_bb063e46d21339cf;
  wisp.var_8bd6a439e83d23f8 = overrideparams.var_713046cb6ef620e7;
  wisp.var_39ba408da99f8d3d = overrideparams.var_f289150eafcfea7e;
  wisp.var_547b9cc4b23498d = overrideparams.var_824f15a6c14f90ee ?? 1;
  wisp.var_a3ea15f1c39b0ee0 = overrideparams.var_efdbf10c02afb60d ?? 1;
  wisp.var_990ae4ab6dffedb6 = overrideparams.var_b99b620b858cb1c5 ?? 1;
  wisp.var_43ca8673c4e4f107 = overrideparams.var_faffb31392787da0;
  wisp.var_d36ada6487c143f6 = overrideparams.var_112369a470e1652 ?? 0;
  wisp.var_4a017c0978d3b6a7 = self getcurrentprimaryweapon();
  wisp.var_cb7b53471c8f3170 = overrideparams.var_cb7b53471c8f3170 ?? "<explicitweaponnone>";
  wisp.var_21c148796dcc185f = 1;
  wisp.var_aa7e245657079f22 = "default";
  wisp.var_f01ce923d94f8 = 115;
  wisp.var_d7a78fa45c26c2cd = 95;
  wisp.e_mover = utility::spawn_model("tag_origin", spawn_point, angles);

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_extension")) {
    wisp.var_bb063e46d21339cf += level.zombie_augments[#"w_mod_extension"].var_c8e43979d5d7f91f;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_demon_mask")) {
    wisp.var_c30086d245483308 = level.zombie_augments[#"w_mod_demon_mask"].var_e3d0eb79fd6fe167;
    wisp.var_fbe49475015973ae *= 0.1;
    wisp.var_aa7e245657079f22 = "demon";
    wisp.var_7e677f36a8fc83aa = "_wrath";
    wisp.var_e1699d0305dec76e = 1;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_will_o_wisp")) {
    wisp.var_c30086d245483308 = level.zombie_augments[#"w_mod_will_o_wisp"].var_e3d0eb79fd6fe167;
    wisp.var_aa7e245657079f22 = "monkey";
    wisp.var_7e677f36a8fc83aa = "_distraction";
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_savior")) {
    if(!isDefined(self.var_255c1221fdd90932)) {
      self.var_255c1221fdd90932 = 3;
    }

    wisp.var_aa7e245657079f22 = "fox";
    wisp.var_7e677f36a8fc83aa = "_salvation";

    if(self.var_255c1221fdd90932 > 0) {
      val::set("w_mod_savior", "allow_last_stand", 1);
    } else {
      val::reset("w_mod_savior", "allow_last_stand");
    }
  }

  self.var_4fd5ac47a9bd8c18 = wisp;
  params = spawnStruct();
  params.owner = self;
  params.wisp = wisp;
  level callback::callback("w_mod_spawned", params);

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_pretty_mask")) {
    thread utility::callsharedfunc(#"zombie", #"hash_22cc15f7a077344e");
    wisp.var_aa7e245657079f22 = "lady";
    wisp.var_7e677f36a8fc83aa = "_benevolence";
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_fetcher")) {
    thread utility::callsharedfunc(#"zombie", #"hash_4e197dc8416370b7");
  }

  wisp.e_mover.state = wisp.var_aa7e245657079f22;
  wisp.owner = self;
  wisp.var_4e15bbb6dd63e954 = 1;
  wisp utility::scriptable_setparententity(wisp.e_mover);

  if(!isDefined(wisp.var_7e677f36a8fc83aa)) {
    wisp.var_7e677f36a8fc83aa = "";
  }

  wisp utility::function_7c10ea82c1e305b8("wisp", "on" + wisp.var_7e677f36a8fc83aa);
  wisp utility::function_7c10ea82c1e305b8("audio", "on_" + wisp.var_aa7e245657079f22);
  wisp thread function_ff01c7176a918beb(self);
  var_5717ef87aa6d5cdc = 1;
  playFXOnTag(function_131c66d613ed8be0(), wisp.e_mover, "tag_origin");
  wisp thread function_26b507986e9824ed(self);
  wisp thread function_9b1b29b9e04e1b47(self);
  val::set("w_mod", "ignore_afk", 1);

  while(wisp) {
    if(!isent(wisp.e_mover)) {
      return;
    }

    if(!isPlayer(self)) {
      wisp function_4445ffadece93a9(self);
      return;
    }

    if(level utility::flag("zm_game_over")) {
      wisp function_4445ffadece93a9(self);
      return;
    }

    if(self.sessionstate == "dead" || self.sessionstate == "spectator") {
      wisp function_4445ffadece93a9(self);
      return;
    }

    if(self.var_d1c4c78b9fb7d153) {
      wait level.framedurationseconds;
      continue;
    }

    if(wisp && wisp.var_d1e820894084abac && isalive(wisp.var_d1e820894084abac)) {
      if(distancesquared(wisp.var_d1e820894084abac.origin, wisp.origin) < 1000) {
        wait 1;
        continue;
      }
    } else if(wisp.var_d1e820894084abac && (wisp.var_d1e820894084abac.health <= 0 || !isalive(wisp.var_d1e820894084abac))) {
      wisp.var_d1e820894084abac = undefined;
    }

    if(!wisp.var_ae7d8f34f27e6eea) {
      var_824d754551b7938e = function_697106fc6eeb6a75(self.origin, wisp.var_bb035c0551548452, wisp.var_d36ada6487c143f6);
      wisp.var_ae7d8f34f27e6eea = var_824d754551b7938e;

      if(!isDefined(wisp.distance_to_target)) {
        wisp.distance_to_target = 0;
      }

      if(var_824d754551b7938e) {
        if(!isDefined(var_824d754551b7938e.var_270eef9780ddfbb2)) {
          var_824d754551b7938e.var_270eef9780ddfbb2 = 0;
        }

        if(var_824d754551b7938e != wisp.var_381a02b0aab97514) {
          wisp.var_8588d15e84292ee8 = 0.4;

          if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_demon_mask")) {
            wisp.var_8588d15e84292ee8 = 0.01;
          }
        }
      }
    }

    if(wisp.force_target) {
      var_824d754551b7938e = undefined;
    }

    var_f858f88d3fd1b077 = 0;
    var_bdd5725ddde1a788 = self getcentroid();

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_pretty_mask")) {
      wisp.var_4e15bbb6dd63e954 = 0;
    }

    if(isent(var_824d754551b7938e) && isalive(var_824d754551b7938e)) {
      var_bdd5725ddde1a788 = var_824d754551b7938e getcentroid();

      if(var_824d754551b7938e namespace_b76ff2659823e89d::is_crawling()) {
        var_f858f88d3fd1b077 = function_5da553f86a08cf57(wisp, var_bdd5725ddde1a788, 0);
      } else {
        var_f858f88d3fd1b077 = function_5da553f86a08cf57(wisp, var_bdd5725ddde1a788);
      }

      if(utility::getsharedfunc(#"zombie", #"hash_a016072684a7a2ff")) {
        if(!utility::callsharedfunc(#"zombie", #"hash_a016072684a7a2ff", var_824d754551b7938e)) {
          var_f858f88d3fd1b077 = 0;
        }
      }

      if(utility::getsharedfunc("zombie", #"hash_7a31792e034a0033")) {
        var_57004bec2088c157 = utility::callsharedfunc(#"zombie", #"hash_7a31792e034a0033");

        if(var_57004bec2088c157.size == 1 && !var_824d754551b7938e.ignore_enemy_count) {
          var_f858f88d3fd1b077 = 0;

          if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_lure") && wisp && !var_824d754551b7938e.var_66f3cbed3259b86f) {
            var_f858f88d3fd1b077 = 1;
            wisp.var_4e15bbb6dd63e954 = 1;
            var_824d754551b7938e.var_772c1d46c61305f8 = 1;
            var_824d754551b7938e val::set("w_mod_lure", "ignore_cleanup", 1);

            if(!wisp.var_651194267e546747) {
              var_8e944c44c8b5e440 = level.zombie_augments[#"w_mod_lure"].var_f7343e8f047f9dbe;
              wisp.var_21c148796dcc185f = 0;
              var_824d754551b7938e.var_75afeb7d6a870ec0 = 1;
              wisp.var_d1e820894084abac = var_824d754551b7938e;
              wisp.var_651194267e546747 = var_824d754551b7938e zombie_attractor_manager::function_7eb1aaa8bc7cc15(wisp.e_mover, 0, var_8e944c44c8b5e440, 0, undefined, &function_6d4719a0ca40944a, 0, undefined, 0);
            } else if(wisp.var_651194267e546747.range == 0) {
              var_8e944c44c8b5e440 = level.zombie_augments[#"w_mod_lure"].var_f7343e8f047f9dbe;
              wisp.var_651194267e546747.range = var_8e944c44c8b5e440;
            }
          }
        }
      }
    } else {
      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_lure") && wisp.var_651194267e546747.range > 0) {
        if(var_824d754551b7938e.var_75afeb7d6a870ec0) {
          wisp.var_21c148796dcc185f = 1;
          wisp.var_651194267e546747.range = 0;
        }
      }

      if(wisp.force_target) {
        var_bdd5725ddde1a788 = wisp.force_target.origin;
        var_f858f88d3fd1b077 = function_5da553f86a08cf57(wisp, var_bdd5725ddde1a788, 0);
      }
    }

    if(wisp.var_4e15bbb6dd63e954 && var_f858f88d3fd1b077 && isent(wisp.e_mover) && gettime() > var_824d754551b7938e.var_270eef9780ddfbb2 && !var_824d754551b7938e.var_3807d4363cfee498 || wisp.force_target && var_f858f88d3fd1b077) {
      wisp function_64f943481d9678ca(var_bdd5725ddde1a788, var_5717ef87aa6d5cdc);

      if(wisp.distance_to_target <= wisp.var_fbe49475015973ae) {
        wisp.var_22f0e6d0ac955ef4 = 1;
      } else if(wisp) {
        wisp.var_22f0e6d0ac955ef4 = 0;
      }

      if(wisp.var_e1699d0305dec76e) {
        wisp.var_3d4349e6aa22684e = wisp.distance_to_target <= wisp.var_fbe49475015973ae * wisp.var_e1699d0305dec76e;
      }

      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_will_o_wisp")) {
        if(!wisp.var_abb6f3b49bff999f) {
          wisp.var_c30086d245483308 = level.zombie_augments[#"w_mod_will_o_wisp"].var_e3d0eb79fd6fe167;
          var_8e944c44c8b5e440 = level.zombie_augments[#"w_mod_will_o_wisp"].var_2104f20e9a41a370;
          wisp.var_abb6f3b49bff999f = zombie_attractor_manager::add_attractor(wisp.e_mover, 0, var_8e944c44c8b5e440, 1, undefined, &function_6d4719a0ca40944a, 0, undefined, 0);
        } else if(wisp.var_abb6f3b49bff999f.range == 0) {
          var_8e944c44c8b5e440 = level.zombie_augments[#"w_mod_will_o_wisp"].var_2104f20e9a41a370;
          wisp.var_abb6f3b49bff999f.range = var_8e944c44c8b5e440;
        }
      }
    } else {
      wisp.var_381a02b0aab97514 = wisp.var_ae7d8f34f27e6eea;
      wisp.var_ae7d8f34f27e6eea = undefined;
      var_6f2762c3e59f0c67 = 1;

      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_will_o_wisp") && wisp.var_abb6f3b49bff999f.range > 0) {
        wisp.var_abb6f3b49bff999f.range = 0;
      }

      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_fetcher") && wisp.var_a01d9ec7990e0b2b) {
        move_offset = (0, 0, 10);
        var_eb1ca5c05919dd2c = function_5da553f86a08cf57(wisp, wisp.var_a01d9ec7990e0b2b.origin + move_offset, 0);

        if(var_eb1ca5c05919dd2c) {
          wisp function_64f943481d9678ca(wisp.var_a01d9ec7990e0b2b.origin, var_5717ef87aa6d5cdc);
          wisp.var_ae7d8f34f27e6eea = wisp.var_a01d9ec7990e0b2b;
          var_6f2762c3e59f0c67 = 0;
          wisp.var_8588d15e84292ee8 = 1;
        }
      }

      if(wisp && var_6f2762c3e59f0c67 && !wisp.var_67eac7361c5992b6) {
        var_bdd5725ddde1a788 = self getcentroid() + anglesToForward(self.angles) * wisp.var_f01ce923d94f8 + anglestoright(self.angles) * wisp.var_d7a78fa45c26c2cd;
        wisp function_64f943481d9678ca(var_bdd5725ddde1a788, var_5717ef87aa6d5cdc, 3, 1);
      }
    }

    var_5717ef87aa6d5cdc *= -1;
    wait level.framedurationseconds;
  }
}

function private function_64f943481d9678ca(var_bdd5725ddde1a788, var_1afa5c49c7ea9ded = 1, var_255097f3ece0a344 = 1, var_f49831f56575b5f2) {
  if(!self) {
    return;
  }

  if(var_1afa5c49c7ea9ded == 1) {
    self.distance_to_target = distance(self.e_mover.origin, var_bdd5725ddde1a788);
    self.var_cbe1e78c0be559d3 = distance(self.owner.origin, self.e_mover.origin);
  }

  if(!self.var_26bcb229e9c1fb8c && self.var_cbe1e78c0be559d3 > self.var_61db20a999482609 + 50 && isPlayer(self.owner) && !self.var_ae7d8f34f27e6eea.var_75afeb7d6a870ec0) {
    thread function_7fb5b984da2682ae();
  }

  if(!self || !self.e_mover) {
    return;
  }

  vector_to_target = var_bdd5725ddde1a788 - self.e_mover.origin;
  normal_vector = vectorNormalize(vector_to_target);
  move_distance = self.var_83e0c7e6434855e5 * level.framedurationseconds * min(self.distance_to_target * 0.01, self.var_1ceaa502bfb4398e);
  move_vector = move_distance * normal_vector;
  var_82ac4ba5bc5bad7 = 1;

  if(self.owner utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_demon_mask") && self.var_ae7d8f34f27e6eea) {
    var_82ac4ba5bc5bad7 = 2;

    if(!isDefined(self.var_8588d15e84292ee8)) {
      self.var_8588d15e84292ee8 = 0.05;
    }

    if(move_distance < 20) {
      var_82ac4ba5bc5bad7 = 5;
      self.var_8588d15e84292ee8 = min(0.05 + self.var_8588d15e84292ee8, var_82ac4ba5bc5bad7);
    }
  }

  if(!isDefined(self.var_8588d15e84292ee8)) {
    self.var_8588d15e84292ee8 = 1;
  }

  self.var_8588d15e84292ee8 = min(0.01 + self.var_8588d15e84292ee8, var_82ac4ba5bc5bad7);

  if(var_f49831f56575b5f2) {
    self.var_8588d15e84292ee8 = min(self.var_8588d15e84292ee8, 1);
  }

  move_vector *= self.var_8588d15e84292ee8;

  if(move_distance < 10) {
    move_vector *= var_255097f3ece0a344;
  }

  move_to_point = self.e_mover.origin + move_vector;
  self.e_mover.var_bdd5725ddde1a788 = var_bdd5725ddde1a788;
  self.e_mover.move_distance = move_distance;

  if(!isDefined(self.var_686106236bae01f9)) {
    self.var_686106236bae01f9 = 0;
  }

  if(var_f49831f56575b5f2 && !self.var_67eac7361c5992b6) {
    self.var_686106236bae01f9 = cos(gettime() / 10) * 1.2;
    self.e_mover moveTo(move_to_point + (0, 0, self.var_686106236bae01f9), level.framedurationseconds);
    self.e_mover.var_6f7611472b0f7696 = vectortoangles(var_bdd5725ddde1a788 - self.e_mover.origin + anglesToForward(self.owner.angles) * 25);
    return;
  }

  self.e_mover moveTo(move_to_point, level.framedurationseconds);
  self.var_686106236bae01f9 = 0;
  self.e_mover.var_6f7611472b0f7696 = vectortoangles(var_bdd5725ddde1a788 - self.e_mover.origin);
}

function private function_7fb5b984da2682ae() {
  self notify(#"hash_da07da4568550cce");
  self endon(#"hash_da07da4568550cce");
  self.var_ae7d8f34f27e6eea = undefined;
  self.var_26bcb229e9c1fb8c = 1;
  var_5fc9666ddf44b5a0 = self.owner getcentroid() + anglesToForward(self.owner.angles) * self.var_f01ce923d94f8 + anglestoright(self.owner.angles) * self.var_d7a78fa45c26c2cd;
  self.e_mover.origin = var_5fc9666ddf44b5a0;
  playFXOnTag(self.owner function_131c66d613ed8be0(), self.e_mover, "tag_origin");
  wait 1;

  if(self) {
    self.var_26bcb229e9c1fb8c = 0;
  }
}

function private function_26b507986e9824ed(player) {
  self notify(#"hash_6ae97916395bf2b7");
  self endon(#"hash_6ae97916395bf2b7");
  self endon(#"hash_41e6d1e0ce554b47");
  player endon(#"disconnect");
  level endon(#"game_ended");

  if(!player) {
    return;
  }

  while(self) {
    if(self.e_mover && self.e_mover.var_6f7611472b0f7696 && self.e_mover.move_distance > 0.5) {
      self.e_mover rotateTo(self.e_mover.var_6f7611472b0f7696, 0.1);
      self.e_mover waittill(#"rotatedone");
    }

    waitframe();
  }
}

function private function_5da553f86a08cf57(wisp, var_bdd5725ddde1a788, var_4fc0e203298f1574 = 1) {
  if(!isDefined(var_bdd5725ddde1a788)) {
    return 0;
  }

  if(wisp.var_cbe1e78c0be559d3 > wisp.var_61db20a999482609) {
    return 0;
  }

  if(wisp.var_26bcb229e9c1fb8c) {
    return 0;
  }

  if(wisp.var_21c148796dcc185f && var_4fc0e203298f1574) {
    traceresults = physics_raycast(self getEye() + (0, 0, 20), var_bdd5725ddde1a788, trace::create_default_contents(), undefined, 0, "physicsquery_closest", 0, 0);
    var_f858f88d3fd1b077 = isalive(traceresults[0]["entity"]);
  } else if(wisp.var_21c148796dcc185f) {
    traceresults = physics_raycast(self getEye() + (0, 0, 20), var_bdd5725ddde1a788, trace::create_default_contents(), undefined, 0, "physicsquery_closest", 0, 0);
    var_f858f88d3fd1b077 = traceresults[0]["hittype"] != "hittype_world" || !traceresults[0];
  } else {
    var_f858f88d3fd1b077 = 1;
  }

  if(level.var_4738bf10918d677c) {
    trace::draw_trace(traceresults, (1, 1, 1), 0, 2);
    line(self getEye() + (0, 0, 20), var_bdd5725ddde1a788, (1, 1, 1), 1, 1);
  }

  return var_f858f88d3fd1b077;
}

function private function_9b1b29b9e04e1b47(player) {
  self notify(#"hash_bfe865e922c97191");
  self endon(#"hash_bfe865e922c97191");
  self endon(#"hash_41e6d1e0ce554b47");
  player endon(#"disconnect");
  level endon(#"game_ended");
  var_b8effbafd24006d6 = self.var_4e6632480cfff133;

  while(self && isent(self.e_mover)) {
    wait var_b8effbafd24006d6;

    if(self && isPlayer(player) && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_demon_mask")) {
      self.var_67eac7361c5992b6 = 0;
    }

    if(isPlayer(player) && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_lure")) {
      if(self.var_ae7d8f34f27e6eea.var_75afeb7d6a870ec0) {
        continue;
      }
    }

    if(self.var_22f0e6d0ac955ef4 || self.var_3d4349e6aa22684e) {
      if(isent(self.var_ae7d8f34f27e6eea) && isalive(self.var_ae7d8f34f27e6eea)) {
        function_f1573f15cd67f904(self.var_ae7d8f34f27e6eea, player function_ccdaa0a0c98b1c26());
      }

      waitframe();
    }

    if(self && isent(self.var_ae7d8f34f27e6eea) && isPlayer(player) && isalive(self.var_ae7d8f34f27e6eea)) {
      if(!self.var_22f0e6d0ac955ef4) {
        continue;
      }

      currentweapon = player getcurrentweapon();

      if(self.var_43ca8673c4e4f107) {
        damage = self.var_8bd6a439e83d23f8;
      } else {
        round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(player);
        var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
        damage = var_1a1c333cb875e7e1 * self.var_c30086d245483308;
      }

      if(self.var_ae7d8f34f27e6eea.type == #"zombie") {
        damage *= self.var_547b9cc4b23498d;
      } else if(isPlayer(self.var_ae7d8f34f27e6eea)) {
        damage *= self.var_990ae4ab6dffedb6;
      } else {
        damage *= self.var_a3ea15f1c39b0ee0;
      }

      if(weapon::ismeleeonly(self.var_4a017c0978d3b6a7) || weapon::issuperweapon(self.var_4a017c0978d3b6a7) || weapon::iskillstreakweapon(self.var_4a017c0978d3b6a7) || weapon::isgamemodeweapon(self.var_4a017c0978d3b6a7)) {
        var_93c9eadd49500243 = weapon::buildweapon(level.laststandweapon);
        self.var_4a017c0978d3b6a7 = var_93c9eadd49500243;
      }

      self.var_ae7d8f34f27e6eea.var_dd22e69947766504 = 1;

      if(self.var_39ba408da99f8d3d) {
        var_1a6c181ca05f504b = 0;
      } else {
        var_1a6c181ca05f504b = 1073807360;
      }

      self.var_ae7d8f34f27e6eea dodamage(damage, self.e_mover.origin, player, player, "MOD_UNKNOWN", self.var_cb7b53471c8f3170, "torso_upper", undefined, var_1a6c181ca05f504b);

      if(player.var_d20938c9e42e667d) {
        playsoundatpos(self.e_mover.origin, player.var_d20938c9e42e667d);
      }

      self.var_ae7d8f34f27e6eea.var_dd22e69947766504 = undefined;

      if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_demon_mask")) {
        self.var_67eac7361c5992b6 = 1;
      }

      if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_will_o_wisp")) {
        var_a7c29cfa649167e0 = level.zombie_augments[#"w_mod_will_o_wisp"].var_e82b8b0b3b2d134a;
        enemy_team = utility::callsharedfunc(#"ai", #"get_aitype_default_spawn_team_sharedfunc");
        enemy_array = getaiarrayinradius(self.e_mover.origin, var_a7c29cfa649167e0, enemy_team);

        foreach(enemy in enemy_array) {
          if(!isDefined(level.w_mod_will_o_wisp_dmg_throttle)) {
            level.w_mod_will_o_wisp_dmg_throttle = throttle::throttle_initialize("w_mod_will_o_wisp_dmg_throttle", 1);
          }

          level throttle::throttle_wait_in_queue(level.w_mod_will_o_wisp_dmg_throttle, enemy);

          if(enemy != self.var_ae7d8f34f27e6eea) {
            enemy.var_dd22e69947766504 = 1;
            enemy dodamage(damage, self.e_mover.origin, player, player, "MOD_UNKNOWN", "<explicitweaponnone>", "torso_upper", undefined, var_1a6c181ca05f504b);
            enemy.var_dd22e69947766504 = undefined;
          }
        }
      }

      if(isent(self.var_ae7d8f34f27e6eea) && isalive(self.var_ae7d8f34f27e6eea)) {
        if(!isDefined(self.var_ae7d8f34f27e6eea.var_2204cc1654475fd7)) {
          self.var_ae7d8f34f27e6eea.var_2204cc1654475fd7 = 0;
        }

        self.var_ae7d8f34f27e6eea.var_2204cc1654475fd7++;

        if(self.var_ae7d8f34f27e6eea.var_2204cc1654475fd7 >= 6) {
          self.var_ae7d8f34f27e6eea.var_270eef9780ddfbb2 = gettime() + 3000;
          self.var_ae7d8f34f27e6eea.var_2204cc1654475fd7 = 0;
        }

        continue;
      }

      player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"zombie_kia_w_mod");
    }
  }
}

function private function_f1573f15cd67f904(target, var_6f7f53aefaa4347d) {
  if(isxhash(var_6f7f53aefaa4347d) || isstring(var_6f7f53aefaa4347d)) {
    fx_id = level._effect[var_6f7f53aefaa4347d];
  } else {
    fx_id = var_6f7f53aefaa4347d;
  }

  if(target tagexists("j_spine4")) {
    playFXOnTag(fx_id, target, "j_spine4");
    return;
  }

  playFXOnTag(fx_id, target, "tag_origin");
}

function private function_9dc527997431998f(pos, var_6f7f53aefaa4347d) {
  if(isxhash(var_6f7f53aefaa4347d) || isstring(var_6f7f53aefaa4347d)) {
    fx_id = level._effect[var_6f7f53aefaa4347d];
  } else {
    fx_id = var_6f7f53aefaa4347d;
  }

  var_c16e8946d253c0ce = spawnfx(fx_id, pos);
  triggerfx(var_c16e8946d253c0ce);
  wait 2;

  if(var_c16e8946d253c0ce) {
    var_c16e8946d253c0ce delete();
  }
}

function function_ff01c7176a918beb(player) {
  self endon(#"hash_41e6d1e0ce554b47");
  wait self.var_bb063e46d21339cf;
  start_time = gettime();
  time_elapsed = gettime() - start_time;

  if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_lure")) {
    while(isent(self.var_ae7d8f34f27e6eea) && isalive(self.var_ae7d8f34f27e6eea) && self.var_ae7d8f34f27e6eea.var_75afeb7d6a870ec0 && time_elapsed < 600000) {
      wait 1;
      time_elapsed = gettime() - start_time;
    }
  }

  thread function_4445ffadece93a9(player);
}

function function_4445ffadece93a9(player) {
  if(!isDefined(self)) {
    return;
  }

  if(!self isscriptableinstance()) {
    return;
  }

  if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_savior")) {
    player val::reset("w_mod_savior", "allow_last_stand");
    player thread utility::callsharedfunc(#"zm_laststand", #"hash_7cc8b2a136367bfa");
  }

  if(self.var_651194267e546747) {
    zombie_attractor_manager::remove_attractor(self.var_651194267e546747);
  }

  if(self.var_abb6f3b49bff999f) {
    zombie_attractor_manager::remove_attractor(self.var_abb6f3b49bff999f);
  }

  var_212182deaf095089 = player.var_f719974045aab983 ?? #"hash_ce835189fae04fb5";
  playsoundatpos(self.origin, var_212182deaf095089);
  level thread function_9dc527997431998f(self.origin, player function_e004d0a963719d1d());
  waitframe();
  self notify(#"hash_41e6d1e0ce554b47");

  if(isPlayer(player) && isDefined(player.var_8cfbf5cf0100bf52)) {
    player.var_8cfbf5cf0100bf52 delete();
    waitframe();
  }

  if(isPlayer(player)) {
    player utility::function_7c10ea82c1e305b8("w_mod_heal", "off");
  }

  if(isent(self.e_mover)) {
    self.e_mover delete();
  }

  if(self && self isscriptableinstance()) {
    self freescriptable();
  }

  if(isPlayer(player)) {
    player.var_4fd5ac47a9bd8c18 = undefined;
    player val::reset("w_mod", "ignore_afk");
    player.var_3f4ab11e0fd7c0e6 = gettime();
  }

  params = spawnStruct();
  params.owner = player;
  level callback::callback("w_mod_despawned", params);

  iprintlnbold("<dev string:x34>");
}

function function_6d4719a0ca40944a(attractor, ai) {
  return ai.aicategory == "normal" && !ai.var_840153567385cc6b;
}

function function_de79bd3b0e276b33(target) {
  if(self.var_4fd5ac47a9bd8c18 && target) {
    self.var_4fd5ac47a9bd8c18.force_target = target;
    self.var_4fd5ac47a9bd8c18.var_ae7d8f34f27e6eea = target;
    return true;
  }

  return false;
}

function function_83edc9631d14829c() {
  if(self.var_4fd5ac47a9bd8c18 && self.var_4fd5ac47a9bd8c18.force_target) {
    self.var_4fd5ac47a9bd8c18.force_target = undefined;
    self.var_4fd5ac47a9bd8c18.var_ae7d8f34f27e6eea = undefined;
  }
}

function function_c8261e94c9ddb378(id) {
  val::set(id, "w_mod_ignore_target", 1);
}

function function_2ba31641db668862(id) {
  val::reset(id, "w_mod_ignore_target");
}

function private function_59fb39487166f319(target) {
  return target.team != self.team && !target val::get("w_mod_ignore_target");
}

function private function_697106fc6eeb6a75(origin, radius, var_112369a470e1652) {
  if(var_112369a470e1652) {
    var_fdc5e4472f1e2a76 = getplayersandaiarrayinradius(origin, radius);
    var_824d754551b7938e = utility::function_c8d94894e1fd8fc8(origin, var_fdc5e4472f1e2a76, radius, &function_59fb39487166f319);
    return var_824d754551b7938e;
  }

  var_824d754551b7938e = ai::function_7497ee33e6422649(origin, undefined, undefined, undefined, radius, &function_59fb39487166f319);
  return var_824d754551b7938e;
}

function function_1292b0945a97d195() {
  devgui::function_9082edeb5db93280("<dev string:x45>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5b>", "<dev string:x6b>", &function_ba881c0e0dbbf42d, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x81>", "<dev string:x98>", &function_1edf1937cf479d59, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xae>", "<dev string:xcd>", &function_aac0543e7c1ea0d0, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe8>", "<dev string:xfa>", &function_6077b12f615bc7f5, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_6077b12f615bc7f5() {
  foreach(player in level.players) {
    if(isDefined(player.var_4fd5ac47a9bd8c18)) {
      player.var_4fd5ac47a9bd8c18 function_4445ffadece93a9(player);
    }
  }
}

function function_ba881c0e0dbbf42d() {
  if(level.var_f1c54646e394530) {
    level.var_f1c54646e394530 = 0;
    iprintlnbold("<dev string:x10c>");
    return;
  }

  level.var_f1c54646e394530 = 1;
  iprintlnbold("<dev string:x128>");
}

function function_1edf1937cf479d59() {
  if(level.var_1841284cde59f340) {
    level.var_1841284cde59f340 = 0;
    iprintlnbold("<dev string:x143>");
    return;
  }

  level.var_1841284cde59f340 = 1;
  iprintlnbold("<dev string:x163>");
}

function function_aac0543e7c1ea0d0() {
  if(level.var_4738bf10918d677c) {
    level.var_4738bf10918d677c = 0;
    iprintlnbold("<dev string:x182>");
    return;
  }

  level.var_4738bf10918d677c = 1;
  iprintlnbold("<dev string:x1a5>");
}

# /