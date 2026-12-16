/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c37a40871c55026.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\ob\jailbreak_machine.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_3455b106458253e7;
#using script_3ab6e780a7cbd499;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_49e4a4c208f44b76;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_527a95758c08af24;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using script_78c71390bb3043df;
#using script_7eca8aa39a084054;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo;
#using scripts\common\ai\aitypes\zombie_neptune\zombie_neptune;
#using scripts\common\ai\aitypes\zombie_neptune\zombie_neptune_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_254c09d016f87c9c;

function private autoexec __init__system__() {
  system::register(#"hash_ae537ada5fc82679", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_STRIKE_BOSS", &function_3fe84ec26f994445);
}

function private function_3fe84ec26f994445() {
  activity_common::function_944074f3079c1d4e("REV_OB_STRIKE_BOSS", 0, &function_a06494389a5150c2);
  activity_common::function_944074f3079c1d4e("REV_OB_STRIKE_BOSS", 1, &function_b4faa9c4e36650da);
  activity_common::function_944074f3079c1d4e("REV_OB_STRIKE_BOSS", 2, &function_faa36c0f14183056);
  activity_common::function_944074f3079c1d4e("REV_OB_STRIKE_BOSS", 3, &function_f46061b473640c79);
  activity_common::function_944074f3079c1d4e("REV_OB_STRIKE_BOSS", 4, &function_c5995ac9729f9432);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_16b61f2e2dee08e9, "REV_OB_STRIKE_BOSS");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_11520660dfd8f169, "REV_OB_STRIKE_BOSS");
  scriptable::scriptable_addusedcallbackbypart("strike_boss_cradle_crate", &function_4642ae730ebcb14f);
  setDvar(@ "hash_3f0d3a2d3b10d7ef", 1);
  level callback::add("on_zombie_viper_eject", &function_df419e0e03604139);
  utility::registersharedfunc(#"zombie_neptune", #"hash_fbd76818aa0a93", &function_8edede1864597301);

  level thread init_devgui();
}

function private function_a06494389a5150c2() {
  var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_1e62dba700190174 = var_91c91f4a631c481d.explodecountdown;
  self.var_124d37318b71248a = var_91c91f4a631c481d.var_b0e7811b12bc18cd;
  self.region_difficulty = "difficulty5";
  var_e35542b25867e213 = var_91c91f4a631c481d.minstarttime;
  var_42bc5fe839764f5 = var_91c91f4a631c481d.maxstarttime;
  start_time = var_e35542b25867e213;

  if(var_42bc5fe839764f5 > var_e35542b25867e213) {
    start_time = randomintrange(var_e35542b25867e213, var_42bc5fe839764f5);
  }

  self.boss_circle_radius = function_b1d0019c5f98840c("boss_circle_radius", 2000);
  self.skip_unlock_join_radius = function_b1d0019c5f98840c("skip_unlock_join_radius", 3000);
  start_time = function_b1d0019c5f98840c("start_wait", start_time);
  var_380798684b2af534 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[self.varianttag];
  cooldown = var_380798684b2af534.var_622af9ed9146813f.instancecooldown ?? -1;
  var_380798684b2af534.var_622af9ed9146813f.instancecooldown = function_b1d0019c5f98840c("respawn_cooldown", cooldown);
  var_380798684b2af534.var_7045a7bcdef0ce48 = function_b1d0019c5f98840c("max_repeat", 5);
  self.var_2c7df72824504573 = 0;
  self.var_124d37318b71248a = function_b1d0019c5f98840c("min_boss_damage_ratio", self.var_124d37318b71248a);

  self.var_1e62dba700190174 = function_a5cd5a36ccebe58("<dev string:x24>", self.var_1e62dba700190174);

  self.var_c64d73a547cae97d = level.var_a190746fcffd14f7;

  if(function_a5cd5a36ccebe58("<dev string:x3b>", 0) == 1) {
    self.var_c64d73a547cae97d = 1;
  }

  setgameprops(%"sat_ob_toxin_bomb");
  self.var_381bf26b0da14f7e = utility::getStruct(self.varianttag, "targetname");
  var_d7547f8a080a1548 = [];
  var_d7547f8a080a1548 = self.var_381bf26b0da14f7e utility::get_linked_structs();

  if(function_12b3b66b7683566b()) {
    self.var_d7547f8a080a1548 = var_d7547f8a080a1548;
    function_bc7f37b9e2f7927b();
    return;
  }

  var_b63b359caa131deb = utility::array_random(var_d7547f8a080a1548);
  function_b73e8652dca30355(var_b63b359caa131deb);
  self.var_b63b359caa131deb = var_b63b359caa131deb;

  if(!level.var_a190746fcffd14f7 && start_time) {
    wait start_time;
  }

  level.var_a190746fcffd14f7 = 1;
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private function_b4faa9c4e36650da() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 1);
  thread function_66c17bd942de7a99(self.var_b63b359caa131deb, self.var_c64d73a547cae97d);
  self waittill(#"phase_end");

  if(self.var_124d37318b71248a > 0) {
    var_77013cab2cfe49a5 = [];
    var_ce8e547981b990fb = [];
    var_bfd2870910858fe = self.var_124d37318b71248a * self.var_2c7df72824504573 / 100;

    foreach(player in self.playerparticipants) {
      var_3f000c9156465fcf = self.var_d37b5fa0bcc48a74[player getxuid()];

      if(!var_3f000c9156465fcf || var_3f000c9156465fcf < var_bfd2870910858fe) {
        var_77013cab2cfe49a5[player getxuid()] = player;
        continue;
      }

      var_ce8e547981b990fb[player getxuid()] = player;
    }

    foreach(player in var_77013cab2cfe49a5) {
      var_b0427e6db659a73d = 0;
      squad = teams::function_72b89edf6b47c40a(player);

      foreach(squadmate in squad.players) {
        if(squadmate == player) {
          continue;
        }

        if(isPlayer(var_ce8e547981b990fb[squadmate getxuid()])) {
          var_b0427e6db659a73d = 1;
          break;
        }
      }

      if(!var_b0427e6db659a73d) {
        var_3f000c9156465fcf = self.var_d37b5fa0bcc48a74[player getxuid()];
        logstring("[STRIKE_BOSS] player " + player.name + " removed from activity rewards due to insufficient boss damage: " + (var_3f000c9156465fcf ?? 0) + " / " + self.var_2c7df72824504573);
        activity_participation::function_61aa2b2879f2c0a2(self, player);
      }
    }
  }

  function_125852f491cf7e5d();

  foreach(player in self.playerparticipants) {
    if(player function_5b4e71806497d77a()) {
      if(player function_e3822c24efb138e8()) {
        state = " step10 quest active";
      } else {
        state = " step10 quest complete";
      }
    } else if(player.var_a1bb7e25335e7165) {
      state = " is on quest " + player.var_a1bb7e25335e7165.id;
    } else {
      state = " have not active quest";
    }

    logstring("[STRIKE_BOSS] " + (player.name ?? "<player>") + state);
  }

  activity_instance_common::endactivity(self, 1);
}

function private function_faa36c0f14183056() {
  self endon(#"instance_destroyed");
  function_13f5d8a60195a546();
  params = {
    #radius: self.var_b63b359caa131deb.radius, #origin: self.var_b63b359caa131deb.origin
  };
  level callback::callback("activity_nightmare_zone_finish", params);
}

function private function_f46061b473640c79() {
  function_13f5d8a60195a546();
}

function private function_13f5d8a60195a546() {
  var_b63b359caa131deb = self.var_b63b359caa131deb;
  var_b63b359caa131deb function_8a7d76b89ec2cf8();
  var_b63b359caa131deb function_46f0459b01000838();
  var_b63b359caa131deb function_54efd1cd90aee6f0(self);
  var_b63b359caa131deb function_d1bccabd755043c5();
  var_b63b359caa131deb function_2bb49caeb1c9a07f();
  var_b63b359caa131deb function_5a6f5df897ee475a();
  var_b63b359caa131deb function_e2772ec04057c99a(self);

  if(var_b63b359caa131deb.var_9729b769578f827c) {
    function_71799ce2c69ce5a9(var_b63b359caa131deb.var_9729b769578f827c);
    var_b63b359caa131deb.var_9729b769578f827c = undefined;
  }

  if(var_b63b359caa131deb.var_98e291032a8a17e2) {
    function_71799ce2c69ce5a9(var_b63b359caa131deb.var_98e291032a8a17e2);
    var_b63b359caa131deb.var_98e291032a8a17e2 = undefined;
  }

  namespace_fba73d9f6b95e388::function_61aa7b6027b4191e(self);
}

function private function_c5995ac9729f9432() {
  return self.var_b63b359caa131deb.cradle_crate.origin;
}

function private function_16b61f2e2dee08e9(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  self.var_b63b359caa131deb function_7156bba523537dac(player_list);
}

function private function_11520660dfd8f169(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  self.var_b63b359caa131deb function_530d5e82cd6fa756(player_list);
}

function private function_b73e8652dca30355(var_ecd5254b89a23ab0) {
  var_74f05ac6a577955c = function_eda201d41d6aa073();
  var_2c1627f114bc3622 = var_ecd5254b89a23ab0 namespace_be3150865da9d2f1::function_cf08deb3645464d3("boss_spawn", "script_noteworthy");
  var_8db985351ff268f1 = [];

  if(var_74f05ac6a577955c == "neptune") {
    foreach(var_e04c0425c57a325 in var_2c1627f114bc3622) {
      if(var_e04c0425c57a325.script_parameters == "boss_all") {
        var_8db985351ff268f1[var_8db985351ff268f1.size] = var_e04c0425c57a325;
      }
    }
  } else {
    var_8db985351ff268f1 = var_2c1627f114bc3622;
  }

  var_ecd5254b89a23ab0.var_2c1627f114bc3622 = var_8db985351ff268f1;
  var_ecd5254b89a23ab0.var_e6addf73de340819 = utility::array_random(var_8db985351ff268f1);
  var_ecd5254b89a23ab0.var_e6addf73de340819.type = var_74f05ac6a577955c;
  var_ecd5254b89a23ab0.activity_instance = self;
  var_ecd5254b89a23ab0 function_6b5fe469a401dbc7();
  var_c399aed39a055d5a = var_ecd5254b89a23ab0 namespace_be3150865da9d2f1::function_cf08deb3645464d3("return_point", "script_noteworthy");
  var_ecd5254b89a23ab0.var_c399aed39a055d5a = [];

  foreach(return_point in var_c399aed39a055d5a) {
    var_ecd5254b89a23ab0.var_c399aed39a055d5a[var_ecd5254b89a23ab0.var_c399aed39a055d5a.size] = return_point.origin;
  }
}

function private function_a062b5f3ed53f11a(usable, player) {
  if(!player function_a142598b91e82b89()) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(usable.var_1674515c4a4c0655.size) {
    if(arraycontains(usable.var_1674515c4a4c0655, player)) {
      return {
        #string: &"", #type: "HINT_NOICON"};
    } else {
      return {
        #string: &"sat_ob_activities/interaction_hacking_in_progress", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #string: &"sat_ob_activities/contract_taurus_destroy_supplies_interact", #type: "HINT_NOICON"};
}

function private function_66c17bd942de7a99(var_ecd5254b89a23ab0, var_45458edfa7f0b54a) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  activity_participation::function_5e5913e13bf9cb28(self);
  var_ecd5254b89a23ab0.started = 1;

  if(!var_45458edfa7f0b54a) {
    namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self);
    namespace_9085ae059032a84f::updateprogress(0, self, 100);
    var_ecd5254b89a23ab0.cradle_crate setscriptablepartstate(#"strike_boss_cradle_crate", #"usable");
    var_ecd5254b89a23ab0 function_38e9a6d0a434ca36(self);
    var_ecd5254b89a23ab0 function_77d146ee727a2b5c(var_ecd5254b89a23ab0.cradle_crate.objidnum);
    var_ecd5254b89a23ab0.cradle_crate interaction::function_316e9b54139e4683(&function_a062b5f3ed53f11a);
    var_ecd5254b89a23ab0.var_9729b769578f827c = self.varianttag + "_cradle_crate_ambient_objective";
    function_1c4c7ef874191be2(var_ecd5254b89a23ab0.var_9729b769578f827c, var_ecd5254b89a23ab0.cradle_crate.origin, 2000);
    var_ecd5254b89a23ab0 waittill(#"hash_e014dcd9cbe0c53a", player);
    wait 5;
    var_3489737e43ed9b97 = spatial_zone_container::function_847140d2863dfbf8(self, "Awareness_Zone", var_ecd5254b89a23ab0.cradle_crate.origin, 2000, 1);
    activity_participation::function_a45fd1c5cc774007(self);

    if(player) {
      activity_participation::function_bc67362dace4370c(self, player);
    }

    var_ecd5254b89a23ab0 function_d7abcacdd4b382f5();
    var_ecd5254b89a23ab0 function_a76d3530c19ddf03();
    var_ecd5254b89a23ab0 function_7156bba523537dac(self.playerparticipants);
    var_ecd5254b89a23ab0 waittill(#"hash_745f9dfb87f9cbea");
    thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();
    function_71799ce2c69ce5a9(var_ecd5254b89a23ab0.var_9729b769578f827c);
    var_ecd5254b89a23ab0.var_9729b769578f827c = undefined;
    wait 1;
    var_ecd5254b89a23ab0 function_2bb49caeb1c9a07f();
    namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self);
    namespace_9085ae059032a84f::updateprogress(0, self, 1);
    var_98d83530f1c6f9e6 = namespace_f072bc6489450c19::function_2359b9c5c7e92432(var_ecd5254b89a23ab0.origin, var_ecd5254b89a23ab0.radius);
    var_ecd5254b89a23ab0 thread function_368a5c717b3f267d();
    var_ecd5254b89a23ab0 function_2dd4ea1adec3dd04();
    var_ecd5254b89a23ab0.cradle_crate utility::function_32b24db3127bff40(#"complete_fx", #"on");
    earthquake(0.68, 4, var_ecd5254b89a23ab0.cradle_crate.origin, 1200);

    foreach(player in self.playerparticipants) {
      if(distancesquared(player.origin, var_ecd5254b89a23ab0.cradle_crate.origin) < 1440000) {
        player playRumbleOnEntity("heavy_2s");
      }
    }

    var_ecd5254b89a23ab0 thread function_f8161530e839a585();
    function_1e62dba700190174(self.var_1e62dba700190174, var_ecd5254b89a23ab0);
    var_ecd5254b89a23ab0 function_8a7d76b89ec2cf8();
    spatial_zone_container::function_ddcd5f35f0032b25(self, "Awareness_Zone", var_3489737e43ed9b97);
    var_3489737e43ed9b97 = spatial_zone_container::function_847140d2863dfbf8(self, "Awareness_Zone", var_ecd5254b89a23ab0.origin, var_ecd5254b89a23ab0.radius, 1);
    namespace_fba73d9f6b95e388::function_33d7c1273681ab9f(var_ecd5254b89a23ab0.origin, var_ecd5254b89a23ab0.radius);
    namespace_fba73d9f6b95e388::function_faeba2b042cc0dd6(self);
    var_ecd5254b89a23ab0 function_d70b84e871b36c85();
    waitframe();
    var_ecd5254b89a23ab0 function_e2772ec04057c99a(self);
    var_ecd5254b89a23ab0 function_9d1ba1039db9a00c(self);
    namespace_fba73d9f6b95e388::function_e67794b46217642e(self.varianttag + "phase" + var_ecd5254b89a23ab0.var_1e562e6847201882, var_ecd5254b89a23ab0.origin, var_ecd5254b89a23ab0.radius, var_ecd5254b89a23ab0.height);
    namespace_fba73d9f6b95e388::function_794686ee5a2eb3b6(var_ecd5254b89a23ab0.origin, var_ecd5254b89a23ab0.radius, var_ecd5254b89a23ab0.cradle_crate.origin);
    var_ecd5254b89a23ab0 function_bc8f9b5ff52ece89(5);
  }

  namespace_9085ae059032a84f::function_a0a94881bc380bbf(2, self);
  var_ecd5254b89a23ab0 spawn_ai(self, var_ecd5254b89a23ab0.var_e6addf73de340819);
  var_ecd5254b89a23ab0.var_98e291032a8a17e2 = self.varianttag + "_boss_ambient_objective";
  function_1c4c7ef874191be2(var_ecd5254b89a23ab0.var_98e291032a8a17e2, var_ecd5254b89a23ab0.var_e6addf73de340819.origin, 4000);
  var_ecd5254b89a23ab0 waittill(#"boss_killed");
  function_71799ce2c69ce5a9(var_ecd5254b89a23ab0.var_98e291032a8a17e2);
  var_ecd5254b89a23ab0.var_98e291032a8a17e2 = undefined;
  var_ecd5254b89a23ab0 function_54efd1cd90aee6f0(self);

  if(!var_45458edfa7f0b54a) {
    namespace_f072bc6489450c19::function_2db7d17b1053ea5b(var_98d83530f1c6f9e6);
    var_ecd5254b89a23ab0 function_9402936a7a7a40be();
    var_ecd5254b89a23ab0 function_46f0459b01000838(3);
  }

  var_ecd5254b89a23ab0.ended = 1;
  self notify("phase_" + var_ecd5254b89a23ab0.var_1e562e6847201882 + "_end");
  self notify(#"phase_end");
  wait 1;
  activity_participation::function_5e5913e13bf9cb28(self);

  if(var_3489737e43ed9b97) {
    spatial_zone_container::function_ddcd5f35f0032b25(self, "Awareness_Zone", var_3489737e43ed9b97);
  }
}

function private function_1e62dba700190174(seconds, var_ecd5254b89a23ab0) {
  if(seconds) {
    hud_util::showsplashtoall(#"hash_8821474d5f6df666");
    setomnvar(o "hash_409a00ddf70fe3a3", gettime() + seconds * 1000);
    namespace_9085ae059032a84f::updatetimer(seconds, self);
    waittime = seconds - 7;

    if(waittime > 0) {
      wait waittime;
      var_ecd5254b89a23ab0.var_eeda90565541f8c3 = 1;
      wait 7;
    } else {
      var_ecd5254b89a23ab0.var_eeda90565541f8c3 = 1;
      wait seconds;
    }
  }

  namespace_9085ae059032a84f::updatetimer(0, self);
}

function private function_d70b84e871b36c85() {
  self.cradle_crate setscriptablepartstate(#"strike_boss_cradle_crate", #"unusable_destroyed");
  self.cradle_crate thread function_c8e00fe9256a45d();
  wait 2;
  hud_util::showsplashtoall(#"hash_23407724e82846c9");
  function_3bb111a83e7d31c5(self.origin, self.radius);
}

function private function_3bb111a83e7d31c5(var_ed8bab9657750de2, radius) {
  var_f9b7e60e3ab4dd1b = 10000;
  var_fa5d33020ba0366b = getplayersinradius(var_ed8bab9657750de2, radius + var_f9b7e60e3ab4dd1b, undefined, 1);

  foreach(player in var_fa5d33020ba0366b) {
    dist = distance(player.origin, var_ed8bab9657750de2);

    if(dist <= radius || utility::within_fov(player getEye(), player getplayerangles(), var_ed8bab9657750de2, 0.34202)) {
      player thread function_20dd5f051647ac66();
    }
  }
}

function private function_20dd5f051647ac66() {
  player = self;
  player endon(#"disconnect");
  player.var_753b31fc1dd0e162 = 1;
  player.var_33cc5b033ddc1c9d = 1;
  player hud_util::function_a7b5c7ac6074b623("red_tint", "white", (0.2, 0, 0.02));
  player playlocalsound("amb_cradled_start_heavy");
  player giveandfireoffhand("sat_ob_activity_crash_site_blast_start");
  player thread hud_util::fade_out(1, "red_tint");
  msg = player utility::waittill_notify_or_timeout_return("death", 1.5);

  if(msg != "death") {
    player thread hud_util::fade_in(1, "red_tint");
  }

  player.var_753b31fc1dd0e162 = undefined;
  player.var_33cc5b033ddc1c9d = undefined;
}

function private function_bc8f9b5ff52ece89(duration) {
  self.br_circle = spawnbrcircle(self.origin[0], self.origin[1], 0);
  self.br_circle brcirclemoveTo(self.origin[0], self.origin[1], self.radius, duration);
}

function private function_46f0459b01000838(duration) {
  level endon(#"game_ended");

  if(!self.br_circle) {
    return;
  }

  br_circle = self.br_circle;
  self.br_circle = undefined;

  if(duration) {
    br_circle brcirclemoveTo(br_circle.origin[0], br_circle.origin[1], 0, duration);
    wait duration;
  }

  br_circle delete();
}

function private function_d178d3a6203f9dda() {
  var_8a4ce670acda793 = "run";

  if(self.subclass == "zombie_neptune") {
    var_8a4ce670acda793 = "sprint";
  }

  return var_8a4ce670acda793;
}

function private function_86e8446c583cf643(position) {
  agent = self;
  agent endon(#"death");
  agent clearbtgoal(0);
  agent clearbtgoal(1);
  agent clearbtgoal(3);

  if(self.subclass == "zombie_galileo") {
    zombie_galileo::function_84919f8f8db67077(position + (0, 0, 50));
    agent clearenemy();
    return 1;
  }

  wait randomfloatrange(1, 2);
  agent setbtgoalpos(0, position);
  agent setbtgoalpos(1, position);
  agent setbtgoalRadius(0, 256);
  agent setbtgoalRadius(1, 256);
  var_8a4ce670acda793 = agent function_d178d3a6203f9dda();
  agent zombie_utils::function_a8ce00e0448cb6f0(var_8a4ce670acda793, "oob", 1000);

  while(true) {
    msg = agent utility::waittill_any_timeout(1, "goal", "bad_path", "goal_reached", "bt_goal");

    if(msg != "timeout") {
      if(msg == "bad_path") {
        script::demoforcesre("<dev string:x4c>" + agent.origin + "<dev string:x86>" + position);
        debugstar(agent.origin, (1, 0, 0), 10000, "<dev string:x8d>", 1);
        debugstar(position, (1, 0, 0), 10000, "<dev string:x9b>", 1);

        bad_path = 1;
      } else {
        goalreached = 1;
      }
    }

    if(bad_path || goalreached || distance(agent.origin, position) <= 256) {
      break;
    }
  }

  agent clearbtgoal(0);
  agent clearbtgoal(1);
  agent clearbtgoal(3);
  agent clearenemy();
  agent zombie_utils::function_a8ce00e0448cb6f0(undefined, "oob", 1000);
  return goalreached;
}

function private function_fd5d1c4d005b2eba(var_b63b359caa131deb, var_c399aed39a055d5a, origin, radius) {
  activity_instance = var_b63b359caa131deb.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"death");

  if(!isDefined(var_c399aed39a055d5a)) {
    var_c399aed39a055d5a = var_b63b359caa131deb.var_c399aed39a055d5a;
  }

  if(!isDefined(origin)) {
    origin = var_b63b359caa131deb.origin;
  }

  if(!isDefined(radius)) {
    radius = var_b63b359caa131deb.radius;
  }

  while(true) {
    var_b3e97817f228e428 = function_b1d0019c5f98840c("path_distance", 5000);
    distance = distance2d(self.origin, origin);
    var_7aee24f83316d659 = distance > radius;

    if(var_7aee24f83316d659) {
      target_point = self.spawn_point;

      if(!target_point || distance2d(target_point, self.origin) > 5000) {
        if(var_c399aed39a055d5a) {
          target_point = utility::function_4325398d215ecda5(self.origin, var_c399aed39a055d5a, var_b3e97817f228e428);

          if(function_12b3b66b7683566b()) {
            foreach(point in var_c399aed39a055d5a) {
              sphere(point, 50, (1, 0, 0), 0, 10000);
            }
          }

        }

        if(!target_point) {
          target_point = origin;

          if(distance > var_b3e97817f228e428) {
            target_point = self.origin + (origin - self.origin) * var_b3e97817f228e428 / distance;
          }
        }
      }

      rally_point = getclosestpointonnavmesh(target_point, self);

      if(function_12b3b66b7683566b()) {
        sphere(rally_point, 100, (0, 1, 0), 0, 10000);
      }

      if(!function_86e8446c583cf643(rally_point)) {
        break;
      }
    }

    waitframe();
  }
}

function private function_49aec247af5e6f8e(agent, var_ae9703559d262883) {
  var_b63b359caa131deb = self;
  activity_instance = var_b63b359caa131deb.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  agent endon(#"death");
  var_b63b359caa131deb.var_8a43f01ac9221285 = [];
  var_413c8358d17e4d42 = [];
  var_cd6d1883c5480c45 = [];
  function_38b84cb3d4357dd7(var_b63b359caa131deb.objidnum);

  while(true) {
    if(var_b63b359caa131deb.var_9b25ffe2ea627147) {
      waitframe();
    }

    origin = agent.origin;

    if(distance2d(origin, var_b63b359caa131deb game_utility::questcircle_getorigin()) > activity_instance.boss_circle_radius) {
      var_8ab3796720882ae2 = function_58a48b475151b2ca(origin);
      var_b63b359caa131deb game_utility::questcircle_move(var_8ab3796720882ae2);
      objidpoolmanager::update_objective_position(var_b63b359caa131deb.var_f5c810a9fb1c44a7, var_8ab3796720882ae2 + (0, 0, 500));
    }

    var_dd31ae14e0da26a7 = getplayersinradius(var_b63b359caa131deb.origin, var_b63b359caa131deb.radius);
    var_686defd3a71291d7 = getplayersinradius(origin, var_ae9703559d262883);
    var_47e5dc4547b7bf15 = arrayintersection(var_686defd3a71291d7, var_dd31ae14e0da26a7);
    var_7ed1757c5990cc75 = arrayremove(var_b63b359caa131deb.var_8a43f01ac9221285, var_47e5dc4547b7bf15);
    namespace_d7fa4530141146a5::function_831cf83f2b250537(var_7ed1757c5990cc75, var_b63b359caa131deb.var_a1e462ff5f205346);
    var_b63b359caa131deb function_8e302dfe57cb4d2e(var_7ed1757c5990cc75);
    var_7f018ac8429ecb8c = arrayremove(var_47e5dc4547b7bf15, var_b63b359caa131deb.var_8a43f01ac9221285);
    namespace_d7fa4530141146a5::function_7c5730b9151d91(var_7f018ac8429ecb8c, var_b63b359caa131deb.var_a1e462ff5f205346);
    var_b63b359caa131deb function_57ef2f4341a81279(var_7f018ac8429ecb8c);
    var_b63b359caa131deb.var_8a43f01ac9221285 = var_47e5dc4547b7bf15;
    var_10ed0875aab33010 = arrayremove(var_dd31ae14e0da26a7, var_47e5dc4547b7bf15);
    var_a7729e4c67569799 = arrayremove(var_10ed0875aab33010, var_413c8358d17e4d42);

    foreach(player in var_a7729e4c67569799) {
      var_b63b359caa131deb game_utility::questcircle_showtoplayer(player);
    }

    namespace_d7fa4530141146a5::function_7c5730b9151d91(var_a7729e4c67569799, var_b63b359caa131deb.var_f5c810a9fb1c44a7);
    var_aff02970e376eb6c = arrayremove(var_413c8358d17e4d42, var_10ed0875aab33010);

    foreach(player in var_aff02970e376eb6c) {
      var_b63b359caa131deb game_utility::questcircle_hidefromplayer(player);
    }

    namespace_d7fa4530141146a5::function_831cf83f2b250537(var_aff02970e376eb6c, var_b63b359caa131deb.var_f5c810a9fb1c44a7);
    var_413c8358d17e4d42 = var_10ed0875aab33010;
    var_9151a8848e2247c8 = function_d9c71b6666747ae9();
    var_912cd4565b3b9a71 = arrayremove(level.players, var_dd31ae14e0da26a7);
    var_bed2a9141c3ed261 = arrayintersection(var_912cd4565b3b9a71, var_9151a8848e2247c8);
    var_c51626b8a9bf7a = arrayremove(var_bed2a9141c3ed261, var_cd6d1883c5480c45);

    foreach(player in var_c51626b8a9bf7a) {
      objective_addclienttomask(var_b63b359caa131deb.objidnum, player);
    }

    var_bfc125e3408d6e2f = arrayremove(var_cd6d1883c5480c45, var_bed2a9141c3ed261);

    foreach(player in var_bfc125e3408d6e2f) {
      objective_removeclientfrommask(var_b63b359caa131deb.objidnum, player);
    }

    var_cd6d1883c5480c45 = var_bed2a9141c3ed261;
    wait 0.1;
  }
}

function private function_414c5c7df7ca737f(agent, var_ae9703559d262883, var_554da2cf5cdf6684) {
  var_b63b359caa131deb = self;
  activity_instance = var_b63b359caa131deb.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  agent endon(#"death");
  var_b63b359caa131deb.var_8a43f01ac9221285 = [];
  var_413c8358d17e4d42 = [];

  while(true) {
    if(var_b63b359caa131deb.var_9b25ffe2ea627147) {
      waitframe();
    }

    origin = agent.origin;

    if(distance2d(origin, var_b63b359caa131deb game_utility::questcircle_getorigin()) > activity_instance.boss_circle_radius) {
      var_8ab3796720882ae2 = function_58a48b475151b2ca(origin);
      var_b63b359caa131deb game_utility::questcircle_move(var_8ab3796720882ae2);
      objidpoolmanager::update_objective_position(var_b63b359caa131deb.var_f5c810a9fb1c44a7, var_8ab3796720882ae2 + (0, 0, 500));
    }

    var_dd31ae14e0da26a7 = getplayersinradius(origin, var_554da2cf5cdf6684);
    var_686defd3a71291d7 = getplayersinradius(origin, var_ae9703559d262883);
    var_47e5dc4547b7bf15 = arrayintersection(var_686defd3a71291d7, var_dd31ae14e0da26a7);
    var_9151a8848e2247c8 = function_d9c71b6666747ae9();
    var_b7cdb13f72ee76fb = arrayremove(var_9151a8848e2247c8, var_686defd3a71291d7);
    var_7ed1757c5990cc75 = arrayremove(var_b63b359caa131deb.var_8a43f01ac9221285, var_47e5dc4547b7bf15);
    namespace_d7fa4530141146a5::function_831cf83f2b250537(var_7ed1757c5990cc75, var_b63b359caa131deb.var_a1e462ff5f205346);
    var_b63b359caa131deb function_8e302dfe57cb4d2e(var_7ed1757c5990cc75);
    var_7f018ac8429ecb8c = arrayremove(var_47e5dc4547b7bf15, var_b63b359caa131deb.var_8a43f01ac9221285);
    namespace_d7fa4530141146a5::function_7c5730b9151d91(var_7f018ac8429ecb8c, var_b63b359caa131deb.var_a1e462ff5f205346);
    var_b63b359caa131deb function_57ef2f4341a81279(var_7f018ac8429ecb8c);
    var_b63b359caa131deb.var_8a43f01ac9221285 = var_47e5dc4547b7bf15;
    var_ba85bf248fc7586d = arrayremove(activity_instance.playerparticipants, var_686defd3a71291d7);
    var_516d8906d9624a = arraycombineunique(var_ba85bf248fc7586d, var_b7cdb13f72ee76fb);
    var_a7729e4c67569799 = arrayremove(var_516d8906d9624a, var_413c8358d17e4d42);

    foreach(player in var_a7729e4c67569799) {
      var_b63b359caa131deb game_utility::questcircle_showtoplayer(player);
    }

    namespace_d7fa4530141146a5::function_7c5730b9151d91(var_a7729e4c67569799, var_b63b359caa131deb.var_f5c810a9fb1c44a7);
    var_aff02970e376eb6c = arrayremove(var_413c8358d17e4d42, var_516d8906d9624a);

    foreach(player in var_aff02970e376eb6c) {
      var_b63b359caa131deb game_utility::questcircle_hidefromplayer(player);
    }

    namespace_d7fa4530141146a5::function_831cf83f2b250537(var_aff02970e376eb6c, var_b63b359caa131deb.var_f5c810a9fb1c44a7);
    var_413c8358d17e4d42 = var_516d8906d9624a;
    wait 0.1;
  }
}

function private function_58a48b475151b2ca(bossorigin) {
  return utility::function_9e0df7b136ab833c() * 500 + bossorigin;
}

function private function_2fbb33a91d0e7760(agent) {
  var_ecd5254b89a23ab0 = self;
  activityinstance = self.activity_instance;
  circle_origin = function_58a48b475151b2ca(agent.origin);
  var_ecd5254b89a23ab0 game_utility::questcircle_create("Toxin_Bomb_Boss_Ob", circle_origin, 2000);
  var_ecd5254b89a23ab0 game_utility::questcircle_hidefromall();
  var_ecd5254b89a23ab0.var_f5c810a9fb1c44a7 = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_red_flood_boss_marker", 0, 0);
  objective_showtoplayersinmask(var_ecd5254b89a23ab0.var_f5c810a9fb1c44a7);
  objective_removeallfrommask(var_ecd5254b89a23ab0.var_f5c810a9fb1c44a7);
  objidpoolmanager::update_objective_position(var_ecd5254b89a23ab0.var_f5c810a9fb1c44a7, circle_origin + (0, 0, 500));
  function_34727259ee427d0c(var_ecd5254b89a23ab0.var_f5c810a9fb1c44a7);
  var_ecd5254b89a23ab0.var_a1e462ff5f205346 = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_red_flood_boss_marker", 0, 0);
  objidpoolmanager::update_objective_onentity(var_ecd5254b89a23ab0.var_a1e462ff5f205346, agent);
  objective_showtoplayersinmask(var_ecd5254b89a23ab0.var_a1e462ff5f205346);
  objective_removeallfrommask(var_ecd5254b89a23ab0.var_a1e462ff5f205346);
  function_34727259ee427d0c(var_ecd5254b89a23ab0.var_a1e462ff5f205346);
  function_92750efba138579a();

  if(activityinstance.var_c64d73a547cae97d) {
    objidpoolmanager::update_objective_state(var_ecd5254b89a23ab0.var_f5c810a9fb1c44a7, "active");
    var_ecd5254b89a23ab0 thread function_414c5c7df7ca737f(agent, 2000, activityinstance.skip_unlock_join_radius);
    function_77d146ee727a2b5c(var_ecd5254b89a23ab0.var_f5c810a9fb1c44a7);
    return;
  }

  var_ecd5254b89a23ab0 thread function_49aec247af5e6f8e(agent, 2000);
}

function private function_7871d7bfff217343() {
  boss = self.var_54955d39ffc63279;

  if(boss.subclass == "zombie_neptune") {
    switch (boss.var_c1a14ef3b76e22c5) {
      case 1:
        return 200;
      case 2:
        return 280;
      case 3:
        return 380;
      default:
        return 200;
    }
  }

  return 140;
}

function private function_92750efba138579a() {
  if(self.var_a1e462ff5f205346) {
    height = function_7871d7bfff217343();
    objidpoolmanager::update_objective_setzoffset(self.var_a1e462ff5f205346, height);
    self.var_9b25ffe2ea627147 = 1;
    namespace_d7fa4530141146a5::function_831cf83f2b250537(self.var_8a43f01ac9221285, self.var_a1e462ff5f205346);
    waitframe();
    namespace_d7fa4530141146a5::function_7c5730b9151d91(self.var_8a43f01ac9221285, self.var_a1e462ff5f205346);
    waitframe();
    self.var_9b25ffe2ea627147 = undefined;
  }
}

function private function_d1bccabd755043c5() {
  if(self.var_f5c810a9fb1c44a7) {
    self.activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_f5c810a9fb1c44a7);
    self.var_f5c810a9fb1c44a7 = undefined;
  }

  if(self.var_a1e462ff5f205346) {
    self.activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_a1e462ff5f205346);
    self.var_a1e462ff5f205346 = undefined;
  }

  game_utility::questcircle_delete();
  function_8e302dfe57cb4d2e(self.var_8a43f01ac9221285);
  self.var_8a43f01ac9221285 = undefined;
}

function private function_2c13140e4a38fdd3(boss) {
  self notify(#"hash_a35c26e7df941db");
  self endon(#"hash_a35c26e7df941db");
  activity_instance = self.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_fa2e5a0ae52718f4 = boss.origin;

  if(activity_instance.var_c64d73a547cae97d) {
    if(boss.var_913f4c7e63bf151f) {
      spatial_zone_container::function_ddcd5f35f0032b25(activity_instance, "Awareness_Zone", boss.var_913f4c7e63bf151f);
      activity_participation::function_5e5913e13bf9cb28(activity_instance);
      activity_participation::function_3edfb79e1bae6698(activity_instance);
    }
  }

  if(boss.subclass == "zombie_neptune") {
    wait 5;
  }

  self.boss_killed = 1;
  self notify(#"boss_killed");
  function_d1bccabd755043c5();
}

function private function_13263ee1611d9147(params) {
  var_b63b359caa131deb = self.var_b63b359caa131deb;

  if(!var_b63b359caa131deb) {
    return;
  }

  var_b63b359caa131deb thread function_2c13140e4a38fdd3(self);
}

function private function_125852f491cf7e5d() {
  spawn_pos = self.var_fa2e5a0ae52718f4;

  if(getdvarint(@ "hash_5405370ce35bfb0f", 1) == 1) {
    var_a405afd2486df100 = getdvarint(@ "hash_98f90bc50d795949", 120);
    level thread jailbreak_machine::function_455ec409a27f78d9(spawn_pos, self.playerparticipants, var_a405afd2486df100);
    return;
  }

  spawn_options = common_item::function_65c7b093a7001815(spawn_pos);
  var_33eb9653c605b125 = common_item::function_61c2c0251e742ffd(%"hash_6746660b468e32bb", undefined, spawn_options);
  var_33eb9653c605b125.var_a9f68714997a078a = var_33eb9653c605b125 getscriptableindex();
  namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(var_33eb9653c605b125);
  namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_33eb9653c605b125, self.playerparticipants);

  foreach(player in self.playerparticipants) {
    var_4ad71f4b8d1454b6 = player calloutmarkerping::function_920a63c06abdefe8(var_33eb9653c605b125.var_a9f68714997a078a);
    player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
    player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
  }
}

function private function_44b0693643a47152(boss) {
  self.var_ea31c9eabad4314c = boss function_f40a7208773bd741();
  boss.var_de78bb36bf41406e = 1;

  if(boss.subclass == "zombie_neptune") {
    var_4e5fd2aec70d95ee = &zombie_neptune::function_aa647407d5c4af0;
    boss namespace_83b3fe93c7a4b9b4::function_d16104a6c7125d2d(var_4e5fd2aec70d95ee);
  }

  boss thread function_b9d89bb349dd89c9();
}

function private function_b9d89bb349dd89c9() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage");
    visible_players = self.var_b63b359caa131deb.var_8a43f01ac9221285;
    self.var_b63b359caa131deb function_57ef2f4341a81279(visible_players);
  }
}

function private function_4277594377debb5b(params) {
  visible_players = self.var_b63b359caa131deb.var_8a43f01ac9221285;

  foreach(player in visible_players) {
    if(player.var_71c37977095602df == self.var_b63b359caa131deb.var_ea31c9eabad4314c) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    }
  }
}

function private function_eee51fa9c4016f7(params) {
  visible_players = self.var_b63b359caa131deb.var_8a43f01ac9221285;

  foreach(player in visible_players) {
    if(player.var_71c37977095602df == self.var_b63b359caa131deb.var_ea31c9eabad4314c) {
      player ob_story_mission_utils::function_8461cd72518a3a5b();
    }
  }
}

function private function_568aa46f55672ff9() {
  self endon(#"death");
  level endon(#"game_ended");

  if(!self.var_b63b359caa131deb) {
    return;
  }

  activity_instance = self.var_b63b359caa131deb.activity_instance;

  while(true) {
    self waittill(#"damage", damage, attacker);
    attackerplayer = isPlayer(attacker) ? attacker : attacker.owner;

    if(isPlayer(attackerplayer)) {
      activity_instance = self.var_b63b359caa131deb.activity_instance;

      if(!isDefined(activity_instance.var_d37b5fa0bcc48a74)) {
        activity_instance.var_d37b5fa0bcc48a74 = [];
      }

      var_d37b5fa0bcc48a74 = activity_instance.var_d37b5fa0bcc48a74;

      if(!isDefined(var_d37b5fa0bcc48a74[attackerplayer getxuid()])) {
        var_d37b5fa0bcc48a74[attackerplayer getxuid()] = 0;
      }

      var_d37b5fa0bcc48a74[attackerplayer getxuid()] += damage;
    }
  }
}

function private function_ee796d3f0bfba9ed(params) {
  if(!self.var_b63b359caa131deb) {
    return;
  }

  eattacker = params.eattacker;
  attackerplayer = isPlayer(eattacker) ? eattacker : eattacker.owner;

  if(isPlayer(attackerplayer)) {
    activity_instance = self.var_b63b359caa131deb.activity_instance;

    if(!isDefined(activity_instance.var_d37b5fa0bcc48a74)) {
      activity_instance.var_d37b5fa0bcc48a74 = [];
    }

    var_d37b5fa0bcc48a74 = activity_instance.var_d37b5fa0bcc48a74;

    if(!isDefined(var_d37b5fa0bcc48a74[attackerplayer getxuid()])) {
      var_d37b5fa0bcc48a74[attackerplayer getxuid()] = 0;
    }

    var_d37b5fa0bcc48a74[attackerplayer getxuid()] += params.idamage;
  }
}

function private function_6477207e06825e6b(agent) {
  return agent.origin;
}

function private function_cae05f2e19790a98(requestid, userdata, agent, data) {
  var_b63b359caa131deb = userdata[0];
  var_e04c0425c57a325 = userdata[1];
  activity_instance = var_b63b359caa131deb.activity_instance;
  var_b63b359caa131deb.var_54955d39ffc63279 = agent;
  agent.var_e94a0381e288005e = #"hash_99917007a6eaa6b4";
  agent.var_aed908ffd655a777 = 1;
  agent.var_33d9fb83f023e633 = 1;
  agent._blackboard.var_b213ded5043dfa2b = var_e04c0425c57a325.origin;
  agent._blackboard.var_8d11b98561e1eb81 = 100;
  agent._blackboard.var_8d34ab856208146f = 200;
  agent.var_b63b359caa131deb = var_b63b359caa131deb;
  agent.spawn_point = agent.origin;

  if(agent.subclass == "zombie_galileo") {
    agent zombie_galileo::DEPLOY();
    agent callback::add("on_galileo_immune", &function_4277594377debb5b);
    agent callback::add("on_galileo_non_immune", &function_eee51fa9c4016f7);
  } else if(agent.subclass == "zombie_neptune") {
    agent callback::add(#"hash_b5e0b8a43edf3a0a", &function_587dbbd84b2564b5);
    agent zombie_utils::function_dfae6a5bd222c586(&function_d22e024c904e080c);
    agent callback::add(#"hash_696b6f168d1d9c5c", &function_4575ac53c34c4acc);
  }

  var_2c1fe57a11983137 = 0;

  if(agent.subclass == "zombie_viper_hvt") {
    var_98c94d1c3650d11b = function_b3988325430ce242(agent.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.ejectedsubclass);

    if(!agent.var_c3746c711044489d && var_98c94d1c3650d11b) {
      var_2c1fe57a11983137 = 1;

      if(!isDefined(agent.var_e128f7e1227e3b81)) {
        agent.var_e128f7e1227e3b81 = {};
      }

      agent.var_e128f7e1227e3b81.var_b63b359caa131deb = var_b63b359caa131deb;
      agent.var_e128f7e1227e3b81.spawn_point = agent.spawn_point;
      agent.var_e94a0381e288005e = undefined;
    }
  }

  if(!var_2c1fe57a11983137) {
    agent callback::add(#"on_ai_killed", &function_13263ee1611d9147);
  }

  var_b63b359caa131deb function_44b0693643a47152(agent);
  var_b63b359caa131deb function_2fbb33a91d0e7760(agent);

  if(agent.subclass == "zombie_neptune") {
    agent thread function_fd5d1c4d005b2eba(var_b63b359caa131deb, [], var_e04c0425c57a325.origin, var_e04c0425c57a325.radius);
  } else {
    agent thread function_fd5d1c4d005b2eba(var_b63b359caa131deb);
  }

  var_f791e93cc48c0c97 = function_a5cd5a36ccebe58("<dev string:xae>", 0);

  if(var_f791e93cc48c0c97) {
    agent.maxhealth = var_f791e93cc48c0c97;
    agent.health = var_f791e93cc48c0c97;
  }

  activity_instance.var_2c7df72824504573 += agent.health;
  agent callback::add(#"on_ai_killed", &function_ee796d3f0bfba9ed);
  agent thread function_568aa46f55672ff9();

  if(activity_instance.var_c64d73a547cae97d) {
    spatial_zone_container::function_5252f95edcf9e32c(activity_instance, "Awareness_Zone", &function_6477207e06825e6b, [agent]);
    var_913f4c7e63bf151f = spatial_zone_container::function_847140d2863dfbf8(activity_instance, "Awareness_Zone", undefined, activity_instance.skip_unlock_join_radius);
    activity_participation::function_a45fd1c5cc774007(activity_instance);
    agent.var_913f4c7e63bf151f = var_913f4c7e63bf151f;
  }
}

function private function_d22e024c904e080c(params) {
  if(self getaiblackboarddynamic("immune")) {
    return 0;
  }

  damage = params.idamage;

  if(self.var_c1a14ef3b76e22c5 < 3 && self.health - damage < self.maxhealth - self.maxhealth / 3 * self.var_c1a14ef3b76e22c5) {
    damage = self.health - self.maxhealth - self.maxhealth / 3 * self.var_c1a14ef3b76e22c5 + 1;
  }

  return damage;
}

function private function_f40a7208773bd741() {
  switch (self.subclass) {
    case #"hash_37f10bbc40bd509d":
      return "ob_boss_viper";
    case #"hash_736757d9a4744e":
    case #"hash_113b5b5dbf0d98af":
      return "ob_boss_viper_mini";
    case #"hash_cbf6d6666fca2f7d":
      return "ob_boss_galileo";
    case #"hash_da25b9d8214181":
      return "ob_boss_neptune";
    default:
      assertmsg("<dev string:xba>");
      return;
  }
}

function private function_8878a4153f4ddcbd(player) {
  if(!self.var_54955d39ffc63279) {
    return;
  }

  player endon(#"disconnect");

  if(!player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
    if(!player.var_71c37977095602df) {
      player ob_story_mission_utils::function_16e0adef86e5d052(self.var_ea31c9eabad4314c, self.var_54955d39ffc63279);
    } else if(player.var_71c37977095602df == self.var_ea31c9eabad4314c) {
      player ob_story_mission_utils::function_8461cd72518a3a5b();
    } else if(player ob_story_mission_utils::function_6ec505041dcea08e(self.var_54955d39ffc63279)) {
      player ob_story_mission_utils::function_5a707116af438c92();
      player ob_story_mission_utils::function_16e0adef86e5d052(self.var_ea31c9eabad4314c, self.var_54955d39ffc63279);
    }
  } else if(player ob_story_mission_utils::function_6ec505041dcea08e(self.var_54955d39ffc63279)) {
    player ob_story_mission_utils::function_5a707116af438c92();
    player ob_story_mission_utils::function_16e0adef86e5d052(self.var_ea31c9eabad4314c, self.var_54955d39ffc63279);
  }

  if(player.var_71c37977095602df == self.var_ea31c9eabad4314c) {
    if(self.var_54955d39ffc63279.immune || self.var_54955d39ffc63279 getaiblackboarddynamic("immune")) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    }

    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function private function_57ef2f4341a81279(players) {
  foreach(player in players) {
    thread function_8878a4153f4ddcbd(player);
  }
}

function private function_8e302dfe57cb4d2e(players) {
  foreach(player in players) {
    if(player.var_71c37977095602df == self.var_ea31c9eabad4314c) {
      player ob_story_mission_utils::function_5a707116af438c92();
    }
  }
}

function private function_587dbbd84b2564b5(params) {
  self notify(#"hash_7c1ed44e49521b12");
  self endon(#"hash_7c1ed44e49521b12");
  level endon(#"game_ended");
  self endon(#"death");
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(self.var_c1a14ef3b76e22c5 >= 2) {
    self.var_6b413efe024099f0 = 1;
    self.var_5a9c952260ab1cf = 1;
    self.var_6c41e8e873b7594e = settings.meleedamage;
    self.var_c8cf90daee0f67a3 = settings.var_e5070b52534334ac;
    self.var_ac883db486049731 = settings.var_25df278a9d8c3f64;
    self.var_8eed320b7873f7d6 = settings.var_6707cfb0acb9e092;
    self.var_2966c3d9ec29d388 = settings.var_402bd8e634cdb1bc;
  }

  self function_786bb6aa1b76c7ee("immune", 1);
  function_4277594377debb5b();
  thread utility::callsharedfunc(#"zombie_neptune", #"hash_5bde7c89509f5672");
  utility::waittill_any_in_array(["transition_explode_end", "special_pain_end"]);
  function_ddfc9c386998bbb7();
  function_383c8dbc4622c3ac();
  wait settings.transitionwait;
  thread utility::callsharedfunc(#"zombie_neptune", #"hash_de07abc80a636fba");
  utility::waittill_notify_or_timeout("transition_trails_done", 9);
  function_4206acc90807391d();
  zombie_neptune_metabones::function_2d3088008b607d2e();
  zombie_neptune_metabones::function_4f4390eb16a079e7();
  self function_786bb6aa1b76c7ee("immune", 0);
  function_eee51fa9c4016f7();
  utility::callsharedfunc(#"zombie_neptune", #"hash_ac8eb8136345157e");
  self.var_8f1c21afe4877bb5 = 0;
}

function private function_ddfc9c386998bbb7() {
  assert(self.var_c1a14ef3b76e22c5 < 3);
  self.var_c1a14ef3b76e22c5 += 1;
  callback::callback(#"hash_696b6f168d1d9c5c");
}

function private function_383c8dbc4622c3ac() {
  asm::function_7256f5ba459c840b("idle_in");
  self invisiblenotsolid();
  self hide();
  self hideallparts();
  zombie_neptune_metabones::function_c35ccbc3b1fbcab9();
  utility::function_32b24db3127bff40("eye", "off");
  utility::function_32b24db3127bff40("movement", "off");
  utility::function_32b24db3127bff40("speed_boost", "off");
}

function private function_4206acc90807391d() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  models = [self.model, settings.var_8dd4e71c890f6f29, settings.var_8dd4e61c890f6cf6];
  self setModel(models[self.var_c1a14ef3b76e22c5 - 1]);
  self visiblesolid();
  self show();
  self function_aa8ac009edde3f04();
  utility::function_32b24db3127bff40("eye", "on_" + self.var_c1a14ef3b76e22c5);
  utility::function_32b24db3127bff40("movement", "on_" + self.var_c1a14ef3b76e22c5);
}

function private function_4575ac53c34c4acc(params) {
  if(self.var_c1a14ef3b76e22c5 == 2) {
    self aisetbounds(60, 200, 0, 0, 0);
  } else if(self.var_c1a14ef3b76e22c5 == 3) {
    self aisetbounds(80, 300, 0, 0, 0);
  }

  var_b63b359caa131deb = self.var_b63b359caa131deb;
  var_b63b359caa131deb function_92750efba138579a();
}

function private function_df419e0e03604139(params) {
  var_2852d2cfab6d4fb1 = params.var_2b369b25435c6dbe;
  var_b63b359caa131deb = params.var_e128f7e1227e3b81.var_b63b359caa131deb;
  activity_instance = var_b63b359caa131deb.activity_instance;

  if(var_b63b359caa131deb.activity_instance.type != "REV_OB_STRIKE_BOSS") {
    return;
  }

  var_b63b359caa131deb function_d1bccabd755043c5();
  var_b63b359caa131deb.var_54955d39ffc63279 = var_2852d2cfab6d4fb1;
  var_2852d2cfab6d4fb1.var_aed908ffd655a777 = 1;
  var_2852d2cfab6d4fb1.var_33d9fb83f023e633 = 1;
  var_2852d2cfab6d4fb1.spawn_point = params.var_e128f7e1227e3b81.spawn_point;
  var_2852d2cfab6d4fb1.var_b63b359caa131deb = var_b63b359caa131deb;
  var_2852d2cfab6d4fb1.var_e94a0381e288005e = #"hash_99917007a6eaa6b4";
  var_2852d2cfab6d4fb1 callback::add(#"on_ai_killed", &function_13263ee1611d9147);
  var_b63b359caa131deb function_44b0693643a47152(var_2852d2cfab6d4fb1);
  var_b63b359caa131deb function_2fbb33a91d0e7760(var_2852d2cfab6d4fb1);
  var_2852d2cfab6d4fb1 thread function_fd5d1c4d005b2eba(var_b63b359caa131deb);
  var_b63b359caa131deb.activity_instance activity_participation::function_d041ee0ec570299d(var_2852d2cfab6d4fb1);

  var_f791e93cc48c0c97 = function_a5cd5a36ccebe58("<dev string:xae>", 0);

  if(var_f791e93cc48c0c97) {
    var_2852d2cfab6d4fb1.maxhealth = var_f791e93cc48c0c97;
    var_2852d2cfab6d4fb1.health = var_f791e93cc48c0c97;
  }

  activity_instance.var_2c7df72824504573 += var_2852d2cfab6d4fb1.health;
  var_2852d2cfab6d4fb1 callback::add(#"on_ai_killed", &function_ee796d3f0bfba9ed);
  var_2852d2cfab6d4fb1 thread function_568aa46f55672ff9();
}

function private function_27ad0cd7dca4cdcf(requestid, userdata) {
  var_b63b359caa131deb = userdata[0];

  if(var_b63b359caa131deb.boss_killed) {
    return true;
  }

  return false;
}

function private function_eda201d41d6aa073() {
  return "galileo";
}

function private spawn_ai(activityinstance, var_e04c0425c57a325) {
  var_e04c0425c57a325.spawned = 1;
  tag = var_e04c0425c57a325.type ?? function_eda201d41d6aa073();
  request_id = activityinstance namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_enc_ob_red_flood_boss", var_e04c0425c57a325.origin, 500, 1, 1, 1, 0);
  function_1a9d724a960fa19d(request_id, tag, 1);
  activityinstance namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
  activityinstance namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_cae05f2e19790a98, [self, var_e04c0425c57a325]);
  function_64ac8c4e752f4dca(request_id, 0);
  var_e7c153bb29bb6444 = activityinstance namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_enc_ob_toxin_bomb_flood", var_e04c0425c57a325.origin, 1000, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_e7c153bb29bb6444, &function_27ad0cd7dca4cdcf, [self]);
}

function private function_a76d3530c19ddf03() {
  self.cradle_crate game_utility::questcircle_create("Toxin_Bomb_Boss_Ob", self.cradle_crate.origin, 2000);
}

function private function_2bb49caeb1c9a07f() {
  self.cradle_crate game_utility::questcircle_delete();
}

function private function_7156bba523537dac(players) {
  if(self.cradle_crate game_utility::function_985c90b550503e0d()) {
    foreach(player in players) {
      self.cradle_crate game_utility::questcircle_showtoplayer(player);
    }
  }

  if(isDefined(self.cradle_crate.objidnum)) {
    namespace_d7fa4530141146a5::function_7c5730b9151d91(players, self.cradle_crate.objidnum);
  }
}

function private function_530d5e82cd6fa756(players) {
  if(self.cradle_crate game_utility::function_985c90b550503e0d()) {
    foreach(player in players) {
      self.cradle_crate game_utility::questcircle_hidefromplayer(player);
    }
  }

  if(isDefined(self.cradle_crate.objidnum)) {
    foreach(player in players) {
      if(!player function_5b4e71806497d77a()) {
        namespace_d7fa4530141146a5::function_831cf83f2b250537([player], self.cradle_crate.objidnum);
      }
    }
  }
}

function private function_2dd4ea1adec3dd04() {
  game_utility::questcircle_create("Toxin_Bomb_Warn_Ob", self.origin, self.radius);
  game_utility::questcircle_showtoall();
}

function private function_8a7d76b89ec2cf8() {
  game_utility::questcircle_delete();
}

function private function_34727259ee427d0c(objidnum) {
  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_sat_ob_activity_strike_boss");
  function_3f1a6a0ae5901866(objidnum, var_69d5f874185e2a53);
}

function private function_2cdcd7e181d42766() {
  level endon(#"game_ended");
  var_b63b359caa131deb = self;
  var_b63b359caa131deb endon(#"hash_3467bf689fcf23db");
  wait 120;
  objidpoolmanager::update_objective_state(self.objidnum, "active");
}

function private function_9d1ba1039db9a00c(activityinstance) {
  self.objidnum = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_red_flood", 0, 0);
  objidpoolmanager::update_objective_position(self.objidnum, self.cradle_crate.origin + (0, 0, 1000));
  objective_showtoplayersinmask(self.objidnum);
  function_38b84cb3d4357dd7(self.objidnum);
  objidpoolmanager::update_objective_state(self.objidnum, "active");
  function_34727259ee427d0c(self.objidnum);
  visible_players = function_d9c71b6666747ae9();
  namespace_d7fa4530141146a5::function_7c5730b9151d91(visible_players, self.objidnum);
}

function private function_54efd1cd90aee6f0(activityinstance) {
  if(isDefined(self.objidnum)) {
    self notify(#"hash_3467bf689fcf23db");
    activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.objidnum);
    self.objidnum = undefined;
  }
}

function private function_fe1ce28b49bcf531() {
  level endon(#"game_ended");
  self endon(#"hash_ad7c545b2fa818d3");
  objidnum = self.cradle_crate.objidnum;
  visible_players = [];

  while(true) {
    var_633ba141d9ead065 = function_d9c71b6666747ae9();
    var_df8fb06007ee245c = arrayremove(var_633ba141d9ead065, visible_players);

    if(var_df8fb06007ee245c.size) {
      namespace_d7fa4530141146a5::function_7c5730b9151d91(var_df8fb06007ee245c, objidnum);
      visible_players = var_633ba141d9ead065;
    }

    wait 0.1;
  }
}

function private function_38e9a6d0a434ca36(activityinstance) {
  objidnum = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_red_flood", 0, 0);
  objidpoolmanager::update_objective_position(objidnum, self.cradle_crate.origin + (0, 0, 30));
  objective_showtoplayersinmask(objidnum);
  function_38b84cb3d4357dd7(objidnum);
  objidpoolmanager::update_objective_state(objidnum, "active");
  function_34727259ee427d0c(objidnum);
  self.cradle_crate.objidnum = objidnum;
  thread function_fe1ce28b49bcf531();
}

function private function_77d146ee727a2b5c(objidnum) {
  var_148344b70349b76e = function_61ca2c9a370bf157();

  foreach(player in var_148344b70349b76e) {
    var_4ad71f4b8d1454b6 = player calloutmarkerping::function_5d7b7302e94b97c2(objidnum);
    player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
    player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
    player thread hud_message::showsplash(#"hash_7ab5f3c1de4ed1c4");
  }
}

function private function_e2772ec04057c99a(activityinstance) {
  if(isDefined(self.cradle_crate.objidnum)) {
    self notify(#"hash_ad7c545b2fa818d3");
    activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.cradle_crate.objidnum);
    self.cradle_crate.objidnum = undefined;
  }
}

function private function_368a5c717b3f267d() {
  if(!namespace_10644456bd81b45c::function_516cca136bef547f()) {
    return;
  }

  level endon(#"game_ended");
  activity_instance = self.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"boss_killed");
  resources = [{
    #amount: function_b1d0019c5f98840c("reserved_entity", 30), #type: "entities"}, {
    #amount: function_b1d0019c5f98840c("reserved_scriptable", 70), #type: "scriptables"}, {
    #amount: function_b1d0019c5f98840c("reserved_vehicle", 10), #type: "vehicles"}];
  end_time = gettime() + utility::function_4b74c15943231980(function_b1d0019c5f98840c("reserve_duration", 40));

  while(true) {
    success = 1;

    foreach(resource in resources) {
      resource_type = resource.type;
      var_f32bd90e1b805d53 = resource.amount;

      if(!isDefined(self.var_8f690038836c9b4c[resource_type])) {
        self.var_8f690038836c9b4c[resource_type] = 0;
      }

      if(self.var_8f690038836c9b4c[resource_type] < var_f32bd90e1b805d53) {
        var_d0a76e4a3c881e0f = activity_instance namespace_10644456bd81b45c::function_7e6ceb9ece0c87e7(resource_type, var_f32bd90e1b805d53 - self.var_8f690038836c9b4c[resource_type]);
        self.var_8f690038836c9b4c[resource_type] += var_d0a76e4a3c881e0f;

        if(self.var_8f690038836c9b4c[resource_type] < var_f32bd90e1b805d53) {
          success = 0;
        }
      }
    }

    if(success) {
      break;
    }

    if(gettime() >= end_time) {
      break;
    }

    waitframe();
  }

  foreach(type, amount in self.var_8f690038836c9b4c) {
    println("<dev string:xd0>" + type + "<dev string:xef>" + amount);
  }
}

function private function_9402936a7a7a40be() {
  if(!namespace_10644456bd81b45c::function_516cca136bef547f()) {
    return;
  }

  activity_instance = self.activity_instance;
  var_59a496c2a591c82e = self.var_8f690038836c9b4c["vehicles"];
  var_9ef0645f02edea70 = self.var_8f690038836c9b4c["entities"];
  var_d0ba635b96c4cba5 = self.var_8f690038836c9b4c["scriptables"];
  self.var_8f690038836c9b4c = undefined;
  activity_instance namespace_10644456bd81b45c::function_2948ca4364d60860(var_59a496c2a591c82e, var_9ef0645f02edea70, var_d0ba635b96c4cba5);
}

function private function_b1d0019c5f98840c(name, defaultvalue) {
  return getdvarint(hashcat(@ "hash_d0fcd4ff72738c8", name), defaultvalue);
}

function private function_4642ae730ebcb14f(instance, part, state, player, bautouse, usestring) {
  instance thread function_a339ced7169179a1(player);
}

function private function_a339ced7169179a1(player) {
  if(!player function_a142598b91e82b89()) {
    return;
  }

  if(!self.var_b63b359caa131deb || self.var_b63b359caa131deb.activity_instance.type != "REV_OB_STRIKE_BOSS") {
    return;
  }

  if(self.var_1674515c4a4c0655.size) {
    return;
  }

  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    self.var_b63b359caa131deb notify(#"hash_e014dcd9cbe0c53a", player);
    self setscriptablepartstate(#"strike_boss_cradle_crate", #"unusable_planting");
    thread function_5f47f34690ac6c16();
  }
}

function private function_a142598b91e82b89() {
  if(function_a5cd5a36ccebe58("<dev string:xf9>", 0)) {
    return 1;
  }

  return function_5b4e71806497d77a();
}

function private function_5f47f34690ac6c16() {
  self endon(#"death");
  var_b879da5080e5d1f7 = spawn("script_model", self.origin);
  var_b879da5080e5d1f7 setModel("sat_ob_toxin_bomb_site_clip");
  self.var_b879da5080e5d1f7 = var_b879da5080e5d1f7;
  wait 3.6;
  var_b879da5080e5d1f7 moveTo(self.origin + (0, 0, 30), 2.5);
}

function private function_c8e00fe9256a45d() {
  wait 0.5;

  if(self.var_b879da5080e5d1f7) {
    self.var_b879da5080e5d1f7 delete();
  }
}

function private function_6b5fe469a401dbc7() {
  activity_instance = self.activity_instance;
  var_da0cdf525631a913 = namespace_be3150865da9d2f1::function_e72d791d8bdbe5ec("cradle_crate", "script_noteworthy");

  if(var_da0cdf525631a913) {
    origin = var_da0cdf525631a913.origin;
    angles = var_da0cdf525631a913.angles;
  } else {
    origin = utility::drop_to_ground(self.origin, 10000);
    angles = self.angles;
  }

  origin = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(origin);
  angles = namespace_20068dc888f24d36::function_fd8fc0e0d2300792(angles);
  crate = getentitylessscriptablearray(undefined, undefined, origin, 100, #"strike_boss_cradle_crate")[0];

  if(!crate) {
    crate = spawnscriptable("sat_ob_strike_boss_cradle_crate", origin, angles);
    crate.var_b63b359caa131deb = self;
    crate setscriptablepartstate(#"strike_boss_cradle_crate", #"visible");
    activity_instance namespace_1d3efb0653be7db7::function_9c6b2d04234d7b5e(activity_instance, crate);
  }

  self.cradle_crate = crate;
}

function private function_402009bcdf3c11de(startpos, endpos) {
  var_dfe4d93886d943ee = function_fdee9f19da89757d(startpos, endpos);
  function_2bcff8b80bc30d8(startpos, endpos, var_dfe4d93886d943ee.var_fa89de9e91018c8e, var_dfe4d93886d943ee.var_76159ce1b836c436, var_dfe4d93886d943ee.var_a7ad03a41b5c6eec, var_dfe4d93886d943ee.var_f93a6e65a08021db);
}

function private function_fdee9f19da89757d(startpos, endpos) {
  var_a7ad03a41b5c6eec = randomintrange(50, 151);
  var_be45aa444243dd60 = randomintrange(-50, 51);
  var_724163bd4b3d2439 = randomintrange(30, 91);
  var_473a4a2e7060cbdd = vectortoangles(endpos - startpos);
  var_c7f1904230e9da61 = int(var_473a4a2e7060cbdd[1] - var_724163bd4b3d2439);
  var_fa89de9e91018c8e = endpos + (var_a7ad03a41b5c6eec * cos(var_c7f1904230e9da61), var_a7ad03a41b5c6eec * sin(var_c7f1904230e9da61), 0) + (0, 0, var_be45aa444243dd60);
  var_16b36c997f81e1e = var_c7f1904230e9da61 + 90;
  var_76159ce1b836c436 = var_fa89de9e91018c8e + anglesToForward((0, var_16b36c997f81e1e, 0)) * -0.5 * distance(startpos, endpos) + (0, 0, var_be45aa444243dd60);
  var_f93a6e65a08021db = var_fa89de9e91018c8e[2] - endpos[2];
  return {
    #var_f93a6e65a08021db: var_f93a6e65a08021db, #var_a7ad03a41b5c6eec: var_a7ad03a41b5c6eec, #var_76159ce1b836c436: var_76159ce1b836c436, #var_fa89de9e91018c8e: var_fa89de9e91018c8e
  };
}

function private function_2bcff8b80bc30d8(startpos, endpos, var_afe5725c4f71c353, var_c0928efeefd64222, radius, var_f93a6e65a08021db) {
  var_b304159877816eb9 = distancesquared(startpos, var_afe5725c4f71c353);
  var_58c89811f3b06a50 = mapfloat(0, 360000, 0.35, 0.65, var_b304159877816eb9);
  var_324fd5ce37eb5bfa = max(1, 3.14159 * radius / 500);

  if(!isDefined(self.var_8b45b0401d2cc8a3)) {
    self.var_8b45b0401d2cc8a3 = 0;
  }

  if(self.var_8b45b0401d2cc8a3 >= 15 || distance2d(startpos, endpos) >= 2000) {
    wait var_58c89811f3b06a50 + 2 + 0.2;
    return;
  }

  self.var_8b45b0401d2cc8a3++;
  mover = utility::spawn_model("tag_origin", startpos, (0, 0, 0));
  var_40b6ca8a4b46d231 = 0;

  if(getdvarint(@ "hash_b1ab1359416a2026", 0)) {
    var_40b6ca8a4b46d231 = 1;
    thread function_4e1052cf54a5a800(startpos, endpos, var_afe5725c4f71c353, var_c0928efeefd64222, radius, var_f93a6e65a08021db, mover, var_324fd5ce37eb5bfa);
  }

  scriptable = spawnscriptable(%"sat_ob_red_flood_cradle_collect_fx", startpos);
  scriptable utility::scriptable_setparententity(mover);
  mover utility::function_8001268940441423(startpos, var_afe5725c4f71c353, var_c0928efeefd64222, var_58c89811f3b06a50, var_40b6ca8a4b46d231, 1);
  mover utility::follow_spiral(radius, 0, (0, 0, 1), var_f93a6e65a08021db * -1, var_324fd5ce37eb5bfa, endpos, 1, 0);

  if(var_40b6ca8a4b46d231) {
    mover.var_e2fd305459d7c640 = 1;
  }

  scriptable setscriptablepartstate(#"body", #"impact");
  wait 0.2;
  scriptable freescriptable();
  mover delete();
  self.var_8b45b0401d2cc8a3--;
}

function private function_4e1052cf54a5a800(startpos, endpos, var_afe5725c4f71c353, var_c0928efeefd64222, radius, var_f93a6e65a08021db, mover, var_324fd5ce37eb5bfa) {
  level endon(#"game_ended");
  mover endon(#"death");
  sphere(startpos, 5, (0, 1, 0), 0, int(10 / level.framedurationseconds));
  sphere(endpos, 5, (0, 1, 0), 0, int(10 / level.framedurationseconds));
  sphere(var_afe5725c4f71c353, 5, (1, 0, 0), 0, int(10 / level.framedurationseconds));
  sphere(var_c0928efeefd64222, 5, (0, 0, 1), 0, int(10 / level.framedurationseconds));
  line(var_afe5725c4f71c353, var_c0928efeefd64222, (1, 1, 1), 1, 0, int(10 / level.framedurationseconds));
  mover waittill(#"hash_63c37028d5d0eecc");

  for(oldpos = mover.origin; !mover.var_e2fd305459d7c640; oldpos = mover.origin) {
    waitframe();
    mover thread utility::draw_line_for_time(mover.origin, oldpos, 1, 1, 1, var_324fd5ce37eb5bfa * 10);
  }
}

function private function_3f996c8bc9980cf8(requestid, var_ecd5254b89a23ab0) {
  return var_ecd5254b89a23ab0.var_c63209be75d96ba;
}

function private function_eb72b9ebf4b92bf2(pos, progress, var_6c06226f8a94b3d1) {
  var_dc02c8db65dce85 = self.cradle_crate.origin + (0, 0, 60);

  if(var_6c06226f8a94b3d1) {
    for(i = 0; i < 5; i++) {
      if(i < 4) {
        thread function_402009bcdf3c11de(pos, var_dc02c8db65dce85);
        wait 0.2;
        continue;
      }

      function_402009bcdf3c11de(pos, var_dc02c8db65dce85);
    }
  } else {
    function_402009bcdf3c11de(pos, var_dc02c8db65dce85);
  }

  if(self.var_ac3f65cae6d3b9fe < 100) {
    self.var_ac3f65cae6d3b9fe = clamp(self.var_ac3f65cae6d3b9fe + progress, 0, 100);
    namespace_9085ae059032a84f::updateprogress(self.var_ac3f65cae6d3b9fe, self.activity_instance);
    self.cradle_crate function_92da89aece774300(self.var_ac3f65cae6d3b9fe);
    self notify(#"cradle_collect_progress_incremented");

    if(self.var_ac3f65cae6d3b9fe >= 100) {
      self.var_c63209be75d96ba = 1;
      self notify(#"hash_745f9dfb87f9cbea");
    }
  }
}

function private function_92da89aece774300(progress) {
  if(progress >= 100) {
    utility::function_32b24db3127bff40(#"charge_fx", #"full");
  } else if(progress >= 60) {
    utility::function_32b24db3127bff40(#"charge_fx", #"high");
  } else if(progress >= 30) {
    utility::function_32b24db3127bff40(#"charge_fx", #"low");
  }

  if(progress > 0) {
    state_progress = floor(progress / 5) * 5;
    state_progress = getxhash(state_progress + "_pcr");
    utility::function_32b24db3127bff40(#"miscellaneous", state_progress);
  }
}

function private function_f739bad011c913bd(params, var_b63b359caa131deb) {
  if(self.var_b6fba264632f0984 != "despawn") {
    pos = self gettagorigin("j_head");

    if(self.var_6c06226f8a94b3d1) {
      progress = function_b1d0019c5f98840c("cradle_per_kill_champion", 10);
    } else {
      progress = function_b1d0019c5f98840c("cradle_per_kill", 1);
    }

    var_b63b359caa131deb thread function_eb72b9ebf4b92bf2(pos, progress, self.var_6c06226f8a94b3d1);
  }
}

function private function_76a060200a66f6ad(var_ecd5254b89a23ab0) {
  self notify(#"hash_8fe75a0fdd29e159");
  self endon(#"hash_8fe75a0fdd29e159");
  level endon(#"game_ended");
  self endon(#"death");
  var_ecd5254b89a23ab0 waittill(#"hash_745f9dfb87f9cbea");
  self.var_a13bed1ac47e1b2c = 1;
  self.dropweapon = 0;
  self.nodrop = 1;
  self kill();
}

function private function_2d319a1918e6fe32(requestid, userdata, agent, data) {
  var_ecd5254b89a23ab0 = userdata[0];
  var_6cebdaa9bd9d1316 = userdata[1];
  agent region_difficulty_manager::function_410b4f83b0a5b98("difficulty5");
  agent setgoalpos(var_ecd5254b89a23ab0.cradle_crate.origin, 1000);
  agent function_fa32376aaa88a7a2(agent.origin, var_ecd5254b89a23ab0.radius);
  agent._blackboard.var_b213ded5043dfa2b = agent.origin;
  agent._blackboard.var_8d11b98561e1eb81 = 100;
  agent._blackboard.var_8d34ab856208146f = 400;
  agent._blackboard.var_6a8c50efac75caa1 = 3000;
  agent.var_6c06226f8a94b3d1 = var_6cebdaa9bd9d1316;
  agent thread function_76a060200a66f6ad(var_ecd5254b89a23ab0);
  agent setscriptablepartstate(#"burned_cradle", #"burned_on", 0);
  agent callback::add(#"on_ai_killed", &function_f739bad011c913bd, var_ecd5254b89a23ab0);
}

function private function_9fad8ee06c74b659() {
  activity_instance = self.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"hash_745f9dfb87f9cbea");
  stages = [{
    #progress: 10
  }, {
    #var_1ed33963730d913f: 20, #tag: "champion"}, {
    #var_1ed33963730d913f: 45, #tag: "champion_2"}, {
    #var_1ed33963730d913f: 85, #tag: "champion_3"}];

  foreach(stage in stages) {
    if(stage.progress) {
      while(true) {
        self waittill(#"cradle_collect_progress_incremented");

        if(self.var_ac3f65cae6d3b9fe >= stage.progress) {
          break;
        }
      }

      continue;
    }

    tag = stage.tag;
    request_id = activity_instance namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_enc_red_flood_champion", self.cradle_crate.origin, 1000, 1, 1, 1, 2);
    function_1a9d724a960fa19d(request_id, tag, 1);
    activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_2d319a1918e6fe32, [self, 1]);
    self.var_ce0c6e1f308bd705 = self.var_ac3f65cae6d3b9fe >= stage.var_1ed33963730d913f;
    var_d8f9cc3d992b5e00 = "ai_encounter_shutdown_" + request_id;

    while(true) {
      msg = utility::waittill_any_ents_return(self, "cradle_collect_progress_incremented", level, var_d8f9cc3d992b5e00);

      if(msg == "cradle_collect_progress_incremented") {
        self.var_ce0c6e1f308bd705 = self.var_ac3f65cae6d3b9fe >= stage.var_1ed33963730d913f;
        continue;
      }

      break;
    }
  }

  self.var_ce0c6e1f308bd705 = 0;
}

function private function_62212b736bfb1729(requestid, userdata, agent, data) {
  var_b63b359caa131deb = userdata;
  return !var_b63b359caa131deb.var_ce0c6e1f308bd705;
}

function private function_d7abcacdd4b382f5() {
  self.var_ac3f65cae6d3b9fe = 0;
  activity_instance = self.activity_instance;
  var_e7c153bb29bb6444 = activity_instance namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_enc_red_flood_flood_fill", self.cradle_crate.origin, 1000, 1, 1, 1, 2);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_e7c153bb29bb6444, &function_3f996c8bc9980cf8, self);
  ai_spawn_director::function_c99d360d62c49a9c(var_e7c153bb29bb6444, &function_62212b736bfb1729, self);
  activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(var_e7c153bb29bb6444, &function_2d319a1918e6fe32, [self, 0]);
  thread function_9fad8ee06c74b659();
}

function private function_f8161530e839a585() {
  var_ecd5254b89a23ab0 = self;
  activity_instance = self.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  scriptable::scriptable_addnotifycallback("red_flood_lightning_strike_damage", &function_98bf3b7895098526);
  scriptable::scriptable_addnotifycallback("red_flood_lightning_strike_finished", &function_16853d19338bb241);
  var_5c90bbc9c717ca30 = var_ecd5254b89a23ab0.cradle_crate.origin;
  var_587f71627edfd3f1 = arrayrandomize([100, 200, 300, 400, 500, 600, 700, 800]);
  var_9fd1b27c8d8a9037 = arrayrandomize([[0, 45], [45, 90], [90, 135], [135, 180], [180, 225], [225, 270], [270, 315], [315, 360]]);
  var_d3855ba411afd313 = 0;

  while(true) {
    if(var_ecd5254b89a23ab0.var_eeda90565541f8c3) {
      break;
    }

    var_d3855ba411afd313++;

    if(var_d3855ba411afd313 == 8) {
      var_d3855ba411afd313 = 0;
    }

    var_31ebc537d891bb1f = var_5c90bbc9c717ca30 + (var_587f71627edfd3f1[var_d3855ba411afd313] * cos(randomfloatrange(var_9fd1b27c8d8a9037[var_d3855ba411afd313][0], var_9fd1b27c8d8a9037[var_d3855ba411afd313][1])), var_587f71627edfd3f1[var_d3855ba411afd313] * sin(randomfloatrange(var_9fd1b27c8d8a9037[var_d3855ba411afd313][0], var_9fd1b27c8d8a9037[var_d3855ba411afd313][1])), 0);
    var_eef1979f1f2fe873 = getclosestpointonnavmesh(var_31ebc537d891bb1f);
    var_3caad580252e1e6e = spawnscriptable(%"sat_ob_red_flood_lightning_strike", var_eef1979f1f2fe873);
    var_3caad580252e1e6e.var_ecd5254b89a23ab0 = var_ecd5254b89a23ab0;
    var_3caad580252e1e6e thread function_fd5dfc3c569e05e0();
    wait randomfloatrange(1, 2);
  }
}

function private function_5def29db18a37067(victim, shock_duration, damage) {
  victim endon(#"death");
  victim endon(#"disconnect");
  victim shock_stick::function_904e61c3aefb61c2(1);

  if(victim.revivingteammate) {
    victim.var_45ab03788f1a0a4d = 1;
  }

  victim utility::function_32b24db3127bff40("shockStickVfx", "vfx_start_red");
  victim dodamage(damage, victim.origin, victim, victim, "MOD_UNKNOWN", undefined, "none", undefined, 65536);

  if(isPlayer(victim)) {
    playsoundatpos(victim.origin, "evt_lightning_strike_impact");
    gestureref = "vm_ges_shockstick_react";
    curweapon = victim getcurrentweapon();

    if(weapon::isfistweapon(curweapon)) {
      gestureref = "vm_ges_shockstick_react_fists";
    }

    while(!victim isgestureplaying(gestureref)) {
      victim forceplaygestureviewmodel(gestureref);
      waitframe();
    }
  }

  victim startforcedfire();
  victim shock_stick::function_ef03efbecb279b8a(1);
  victim setmovespeedscale(0.8);
  victim setempjammed(1);
  wait shock_duration;
  victim shock_stick::function_904e61c3aefb61c2(0);
  victim stopgestureviewmodel(gestureref);
  victim stopforcedfire();
  victim utility::function_32b24db3127bff40("shockStickVfx", "off");
  victim shock_stick::function_ef03efbecb279b8a(0);
  victim setmovespeedscale(1);
  victim setempjammed(0);
}

function private function_7d456c43692283e4(victim, shock_duration, damage) {
  victim zombie_stun::stun_ai(shock_duration);
  victim utility::function_32b24db3127bff40("shockStickVfx", "vfx_start_red");
  victim dodamage(damage, victim.origin, victim, victim, "MOD_UNKNOWN", undefined, "none", undefined, 65536);
  wait shock_duration;

  if(isalive(victim)) {
    victim utility::function_32b24db3127bff40("shockStickVfx", "off");
  }
}

function private function_3e388fde8403d9e0(victim, shock_duration, damage) {
  firstshock = gettime() > victim._blackboard.var_ba9517cfc0287af8 + 1;
  victim._blackboard.var_ba9517cfc0287af8 = gettime();

  if(victim asmhaspainstate(victim.asmname) && firstshock) {
    victim asmevalpaintransition(victim.asmname);
  }

  victim utility::function_32b24db3127bff40("shockStickVfx", "vfx_start_red");
  victim dodamage(damage, victim.origin, victim, victim, "MOD_UNKNOWN", undefined, "none", undefined, 65536);
  wait shock_duration;

  if(isalive(victim)) {
    victim utility::function_32b24db3127bff40("shockStickVfx", "off");
  }
}

function private function_98bf3b7895098526(instance, note, param, var_64ffacba090c91be) {
  var_ecd5254b89a23ab0 = instance.var_ecd5254b89a23ab0;
  random = randomintrange(0, 10);

  if(var_ecd5254b89a23ab0 && random < 3) {
    var_ecd5254b89a23ab0 thread function_aaa2c8d2463ebe4d(instance.origin);
  }

  radiusdamage(instance.origin, 105, 50, 50, undefined, undefined, undefined, 1, 1);
  players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(instance.origin, 105);

  foreach(player in players) {
    thread function_5def29db18a37067(player, 1, 50);
  }

  zombies = getaiarrayinradius(instance.origin, 105, "team_two_hundred");

  foreach(zombie in zombies) {
    thread function_7d456c43692283e4(zombie, 1, 50);
  }

  soldiers = getaiarrayinradius(instance.origin, 105, "team_hundred_ninety");

  foreach(soldier in soldiers) {
    thread function_3e388fde8403d9e0(soldier, 1, 50);
  }
}

function private function_16853d19338bb241(instance, note, param, var_64ffacba090c91be) {
  instance notify(#"red_flood_lightning_strike_finished");
}

function private function_fd5dfc3c569e05e0() {
  random = randomintrange(0, 2);

  if(random == 1) {
    self setscriptablepartstate(#"strike", #"on");
  } else {
    self setscriptablepartstate(#"strike", #"no_damage");
  }

  self waittill(#"red_flood_lightning_strike_finished");
  self freescriptable();
}

function private function_aaa2c8d2463ebe4d(var_31ebc537d891bb1f) {
  var_ecd5254b89a23ab0 = self;
  activity_instance = self.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_e7c153bb29bb6444 = activity_instance namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_enc_red_flood_flash", var_31ebc537d891bb1f, 100, 1, 1, 1, 0);
  activity_instance namespace_76de21d55cf80789::function_52d1342183200a8f(var_e7c153bb29bb6444, &function_32176b963a974548, [var_ecd5254b89a23ab0, var_31ebc537d891bb1f]);
}

function private function_32176b963a974548(requestid, userdata, agent, data) {
  var_ecd5254b89a23ab0 = userdata[0];
  var_eef1979f1f2fe873 = userdata[1];
  agent region_difficulty_manager::function_410b4f83b0a5b98("difficulty5");
  agent setgoalpos(var_eef1979f1f2fe873, 100);
  agent function_fa32376aaa88a7a2(agent.origin, var_ecd5254b89a23ab0.radius);
  agent._blackboard.var_b213ded5043dfa2b = agent.origin;
  agent._blackboard.var_8d11b98561e1eb81 = 100;
  agent._blackboard.var_8d34ab856208146f = 400;
  agent._blackboard.var_6a8c50efac75caa1 = 650;
}

function private function_5a6f5df897ee475a() {
  var_ecd5254b89a23ab0 = self;

  if(var_ecd5254b89a23ab0.var_3caad580252e1e6e) {
    var_ecd5254b89a23ab0.var_3caad580252e1e6e freescriptable();
  }
}

function private function_8edede1864597301(victim) {
  if(!victim.aicategory || victim.aicategory == "normal") {
    return false;
  }

  return true;
}

function private function_e3822c24efb138e8() {
  if(function_a5cd5a36ccebe58("<dev string:x10d>", 0) == 1) {
    return true;
  }

  if(utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", self) == #"hash_d6e6bc790a472e53") {
    return !utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_e98cb49910a093f9", self, #"hash_a210cd401257ea02");
  }

  return false;
}

function private function_16f6a3ecf9e30fa3() {
  if(function_a5cd5a36ccebe58("<dev string:x10d>", 0) == 2) {
    return 1;
  }

  if(utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_2c6cc8022e3d4192", self, #"hash_d6e6bc790a472e53")) {
    return 1;
  }

  if(utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", self) == #"hash_d6e6bc790a472e53") {
    return utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_e98cb49910a093f9", self, #"hash_a210cd401257ea02");
  }

  return 0;
}

function private function_5b4e71806497d77a() {
  if(function_a5cd5a36ccebe58("<dev string:x10d>", 0) == 2) {
    return true;
  }

  if(function_e3822c24efb138e8()) {
    return true;
  }

  if(function_16f6a3ecf9e30fa3()) {
    return true;
  }

  return false;
}

function private function_d9c71b6666747ae9() {
  players = [];

  foreach(player in level.players) {
    if(player function_5b4e71806497d77a()) {
      players[players.size] = player;
    }
  }

  return players;
}

function private function_61ca2c9a370bf157() {
  players = [];

  foreach(player in level.players) {
    if(player function_e3822c24efb138e8()) {
      players[players.size] = player;
    }
  }

  return players;
}

function private function_a5cd5a36ccebe58(name, defaultvalue) {
  return function_b1d0019c5f98840c(name, defaultvalue);
}

function private init_devgui() {
  wait 1;
  devgui::function_9082edeb5db93280("<dev string:x119>");
  devgui::add_devgui_command("<dev string:x152>", "<dev string:x162>");
  devgui::function_77df7fe7dd273e10();
}

function private function_12b3b66b7683566b() {
  return getdvarint(@ "hash_3d27abad91bc1f13", 0) != 0;
}

function private function_9548a1569f16e32b(params) {
  variant_tag = params[0];
  var_1e562e6847201882 = int(params[1]);
  var_5ecb05f69c3709d0 = int(params[2]);
  activity_instance = level.var_78e2a4c5cb8c721e[variant_tag];
  var_b63b359caa131deb = activity_instance.var_d7547f8a080a1548[var_1e562e6847201882];
  var_e04c0425c57a325 = var_b63b359caa131deb.var_2c1627f114bc3622[var_5ecb05f69c3709d0];
  var_b63b359caa131deb.var_e6addf73de340819 = var_e04c0425c57a325;
}

function private function_5160b015fe8f4a00(index) {
  var_f948e10375322ae4 = 10;
  duration_seconds = level.framedurationseconds * var_f948e10375322ae4;

  while(true) {
    origin = self.origin;
    radius = self.radius;
    color = (1, 0, 0);

    if(self.spawned) {
      color = (0, 1, 0);
    }

    cylinder(origin, origin + (0, 0, 10), radius, color, 0, var_f948e10375322ae4);
    print3d(origin + (0, 0, 0), "<dev string:x184>" + index, color, 1, 1, var_f948e10375322ae4);
    print3d(origin + (0, 0, -20), "<dev string:x18a>" + self.radius, color, 1, 1, var_f948e10375322ae4);
    wait duration_seconds;
  }
}

function private function_6c808f72d5a6110a(params) {
  variant_tag = params[0];
  var_1e562e6847201882 = int(params[1]);
  activity_instance = level.var_78e2a4c5cb8c721e[variant_tag];
  var_b63b359caa131deb = activity_instance.var_d7547f8a080a1548[var_1e562e6847201882];

  if(var_b63b359caa131deb.started) {
    return;
  }

  activity_instance.var_b63b359caa131deb = var_b63b359caa131deb;
  var_b63b359caa131deb.var_1e562e6847201882 = var_1e562e6847201882;
  activity_instance function_b73e8652dca30355(var_b63b359caa131deb);
  activity_instance thread function_66c17bd942de7a99(var_b63b359caa131deb);
  devgui::function_9082edeb5db93280("<dev string:x119>" + variant_tag + "<dev string:x192>");

  for(i = 0; i < var_b63b359caa131deb.var_2c1627f114bc3622.size; i++) {
    devgui::function_cd4e263c1f3018ae(var_b63b359caa131deb.var_a3ccd6903644d097 + "<dev string:x194>" + i, "<dev string:x1a1>" + variant_tag + "<dev string:x1b9>" + var_1e562e6847201882 + "<dev string:x1b9>" + i, &function_9548a1569f16e32b);
    var_e04c0425c57a325 = var_b63b359caa131deb.var_2c1627f114bc3622[i];
    var_e04c0425c57a325 thread function_5160b015fe8f4a00(i);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_9f98cd73eba07ac() {
  var_f948e10375322ae4 = 10;
  duration_seconds = level.framedurationseconds * var_f948e10375322ae4;

  while(true) {
    origin = self.origin;
    radius = self.radius;
    height = self.height;
    color = (1, 0, 0);

    if(self.started) {
      color = (0, 1, 0);
    }

    cylinder(origin, origin + (0, 0, height), radius, color, 0, var_f948e10375322ae4);
    print3d(origin + (0, 0, height / 2), "<dev string:x1bb>" + self.var_a3ccd6903644d097, color, 1, 1, var_f948e10375322ae4);
    print3d(origin + (0, 0, height / 2 - 20), "<dev string:x18a>" + self.radius, color, 1, 1, var_f948e10375322ae4);
    print3d(origin + (0, 0, height / 2 - 40), "<dev string:x1c2>" + self.height, color, 1, 1, var_f948e10375322ae4);
    wait duration_seconds;
  }
}

function private function_bc7f37b9e2f7927b() {
  iprintlnbold("<dev string:x1ca>");
  level.var_78e2a4c5cb8c721e[self.varianttag] = self;
  devgui::function_9082edeb5db93280("<dev string:x119>" + self.varianttag + "<dev string:x192>");
  var_c78a92fa9dad312a = [];

  for(i = 0; i < self.var_d7547f8a080a1548.size; i++) {
    var_b63b359caa131deb = self.var_d7547f8a080a1548[i];
    var_a3ccd6903644d097 = var_b63b359caa131deb.script_noteworthy ?? "<dev string:x1e7>" + i;

    if(arraycontains(var_c78a92fa9dad312a, var_a3ccd6903644d097)) {
      var_a3ccd6903644d097 = var_a3ccd6903644d097 + "<dev string:x1f1>" + i;
    }

    var_c78a92fa9dad312a[var_c78a92fa9dad312a.size] = var_a3ccd6903644d097;
    var_b63b359caa131deb.var_a3ccd6903644d097 = var_a3ccd6903644d097;
    devgui::function_cd4e263c1f3018ae(var_a3ccd6903644d097 + "<dev string:x1f3>", "<dev string:x200>" + self.varianttag + "<dev string:x1b9>" + i, &function_6c808f72d5a6110a);
    var_b63b359caa131deb thread function_9f98cd73eba07ac();
  }

  devgui::function_77df7fe7dd273e10();
}

# /