/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54dddff365034d92.gsc
**********************************************/

#using script_11135abf83b49078;
#using script_14f857806c1ea0cc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using script_190e128009243fcb;
#using script_1ccff940e7de18ed;
#using script_1ec532eb6eacdf6f;
#using script_1fc20b38e0fc8291;
#using script_38a61e43967bfd11;
#using script_46e6a605b00ce67c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4cc8a0ecc1f50901;
#using script_5cda26b07ee216bf;
#using script_5d3960c405a24eb9;
#using script_61b40095fd0502f0;
#using script_640b69521097c6a5;
#using script_67ffbe87dc9436fa;
#using script_6a71daf1a601e6f5;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6de1b9fbdf8db6bb;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_80384e18a067d91;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;
#using scripts\common\weapon;

#namespace zombie_weyward;

function precache(classname, aitypescriptbundle) {
  namespace_443013a0112e4fb4::precache(aitypescriptbundle);
  var_4b4d72d84afd1ebd = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_4b4d72d84afd1ebd)) {
    utility::add_fx("shadow_soul_shield_impact_immune", var_4b4d72d84afd1ebd.var_5795287ff8e00e8b);
    utility::add_fx("immune_drain_beam_fx", var_4b4d72d84afd1ebd.var_6ae537cc09db47b0);
    utility::add_fx("fake_death_beam_fx", var_4b4d72d84afd1ebd.var_7142c00263eaa47c);
    utility::add_fx("real_death_shadowsmith_spawn_fx", var_4b4d72d84afd1ebd.var_7a0cb2dd20f6f6ba);
    utility::add_fx("real_death_shadowsmith_ambient_fx", var_4b4d72d84afd1ebd.var_6941367563ba0ebb);
    utility::add_fx("real_death_beam_fx", var_4b4d72d84afd1ebd.var_9d872235db2335b5);
  }
}

function private function_77638f66bcdde2b6(params) {
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_summoned_by_weyward", &on_summoned_by_weyward);
  namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  namespace_e0806d607cc39181::function_c0467b6eefab8cac();
  namespace_9772b0f07bd45dc3::function_4ae528e72a7e4964();
  namespace_cd8bbe65e9117660::function_6473f38b50cfcaf7();
  namespace_562d300cd25d95cf::function_721331952e522204();
  namespace_e5dbf62e6847e701::function_fa0b98206a382d06();
  namespace_16f48c3a2853bf83::function_f7d097c7de4febee();
  namespace_3156272e8cb1d737::function_76eb282120e46bc6();
  namespace_e1405a28eaa11849::function_916c9689e28d0a30();
  namespace_140942239b05f315::function_420e30d2247d2ef4();
  namespace_443013a0112e4fb4::function_56ab258fe2a3cce3();
  namespace_28e5ad2371b42fe6::function_e4d8e5546536614f();

  function_3841eb951bf7b987();
}

function function_dc3675a1bcb7673f(taskid) {
  profilestart();
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);

  self.var_578d003dc0623cbd = &function_e9f572c2adcb0d78;

  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_407c643af8e0d66f = settings.var_39cdd2de355e53c3 ?? 7;
  thread function_7927969b837352d3();
  namespace_e0806d607cc39181::function_95d16a705b79a8f2();
  namespace_9772b0f07bd45dc3::function_78ee30c467f0dada();
  namespace_cd8bbe65e9117660::function_5e0a2d597b8491cf();
  namespace_562d300cd25d95cf::function_35c6e1facd2f793a();
  namespace_e5dbf62e6847e701::function_f018b5118ef40ac0();
  namespace_16f48c3a2853bf83::function_c4a59b3ac784e3f8();
  namespace_3156272e8cb1d737::function_c30fcfbe8423b180();
  namespace_e1405a28eaa11849::function_6a6ed4ac34020496();
  namespace_140942239b05f315::function_1aee698c69c4412a();
  namespace_443013a0112e4fb4::function_e90732b4e9c03d3b();
  namespace_28e5ad2371b42fe6::function_3fbf1b1e2bbcda97();
  namespace_c57c4bda2cd4484a::function_be7f75e77fc81607();
  val::set("weyward_init", "death", 0);
  self.nocorpse = undefined;
  self.noragdoll = 1;
  self.script_noragdoll = 1;
  self.allowstrafe = 0;
  self function_dc61b81ec6b63cc4(1);
  self function_786bb6aa1b76c7ee("in_intro_sequence", 0);
  self function_786bb6aa1b76c7ee("in_fake_death", 0);
  self function_786bb6aa1b76c7ee("in_real_death", 0);
  self function_786bb6aa1b76c7ee("no_enemies_detected", 0);
  self function_786bb6aa1b76c7ee("force_disable_agressive", 0);
  self.var_5aec25c2f3f2ef0f = 0;
  self.var_d0bf4e98be69cc46 = undefined;
  self.var_1953f9c670e48fc3 = 0;
  self.var_16d1d2c5e65fa11 = undefined;
  self.var_8f4c35508fccfde8 = 0;
  self.var_d5f0dfdd198e4f63 = 0;
  self.var_13518fb33ec73cc = 30;
  self.prevent_knockdown = 1;
  self.allowfriendlyfire = 1;
  self.var_f968344e6801d0c1 = 1;
  self.var_1e0c6c188b1cfd56 = "j_spineupper";
  self.var_f9e26f943ef4abc = 0;
  self function_10006c8216ad87fd("focus_behaviors", "fsm", "no_focus");
  self enableavoidance(0, 1);
  self function_78a8bbd6805e6296("custom_default_on", 0);
  self enabletraversals(0);
  val::set("zombie_weyward_init", "high_net_lod", 1);
  self function_43a971093c992365(1);
  self disableaimassist();
  zombie_utils::function_dfae6a5bd222c586(&function_7adbda7119ff11f5);
  callback::add("on_first_ai_init", &function_77638f66bcdde2b6);
  thread function_1fa648263bc554ee();
  thread function_25ab54d73644285a();
  profilestop();
  return anim.success;
}

function private function_25ab54d73644285a() {
  self endon(#"death");
  level endon(#"game_ended");
  var_912f1d9eafed3219 = squared(sqrt(squared(1350)) - 320);

  while(true) {
    if(self.var_cb0f79c5c25b23f4) {
      if(function_62adaef14350a13e()) {
        function_9d8db956cabecb5d(self.var_cb0f79c5c25b23f4, sqrt(squared(1350)));
      }

      var_7595c8f737d17d6b = distance2dsquared(self.origin, self.var_cb0f79c5c25b23f4);

      if(var_7595c8f737d17d6b >= var_912f1d9eafed3219) {
        while(self.var_cb0f79c5c25b23f4 && var_7595c8f737d17d6b >= var_912f1d9eafed3219) {
          if(!function_888999886bd5e3b8() && !ispointonnavmesh(self.origin, self)) {
            var_25346c448bb89a37 = getclosestpointonnavmesh(self.origin, self, 0, 1, 1);

            if(var_25346c448bb89a37) {
              self forceteleport(var_25346c448bb89a37, self.angles, 3000);
            }
          }

          var_7595c8f737d17d6b = distance2dsquared(self.origin, self.var_cb0f79c5c25b23f4);
          waitframe();
        }

        continue;
      }
    }

    wait 0.25;
  }
}

function private function_1fa648263bc554ee() {
  var_e67be7806b6bbc09 = 1;
  self endon(#"death");
  level endon(#"game_ended");
  utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 1);

  while(true) {
    var_2407eeb13e7a18 = [];
    var_dc4d5eb958479095 = [];
    var_78b235f08db9352e = function_e20925e94ead934d();
    var_7f45e58dde566203 = level.players.size > 1;

    if(var_7f45e58dde566203) {
      self.var_d9215b502d26ae72 = [];
    }

    foreach(player in level.players) {
      if(var_78b235f08db9352e) {
        function_ab6c257e70d2d3be(player);
      } else if(function_4d51c1da012a5f1a(player)) {
        var_dc4d5eb958479095[var_dc4d5eb958479095.size] = player;
      }

      var_feb3a6756edafa63 = isalive(player) && !player.inlaststand && !player.ignoreme && !player.notarget && !player.var_1136ead1ffb2b240 && player getthreatbiasgroup() != "ignored_by_zombies" && player.sessionstate == "playing" && function_ce168c9ed7f94c77(player);

      if(var_7f45e58dde566203) {
        namespace_c57c4bda2cd4484a::function_1604db740fdad59(player, var_feb3a6756edafa63);
      }

      if(!var_feb3a6756edafa63) {
        continue;
      }

      var_2407eeb13e7a18[var_2407eeb13e7a18.size] = player;
    }

    self.var_2407eeb13e7a18 = var_2407eeb13e7a18;

    if(var_7f45e58dde566203) {
      namespace_c57c4bda2cd4484a::function_cfa262d4ab9638ed();
    } else {
      namespace_c57c4bda2cd4484a::function_a6147cfb6703733();
    }

    var_48c0ec172b082705 = level.players.size > 0 && var_2407eeb13e7a18.size == 0;
    self function_786bb6aa1b76c7ee("no_enemies_detected", var_48c0ec172b082705);
    function_5e360dbf5656a306(var_2407eeb13e7a18);
    function_dd0617be62388deb(var_dc4d5eb958479095);
    wait var_e67be7806b6bbc09;
  }
}

function private function_ce168c9ed7f94c77(player) {
  return function_4e021654cae8cb02(player.origin);
}

function private function_4e021654cae8cb02(origin) {
  if(!self.var_cb0f79c5c25b23f4) {
    return true;
  }

  if(self.var_cb0f79c5c25b23f4[2] - origin[2] > 50) {
    return false;
  }

  return distance2dsquared(origin, self.var_cb0f79c5c25b23f4) <= squared(1350);
}

function private function_4d51c1da012a5f1a(player) {
  if(!self.var_cb0f79c5c25b23f4 || !isalive(player) || player.inlaststand || player.sessionstate != "playing") {
    function_ab6c257e70d2d3be(player);
    return 0;
  }

  var_c242b992a9aa45b3 = player.origin[2] - self.var_cb0f79c5c25b23f4[2] >= 200;

  if(!var_c242b992a9aa45b3 || !function_4e021654cae8cb02(player.origin)) {
    function_ab6c257e70d2d3be(player);
    return 0;
  }

  if(!player.var_2c06300a33790e78 || distancesquared(player.origin, player.var_2c06300a33790e78) > squared(150)) {
    player.var_2c06300a33790e78 = player.origin;
    player.var_20a8b738082b892a = gettime();
    return 0;
  }

  return utility::time_has_passed(player.var_20a8b738082b892a, 7);
}

function private function_ab6c257e70d2d3be(player) {
  player.var_2c06300a33790e78 = undefined;
  player.var_20a8b738082b892a = undefined;
}

function private function_e20925e94ead934d() {
  if(!getdvarint(@ "hash_77007b659c3a2501", 1)) {
    return 1;
  }

  if(self getaiblackboarddynamic("in_real_death")) {
    return 1;
  }

  if(utility::flag("playing_game_over_scene")) {
    return 1;
  }

  return function_888999886bd5e3b8();
}

function private function_dd0617be62388deb(var_dc4d5eb958479095) {
  if(!var_dc4d5eb958479095.size || !level.var_7014be48b4467a43) {
    return;
  }

  foreach(player in var_dc4d5eb958479095) {
    if(player.var_1a85d869e714ca25 && !utility::time_has_passed(player.var_1a85d869e714ca25, 20)) {
      continue;
    }

    player.var_1a85d869e714ca25 = gettime();
    function_ab6c257e70d2d3be(player);
    var_99064b9592368173 = function_ff3caf1851f72b4();
    params = {
      #player: player
    };

    if(var_99064b9592368173) {
      params.origin = var_99064b9592368173.origin;
      params.angles = var_99064b9592368173.angles;
    }

    [[level.var_7014be48b4467a43]](params);
  }
}

function private function_ff3caf1851f72b4() {
  var_5246448d7b38f733 = self.angles[1];
  var_df5f9be95f79d0f4 = 45;
  var_54c8b28c07e49694 = squared(150);

  for(i = 0; i < 8; i++) {
    candidate = self.origin + anglesToForward((0, var_5246448d7b38f733 + i * var_df5f9be95f79d0f4, 0)) * 220;
    var_4d7d4fdebb3384d2 = getclosestpointonnavmesh(candidate, self, 1, 1, 0, 0);

    if(!var_4d7d4fdebb3384d2 || !function_4e021654cae8cb02(var_4d7d4fdebb3384d2)) {
      continue;
    }

    if(distance2dsquared(var_4d7d4fdebb3384d2, self.origin) < var_54c8b28c07e49694) {
      continue;
    }

    return {
      #angles: (0, vectortoyaw(self.origin - var_4d7d4fdebb3384d2), 0), #origin: var_4d7d4fdebb3384d2
    };
  }
}

function private function_5e360dbf5656a306(var_2407eeb13e7a18) {
  if(var_2407eeb13e7a18.size == 0) {
    function_5d07340e64dec2b6(0);
    self.var_d0bf4e98be69cc46 = undefined;
    return;
  }

  if(self.var_5aec25c2f3f2ef0f) {
    var_69dfecec1e7568a8 = utility::time_has_passed(self.var_d5f0dfdd198e4f63, 6);
    var_786eb0f60c811cf3 = self.var_8f4c35508fccfde8;

    if(var_69dfecec1e7568a8 || var_786eb0f60c811cf3) {
      function_5d07340e64dec2b6(1);
      return;
    }

    zombie_utils::function_943c4490a2b966c8(function_aef20a4a27bea6ec(var_2407eeb13e7a18), "arena_bounds", 50);
    return;
  }

  var_75dd362491e6949d = self.var_d0bf4e98be69cc46 && utility::time_has_passed(self.var_1953f9c670e48fc3, 2);

  if(self.var_d0bf4e98be69cc46 && (self.enemy != self.var_d0bf4e98be69cc46 || function_ce168c9ed7f94c77(self.var_d0bf4e98be69cc46) || var_75dd362491e6949d)) {
    self.var_d0bf4e98be69cc46 = undefined;
  }

  var_1360fe7a373aea2f = isPlayer(self.enemy) && !function_ce168c9ed7f94c77(self.enemy);

  if(var_1360fe7a373aea2f && self.enemy != self.var_d0bf4e98be69cc46) {
    function_fd92d9b2546fb993(self.enemy, var_2407eeb13e7a18);
  }
}

function private function_fd92d9b2546fb993(var_31bb56e83443b988, var_2407eeb13e7a18) {
  self.var_5aec25c2f3f2ef0f = 1;
  self.var_d5f0dfdd198e4f63 = gettime();
  self.var_16d1d2c5e65fa11 = var_31bb56e83443b988;
  self.var_8f4c35508fccfde8 = 0;
  zombie_utils::function_943c4490a2b966c8(function_aef20a4a27bea6ec(var_2407eeb13e7a18), "arena_bounds", 50);
  thread function_93f70a5e61594361(var_31bb56e83443b988);
}

function private function_5d07340e64dec2b6(var_3a1086783f266408) {
  if(!self.var_5aec25c2f3f2ef0f) {
    return;
  }

  self notify(#"hash_85fd15fa8c3b57e1");
  zombie_utils::function_943c4490a2b966c8(undefined, "arena_bounds", 0);
  self.var_5aec25c2f3f2ef0f = 0;

  if(var_3a1086783f266408) {
    self.var_d0bf4e98be69cc46 = self.var_16d1d2c5e65fa11;
    self.var_1953f9c670e48fc3 = gettime();
  }

  self.var_16d1d2c5e65fa11 = undefined;
  self.var_8f4c35508fccfde8 = 0;
}

function private function_93f70a5e61594361(var_31bb56e83443b988) {
  self endon(#"death");
  self endon(#"hash_85fd15fa8c3b57e1");
  level endon(#"game_ended");

  if(!isPlayer(var_31bb56e83443b988)) {
    return;
  }

  var_31bb56e83443b988 waittill(#"hash_11aa35d863af9e64");
  self.var_8f4c35508fccfde8 = 1;
}

function private function_aef20a4a27bea6ec(var_2407eeb13e7a18) {
  closest_player = undefined;
  closest_dist_sq = undefined;

  foreach(player in var_2407eeb13e7a18) {
    if(!function_ce168c9ed7f94c77(player)) {
      continue;
    }

    dist_sq = distance2dsquared(self.origin, player.origin);

    if(!isDefined(closest_player) || dist_sq < closest_dist_sq) {
      closest_player = player;
      closest_dist_sq = dist_sq;
    }
  }

  return closest_player;
}

function private function_888999886bd5e3b8() {
  if(utility::ent_flag("in_soul_phase_transition")) {
    return true;
  }

  return utility::flag("scarab_boss_fight_start") && !utility::flag("scarab_boss_intro_done");
}

function function_8b23d58e736c94f9(var_bbf1019a9b87e7d2) {
  self.var_cb0f79c5c25b23f4 = var_bbf1019a9b87e7d2;
}

function function_2d15de9b85618782(value) {
  if(value) {
    val::set("weyward_real_death", "damage", !value);
    val::set("weyward_real_death", "death", !value);
    val::set("weyward_real_death", "fire", !value);
    val::set("weyward_real_death", "offhand_weapons", !value);
    val::set("weyward_real_death", "melee", !value);
    val::set("weyward_real_death", "allow_scripted_bgb_use", !value);
    val::set("weyward_real_death", "killstreaks", !value);
    val::set("weyward_real_death", "show_hud", !value);
    return;
  }

  val::reset_all("weyward_real_death");
}

function function_71469b0e178ed1d7(taskid, params) {
  if(getdvarfloat(@ "hash_7248180ae9768807", 0) > 0) {
    return anim.success;
  }

  if(self.active_attractors.size || utility::flag("playing_game_over_scene")) {
    zombie_utils::function_578a4940ca2d03d0(self.origin);
    return anim.success;
  }

  var_4f1d6c69f471edad = function_c6861d04ef1fe32c();

  if(!isDefined(var_4f1d6c69f471edad)) {
    return anim.success;
  }

  zombie_utils::function_578a4940ca2d03d0(var_4f1d6c69f471edad);
  return anim.success;
}

function private function_7adbda7119ff11f5(params) {
  if(self.shadow_soul_immune) {
    if(isDefined(params.vpoint)) {
      var_1d4d1f382e7d2c0c = utility::getfx("shadow_soul_shield_impact_immune");

      if(isDefined(var_1d4d1f382e7d2c0c)) {
        playFX(var_1d4d1f382e7d2c0c, params.vpoint);
      }
    }

    return 0;
  }

  if(isDefined(params.metabonename)) {
    utility::function_7c10ea82c1e305b8("impact", params.metabonename);
  }

  var_fa73e4e06a81b041 = 0.8;
  var_cee395575559ddb9 = 3;
  var_bbb7a6d50d6904d1 = getdvarfloat(@ "hash_3ad92b4b19dd5c0e", 2);
  var_52eec01ca61dbf15 = getdvarint(@ "hash_7c2eeaa5882f1322", 6000);
  var_3f2e80330371bcc1 = getdvarint(@ "hash_5c4fe90a98534e8b", 7500);
  var_66f4771e76a64f91 = 0.6;
  var_c5e0225cba147a92 = 0.8;
  var_d572e4d281047f87 = getdvarfloat(@ "hash_e5091200a2871f75", 2);
  var_91cfcc98a64c39a2 = getdvarfloat(@ "hash_22dc74cd54ff3baa", 0.09);
  var_b631402aa8a16af1 = getdvarfloat(@ "hash_635c7df2a8c34ea1", 1);
  var_f8365038e8bfe78a = getdvarfloat(@ "hash_100d86e203b9c264", 1);
  var_a49aaaef48e2de2b = getdvarfloat(@ "hash_6b5f33756fc7b300", 3.5);
  var_f0edd71928ca1b53 = getdvarfloat(@ "hash_bd801717e88cb024", 0.5);
  var_ed407dcb475395c = getdvarfloat(@ "hash_cc437986385dc473", 0.4);
  var_e6b3918506ea5e30 = getdvarfloat(@ "hash_9596e40d51252f8f", 0.6);
  var_4a0cd941a5b615d1 = getdvarfloat(@ "hash_105513890b4f7303", 0.7);
  var_23861e4bdfd87d52 = getdvarfloat(@ "hash_460a97f646306d54", 0.8);
  var_5ed48d2a95f6cd41 = getdvarfloat(@ "hash_3d86ffad60739b75", 1);
  var_a3793f5fff89354d = getdvarfloat(@ "hash_d77ea8da19c61943", 0.75);
  var_31ff27f24504c5c6 = getdvarfloat(@ "hash_5cfc823ea1be1df8", 1);
  var_aae5e4d2b6570d56 = getdvarfloat(@ "hash_ce50d1df735720c0", 0.7);
  var_3f56cee67435a21e = getdvarfloat(@ "hash_8e814f30e1f26482", 6);
  var_1b8b28636737013e = getdvarfloat(@ "hash_91a3e95040c9100", 0.45);
  var_4f79672e8ec957ce = getdvarfloat(@ "hash_d5e48b027bede5ea", 0.65);
  var_cef89d00885df997 = getdvarfloat(@ "hash_216f5d063490d234", 3.5);
  var_d48cf9ae0101f824 = getdvarfloat(@ "hash_b800824d7c3092cf", 0.6);
  var_2735afaab8d7322e = getdvarfloat(@ "hash_f5f04f5994ee6f69", 0.8);
  var_30e23d6f68aeab2f = getdvarfloat(@ "hash_2cf47988045bb588", 0.2);
  var_cbe1b29ad713515f = getdvarfloat(@ "hash_541719eb0e371fec", 1);
  var_11ffd83c4978f00a = getdvarfloat(@ "hash_48b57949680faf05", 9);
  var_27290881d032efef = getdvarfloat(@ "hash_8d586dd016f4188c", 5);
  var_20ad41a7190f3038 = getdvarfloat(@ "hash_8988cb97294d29df", 1);
  var_44534fdcf7bf3e3e = getdvarfloat(@ "hash_fd31a90a517a0569", 0.35);
  var_908e47d7962b0ec7 = getdvarfloat(@ "hash_254c4b165a8bd458", 0.35);
  var_87adbecba0c9b50b = getdvarfloat(@ "hash_31eecd7d510afa24", 1);
  var_e53b66a0bc564ac7 = getdvarfloat(@ "hash_666c9c42520cb208", 0.45);
  var_1ee624ee6ce0fe17 = getdvarfloat(@ "hash_756484ba95e183c8", 0.5);
  var_9a63c8107d8fe6bc = getdvarfloat(@ "hash_cf86ee4d7836fb23", 0.3);
  var_f68435a7c71028a9 = getdvarfloat(@ "hash_6dd9cc45ab41840a", 0.5);
  var_db0d136f8ce8451e = getdvarfloat(@ "hash_355928cb359775d", 0.75);
  var_fa6ae129f40e640d = getdvarfloat(@ "hash_a896a5e8c8202252", 0.75);
  var_3a0dd038443396ba = getdvarfloat(@ "hash_d82d0238710c4ff5", 0.75);
  var_83d37edf201b2cfd = getdvarfloat(@ "hash_51856d4d0f36320e", 0.95);
  var_95511d95a93958e7 = getdvarfloat(@ "hash_8bbe46d3e8d04ce8", 1.35);
  var_e5ee15bc1309375a = getdvarfloat(@ "hash_e00572f39f33a7a9", 1);
  var_66b304267f9502e = getdvarfloat(@ "hash_1f357bea2deb6eed", 0.75);
  var_741aaacb780e3fcb = getdvarfloat(@ "hash_168576b96ecb7ec8", 0.65);
  var_d425946c0ecce92b = getdvarfloat(@ "hash_84f0ffec00e6d16c", 1);
  var_7de7ff1e14998598 = getdvarfloat(@ "hash_c55d187d201230d3", 1);
  var_e8ac91a5ef2b0fd1 = getdvarfloat(@ "hash_28e6b5081244f4a6", 0.65);
  var_f835858b1b1cbcca = getdvarfloat(@ "hash_8f08881644c61d5", 0.45);
  var_ca16f864fec9a903 = getdvarfloat(@ "hash_f7dbb22440970c5c", 0.45);
  var_18e2266ff0e121f5 = getdvarfloat(@ "hash_52b75059453efee2", 0.75);
  var_64021406c1e284a4 = getdvarfloat(@ "hash_c6059b42b9edbcab", 0.15);
  var_dcb0e656c9c82522 = getdvarfloat(@ "hash_faffc529fd9572b5", 0.15);
  var_822e9de3dfba30c0 = getdvarfloat(@ "hash_2341b3bb6266271f", 0.2);
  var_d60770d185f48ebf = getdvarfloat(@ "hash_b51d78386403e354", 0.23);
  var_5ad4058fe42539a = getdvarfloat(@ "hash_2ca9be1dbd406b1d", 0.16);
  var_41d6ed60e93466cc = getdvarfloat(@ "hash_6adac911f39e41b7", 0.2);
  var_4902ecca444e0a0a = getdvarfloat(@ "hash_d52824ead5e187d", 0.25);
  var_954e3c92eeaffe8a = getdvarfloat(@ "hash_6b8c62b866b0e481", 0.15);
  var_1db18fb14b819f46 = getdvarfloat(@ "hash_779f917305a5b2d5", 0.35);
  var_bbeff31a90e06ee5 = getdvarfloat(@ "hash_fb1a07bca05b008e", 0.25);
  var_a3ca9f131d6300f9 = getdvarfloat(@ "hash_b78f9a890783c4ee", 0.11);
  var_8519d2664696609c = getdvarfloat(@ "hash_b15a8bf77dcccbe7", 0.15);
  var_b3b83a5ab245b7ec = getdvarfloat(@ "hash_86b1245416a948cb", 0.35);
  var_171f46ae7095831b = getdvarfloat(@ "hash_f56f729971098310", 0.15);
  var_f5cdb22b4777022d = getdvarfloat(@ "hash_a3bc5f7a5236729e", 0.5);
  var_4b7fa7312581b7d3 = getdvarfloat(@ "hash_28f1deee87da92e0", 0.7);
  var_16ae1125a6a7d307 = getdvarfloat(@ "hash_7f761b3717abb188", 0.6);
  var_bcf3b1b24a202f81 = getdvarfloat(@ "hash_fbe3c722010eca1a", 0.55);
  var_9a4640a410338ccc = getdvarfloat(@ "hash_baa101c6695bfdff", 1);
  var_db3bf1b6cee753a3 = getdvarfloat(@ "hash_f21605093fe7c8a4", 0.8);
  var_40dcccd28b9da5b3 = getdvarfloat(@ "hash_ed19f1bde60798d4", 0.25);
  var_77ef519a48ec9faf = getdvarfloat(@ "hash_79997ff75f68c408", 1);
  var_5224d35948c59281 = getdvarfloat(@ "hash_f8c2105062c22846", 0.15);
  var_f53f8a2bd0180b20 = getdvarfloat(@ "hash_90b355042312722f", 0.8);
  var_c33aa7ef17cfe845 = getdvarfloat(@ "hash_e0699ce4447b8fde", 0.8);
  var_4c06ef375c13ea1e = getdvarfloat(@ "hash_3643712c98858195", 1);
  var_b32d5c9566b620f9 = getdvarfloat(@ "hash_b67ab9a775809176", 1);
  var_a78294aeffce90c4 = getdvarfloat(@ "hash_50ba1dc4a4d01cb", 1);
  var_59faf3eff2f9ce2c = getdvarfloat(@ "hash_6b564b4225293d13", 1);
  var_b614da05a3be6674 = getdvarfloat(@ "hash_226d0d9e4a594b4f", 0.2);
  var_34c2c73f8deec447 = getdvarfloat(@ "hash_5a99a2956ced6e60", 1);
  var_3eb6b6a42968b839 = getdvarfloat(@ "hash_2d0b7bcb1a3caa96", 1);
  var_807588323e023bd7 = getdvarfloat(@ "hash_a81be1c1cfa08bc8", 0.6);
  var_522a1d4abc62ce0f = getdvarfloat(@ "hash_b937c7d57c29e010", 0.125);
  var_eea9c218978c30f4 = getdvarfloat(@ "hash_dff1e8597fdb11cb", 0.1);
  var_b82b77be4fcfee13 = getdvarfloat(@ "hash_2196b3c79249863c", 0.4);
  var_74e212ac00fe353 = getdvarfloat(@ "hash_2f06b65a89b98c8c", 1);
  var_9e7bf7adf451bc2d = getdvarfloat(@ "hash_49d54c002fd21666", 0.8);
  var_2557bd56e76450f8 = getdvarfloat(@ "hash_41ea915739fcc78b", 0.7);
  var_68e86b21c8631912 = getdvarfloat(@ "hash_fd740efbfeac732d", 0.32);
  var_29e58edec3b15252 = getdvarfloat(@ "hash_9e836d2e88b7e645", 0.25);
  var_566f0c1cb686681a = getdvarfloat(@ "hash_fb43cc6aef14ae55", 0.2);
  var_7156e77b2b8e5cd4 = getdvarfloat(@ "hash_56f303c0b0a0077f", 0.4);
  var_a431e097af9691a3 = getdvarfloat(@ "hash_9c2cd0184db27268", 0.4);
  var_c17444b1160dee5e = getdvarfloat(@ "hash_66f5d89b899a7dd1", 0.4);
  var_ca89c2ac79d513bd = getdvarfloat(@ "hash_29498f375121f02a", 0.1);
  var_54d187cadce293b3 = getdvarfloat(@ "hash_16a39f7c5a9b2c44", 0.1);
  var_83e7914eb22dcac7 = getdvarfloat(@ "hash_b3c9aae58d7d14f0", 0.3);
  var_2067935b2ea13ba = getdvarfloat(@ "hash_49da04650f6c749d", 0.7);
  var_3b1f952caa88011e = getdvarfloat(@ "hash_8330c154a9684509", 0.3);
  damage = params.idamage;
  params.var_d3006097a8584457 = 1;
  var_a403464d6a6ce941 = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Armor");
  var_b7efce88c325c6ee = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Weakspot");
  var_463a0a075d25ab80 = weapon::iswonderweapon(params.sweapon);
  var_2428aee138922248 = arraycontains(["sniper"], params.sweapon.classname);

  if(var_b7efce88c325c6ee) {
    damage *= var_bbb7a6d50d6904d1;
  }

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= var_cee395575559ddb9) {
      damage *= var_fa73e4e06a81b041;
    }

    if(paplevel >= 4) {
      damage *= var_66f4771e76a64f91;
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"getplayerweaponrarity") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    rarity = params.eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.sweapon);

    if(rarity == 5 && !var_463a0a075d25ab80) {
      damage *= var_c5e0225cba147a92;
    }
  }

  if(var_463a0a075d25ab80) {
    damage *= var_d572e4d281047f87;
    var_b2d0da2695d9094c = issubstr(params.sweapon.basename, "sat_ww_scarab");

    if(var_b2d0da2695d9094c) {
      damage *= var_91cfcc98a64c39a2;

      if(var_a403464d6a6ce941) {
        damage *= var_b631402aa8a16af1;
      } else if(var_b7efce88c325c6ee) {
        damage *= var_f8365038e8bfe78a;
      }
    }

    var_4e091729df7acf5d = issubstr(params.sweapon.basename, "raygun") && !issubstr(params.sweapon.basename, "raygunmark2");

    if(var_4e091729df7acf5d) {
      damage *= var_a49aaaef48e2de2b;
    }

    var_6afa0b0478dd143c = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "raygunmark2");

    if(var_6afa0b0478dd143c) {
      damage *= var_f0edd71928ca1b53;

      if(var_b7efce88c325c6ee) {
        damage *= var_ed407dcb475395c;
      }
    }

    var_908d98d2915e12af = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "sat_ww_firefly");

    if(var_908d98d2915e12af) {
      damage *= var_e6b3918506ea5e30;
    }
  }

  if(arraycontains(["mg"], params.sweapon.classname)) {
    damage *= var_a3793f5fff89354d;
    var_97497870082defe6 = issubstr(params.sweapon.basename, "lm_hades");

    if(var_97497870082defe6) {
      damage *= var_e8ac91a5ef2b0fd1;
    }

    var_a95df4abd89a0a73 = issubstr(params.sweapon.basename, "lm_typhon");

    if(var_a95df4abd89a0a73) {
      damage *= var_f835858b1b1cbcca;
    }

    var_928626a121064218 = issubstr(params.sweapon.basename, "lm_zeus");

    if(var_928626a121064218) {
      damage *= var_18e2266ff0e121f5;
    }

    var_a9a126b53752ab54 = issubstr(params.sweapon.basename, "lm_hildr");

    if(var_a9a126b53752ab54) {
      damage *= var_ca16f864fec9a903;
    }
  } else if(arraycontains(["pistol"], params.sweapon.classname)) {
    damage *= 1;
  } else if(arraycontains(["spread"], params.sweapon.classname)) {
    damage *= var_23861e4bdfd87d52;
    var_29858f9ff29b100a = issubstr(params.sweapon.basename, "akita");
    var_b29cbfb7043bdd43 = issubstr(params.sweapon.basename, "vulture");
    var_d8ca509d3d7f4be8 = issubstr(params.sweapon.basename, "sh_corso");
    var_340c80c7a971a19 = issubstr(params.sweapon.basename, "sh_shepherd");
    var_582f9da02f8dae0f = issubstr(params.sweapon.basename, "sh_terrier");

    if(var_b29cbfb7043bdd43) {
      damage *= var_5224d35948c59281;
    } else if(var_29858f9ff29b100a) {
      damage *= var_20ad41a7190f3038;
    } else if(var_d8ca509d3d7f4be8) {
      damage *= var_44534fdcf7bf3e3e;
    } else if(var_340c80c7a971a19) {
      damage *= var_908e47d7962b0ec7;
    } else if(var_582f9da02f8dae0f) {
      damage *= var_c33aa7ef17cfe845;
    }

    var_60aa7bde8e31bcd0 = issubstr(params.sweapon.attachments, "akimbo_pi");

    if(var_60aa7bde8e31bcd0) {
      damage *= var_4f79672e8ec957ce;
    }
  } else if(arraycontains(["rifle"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    var_a0df86d8bc58209c = issubstr(params.sweapon.basename, "remote_robot_arm_gun");

    if(var_a0df86d8bc58209c) {
      damage *= var_29e58edec3b15252;
    } else {
      damage *= var_5ed48d2a95f6cd41;
    }

    var_b564b55a357ad0a = issubstr(params.sweapon.basename, "ar_albatross");

    if(var_b564b55a357ad0a) {
      damage *= var_83d37edf201b2cfd;
    }

    var_e21b89a1a48eda24 = issubstr(params.sweapon.basename, "ar_egret");

    if(var_e21b89a1a48eda24) {
      damage *= var_95511d95a93958e7;
    }

    var_9b71ed22ad8b7a11 = issubstr(params.sweapon.basename, "ar_finch");

    if(var_9b71ed22ad8b7a11) {
      damage *= var_e5ee15bc1309375a;
    }

    var_2a51c3aa6c24cbdd = issubstr(params.sweapon.basename, "ar_heron");

    if(var_2a51c3aa6c24cbdd) {
      damage *= var_66b304267f9502e;

      if(var_b7efce88c325c6ee) {
        damage *= var_741aaacb780e3fcb;
      }
    }

    var_d2f5e7854e17e59c = issubstr(params.sweapon.basename, "ar_macaw");

    if(var_d2f5e7854e17e59c) {
      damage *= var_d425946c0ecce92b;
    }

    var_c6591c705a2d6871 = issubstr(params.sweapon.basename, "ar_kiwi");

    if(var_c6591c705a2d6871) {
      damage *= var_7de7ff1e14998598;
    }

    var_bcac5e82fe0848e = issubstr(params.sweapon.basename, "ar_emu");

    if(var_bcac5e82fe0848e) {
      damage *= var_b32d5c9566b620f9;
    }

    var_22804e07a2a1c56c = issubstr(params.sweapon.basename, "dm_kara");

    if(var_22804e07a2a1c56c) {
      damage *= var_fa6ae129f40e640d;

      if(var_b7efce88c325c6ee) {
        damage *= var_3a0dd038443396ba;
      }
    }
  } else if(arraycontains(["sniper"], params.sweapon.classname)) {
    damage *= var_aae5e4d2b6570d56;
    var_8a43871038dc6168 = issubstr(params.sweapon.basename, "sn_drake");
    var_69693f78dd52645d = issubstr(params.sweapon.basename, "sn_aden");
    var_53b88c53bcb5a948 = issubstr(params.sweapon.basename, "sn_caspian");
    var_f8ce92563efe07d0 = issubstr(params.sweapon.basename, "sn_coral");

    if(var_8a43871038dc6168) {
      damage *= var_4b7fa7312581b7d3;
    } else if(var_69693f78dd52645d) {
      damage *= var_9a4640a410338ccc;
    } else if(var_53b88c53bcb5a948) {
      damage *= var_db3bf1b6cee753a3;
    } else if(var_f8ce92563efe07d0) {
      damage *= var_77ef519a48ec9faf;
    }
  } else if(arraycontains(["smg"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    damage *= var_3f56cee67435a21e;
    var_a0793264c690be57 = issubstr(params.sweapon.attachments, "akimbo_sm");

    if(var_a0793264c690be57) {
      damage *= var_1b8b28636737013e;
    }

    var_8ac364248fe9da03 = issubstr(params.sweapon.basename, "sm_orca");
    var_2c4d0ef07c7b125f = issubstr(params.sweapon.basename, "sm_cobra");
    var_6be2efa37f2d3915 = issubstr(params.sweapon.basename, "sm_hyena");
    var_4ed004c75b6bb987 = issubstr(params.sweapon.basename, "sm_stoat");
    var_6f864e32448705a1 = issubstr(params.sweapon.basename, "sm_komodo");
    var_a460b22a1a51592f = issubstr(params.sweapon.basename, "sm_mammoth");
    var_99614ccf137caca2 = issubstr(params.sweapon.basename, "sm_marmot");
    var_781e96facb01fe60 = issubstr(params.sweapon.basename, "sm_otter");
    var_892ec3c5e970e683 = issubstr(params.sweapon.basename, "sm_puma");
    var_39f282945ecff933 = issubstr(params.sweapon.basename, "sm_serval");
    var_958786a6a63535e0 = issubstr(params.sweapon.basename, "sm_zebraexotic");
    var_22b6f1891552563e = issubstr(params.sweapon.basename, "sm_zebra") && !var_958786a6a63535e0;
    var_ea535479834326a5 = issubstr(params.sweapon.basename, "sm_civet");
    var_bef4a086c89f2d8d = issubstr(params.sweapon.basename, "sm_bengal");
    var_85cc380f1fded69d = issubstr(params.sweapon.basename, "sm_gecko");
    var_28bdf7213142e18c = issubstr(params.sweapon.basename, "sm_bear");

    if(var_8ac364248fe9da03) {
      damage *= var_64021406c1e284a4;
    } else if(var_2c4d0ef07c7b125f) {
      damage *= var_5ad4058fe42539a;
    } else if(var_6be2efa37f2d3915) {
      damage *= var_41d6ed60e93466cc;
    } else if(var_4ed004c75b6bb987) {
      damage *= var_4902ecca444e0a0a;
    } else if(var_6f864e32448705a1) {
      damage *= var_954e3c92eeaffe8a;
    } else if(var_a460b22a1a51592f) {
      damage *= var_1db18fb14b819f46;
    } else if(var_99614ccf137caca2) {
      damage *= var_bbeff31a90e06ee5;
    } else if(var_781e96facb01fe60) {
      damage *= var_a3ca9f131d6300f9;
    } else if(var_892ec3c5e970e683) {
      damage *= var_8519d2664696609c;
    } else if(var_39f282945ecff933) {
      damage *= var_b3b83a5ab245b7ec;
    } else if(var_958786a6a63535e0) {
      damage *= var_f5cdb22b4777022d;
    } else if(var_22b6f1891552563e) {
      damage *= var_171f46ae7095831b;
    } else if(var_ea535479834326a5) {
      damage *= var_a78294aeffce90c4;
    } else if(var_bef4a086c89f2d8d) {
      damage *= var_dcb0e656c9c82522;
    } else if(var_85cc380f1fded69d) {
      damage *= var_822e9de3dfba30c0;
    } else if(var_28bdf7213142e18c) {
      damage *= var_d60770d185f48ebf;
    }
  } else if(arraycontains(["dm"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    damage *= var_31ff27f24504c5c6;
    var_4f65840482bf7ff6 = issubstr(params.sweapon.basename, "tasman");

    if(var_4f65840482bf7ff6) {
      damage *= var_f53f8a2bd0180b20;
    }
  } else if(arraycontains(["rocketlauncher"], params.sweapon.classname)) {
    iscrossbow = issubstr(params.sweapon.basename, "sl_crossbow");
    var_ba45de6833daade9 = issubstr(params.sweapon.basename, "ks_compound");
    var_7fdedb034882a3ec = issubstr(params.sweapon.basename, "zm_dinj");
    ismanglercannon = issubstr(params.sweapon.basename, "mangler_cannon");
    var_7a37c47ccd17a049 = issubstr(params.sweapon.basename, "ks_m202");

    if(iscrossbow) {
      damage *= var_d48cf9ae0101f824;
    } else if(var_ba45de6833daade9) {
      damage *= var_2735afaab8d7322e;

      if(var_b7efce88c325c6ee) {
        damage *= var_30e23d6f68aeab2f;
      }
    } else if(var_7fdedb034882a3ec) {
      damage *= var_9e7bf7adf451bc2d;
    } else if(ismanglercannon) {
      damage *= var_2557bd56e76450f8;
    } else if(var_7a37c47ccd17a049) {
      damage *= var_68e86b21c8631912;
    } else {
      damage *= var_4a0cd941a5b615d1;
    }

    var_562c41674ddeba29 = issubstr(params.sweapon.basename, "polis");

    if(var_562c41674ddeba29) {
      damage *= var_cef89d00885df997;
    }

    var_d9ed8920044cc488 = issubstr(params.sweapon.basename, "la_fang");

    if(var_d9ed8920044cc488) {
      damage *= var_4c06ef375c13ea1e;
    }

    var_48aa10609c585b05 = issubstr(params.sweapon.basename, "sl_atria");

    if(var_48aa10609c585b05) {
      damage *= var_cbe1b29ad713515f;
    }

    var_5d9f151ea0658f9a = issubstr(params.sweapon.basename, "sl_carina");

    if(var_5d9f151ea0658f9a) {
      damage *= var_59faf3eff2f9ce2c;
    }

    var_a276758289082bfd = issubstr(params.sweapon.basename, "sl_sargas");

    if(var_a276758289082bfd) {
      damage *= var_27290881d032efef;
    }
  } else if(arraycontains(["grenade"], params.sweapon.classname)) {
    var_d9e7bcfde8e48be5 = issubstr(params.sweapon.basename, "ground_drone_unit");

    if(var_d9e7bcfde8e48be5) {
      damage *= var_7156e77b2b8e5cd4;
    } else {
      damage *= var_2067935b2ea13ba;
    }

    var_8eecef15770573f8 = issubstr(params.sweapon.basename, "sl_nembus");

    if(var_8eecef15770573f8) {
      damage *= var_11ffd83c4978f00a;
    }

    if(issubstr(params.sweapon.basename, "blackhole_bomb")) {
      damage *= var_3b1f952caa88011e;
    }
  } else if(arraycontains(["turret"], params.sweapon.classname)) {
    damage *= var_b82b77be4fcfee13;

    if(params.biscritical && isexplosivedamagemod(params.smeansofdeath)) {
      damage *= getdvarfloat(@ "hash_d79bd6287ec31835", var_74e212ac00fe353);
    }
  } else if(arraycontains(["throwingknife"], params.sweapon.classname)) {
    damage *= 0.1;
  } else if(params.biscritical && isexplosivedamagemod(params.smeansofdeath) && params.sweapon.damagemodcategory != #"lethal") {
    damage *= getdvarfloat(@ "hash_ec2bba193fda4b60", 0.35);
  }

  if(arraycontains(params.sweapon.attachments, "sat_underbarrel_shotgun_sn_caspian")) {
    damage *= var_40dcccd28b9da5b3;
  }

  if(issubstr(params.sweapon.basename, "oman")) {
    damage *= var_87adbecba0c9b50b;
  }

  if(issubstr(params.sweapon.basename, "sn_baltic")) {
    damage *= var_16ae1125a6a7d307;

    if(arraycontains(params.sweapon.attachments, "sat_ub_crossbar_sn_baltic")) {
      damage *= var_bcf3b1b24a202f81;
    }
  }

  if(issubstr(params.sweapon.basename, "pi_atlas")) {
    damage *= var_e53b66a0bc564ac7;
  }

  if(issubstr(params.sweapon.basename, "pi_alcor")) {
    damage *= var_1ee624ee6ce0fe17;

    if(var_b7efce88c325c6ee) {
      damage *= var_9a63c8107d8fe6bc;
    }
  }

  if(issubstr(params.sweapon.basename, "pi_orion")) {
    damage *= var_f68435a7c71028a9;

    if(var_b7efce88c325c6ee) {
      damage *= var_db0d136f8ce8451e;
    }
  }

  if(issubstr(params.sweapon.basename, "ks_smartgun")) {
    damage *= var_566f0c1cb686681a;
  }

  if(issubstr(params.sweapon.basename, "warmachine")) {
    damage *= var_807588323e023bd7;
  }

  if(issubstr(params.sweapon.basename, "deathmachine")) {
    damage *= var_522a1d4abc62ce0f;
  }

  if(issubstr(params.sweapon.basename, "handcannon")) {
    damage *= var_eea9c218978c30f4;
  }

  if(issubstr(params.sweapon.basename, "rcxd")) {
    damage *= var_34c2c73f8deec447;
  }

  if(issubstr(params.sweapon.basename, "remote_turret")) {
    damage *= var_3eb6b6a42968b839;
  }

  if(issubstr(params.sweapon.basename, "dark_flare")) {
    damage *= var_a431e097af9691a3;
  }

  if(issubstr(params.sweapon.basename, "energy_mine")) {
    damage *= var_c17444b1160dee5e;
  }

  if(issubstr(params.sweapon.basename, "tesla_storm")) {
    damage *= var_ca89c2ac79d513bd;
  }

  if(issubstr(params.sweapon.basename, "frost_blast")) {
    damage *= var_54d187cadce293b3;
  }

  if(issubstr(params.sweapon.basename, "wiley_fox_zm")) {
    damage *= var_83e7914eb22dcac7;
  }

  if(params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee) {
    damage *= getdvarfloat(@ "hash_bbb2abe1a3014b6d", var_b614da05a3be6674);
  }

  if(params.smeansofdeath == "MOD_BLEEDOUT") {
    damage *= 0.1;
  }

  if(self.var_1516298348ea0b2b) {
    params.var_4f9d5587bf9a2b1e = 1;
    var_1d4d1f382e7d2c0c = utility::getfx("shadow_soul_shield_impact_immune");

    if(isDefined(var_1d4d1f382e7d2c0c) && isDefined(params.vpoint)) {
      playFX(var_1d4d1f382e7d2c0c, params.vpoint);
    }
  }

  damage *= namespace_16f48c3a2853bf83::function_5d66577c87bc3423();
  var_f7e93a7ad7662453 = namespace_9d8e359c3b1041e5::function_870440d8340968c0(self.subclass, zombie_utils::function_4bf8f8029470b1a(), 1);
  var_f27162ef1912d024 = 0.075 * var_f7e93a7ad7662453 / self.maxhealth;
  params.var_ff33243f5be1fe3b = min(params.var_ff33243f5be1fe3b, var_f27162ef1912d024);

  if(getdvarint(@ "hash_308871e6be295b74", 0)) {
    damage *= 25;
  }

  namespace_16f48c3a2853bf83::function_f4eba3e3630cd623(damage);
  damage = namespace_16f48c3a2853bf83::function_2d0e28a49756190e(damage);
  damage = function_bd924e62aafac328(params, damage);

  if(var_b7efce88c325c6ee && params.biscritical) {
    damage = min(damage, var_3f2e80330371bcc1);
  }

  if(!var_b7efce88c325c6ee && !var_a403464d6a6ce941 && !var_2428aee138922248 && !var_463a0a075d25ab80) {
    damage = min(damage, var_52eec01ca61dbf15);
  }

  return int(damage);
}

function private function_7927969b837352d3() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_77da056a39d77283", var_325adb0bb7860480, var_5288f2026b376fb7);

    if(!isDefined(var_325adb0bb7860480)) {
      var_325adb0bb7860480 = "j_wrist_le";
    }

    if(!isDefined(var_5288f2026b376fb7)) {
      var_5288f2026b376fb7 = "j_mainroot";
    }

    var_79382bc24c4e774c = utility::getfx(self.var_f9e26f943ef4abc ? "fake_death_beam_fx" : "immune_drain_beam_fx");
    var_6eaba06e400e8633 = playfxontagsbetweenclients(var_79382bc24c4e774c, self, var_325adb0bb7860480, self.var_697ce1ae1bd2aba1.var_55ec025a19da78c3, var_5288f2026b376fb7);
    thread utility::delete_on_death(var_6eaba06e400e8633);
    utility::waittill_any_timeout(30, "drain_beam_effect_end");

    if(isDefined(var_6eaba06e400e8633)) {
      var_6eaba06e400e8633 delete();
    }
  }
}

function private function_a41a682d375405d0(var_640e647c1473ea1b, beam_end) {
  self waittill(#"death");

  if(isDefined(var_640e647c1473ea1b)) {
    var_640e647c1473ea1b delete();
  }

  if(isDefined(beam_end)) {
    beam_end delete();
  }
}

function private function_7967b606bd03ebf0(params) {
  if(isDefined(params.body)) {
    params.body delete();
  }
}

function private function_3d8b5874e14e61df(params) {
  var_6a8b269c4d56f7fb = 22;
  utility::waittill_notify_or_timeout("death_end", var_6a8b269c4d56f7fb);

  foreach(var_7e4ab9184003381 in self.Shadowsmiths) {
    if(isDefined(var_7e4ab9184003381)) {
      if(isDefined(var_7e4ab9184003381.var_f9e940222a3863f1)) {
        var_7e4ab9184003381.var_f9e940222a3863f1 delete();
      }

      var_7e4ab9184003381 delete();
    }
  }

  level.var_8eb019fd327a4643 = 1;
  val::reset_all("weyward_init");
  self kill(self.origin, params.eattacker, params.einflictor, params.smeansofdeath, params.objweapon);
  level.var_8eb019fd327a4643 = undefined;
  utility::delaythread(10, &utility::flag_set, "weyward_real_death_sequence_end");
}

function private function_34d561a2c1f044a8() {
  if(!level.var_643e99d5a18faa82) {
    return;
  }

  var_1301924d2da0b7c4 = arraycopy(level.var_643e99d5a18faa82);
  level.var_643e99d5a18faa82 = [];

  foreach(MonkeyBomb in var_1301924d2da0b7c4) {
    if(!MonkeyBomb) {
      continue;
    }

    if(MonkeyBomb.attractor) {
      zombie_attractor_manager::remove_attractor(MonkeyBomb.attractor);
    }

    grenade = MonkeyBomb.grenade;

    if(grenade) {
      if(grenade.damagearea) {
        grenade.damagearea delete();
      }
    }

    MonkeyBomb delete();

    if(grenade) {
      grenade delete();
    }
  }
}

function private function_cf471a813b09b58c() {
  if(!self.var_425766479c15a2a0) {
    return;
  }

  var_9c3f560d72710f61 = arraycopy(self.var_425766479c15a2a0);

  foreach(var_e5ca8555823fdc68 in var_9c3f560d72710f61) {
    if(var_e5ca8555823fdc68) {
      var_e5ca8555823fdc68 utility::callsharedfunc(#"ground_drone_unit", #"teardown");
    }
  }

  self.var_425766479c15a2a0 = [];
}

function private function_8d85feddb6ab63f4() {
  if(!self.placedsentries) {
    return;
  }

  var_8803ffdb26e00e9b = self.placedsentries["radiation_blast"];

  if(!var_8803ffdb26e00e9b) {
    return;
  }

  var_8803ffdb26e00e9b = function_5713d46873b29625(var_8803ffdb26e00e9b);

  foreach(var_64d778723d5fdb33 in var_8803ffdb26e00e9b) {
    if(var_64d778723d5fdb33) {
      var_64d778723d5fdb33 notify(#"kill_turret", 1, 0, 1);
    }
  }

  self.placedsentries["radiation_blast"] = [];
}

function private function_bd924e62aafac328(params, damage) {
  var_e395a6b286935701 = 1000;

  if(self.health - damage <= var_e395a6b286935701) {
    if(!self.var_f9e26f943ef4abc) {
      self.var_f9e26f943ef4abc = 1;
      self notify(#"begin_fake_death");
      thread begin_fake_death();
    } else if(!self.var_426cbbee92f4e599) {
      self.var_426cbbee92f4e599 = 1;
      self notify(#"begin_real_death");
      thread begin_real_death(params);
    }

    params.var_d20799805edf0194 = istrue(self.var_426cbbee92f4e599);
    return 0;
  }

  return damage;
}

function private function_842c893863451773() {
  var_47b6008d65dc98c0 = 200;
  var_31afa733ed50dcd9 = 300;
  var_9deb743e05a70121 = 30;
  a_players = getplayersinradius(self.origin, var_47b6008d65dc98c0);

  foreach(player in a_players) {
    if(!isalive(player) || player.inlaststand) {
      continue;
    }

    var_c51215b779b5fe59 = vectornormalize2(player.origin - self.origin);
    var_5353cc84fc825d3 = anglestoright(vectortoangles(var_c51215b779b5fe59));
    var_f33f8b9259fbb7e9 = rotatepointaroundvector(var_5353cc84fc825d3, var_c51215b779b5fe59, var_9deb743e05a70121);
    player knockback(var_f33f8b9259fbb7e9, var_31afa733ed50dcd9, 1);
  }
}

function function_b19cb2bcc6d43a1(var_106f19ddaccc47d7, var_e523d75737023d39) {
  self function_786bb6aa1b76c7ee("in_intro_sequence", 0);
  self function_786bb6aa1b76c7ee("in_full_pain", 0);
  self function_786bb6aa1b76c7ee("in_move_turn", 0);
  self function_786bb6aa1b76c7ee("charge_into_dash_combo", 0);

  if(!var_e523d75737023d39) {
    self function_786bb6aa1b76c7ee("in_game_over_scene", 0);
  }

  if(!var_106f19ddaccc47d7) {
    self function_786bb6aa1b76c7ee("in_real_death", 0);
  }

  namespace_9772b0f07bd45dc3::function_74b1abf2ff7760b9();
  namespace_e0806d607cc39181::function_c8c5c952257a1c27();
  namespace_562d300cd25d95cf::function_b11f6b6960961d2d();
  self notify(#"hash_730c53e28810a592");
  self notify(#"charge_turn_orient_end");
  self notify(#"charge_turn_orient_internal_stop");
  self notify(#"hash_836efc1107f5d88c");
  namespace_443013a0112e4fb4::function_f6cc1af5b32c5302();
  namespace_e5dbf62e6847e701::function_13badbdd9ec2e1e8();

  if(zombie_stun::is_stunned()) {
    zombie_stun::function_d738299157923d28();
  }
}

function private begin_fake_death() {
  self endon(#"death");
  var_30a9817625b3ee2c = self.angles[1];
  self function_786bb6aa1b76c7ee("in_fake_death", 1);
  val::set("fake_death", "damage", 0);
  val::set("fake_death", "special_pain", 0);
  namespace_83b3fe93c7a4b9b4::function_57cec007b96540a4();
  self.var_ba89dbfc67972f95 = 0;
  self function_786bb6aa1b76c7ee("shadow_soul_immune", 1);
  function_b19cb2bcc6d43a1();

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x24>", "<dev string:x45>");
  }

  asm::asm_setstate("neutral_passthrough");
  waitframe();

  foreach(player in level.players) {
    player.var_7197c4b3db0665fe = 1;

    if(player.var_faacef7936eeb313) {
      foreach(dawg in player.var_faacef7936eeb313) {
        if(dawg.turret) {
          dawg.turret.var_b508c7d8b689b9bf = 1;
        }
      }
    }
  }

  thread function_adc3801ac01e64fb();

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    thread function_e9f572c2adcb0d78("<dev string:x59>", 1);
  }

  thread function_59a1642a946314fc(var_30a9817625b3ee2c);
  namespace_140942239b05f315::function_82487bddb09162ca();
  namespace_140942239b05f315::function_d59c74543d02814f(0);
  utility::function_7c10ea82c1e305b8("fake_death", "on");
  function_842c893863451773();
  self.var_6c1ca72eccc8b67c = 1;
  utility::waittill_notify_or_timeout("fake_death_loop", 5);
  state_name = asm::asm_getcurrentstatename(self.asmname);

  if(state_name != "fake_death_intro" && state_name != "fake_death_loop") {
    if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
      namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x24>", "<dev string:x64>");
    }

    asm::asm_setstate("fake_death");
  }

  wait self.var_407c643af8e0d66f;
  self function_f2df0257c63f229("in_fake_death");
  utility::waittill_notify_or_timeout("fake_death_restore", 5);
  thread namespace_cd8bbe65e9117660::function_99d24b01ae59404f(1);
  namespace_140942239b05f315::function_d59c74543d02814f(1);
  utility::waittill_notify_or_timeout("fake_death_end", 5);
  self function_f2df0257c63f229("shadow_soul_immune");
  var_ba2bd5997aa02c1f = self.var_4c65dd3f0b6a669a ?? 0.333333;
  self.health = int(self.maxhealth * var_ba2bd5997aa02c1f);
  self.var_ba89dbfc67972f95 = 1;
  self.var_864f7da030e1538 = 1;
  val::reset_all("fake_death");
  namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  utility::function_7c10ea82c1e305b8("fake_death", "off");

  foreach(player in level.players) {
    player.var_7197c4b3db0665fe = undefined;

    if(player.var_faacef7936eeb313) {
      foreach(dawg in player.var_faacef7936eeb313) {
        if(dawg.turret) {
          dawg.turret.var_b508c7d8b689b9bf = undefined;
        }
      }
    }
  }

  callback::callback("weyward_restore_from_fake_death");
}

function private function_adc3801ac01e64fb() {
  self endon(#"death");

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x6f>", "<dev string:x64>");
  }

  asm::asm_setstate("fake_death");

  while(self getaiblackboarddynamic("in_fake_death")) {
    waitframe();
    state_name = asm::asm_getcurrentstatename(self.asmname);

    if(state_name == "fake_death_intro" || state_name == "fake_death_loop") {
      return;
    }

    if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
      namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x6f>", "<dev string:x64>");
    }

    asm::asm_setstate("fake_death");
  }
}

function private function_e9f572c2adcb0d78(var_51c238b40b8d17f8, var_fec65cf8721f810b) {
  self endon(#"death");

  if(var_fec65cf8721f810b) {
    self endon(#"fake_death_end");
  } else {
    self endon(#"bmeleeended");
  }

  var_ee40299e03c276c9 = asm::asm_getcurrentstatename(self.asmname);
  var_8edf647424dfbfb1 = function_22e659eaa75bd61e();
  var_654c18cda5eb0d5 = 0;

  while(true) {
    waitframe();
    var_654c18cda5eb0d5++;
    logstring("<dev string:x9b>" + var_51c238b40b8d17f8 + "<dev string:xb3>" + var_654c18cda5eb0d5);
    state_name = asm::asm_getcurrentstatename(self.asmname);
    var_50a23e9f47de35f3 = function_22e659eaa75bd61e();
    var_1e75dc6b522c010d = self.var_1255ebc938b150f7;
    var_c2f5f88f5692c821 = self.var_89d59e0ee13dba2b;

    if(state_name != var_ee40299e03c276c9) {
      logstring("<dev string:x9b>" + var_51c238b40b8d17f8 + "<dev string:xb3>" + var_654c18cda5eb0d5 + "<dev string:xbc>" + var_ee40299e03c276c9 + "<dev string:xca>" + state_name + "<dev string:xcf>" + function_f09300bedc6f3349(var_ee40299e03c276c9, state_name, var_1e75dc6b522c010d, var_c2f5f88f5692c821, var_fec65cf8721f810b));
      var_ee40299e03c276c9 = state_name;
    }

    if(function_4390ab4528865786(var_c2f5f88f5692c821, state_name, var_fec65cf8721f810b)) {
      self.var_1255ebc938b150f7 = undefined;
      self.var_89d59e0ee13dba2b = undefined;
    }

    if(var_50a23e9f47de35f3 != var_8edf647424dfbfb1) {
      logstring("<dev string:x9b>" + var_51c238b40b8d17f8 + "<dev string:xb3>" + var_654c18cda5eb0d5 + "<dev string:xd2>" + var_8edf647424dfbfb1 + "<dev string:xca>" + var_50a23e9f47de35f3);
      var_8edf647424dfbfb1 = var_50a23e9f47de35f3;
    }
  }
}

function private function_22e659eaa75bd61e() {
  state_name = asm::asm_getcurrentstatename(self.asmname);
  var_37d8996a8cac12dc = "<dev string:xdf>" + self getaiblackboarddynamic("<dev string:xf4>");
  var_37d8996a8cac12dc += "<dev string:x108>" + self getaiblackboarddynamic("<dev string:x123>");
  var_37d8996a8cac12dc += "<dev string:x13b>" + self getaiblackboarddynamic("<dev string:x155>");

  if(self getaiblackboarddynamic("<dev string:x16c>")) {
    var_37d8996a8cac12dc += "<dev string:x17e>";
  }

  if(self getaiblackboarddynamic("<dev string:x192>")) {
    var_37d8996a8cac12dc += "<dev string:x1a5>";
  }

  if(self getaiblackboarddynamic("<dev string:x1ba>")) {
    var_37d8996a8cac12dc += "<dev string:x1c8>";
  }

  if(self getaiblackboarddynamic("<dev string:x1d8>")) {
    var_37d8996a8cac12dc += "<dev string:x1eb>";
  }

  if(self getaiblackboarddynamic("<dev string:x20b>")) {
    var_37d8996a8cac12dc += "<dev string:x215>";
  }

  if(self getaiblackboarddynamic("<dev string:x221>")) {
    var_37d8996a8cac12dc += "<dev string:x22e>";
  }

  if(self getaiblackboarddynamic("<dev string:x23d>")) {
    var_37d8996a8cac12dc += "<dev string:x24a>";
  }

  if(zombie_stun::is_stunned()) {
    var_37d8996a8cac12dc += "<dev string:x259>";
  }

  if(state_name == "<dev string:x272>") {
    var_37d8996a8cac12dc += "<dev string:x27f>";
  }

  if(utility::ent_flag("<dev string:x290>") || self.var_7cbde7b93399a096 || namespace_cf4ab51195a21b92::function_9dddd89ce61e2f9e()) {
    var_37d8996a8cac12dc += "<dev string:x298>";
  }

  if(utility::ent_flag("<dev string:x2c7>")) {
    if(self.var_a2638d3c0a211262) {
      var_37d8996a8cac12dc += "<dev string:x2d1>";
    } else {
      var_37d8996a8cac12dc += "<dev string:x2fc>";
    }
  }

  if(namespace_f8b8d50b63bcec41::function_36394163e6e2ab8d()) {
    var_37d8996a8cac12dc += "<dev string:x317>";
  }

  if(namespace_77f0670c8a2e733c::function_37f4de727b08b964()) {
    var_37d8996a8cac12dc += "<dev string:x33a>";
  }

  if(utility::ent_flag("<dev string:x359>")) {
    var_37d8996a8cac12dc += "<dev string:x362>";
  }

  if(namespace_cf4ab51195a21b92::function_9dddd89ce61e2f9e()) {
    var_37d8996a8cac12dc += "<dev string:x37c>";
  }

  if(self.var_dbc00b9502a3c1b0.size || self.var_1b1b971af5d4da6f.size || self.var_8a9deea3bbabb237.size) {
    var_37d8996a8cac12dc += "<dev string:x3a2>";
  }

  if(self getaiblackboarddynamic("<dev string:xf4>") && !self getaiblackboarddynamic("<dev string:x123>") && !utility::ent_flag("<dev string:x2c7>")) {
    var_37d8996a8cac12dc += "<dev string:x3e9>";
  }

  return var_37d8996a8cac12dc;
}

function private function_f09300bedc6f3349(var_ee40299e03c276c9, state_name, var_1e75dc6b522c010d, var_c2f5f88f5692c821, var_fec65cf8721f810b) {
  if(var_1e75dc6b522c010d && function_4390ab4528865786(var_c2f5f88f5692c821, state_name, var_fec65cf8721f810b)) {
    return ("<dev string:x402>" + var_1e75dc6b522c010d + "<dev string:xca>" + var_c2f5f88f5692c821);
  }

  if(!var_fec65cf8721f810b) {
    return "<dev string:x413>";
  }

  if(var_ee40299e03c276c9 == "<dev string:x43a>" && state_name == "<dev string:x44b>") {
    return "<dev string:x45b>";
  }

  if(var_ee40299e03c276c9 == "<dev string:x44b>" && state_name == "<dev string:x469>") {
    return "<dev string:x47a>";
  }

  if(var_ee40299e03c276c9 == "<dev string:x469>" && state_name == "<dev string:x49b>") {
    return "<dev string:x45b>";
  }

  if(var_ee40299e03c276c9 == "<dev string:x49b>" && state_name == "<dev string:x45>") {
    return "<dev string:x4aa>";
  }

  if(state_name == "<dev string:x43a>") {
    return "<dev string:x4c4>";
  }

  return "<dev string:x413>";
}

function private function_4390ab4528865786(var_c2f5f88f5692c821, state_name, var_fec65cf8721f810b) {
  return var_c2f5f88f5692c821 == state_name || var_fec65cf8721f810b && var_c2f5f88f5692c821 == "<dev string:x64>" && state_name == "<dev string:x43a>";
}

function private function_59a1642a946314fc(var_30a9817625b3ee2c) {
  self endon(#"death");
  self endon(#"fake_death_end");

  while(true) {
    self orientmode("face angle", var_30a9817625b3ee2c);
    waitframe();
  }
}

function private begin_real_death(params) {
  self endon(#"death");
  var_30a9817625b3ee2c = self.angles[1];
  var_f0de97382386790f = 4;
  self function_786bb6aa1b76c7ee("in_real_death", 1);
  val::set("real_death", "damage", 0);
  val::set("real_death", "special_pain", 0);
  namespace_83b3fe93c7a4b9b4::function_57cec007b96540a4();
  self.var_ba89dbfc67972f95 = 0;
  function_b19cb2bcc6d43a1(1);
  asm::asm_setstate("neutral_passthrough");
  waitframe();
  level notify(#"hash_10fa63cc8152d54f");
  function_34d561a2c1f044a8();

  foreach(player in level.players) {
    player function_2d15de9b85618782(1);
    player notify(#"killstreak_cancel");
    player notify(#"cancel_all_killstreak_deployments");
    player callback::callback(#"killstreak_cancel");

    if(player.var_faacef7936eeb313) {
      var_faacef7936eeb313 = arraycopy(player.var_faacef7936eeb313);

      foreach(dawg in var_faacef7936eeb313) {
        if(dawg) {
          dawg dawg::function_f98e1e6151761c09();
        }
      }
    }

    player function_cf471a813b09b58c();
    player function_8d85feddb6ab63f4();
  }

  thread function_9b0370ca335ffc2e();
  thread function_59a1642a946314fc(var_30a9817625b3ee2c);
  namespace_140942239b05f315::function_d59c74543d02814f(0);
  callback::callback("weyward_real_death_start", params);

  if(!self.var_c2a0567bd21bb86b) {
    positions = function_de3efb15a5315cd0();
    thread function_3d8b5874e14e61df(params);

    for(var_155a24d364f43d78 = 0; var_155a24d364f43d78 < var_f0de97382386790f; var_155a24d364f43d78++) {
      self waittill(#"hash_22a6fa95e3ef731c", var_45fce3d9854d3283);
      var_45fce3d9854d3283 = int(var_45fce3d9854d3283);
      var_7e4ab9184003381 = function_8ecac6d13261e229(positions[var_45fce3d9854d3283 - 1], var_45fce3d9854d3283);
      var_7e4ab9184003381 thread function_41965d10ab24a3b9(self);
    }
  }

  utility::waittill_notify_or_timeout("fade_out_begin", 16);

  foreach(player in level.players) {
    player thread function_4e8b3cdd86f68b5c(self);
  }
}

function private function_9b0370ca335ffc2e() {
  self endon(#"death");
  var_ec72ee855a02b8e1 = self getaiblackboarddynamic("is_in_br") == 1 ? "real_death_br" : "real_death";
  asm::asm_setstate(var_ec72ee855a02b8e1);

  while(self getaiblackboarddynamic("in_real_death")) {
    waitframe();

    if(asm::asm_getcurrentstatename(self.asmname) == var_ec72ee855a02b8e1) {
      return;
    }

    asm::asm_setstate(var_ec72ee855a02b8e1);
  }
}

function private function_4e8b3cdd86f68b5c(var_e6691189e2b9db57) {
  self endon(#"disconnect");
  var_b361aa579056cc52 = 2.3;
  var_1df14056b26e0c17 = 2.2;
  var_21feac9099a1eb7c = 1;
  var_551f36c571399f05 = 3.5;
  hud_util::fade_out(var_b361aa579056cc52, "white");
  level utility::waittill_notify_or_timeout("end_wayward_fade_to_white", var_1df14056b26e0c17);

  if(isalive(var_e6691189e2b9db57) && !var_e6691189e2b9db57.var_c2a0567bd21bb86b) {
    hud_util::fade_out(getdvarfloat(@ "hash_5d23ed789520181", var_21feac9099a1eb7c), "black");
    level utility::waittill_notify_or_timeout("end_wayward_fade_to_black", var_551f36c571399f05);
    utility::flag_set("weyward_real_death_sequence_end");
    return;
  }

  var_8735573210d42c52 = 1;
  thread hud_util::fade_in(var_8735573210d42c52, "white");
}

function private function_41965d10ab24a3b9(var_e6691189e2b9db57) {
  self waittill(#"hash_de978efea549cb1a", var_8f9691c1019abaf4);
  self.var_f9e940222a3863f1 = playfxontagsbetweenclients(utility::getfx("real_death_beam_fx"), var_e6691189e2b9db57, "j_spine4", self, var_8f9691c1019abaf4);
}

function private function_de3efb15a5315cd0() {
  var_f0de97382386790f = 4;
  var_d3f50096408aab5a = 200;
  var_23023c6d414ae475 = 300;
  var_2c075fa23c46910f = getdvarfloat(@ "hash_5e36d7da2cb62a72", var_d3f50096408aab5a);
  radius = getdvarfloat(@ "hash_995ec96d6dbd21e9", var_23023c6d414ae475);
  center = self.origin + (0, 0, var_2c075fa23c46910f);
  angle_step = 360 / var_f0de97382386790f;
  var_f774377c0b22ed7b = self.angles[1];
  positions = [];

  for(i = 0; i < var_f0de97382386790f; i++) {
    angle = var_f774377c0b22ed7b + angle_step * (i + 1) + 45;
    x = cos(angle) * radius;
    y = sin(angle) * radius;
    pos = center + (x, y, 0);
    positions[positions.size] = pos;
  }

  return positions;
}

function function_8ecac6d13261e229(target_pos, var_45fce3d9854d3283) {
  var_54421a691ae14668 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  yaw = vectortoyaw(self.origin - target_pos);
  var_dd15aaf41d859c6c = (0, yaw, 0);
  var_7e4ab9184003381 = spawn("script_model", target_pos);
  var_7e4ab9184003381.angles = var_dd15aaf41d859c6c;

  switch (var_45fce3d9854d3283) {
    case 1:
      var_d2ac02143effb736 = var_54421a691ae14668.var_217450ca58d93bf7;
      var_a770d32ffeab213c = var_54421a691ae14668.var_8eb9faabce167363;
      break;
    case 2:
      var_d2ac02143effb736 = var_54421a691ae14668.var_6b36cbeffc8937a;
      var_a770d32ffeab213c = var_54421a691ae14668.var_7500cd5698215190;
      break;
    case 3:
      var_d2ac02143effb736 = var_54421a691ae14668.var_d17bd16d79ae8cc;
      var_a770d32ffeab213c = var_54421a691ae14668.var_72140331e4d2216;
      break;
    case 4:
      var_d2ac02143effb736 = var_54421a691ae14668.var_c16e861211e2fb6a;
      var_a770d32ffeab213c = var_54421a691ae14668.var_ddb390c68b77d5e0;
      break;
  }

  var_7e4ab9184003381 setModel(var_d2ac02143effb736);
  var_7e4ab9184003381 scriptmodelplayanim(var_a770d32ffeab213c.id, "shadowsmith_anim");
  var_7e4ab9184003381 playsoundonmovingent(#"hash_99cf68062707ae17");
  var_7e4ab9184003381 playLoopSound(#"hash_839da0fffa8112f4");
  playFXOnTag(utility::getfx("real_death_shadowsmith_spawn_fx"), var_7e4ab9184003381, "tag_origin");
  playFXOnTag(utility::getfx("real_death_shadowsmith_ambient_fx"), var_7e4ab9184003381, "j_mainroot");
  thread function_dba47d82b77924d1(var_7e4ab9184003381, target_pos);
  visibility_mode::function_3afc3bc470c80e61(var_7e4ab9184003381, "allies");

  if(!isDefined(self.Shadowsmiths)) {
    self.Shadowsmiths = [];
  }

  self.Shadowsmiths[self.Shadowsmiths.size] = var_7e4ab9184003381;
  return var_7e4ab9184003381;
}

function function_dba47d82b77924d1(var_7e4ab9184003381, target_pos, var_317b67686a1af3b8) {
  self endon(#"death");
  var_7e4ab9184003381 notify(#"hash_1a10772d8288db20");
  var_7e4ab9184003381 endon(#"death", #"hash_1a10772d8288db20");
  var_76854d0fe536795d = 300;
  fly_speed = var_317b67686a1af3b8 ?? getdvarfloat(@ "hash_38caaf6b23e08a2", var_76854d0fe536795d);
  var_54878ce5e465278b = 5;

  while(true) {
    dir = target_pos - var_7e4ab9184003381.origin;
    dist = length(dir);

    if(dist <= var_54878ce5e465278b) {
      var_7e4ab9184003381.origin = target_pos;
      var_7e4ab9184003381.var_c60d9c7330ef1bb2 = 1;
      return;
    }

    move_dist = fly_speed * level.framedurationseconds;

    if(move_dist >= dist) {
      var_7e4ab9184003381.origin = target_pos;
    } else {
      var_7e4ab9184003381.origin += vectorNormalize(dir) * move_dist;
    }

    waitframe();
  }
}

function private on_summoned_by_weyward(params) {
  ent = params.ent;
  ent.var_13518fb33ec73cc = self.var_13518fb33ec73cc;

  if(self.var_84edf9b8d56d401) {
    ent.var_a13bed1ac47e1b2c = 1;
    ent.var_50c96a5c56dab386 = undefined;
  }

  if(ent.subclass == "zombie_weyward_stinger") {
    if(self.var_328dbd9b5f06834d) {
      ent.elementalweakness = [];
    }

    ent.var_a3e72f2b6e328966 = self.var_cc4a45daf4c0a8d5 ?? 1;
  }

  if(ent.subclass == "zombie_wither_boss_fight") {
    if(self.var_bfec04d50947b318) {
      utility::function_7c10ea82c1e305b8("empowerment_status", "level_4");
      return;
    }

    utility::function_7c10ea82c1e305b8("empowerment_status", "off");
  }
}

function private function_c6861d04ef1fe32c() {
  goal_pos = self getgoalpos();
  var_9681e16ac5bcc83a = getdvarfloat(@ "hash_7bfb490562cb185a", 400);

  if(isDefined(goal_pos) && self pathdisttogoal() > var_9681e16ac5bcc83a) {
    return;
  }

  goal_pos = function_290f8c14dbc57398(self);
  return goal_pos;
}

function function_290f8c14dbc57398(var_776bac28c7410da, var_cfb5dc6e8df2500f) {
  var_cfb5dc6e8df2500f = getdvarfloat(@ "hash_52e79f07a52e547f", var_cfb5dc6e8df2500f ?? 600);
  var_e1fee39f7ac6f81e = getdvarfloat(@ "hash_f4fba691777d1fe6", 5);
  var_567c8ebab6562c2e = getdvarfloat(@ "hash_419accedbc8828b", 1);
  var_e6ef1231966449aa = var_776bac28c7410da.origin;
  base_angles = var_776bac28c7410da.angles;
  forward_dir = anglesToForward(base_angles);

  for(b = 0; b < var_567c8ebab6562c2e; b++) {
    trace_results = [];

    for(i = 0; i < 8; i++) {
      if(i == 3 || i == 5) {
        trace_results[i] = [var_e6ef1231966449aa, -999999, -999999];
        continue;
      }

      test_yaw = base_angles[1] + i * 45;
      var_57a8878354a1a96b = (base_angles[0], test_yaw, base_angles[2]);
      var_b5c649f4f0fa3832 = anglesToForward(var_57a8878354a1a96b);
      check_end = var_e6ef1231966449aa + var_b5c649f4f0fa3832 * var_cfb5dc6e8df2500f;
      var_7e3983c4ec570831 = getclosestpointonnavmesh(check_end, var_776bac28c7410da, 1, 1, 0, 0);

      if(!isDefined(var_7e3983c4ec570831) || distance(var_7e3983c4ec570831, var_e6ef1231966449aa) < 200) {
        trace_results[i] = [var_e6ef1231966449aa, -999999, -999999];
        continue;
      }

      var_59485b1eda8dd255 = distance(var_e6ef1231966449aa, var_7e3983c4ec570831);
      var_f12a7573e8eeca95 = vectordot(forward_dir, var_b5c649f4f0fa3832);

      line(var_e6ef1231966449aa, var_7e3983c4ec570831, (0.9, 0.1, 0));

      trace_results[i] = [var_7e3983c4ec570831, var_59485b1eda8dd255, var_f12a7573e8eeca95];
    }

    for(j = 0; j < trace_results.size; j++) {
      for(k = j + 1; k < trace_results.size; k++) {
        if(trace_results[k][1] > trace_results[j][1]) {
          temp = trace_results[j];
          trace_results[j] = trace_results[k];
          trace_results[k] = temp;
        }
      }
    }

    var_e5eeb207c5f676da = var_e6ef1231966449aa;
    var_6b604a7c81e08b1f = 0;
    var_e989e64ecb1c4f0f = min(var_e1fee39f7ac6f81e, trace_results.size);

    while(!var_6b604a7c81e08b1f) {
      var_e3eab751eefd3bd0 = -999999;
      var_77802bd6c1c74983 = -1;

      for(m = 0; m < var_e989e64ecb1c4f0f; m++) {
        var_f12a7573e8eeca95 = trace_results[m][2];

        if(var_f12a7573e8eeca95 > var_e3eab751eefd3bd0) {
          var_e3eab751eefd3bd0 = var_f12a7573e8eeca95;
          var_77802bd6c1c74983 = m;
        }
      }

      if(var_77802bd6c1c74983 <= -1) {
        break;
      }

      var_35b8f54c259f8b32 = trace_results[var_77802bd6c1c74983][0];
      var_e5eeb207c5f676da = var_35b8f54c259f8b32;
      var_6b604a7c81e08b1f = 1;
    }

    if(!var_6b604a7c81e08b1f || var_e5eeb207c5f676da == var_e6ef1231966449aa) {
      break;
    }

    var_e6ef1231966449aa = var_e5eeb207c5f676da;
  }

  sphere(var_e6ef1231966449aa, 10, (0, 1, 0));

  return var_e6ef1231966449aa;
}

function private function_3841eb951bf7b987() {
  devgui::function_9082edeb5db93280("<dev string:x4e0>");
  devgui::function_cd4e263c1f3018ae("<dev string:x4f9>" + "<dev string:x505>", "<dev string:x50d>" + "<dev string:x505>", &function_91034eaf1bffa901);
  devgui::function_cd4e263c1f3018ae("<dev string:x4f9>" + "<dev string:x521>", "<dev string:x50d>" + "<dev string:x521>", &function_91034eaf1bffa901);
  devgui::function_cd4e263c1f3018ae("<dev string:x4f9>" + "<dev string:x526>", "<dev string:x50d>" + "<dev string:x526>", &function_91034eaf1bffa901);
  devgui::function_cd4e263c1f3018ae("<dev string:x4f9>" + "<dev string:x52b>", "<dev string:x50d>" + "<dev string:x52b>", &function_91034eaf1bffa901);
  devgui::function_cd4e263c1f3018ae("<dev string:x531>", "<dev string:x54a>", &function_feb974ab0e061976);
  devgui::function_cd4e263c1f3018ae("<dev string:x568>", "<dev string:x582>", &function_feb974ab0e061976);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5a0>", "<dev string:x5b6>", &function_590ad460bc2d17b8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5d4>", "<dev string:x5ea>", &function_4cec6bd282904ae3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x608>", "<dev string:x614>", &function_476140e1c3d5acf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x628>", "<dev string:x634>", &function_476150e1c3d5d02);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x648>", "<dev string:x654>", &function_476160e1c3d5f35);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x668>", "<dev string:x67b>", &function_ab9b9c8d805175b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x69d>", "<dev string:x6b1>", &function_f4d5bbb8b7651a1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6d3>", "<dev string:x6ed>", &function_2427909304ffbcdd);
  devgui::function_77df7fe7dd273e10();
}

function private function_9d8db956cabecb5d(var_bbf1019a9b87e7d2, var_bedb18ba3fdf3814) {
  utility::draw_circle(var_bbf1019a9b87e7d2, var_bedb18ba3fdf3814, (0, 1, 0), 1, 0, 1);
  utility::draw_circle(var_bbf1019a9b87e7d2, var_bedb18ba3fdf3814 - 320, (1, 0.5, 0), 1, 0, 1);
}

function private function_ab9b9c8d805175b(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x70f>", @ "hash_8553c6ae46f9fda4");
}

function private function_62adaef14350a13e() {
  return getdvarint(@ "hash_8553c6ae46f9fda4", 0) > 0;
}

function private function_f4d5bbb8b7651a1(params) {
  if(getdvarint(@ "hash_974533c76db4988e", 0)) {
    setDvar(@ "hash_974533c76db4988e", 0);
    return;
  }

  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x72a>");

  if(!isDefined(var_e6691189e2b9db57)) {
    return;
  }

  setDvar(@ "hash_974533c76db4988e", 1);
  var_e6691189e2b9db57 thread function_b177b0afd0fb32cd();
}

function private function_b177b0afd0fb32cd() {
  self endon(#"death");
  level endon(#"game_ended");

  while(getdvarint(@ "hash_974533c76db4988e", 0)) {
    if(self.var_cb0f79c5c25b23f4) {
      utility::draw_circle(self.var_cb0f79c5c25b23f4 + (0, 0, 200), sqrt(squared(1350)), (1, 0, 1), 1, 0, 1);
    }

    foreach(player in level.players) {
      if(!player.var_20a8b738082b892a) {
        continue;
      }

      var_371d8b858cb39b73 = (gettime() - player.var_20a8b738082b892a) * 0.001;
      print3d(player.origin + (0, 0, 80), "<dev string:x739>" + var_371d8b858cb39b73 + "<dev string:x747>" + 7, (1, 0, 1), 1, 0.5);
    }

    waitframe();
  }
}

function private function_2427909304ffbcdd(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x72a>");

  if(!isDefined(var_e6691189e2b9db57)) {
    return;
  }

  foreach(player in level.players) {
    player.var_1a85d869e714ca25 = undefined;
  }

  var_e6691189e2b9db57 function_dd0617be62388deb(level.players);
}

function private function_91034eaf1bffa901(params) {
  metabone_name = params[0];
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x72a>");

  if(!isDefined(var_e6691189e2b9db57)) {
    return;
  }

  var_e6691189e2b9db57._blackboard.var_3a0516652d1efb68 = metabone_name;
  var_e6691189e2b9db57.var_80521f0adf3a76b9 = undefined;
  namespace_fc8170c245b5da82::function_69ff524cca32dbff(var_e6691189e2b9db57, undefined);
  println("<dev string:x74b>" + metabone_name);
}

function private function_feb974ab0e061976(params) {
  is_left = int(params[0]);
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x72a>");

  if(!isDefined(var_e6691189e2b9db57)) {
    return;
  }

  var_e6691189e2b9db57.var_73073e5c8c13a868 = undefined;
  namespace_fc8170c245b5da82::function_ba47976c06174596(var_e6691189e2b9db57, is_left);
  println("<dev string:x762>" + (is_left ? "<dev string:x782>" : "<dev string:x787>"));
}

function private function_590ad460bc2d17b8(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x72a>");

  if(!isDefined(var_e6691189e2b9db57)) {
    return;
  }

  var_e6691189e2b9db57.health = 1010;
  var_e6691189e2b9db57 namespace_16f48c3a2853bf83::function_20febd4353a82b70(3);
  var_e6691189e2b9db57.var_f9e26f943ef4abc = 0;
  var_e6691189e2b9db57.var_9dd11279d5e371c7 = 0.1;

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(var_e6691189e2b9db57.health, var_e6691189e2b9db57.maxhealth);
  }
}

function private function_4cec6bd282904ae3(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x72a>");

  if(!isDefined(var_e6691189e2b9db57)) {
    return;
  }

  var_e6691189e2b9db57.health = 1;
  var_e6691189e2b9db57 namespace_16f48c3a2853bf83::function_20febd4353a82b70(3);
  var_e6691189e2b9db57.var_f9e26f943ef4abc = 1;
  var_e6691189e2b9db57.var_426cbbee92f4e599 = 0;
  var_e6691189e2b9db57.var_9dd11279d5e371c7 = 0.1;

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(var_e6691189e2b9db57.health, var_e6691189e2b9db57.maxhealth);
  }
}

function private function_476140e1c3d5acf(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x72a>");

  if(isDefined(var_e6691189e2b9db57)) {
    function_e05161f7742e77cd(var_e6691189e2b9db57, 1);
  }
}

function private function_476150e1c3d5d02(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x72a>");

  if(isDefined(var_e6691189e2b9db57)) {
    function_e05161f7742e77cd(var_e6691189e2b9db57, 2);
  }
}

function private function_476160e1c3d5f35(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x72a>");

  if(isDefined(var_e6691189e2b9db57)) {
    function_e05161f7742e77cd(var_e6691189e2b9db57, 3);
  }
}

function private function_e05161f7742e77cd(var_e6691189e2b9db57, var_4964cf3295bc0bd7) {
  var_5dcbb4ceda0513f9 = [];
  var_5dcbb4ceda0513f9[1] = 1;
  var_5dcbb4ceda0513f9[2] = 0.55;
  var_5dcbb4ceda0513f9[3] = 0.2;
  ratio = var_5dcbb4ceda0513f9[var_4964cf3295bc0bd7] ?? 1;
  var_e6691189e2b9db57 namespace_16f48c3a2853bf83::function_20febd4353a82b70(var_4964cf3295bc0bd7);
  var_e6691189e2b9db57.health = int(var_e6691189e2b9db57.maxhealth * ratio);
  var_e6691189e2b9db57.var_9dd11279d5e371c7 = 0.1;

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(var_e6691189e2b9db57.health, var_e6691189e2b9db57.maxhealth);
  }
}

# /