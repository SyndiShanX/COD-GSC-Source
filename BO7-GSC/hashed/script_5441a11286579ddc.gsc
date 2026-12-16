/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5441a11286579ddc.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_380ce71bf263d28b;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using script_54a05cbb2455bc6f;
#using script_678806a161fee2b3;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_764cab28b23ab290;
#using script_778531fe28c80026;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a6a7fe92789f4ad9;

function private autoexec __init__system__() {
  system::register(#"hash_d3d5a8543c11b91c", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"nuke", #"use", &function_1c218ddf8f2a1b20);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"nuke", #"canautouse", &function_7d25c181433c3617);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"nuke", #"hash_3836c356bfe5bc30", &function_2c983537c15e53e7);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"nuke", #"hash_87300e1dbd3aa856", &function_7d25c181433c3617);
  utility::add_fx("ztron_nuke", "vfx_sat_zm_nuke_exp_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("nuke_explo_OS", "evt_ztron_nuke");
  namespace_c6844df2197438db::function_4ac735395b173fe("nuke_drop_lp", "evt_ztron_nuke_drop_loop", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("nuke_ai_sizzle_OS", "evt_ztron_nuke_souls");
}

function private function_1c218ddf8f2a1b20(params) {
  item = params.scriptable;

  if(item.inuse) {
    return;
  }

  level notify(#"item_picked_up", {
    #player: params.player, #item: params.scriptable
  });
  owner = params.player;
  owner function_bdbdec0a0a38b3a6();
  item namespace_bf36a39c10a995db::function_f580915d21ddba69(owner);
}

function private function_7d25c181433c3617(params) {
  return function_d99937c243f5f1d6() < namespace_bb872699c4855b6e::function_b986c55261cc358e();
}

function private function_2c983537c15e53e7(params) {
  params.var_8bb8a5f40b911466 = 1;
  return params;
}

function function_d7254a2808777058(var_7e4940959b2b53a0, var_201a7cd42d74f48b = 1, blastradius, var_4caf77b6dbc4a950) {
  if(var_201a7cd42d74f48b) {
    nuke = utility::spawn_model("sat_zm_ztron_power_up_nuke", var_7e4940959b2b53a0 + (0, 0, 2000));

    if(isDefined(nuke)) {
      nuke.angles = (90, 0, 0);
      namespace_c6844df2197438db::function_877f67a87f79e14d("nuke_drop_lp", undefined, nuke);
      nuke moveTo(var_7e4940959b2b53a0, 0.25);
      nuke waittill(#"movedone");
      namespace_c6844df2197438db::function_7f6675ec960961b3(nuke);
    }
  }

  level notify(#"hash_faea262b570bd868", {
    #origin: var_7e4940959b2b53a0
  });
  self notify(#"hash_941725741f758d2d");
  var_e2aba3c94c8f9721 = var_7e4940959b2b53a0 + (0, 0, 92);
  playFX(utility::getfx("ztron_nuke"), var_e2aba3c94c8f9721);
  namespace_c6844df2197438db::function_877f67a87f79e14d("nuke_explo_OS", var_7e4940959b2b53a0);
  waitframe();

  if(isDefined(nuke)) {
    nuke delete();
  }

  var_26f130d59db084d7 = namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c();

  if(var_26f130d59db084d7 == 1) {
    allai = level.ztron.zombies;
  } else if(!isDefined(blastradius)) {
    if(var_26f130d59db084d7 == 5) {
      blastradius = 1024;
    } else if(var_26f130d59db084d7 == 3) {
      blastradius = 768;
      var_4caf77b6dbc4a950 = 512;
    } else {
      blastradius = 0;
    }

    if(isDefined(var_4caf77b6dbc4a950)) {
      var_11944ce06143f651 = getaiarrayinradius(var_7e4940959b2b53a0, blastradius, zm_utility::function_bd2c15d9f0354e97());
      allai = [];

      foreach(guy in var_11944ce06143f651) {
        if(abs(guy.origin[2] - var_7e4940959b2b53a0[2]) > var_4caf77b6dbc4a950) {
          continue;
        }

        allai[allai.size] = guy;
      }
    } else {
      allai = getaiarrayinradius(var_7e4940959b2b53a0, blastradius, zm_utility::function_bd2c15d9f0354e97());
    }
  }

  var_3a064c93ea768c54 = [];

  foreach(ai in allai) {
    if(arraycontains(var_3a064c93ea768c54, ai)) {
      continue;
    }

    if(ai.ztron.boss) {
      continue;
    }

    var_3a064c93ea768c54[var_3a064c93ea768c54.size] = ai;
  }

  function_6c5906115e825d8f(var_7e4940959b2b53a0, var_3a064c93ea768c54, 1);
}

function function_35260497c4cb7b2c(var_ffab99015181f61f = 1) {
  if(var_ffab99015181f61f && function_d99937c243f5f1d6() <= 0) {
    return;
  }

  if(var_ffab99015181f61f) {
    function_fdb7287a9e4c2082();
    self playRumbleOnEntity("damage_heavy");

    if(isDefined(self.ztron.var_bfa83a4b1e005de8)) {
      if(gettime() < self.ztron.var_bfa83a4b1e005de8 && self.ztron.var_f235f713dade67e7 < self.ztron.var_93a0de915a326de5) {
        namespace_5dacfe5e65973b06::function_8e1155bcebb3b7b3(self.ztron.var_2d5d4cafb7f0ffb9);
        self.ztron.var_f235f713dade67e7++;
      } else {
        self.ztron.var_bfa83a4b1e005de8 = undefined;
        self.ztron.var_f235f713dade67e7 = undefined;
        self.ztron.var_2d5d4cafb7f0ffb9 = undefined;
      }
    }

    if(isDefined(self.ztron.var_3672c53f92a18974)) {
      if(gettime() < self.ztron.var_3672c53f92a18974) {
        namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_extra_life");
      } else {
        self.ztron.var_3672c53f92a18974 = undefined;
      }
    }

    if(namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(2, 5)) {
      params = spawnStruct();
      params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 400);
      namespace_bf36a39c10a995db::function_d0a061baefd87906(self.origin + (0, 0, 100), 1, 20, undefined, params);
    }
  }

  thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4();
  thread function_d7254a2808777058(self.origin);
}

function function_6c5906115e825d8f(v_location, var_590aef121c9fb611, var_5bada4ac9c423d19, var_52807817b8067816 = 128) {
  foreach(ai in var_590aef121c9fb611) {
    if(isalive(ai) && !ai.var_7ee152b43c7188e1 && !ai.var_5fd54450fc8a5f1f) {
      ai utility::callsharedfunc(#"zombie", #"stunzombie", 10);
    }
  }

  var_3a2b5579a914fb1b = function_46f9072493651dc9(var_590aef121c9fb611);
  var_3a2b5579a914fb1b = utility::get_array_of_closest(v_location, var_3a2b5579a914fb1b);
  var_c6117cf0d813ee31 = [];
  var_2ceadd8792a5e20a = var_52807817b8067816 * var_52807817b8067816;

  foreach(ai in var_3a2b5579a914fb1b) {
    if(!isalive(ai)) {
      continue;
    }

    var_3cd2eba2b7ff6812 = 0;

    if(ai.var_190f8e8daa83f8c || ai.magic_bullet_shield) {
      var_3cd2eba2b7ff6812 = 1;
    }

    if(var_3cd2eba2b7ff6812) {
      continue;
    }

    ai function_669ed7a96571422b(self);

    if(!ai.nuked) {
      ai.nuked = 1;
      ai.no_powerups = 1;
      ai.var_a13bed1ac47e1b2c = 1;
      ai.full_gib = 1;
      ai.var_65522105f3bdca37 = randomint(100) < 60 ? 1 : 0;
      var_c6117cf0d813ee31[var_c6117cf0d813ee31.size] = ai;

      if(utility::issharedfuncdefined(#"zombie_utils", #"setmovespeed")) {
        ai utility::callsharedfunc(#"zombie_utils", #"setmovespeed", "walk", "nuke", 27);
      }
    }
  }

  killcount = 5;
  var_705bde2c9c26f19a = isPlayer(self);

  foreach(var_b4993495b85b42ac in var_c6117cf0d813ee31) {
    if(!isalive(var_b4993495b85b42ac)) {
      continue;
    }

    namespace_c6844df2197438db::function_877f67a87f79e14d("nuke_ai_sizzle_OS", var_b4993495b85b42ac.origin, undefined);

    if(var_705bde2c9c26f19a) {
      thread namespace_5dacfe5e65973b06::function_9dbd11353321b474("nuke", var_b4993495b85b42ac.var_945ef487faad2413);
    }

    health = var_b4993495b85b42ac.health;
    origin = var_b4993495b85b42ac.origin;
    var_b4993495b85b42ac namespace_b76ff2659823e89d::dismember_head(1);
    var_b4993495b85b42ac kill(var_b4993495b85b42ac.origin, self);
    namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(self, var_b4993495b85b42ac, undefined, undefined, undefined, health, origin, undefined, undefined, 1);

    if(issubstr(var_b4993495b85b42ac.subclass, "zombie_base") && !var_b4993495b85b42ac.var_65522105f3bdca37) {
      var_24ed309d808c077a = var_b4993495b85b42ac getcorpseentity();

      if(isDefined(var_24ed309d808c077a)) {
        var_24ed309d808c077a thread function_fc12a24729ef4e67();
        v_dir = vectorNormalize(var_24ed309d808c077a.origin - v_location + (0, 0, 600));
        var_b4993495b85b42ac namespace_52aba2f352ef9408::function_b9c77e54af91a636(v_dir, 10000, var_24ed309d808c077a);
      }
    }

    killcount--;

    if(killcount <= 0) {
      killcount = 5;
      waitframe();
    }
  }
}

function private function_669ed7a96571422b(attacker) {
  utility::ent_flag("burned");
  params = spawnStruct();
  params.attacker = attacker;
  params.var_cdcbf96fc2d0074b = gettime();
  callback::callback("burned", params);
}

function private function_fc12a24729ef4e67() {
  level endon(#"ztron_game_is_over");
  utility::function_32b24db3127bff40("burned", "burned_on");
  wait 3;
  var_80f3576404b5eba0 = 0;

  if(isDefined(self)) {
    var_80f3576404b5eba0 = utility::function_7c10ea82c1e305b8("burned", "burned_dead");
  }

  if(var_80f3576404b5eba0) {
    return;
  }

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("burned", "burned_dead");
  }

  wait 3;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("burned", "burned_off");
  }
}

function function_bdbdec0a0a38b3a6() {
  self.ztron.score.bombs = clampint(self.ztron.score.bombs + 1, 0, namespace_bb872699c4855b6e::function_b986c55261cc358e());
  params = {
    #count: self.ztron.score.bombs, #squadmemberindex: self.sessionuimemberindex
  };
  level callback::callback(#"hash_a170ada7569c82e5", params);
  namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("ztron_happy"));
}

function function_fdb7287a9e4c2082() {
  self.ztron.score.bombs = clampint(self.ztron.score.bombs - 1, 0, namespace_bb872699c4855b6e::function_b986c55261cc358e());
  params = {
    #count: self.ztron.score.bombs, #squadmemberindex: self.sessionuimemberindex
  };
  level callback::callback(#"hash_a170ada7569c82e5", params);
}

function function_8cab6adef8e1bef2(var_59e152b4863fedbe, forced = 0) {
  if(forced) {
    self.ztron.score.bombs = var_59e152b4863fedbe;
  } else {
    self.ztron.score.bombs = clampint(var_59e152b4863fedbe, 0, namespace_bb872699c4855b6e::function_b986c55261cc358e());
  }

  params = {
    #count: self.ztron.score.bombs, #squadmemberindex: self.sessionuimemberindex
  };
  level callback::callback(#"hash_a170ada7569c82e5", params);
}

function function_d99937c243f5f1d6() {
  return self.ztron.score.bombs;
}