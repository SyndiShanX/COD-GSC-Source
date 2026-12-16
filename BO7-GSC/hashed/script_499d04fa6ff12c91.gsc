/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_499d04fa6ff12c91.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\vehicles\palfa_shared.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using scripts\mp\content_manager.gsc;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\anim\utility_common;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\progress_tracker_container;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\mp_agent;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;

#namespace exfil;

function function_c9d4f32197ee2e57() {
  utility::flag_init("exfil_initialized");
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(level.var_5d57c0ef0a0a2e4f, level.var_a347479bbc614700);
  activity_common::registeractivitytype("REV_OB_EXFIL", &function_6e912b297f5cfcb2);
  content_manager::function_3209da123476142f("exfil", &function_3867121d66a72fb8);
  level.var_e584ab91aed38e8c = [];
  level.var_a9dd851e37e9eedf = [];
  level.var_12b4cd9ef7a86c02 = [];
  level.var_c8ab615737888686 = [];
  level.var_bf46df4bfc90e3bf = 1;
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add(#"player_disconnect", &on_player_disconnect);
  callback::add(#"on_ai_killed", &on_ai_killed);
  callback::add("on_zombie_ai_damaged", &function_5e3e0df18122335a);
  callback::add("on_turned", &function_85632c549469dd91);
  setdvarifuninitialized(@ "hash_bc321023e9100f4", 0);
  setdvarifuninitialized(@ "hash_ab8956c864b4d3a4", 0);
  setdvarifuninitialized(@ "hash_348544f95be5e424", 0);
  function_2880df3073531a72(["walkable_heli_navmesh"]);
  level thread function_1e1f8ba1bf009a10();
}

function function_9aa9df8577941cb0() {
  if(getdvarint(@ "hash_348544f95be5e424", 0)) {
    return true;
  }

  return false;
}

function function_9ee9db34a0643508(s_exfil) {
  if(isDefined(s_exfil) && isDefined(s_exfil.instance) && s_exfil.instance.script_noteworthy == "quest_exfil") {
    return true;
  }

  return false;
}

function function_1212be9666e7e530(s_exfil) {
  s_exfil notify(#"hash_6ebaad207b10124e");
  s_exfil endon(#"hash_6ebaad207b10124e");

  while(!isDefined(s_exfil.var_4cd5258d174c1e23)) {
    wait 0.5;
  }

  s_exfil.var_4cd5258d174c1e23 endon(#"death");

  if(!s_exfil.var_dd15ab1f1e29e875) {
    s_exfil.var_4cd5258d174c1e23 utility::ent_flag_wait("landed");
  }

  var_a20c5ebdd5cc04bd = s_exfil.var_a3762004625747f8 ?? 35;

  if(isDefined(s_exfil.var_5cb3a4fb6e8938c3)) {
    var_a20c5ebdd5cc04bd = [[s_exfil.var_5cb3a4fb6e8938c3]](s_exfil);
  }

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    if(isalive(player) && player.sessionstate == "playing") {
      player thread function_10f671fce7e68abb(var_a20c5ebdd5cc04bd, s_exfil);
    }
  }

  level thread exfil_timer(s_exfil, var_a20c5ebdd5cc04bd);
}

function function_6e912b297f5cfcb2() {
  activity_common::function_944074f3079c1d4e("REV_OB_EXFIL", 0, &function_1533c7ebfeac4408);
  activity_common::function_944074f3079c1d4e("REV_OB_EXFIL", 1, &function_3391d24a1603c47d);
  activity_common::function_944074f3079c1d4e("REV_OB_EXFIL", 2, &function_15fc7fba715d9f51);
  activity_common::function_944074f3079c1d4e("REV_OB_EXFIL", 3, &activity_instance_common::function_bc98ac5775bd8084);
  activity_common::function_944074f3079c1d4e("REV_OB_EXFIL", 4, &function_6c6e855b2bd7df12);
}

function function_b951365c8dad777d() {
  difficulty_region = undefined;

  if(isDefined(level.var_bd706167fc97713c)) {
    difficulty_region = [[level.var_bd706167fc97713c]](function_6c6e855b2bd7df12());
  }

  if(!isDefined(difficulty_region) || difficulty_region == "difficulty_undefined") {
    return "difficulty_easy";
  }

  return difficulty_region;
}

function function_1533c7ebfeac4408() {
  self.difficulty_region = function_b951365c8dad777d();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function on_player_disconnect(params) {
  if(isDefined(self.var_5147067c69d8c534)) {
    self.var_5147067c69d8c534 delete();
  }
}

function on_player_spawned(params) {
  self endon(#"death_or_disconnect");

  utility::flag_wait("<dev string:x24>");

  if(level.var_bf46df4bfc90e3bf && isarray(level.var_e584ab91aed38e8c) && level.var_e584ab91aed38e8c.size) {
    function_bf46df4bfc90e3bf();
  }
}

function function_4c8ac0dbd10c57(str_name) {
  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    if(s_exfil.name == str_name) {
      return s_exfil;
    }
  }
}

function function_d56d196028ca0259(str_name, var_4a57fc55856b7913, var_4a57fb55856b76e0) {
  n_ent_num = 0;

  if(isDefined(var_4a57fc55856b7913) && isDefined(var_4a57fb55856b76e0)) {
    n_ent_num = int(var_4a57fb55856b76e0);
  } else if(isDefined(var_4a57fc55856b7913)) {
    n_ent_num = int(var_4a57fc55856b7913);
  }

  foreach(player in level.players) {
    if(player.name == str_name || player getentitynumber() == n_ent_num) {
      return player;
    }
  }
}

function function_9b8e1da7cb36cb27() {
  devgui::function_9082edeb5db93280("<dev string:x37>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x44>", "<dev string:x57>", &function_f0f983e6a0dc7429, 1);
  devgui::function_77df7fe7dd273e10();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x6a>");

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    s_exfil function_830e072dba77380e();
    devgui::function_cd4e263c1f3018ae(s_exfil.name, "<dev string:x8e>" + s_exfil.name + "<dev string:x9e>", &function_175d1c332cf947cf);
  }

  devgui::function_77df7fe7dd273e10();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:xa5>");

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    s_exfil function_830e072dba77380e();
    devgui::function_cd4e263c1f3018ae(s_exfil.name, "<dev string:x8e>" + s_exfil.name + "<dev string:xce>", &function_175d1c332cf947cf);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xd4>");

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    s_exfil function_830e072dba77380e();
    devgui::function_cd4e263c1f3018ae(s_exfil.name, "<dev string:xfa>" + s_exfil.name + "<dev string:xce>", &function_87bdbd2607a433f5);
  }

  devgui::function_77df7fe7dd273e10();
  waitframe();
  utility::flag_set("<dev string:x24>");
}

function function_f0f983e6a0dc7429() {
  var_344c87cda146b92c = (0, 0, 4);
  var_5fa3f6d1b0b826ae = 0.25;

  while(true) {
    foreach(s_exfil in level.var_e584ab91aed38e8c) {
      if(!isDefined(s_exfil.var_4e22658e2bd48b82)) {
        continue;
      }

      var_d876b0c0fe4d6eba = "<dev string:x114>";

      if(isent(s_exfil.var_4e22658e2bd48b82.interact) && s_exfil.var_4e22658e2bd48b82.interact tagexists("<dev string:x11f>")) {
        v_position = s_exfil.var_4e22658e2bd48b82 gettagorigin("<dev string:x11f>");
        var_d876b0c0fe4d6eba = "<dev string:x11f>";
      } else if(isDefined(s_exfil.var_4e22658e2bd48b82.interact)) {
        v_position = s_exfil.var_4e22658e2bd48b82.interact.origin;
      } else {
        v_position = s_exfil.origin;
      }

      if(function_9aa9df8577941cb0()) {
        var_cfb168905b4e59ca = 394;
      } else {
        var_cfb168905b4e59ca = 64;
      }

      utility::draw_circle(v_position, var_cfb168905b4e59ca, (0, 0, 1), 1, 0, 1);
      sphere(v_position, 200, (0, 0, 1));
      print3d(v_position, "<dev string:x128>" + s_exfil.name, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
      print3d(v_position - var_344c87cda146b92c * 1, "<dev string:x135>" + s_exfil.var_957e9d25e3f9e03.size, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
      print3d(v_position - var_344c87cda146b92c * 2, "<dev string:x151>" + s_exfil.var_7db480c215b37745.size, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
      print3d(v_position - var_344c87cda146b92c * 3, "<dev string:x170>" + (s_exfil.var_7a3cef3763159f8d ? "<dev string:x17c>" : "<dev string:x180>"), (0, 1, 0), 1, var_5fa3f6d1b0b826ae);

      if(isDefined(s_exfil.var_42ada65a735fd2f3)) {
        var_e15ae1b5594b8b06 = s_exfil.var_42ada65a735fd2f3.origin;
        var_5ec9841fc2b11976 = 0;

        if(isDefined(s_exfil.targetname) && isDefined(utility::getStruct(s_exfil.targetname + "<dev string:x183>", "<dev string:x189>"))) {
          var_68543de0a3d4736c = utility::getStruct(s_exfil.targetname + "<dev string:x183>", "<dev string:x189>");
          var_e15ae1b5594b8b06 = var_68543de0a3d4736c.origin;
        } else if(s_exfil.var_42ada65a735fd2f3 == s_exfil) {
          var_e15ae1b5594b8b06 -= var_344c87cda146b92c * 4;
          var_5ec9841fc2b11976 = 1;
        }

        if(var_5ec9841fc2b11976) {
          print3d(var_e15ae1b5594b8b06, "<dev string:x19b>", (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
        } else {
          utility::draw_circle(var_e15ae1b5594b8b06, 200, (0, 0, 1), 1, 0, 1);
          sphere(var_e15ae1b5594b8b06, 200, (0, 0, 1));
          line(v_position, var_e15ae1b5594b8b06);
          print3d(var_e15ae1b5594b8b06, "<dev string:x1c1>" + s_exfil.name, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
        }

        if(!function_9aa9df8577941cb0()) {
          print3d(var_e15ae1b5594b8b06 - var_344c87cda146b92c * 1, "<dev string:x1d8>" + function_664072bb6ca45820(s_exfil), (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
        }
      } else if(isDefined(s_exfil.target2)) {
        var_5c885eaadf6ac2cb = utility::getStructArray(s_exfil.target2, "<dev string:x1ea>");

        foreach(n_index, var_42ada65a735fd2f3 in var_5c885eaadf6ac2cb) {
          utility::draw_circle(var_42ada65a735fd2f3.origin, 200, (1, 0, 0), 1, 0, 1);
          sphere(var_42ada65a735fd2f3.origin, 200, (1, 0, 0));
          line(v_position, var_42ada65a735fd2f3.origin);
          print3d(var_42ada65a735fd2f3.origin, "<dev string:x1f5>" + n_index + "<dev string:x209>" + s_exfil.name, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
        }
      }

      foreach(player in s_exfil.var_957e9d25e3f9e03) {
        if(isPlayer(player)) {
          print3d(player.origin, "<dev string:x20f>" + s_exfil.name, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
        }
      }

      s_exfil.var_79507aedd281f84d = utility::array_removedead_or_dying(s_exfil.var_79507aedd281f84d);

      foreach(ai in s_exfil.var_79507aedd281f84d) {
        if(isalive(ai)) {
          print3d(ai.origin, "<dev string:x20f>" + s_exfil.name, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
          print3d(ai.origin - var_344c87cda146b92c, "<dev string:x226>" + s_exfil.var_79507aedd281f84d.size, (0, 1, 0), 1, var_5fa3f6d1b0b826ae);
        }
      }

      if(isDefined(s_exfil.var_4cd5258d174c1e23)) {
        utility::draw_circle(s_exfil.var_4cd5258d174c1e23.origin, 500, (0, 1, 0), 1, 0, 1);
        print3d(s_exfil.var_4cd5258d174c1e23.origin, s_exfil.var_4cd5258d174c1e23 vehicle_getspeed() + "<dev string:x237>", (0, 1, 0), 1, var_5fa3f6d1b0b826ae * 4);

        if(isDefined(s_exfil.var_42ada65a735fd2f3)) {
          line(s_exfil.var_4cd5258d174c1e23.origin, s_exfil.var_42ada65a735fd2f3.origin, (0, 1, 0));
          var_8f331a31d7241204 = s_exfil.var_4cd5258d174c1e23 vehicle_getspeed();

          if(var_8f331a31d7241204 > 0) {
            var_86518ac39603b8fd = distance(s_exfil.var_4cd5258d174c1e23.origin, s_exfil.var_42ada65a735fd2f3.origin) / 63360;
            var_182b3b7ab7a7525b = var_86518ac39603b8fd / var_8f331a31d7241204;
            var_182b3b7ab7a7525b *= 3600;
            print3d(s_exfil.var_4cd5258d174c1e23.origin - var_344c87cda146b92c, "<dev string:x23c>" + var_182b3b7ab7a7525b + "<dev string:x259>", (0, 1, 0), 1, var_5fa3f6d1b0b826ae * 4);
          }
        }
      }
    }

    waitframe();
  }
}

function function_bf46df4bfc90e3bf() {
  if(self.var_1f12052064b5e3ae) {
    return;
  }

  self.var_1f12052064b5e3ae = 1;
  var_85cc4ceee30acd7f = self.name ?? "<dev string:x262>" + self getentitynumber();
  devgui::function_9082edeb5db93280("<dev string:x26a>" + var_85cc4ceee30acd7f + "<dev string:x283>");

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    if(isDefined(s_exfil.target2)) {
      var_9af374cfc2dd171c = utility::getStructArray(s_exfil.target2, "<dev string:x1ea>");

      foreach(n_index, var_42ada65a735fd2f3 in var_9af374cfc2dd171c) {
        devgui::function_cd4e263c1f3018ae(s_exfil.name + "<dev string:x285>" + n_index + "<dev string:x29a>", "<dev string:x29c>" + s_exfil.name + "<dev string:x2a9>" + var_85cc4ceee30acd7f + "<dev string:x2a9>" + n_index + "<dev string:x2a9>" + self getentitynumber(), &function_4a649ba8f499d3b4);
      }

      continue;
    }

    devgui::function_cd4e263c1f3018ae(s_exfil.name, "<dev string:x29c>" + s_exfil.name + "<dev string:x2a9>" + var_85cc4ceee30acd7f + "<dev string:x2a9>" + self getentitynumber(), &function_4a649ba8f499d3b4);
  }

  devgui::function_77df7fe7dd273e10();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x2ab>" + var_85cc4ceee30acd7f + "<dev string:x283>");

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    devgui::function_cd4e263c1f3018ae(s_exfil.name, "<dev string:x2c3>" + s_exfil.name + "<dev string:x2a9>" + var_85cc4ceee30acd7f + "<dev string:x2a9>" + self getentitynumber(), &function_10d2fe9b0af0b298);
  }

  devgui::function_77df7fe7dd273e10();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x2cf>" + var_85cc4ceee30acd7f + "<dev string:x283>");

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    devgui::function_cd4e263c1f3018ae(s_exfil.name, "<dev string:x2ea>" + s_exfil.name + "<dev string:x2a9>" + var_85cc4ceee30acd7f + "<dev string:x2a9>" + self getentitynumber(), &function_34040c8803bf7a4a);
  }

  devgui::function_77df7fe7dd273e10();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x2f9>" + var_85cc4ceee30acd7f + "<dev string:x283>");

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    devgui::function_cd4e263c1f3018ae(s_exfil.name, "<dev string:x31a>" + s_exfil.name + "<dev string:x2a9>" + var_85cc4ceee30acd7f + "<dev string:x2a9>" + self getentitynumber(), &function_2207c51a3812b6e8);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x327>" + var_85cc4ceee30acd7f + "<dev string:x283>");

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    devgui::function_cd4e263c1f3018ae(s_exfil.name, "<dev string:x348>" + s_exfil.name + "<dev string:x2a9>" + var_85cc4ceee30acd7f + "<dev string:x2a9>" + self getentitynumber(), &function_a10c1fa91226e6d1);
  }

  devgui::function_77df7fe7dd273e10();
}

function function_4a649ba8f499d3b4(params) {
  s_exfil = function_4c8ac0dbd10c57(params[0]);
  player = function_d56d196028ca0259(params[1], params[2], params[3]);

  if(isDefined(s_exfil)) {
    if(isDefined(params[2]) && isDefined(params[3])) {
      s_exfil.var_607f52acce04a484 = int(params[2]);
    }

    setDvar(@ "hash_bc321023e9100f4", 1);
    s_exfil.var_df00f5fbf4a6d195 = undefined;
    s_exfil function_703e36ecd4866bb0();
    s_exfil.var_4e22658e2bd48b82.interact function_272013836b153a27(player);
  }
}

function function_10d2fe9b0af0b298(params) {
  s_exfil = function_4c8ac0dbd10c57(params[0]);
  player = function_d56d196028ca0259(params[1], params[2]);
  player.var_62c769ea7a03f7b8 = 1;
}

function function_34040c8803bf7a4a(params) {
  s_exfil = function_4c8ac0dbd10c57(params[0]);
  player = function_d56d196028ca0259(params[1], params[2]);
  player.var_5918064de972f502 = 1;
}

function function_175d1c332cf947cf(params) {
  s_exfil = function_4c8ac0dbd10c57(params[0]);

  if(!isDefined(s_exfil) || !s_exfil.var_7a3cef3763159f8d) {
    return;
  }

  if(params[1] == "<dev string:x363>") {
    function_f8fa6a3486e9ed21(s_exfil);
    s_exfil.var_ce318cb2d931ad92 = function_7759b15fe5ee89e9(s_exfil);

    if(utility::issharedfuncdefined(#"exfil", #"hash_727362151127a027")) {
      foreach(player in s_exfil.var_957e9d25e3f9e03) {
        player utility::callsharedfunc(#"exfil", #"hash_727362151127a027", s_exfil);
      }
    } else {
      s_exfil.var_ef4bbec27b8c2609 progress_tracker_container::function_c47bfeecd65c7559("<dev string:x368>", function_664072bb6ca45820(s_exfil));
    }

    function_f910f5c95b5f9a04(s_exfil);
    return;
  }

  s_exfil notify(#"exfil_timer_force_complete");
}

function function_87bdbd2607a433f5(params) {
  s_exfil = function_4c8ac0dbd10c57(params[0]);

  if(!isDefined(s_exfil) || !s_exfil.var_7a3cef3763159f8d) {
    return;
  }

  if(isDefined(s_exfil.var_4cd5258d174c1e23)) {
    s_exfil.var_4cd5258d174c1e23 function_1fa2bbb515a1f68d(s_exfil);
  }
}

function function_2207c51a3812b6e8(params) {
  s_exfil = function_4c8ac0dbd10c57(params[0]);
  player = function_d56d196028ca0259(params[1], params[2]);

  if(isDefined(s_exfil.var_4cd5258d174c1e23)) {
    if(function_6c954b552067189f()) {
      s_exfil.var_4cd5258d174c1e23 thread function_185c01ffe37a9db7(player, 1);
      return;
    }

    s_exfil.var_4cd5258d174c1e23.interact function_508d7657b4bfef45(player);
  }
}

function function_a10c1fa91226e6d1(params) {
  s_exfil = function_4c8ac0dbd10c57(params[0]);
  player = function_d56d196028ca0259(params[1], params[2]);

  if(isDefined(s_exfil.var_42ada65a735fd2f3) && isPlayer(player)) {
    player setOrigin(s_exfil.var_42ada65a735fd2f3.origin);
  }
}

function function_1e1f8ba1bf009a10() {
  level endon(#"game_ended");
  wait 1;

  if(isDefined(level.var_6694eca554285e63) && !getdvarint(@ "hash_ee51e09f87ec1371", 0)) {
    delayspawntime = [[level.var_6694eca554285e63]]();

    if(delayspawntime > 0) {
      wait delayspawntime;
    }
  }

  var_f5776f2067167127 = getDvar(@ "hash_81ca96992c7e2ee8", "");
  var_62638af37653ded7 = utility::getStructArray("content_destination", "variantname");

  foreach(destination in var_62638af37653ded7) {
    if(destination.script_noteworthy == "quest_destination") {
      continue;
    }

    if(var_f5776f2067167127 != "" && destination.script_label != var_f5776f2067167127) {
      continue;
    }

    level thread function_98f09d96c30c3105(destination);
  }

  wait 0.5;
  var_288c06f658da68dc = utility::getStructArray("content_struct", "variantname");

  foreach(i, var_acb6799292bf810d in var_288c06f658da68dc) {
    if(var_acb6799292bf810d.content_key == "exfil_interact" && !arraycontains(level.var_e584ab91aed38e8c, var_acb6799292bf810d)) {
      if(var_f5776f2067167127 != "" && var_acb6799292bf810d.script_label != var_f5776f2067167127) {
        continue;
      }

      level.var_e584ab91aed38e8c[level.var_e584ab91aed38e8c.size] = var_acb6799292bf810d;
    }
  }

  level.var_e584ab91aed38e8c = arrayrandomize(level.var_e584ab91aed38e8c);

  if(function_9aa9df8577941cb0()) {
    if(getdvarint(@ "hash_ee51e09f87ec1371", 0)) {
      foreach(s_exfil in level.var_e584ab91aed38e8c) {
        s_exfil function_703e36ecd4866bb0();
        level thread function_5833d05cc059944d(s_exfil);
      }

      var_cfd258624129c9f4 = level.var_e584ab91aed38e8c;

      if(isDefined(level.var_557007fc804faab8)) {
        var_95ce3d6cd087ad3a = [[level.var_557007fc804faab8]](var_cfd258624129c9f4);

        foreach(s_exfil in var_95ce3d6cd087ad3a) {
          s_exfil.var_df00f5fbf4a6d195 = 0;
        }
      }
    } else if(level.ob_pvpve && level.var_caf881bfbb42b927 && isDefined(level.var_e535066d2e47e0f0)) {
      var_12bc38709b909e80 = sortbydistance(level.var_e584ab91aed38e8c, [[level.var_e535066d2e47e0f0]]());
      var_cfd258624129c9f4 = [var_12bc38709b909e80[0], var_12bc38709b909e80[1], var_12bc38709b909e80[2]];

      foreach(s_exfil in var_cfd258624129c9f4) {
        s_exfil function_703e36ecd4866bb0();
        level thread function_5833d05cc059944d(s_exfil);
      }

      if(isDefined(level.var_557007fc804faab8)) {
        var_95ce3d6cd087ad3a = [[level.var_557007fc804faab8]](var_cfd258624129c9f4);

        foreach(s_exfil in var_95ce3d6cd087ad3a) {
          s_exfil.var_df00f5fbf4a6d195 = 0;
        }
      }
    } else {
      var_cfd258624129c9f4 = [];

      foreach(s_exfil in level.var_e584ab91aed38e8c) {
        if(s_exfil.script_parameters != "disabled") {
          var_cfd258624129c9f4[var_cfd258624129c9f4.size] = s_exfil;
        }
      }

      if(isDefined(level.var_557007fc804faab8)) {
        var_95ce3d6cd087ad3a = [[level.var_557007fc804faab8]](var_cfd258624129c9f4);

        foreach(s_exfil in var_95ce3d6cd087ad3a) {
          s_exfil.var_df00f5fbf4a6d195 = 0;
        }

        vehicle_tracking::reserve_vehicle(var_95ce3d6cd087ad3a.size);
      } else {
        var_b0c369f6b2fdb18a = 0;

        foreach(s_exfil in var_cfd258624129c9f4) {
          s_exfil.var_df00f5fbf4a6d195 = 0;
          var_b0c369f6b2fdb18a += 1;

          if(var_b0c369f6b2fdb18a >= 4) {
            break;
          }
        }
      }

      foreach(s_exfil in level.var_e584ab91aed38e8c) {
        if(!isDefined(s_exfil.var_df00f5fbf4a6d195)) {
          s_exfil.var_df00f5fbf4a6d195 = 1;
        }

        s_exfil function_703e36ecd4866bb0();

        if(!s_exfil.var_df00f5fbf4a6d195) {
          level thread function_5833d05cc059944d(s_exfil);
        }
      }
    }
  } else {
    foreach(i, s_exfil in level.var_e584ab91aed38e8c) {
      s_exfil function_703e36ecd4866bb0();
    }
  }

  wait 1;
  utility::flag_set("exfil_initialized");

  function_9b8e1da7cb36cb27();
}

function function_98f09d96c30c3105(destination) {
  if(!isDefined(destination.locations)) {
    assertmsg("<dev string:x37e>" + destination.targetname);
    return;
  }

  foreach(location in destination.locations) {
    var_30c17602366c06f8 = location.instances["exfil"];

    if(isDefined(var_30c17602366c06f8)) {
      foreach(instance in var_30c17602366c06f8.versions) {
        content_manager::function_67e4b7678fb21e11(instance);
      }
    }
  }
}

function function_3867121d66a72fb8(instance) {
  if(isarray(instance.var_1d6cddfc47031bff["exfil_interact"])) {
    var_47529d5e6c73e088 = getDvar(@ "hash_e497b4cbd51708bd", "");
    var_530eeba8f12e36c4 = strtok(var_47529d5e6c73e088, ",");
    level.var_e584ab91aed38e8c = arraycombineunique(level.var_e584ab91aed38e8c, instance.var_1d6cddfc47031bff["exfil_interact"]);
    var_93e4a0a8514ca47e = instance.location.destination.targetname;

    foreach(s_exfil in instance.var_1d6cddfc47031bff["exfil_interact"]) {
      s_exfil.instance = instance;
      s_exfil.var_93e4a0a8514ca47e = var_93e4a0a8514ca47e;

      if(!isDefined(level.var_a9dd851e37e9eedf[var_93e4a0a8514ca47e])) {
        level.var_a9dd851e37e9eedf[var_93e4a0a8514ca47e] = [];
      }

      level.var_a9dd851e37e9eedf[var_93e4a0a8514ca47e] = arraycombineunique(level.var_a9dd851e37e9eedf[var_93e4a0a8514ca47e], [s_exfil]);

      if(var_530eeba8f12e36c4.size && isDefined(s_exfil.targetname) && arraycontains(var_530eeba8f12e36c4, s_exfil.targetname)) {
        s_exfil.script_parameters = "disabled";
      }
    }
  }
}

function function_3e68f7962cd82ad3(s_exfil) {
  var_71d0d3e50df16349 = level.var_a347479bbc614700 ?? "REV_OB_EXFIL";

  if(isDefined(s_exfil.var_b0a60f3dd6dac61a)) {
    var_71d0d3e50df16349 = s_exfil.var_b0a60f3dd6dac61a;
  }

  var_b495c301a2d29735 = namespace_9085ae059032a84f::getactivitydefinition(var_71d0d3e50df16349);
  return namespace_9085ae059032a84f::function_9129cd8075c85c09(var_b495c301a2d29735);
}

function function_830e072dba77380e() {
  if(!isDefined(self.name)) {
    if(!isDefined(level.var_17493d1b4d4a2a83)) {
      level.var_17493d1b4d4a2a83 = 0;
    }

    self.name = self.targetname ?? "Exfil_" + level.var_17493d1b4d4a2a83;
    level.var_17493d1b4d4a2a83++;
  }
}

function function_703e36ecd4866bb0() {
  var_7b6bd2b9ec2e6495 = function_3e68f7962cd82ad3(self);
  self.var_9abb14c772c4203f = var_7b6bd2b9ec2e6495.var_f816233d1a8c8545 ?? "tag_origin";

  if(function_9aa9df8577941cb0()) {
    if(!isDefined(self.radius)) {
      self.radius = 394;
    }
  } else if(!isDefined(self.radius)) {
    self.radius = 64;
  }

  if(!isDefined(self.angles)) {
    self.angles = (0, 0, 0);
  }

  self.var_7db480c215b37745 = [];
  self.var_957e9d25e3f9e03 = [];
  self.var_79507aedd281f84d = [];
  self.var_9af374cfc2dd171c = [];
  self.var_ce318cb2d931ad92 = 0;
  self.var_bca9cc9d4e28fff5 = 0;
  function_73335ef7f523fb05(0, self);
  function_830e072dba77380e();

  if(function_9aa9df8577941cb0()) {
    self.origin = getgroundposition(self.origin + (0, 0, 8), 16) + (0, 0, 2);
  }

  function_6aba9af785b78999(self);

  if(!isDefined(self.var_4e22658e2bd48b82.interact)) {
    if(isent(self.var_4e22658e2bd48b82) && !function_9ee9db34a0643508(self)) {
      if(isDefined(level.var_df4e6fb4f853185b)) {
        self.var_4e22658e2bd48b82.interact = interaction::register_interact(self.var_4e22658e2bd48b82, self.radius, &function_272013836b153a27);
        self.var_4e22658e2bd48b82.interact interaction::function_316e9b54139e4683(level.var_df4e6fb4f853185b);
      } else {
        self.var_4e22658e2bd48b82.interact = interaction::register_interact(self.var_4e22658e2bd48b82, self.radius, &function_272013836b153a27, level.var_cdacce741094543b ?? &"shared_hintstrings/exfil_start_use_generic");
      }

      self.var_4e22658e2bd48b82.interact sethintonobstruction("show");
    } else {
      self.var_4e22658e2bd48b82.interact = interaction::function_2558ae94964fd952(self.var_4e22658e2bd48b82, &function_272013836b153a27);
    }

    self.var_4e22658e2bd48b82.interact interaction::function_e4a4753e6eac02d7();
  }

  if(isent(self.var_4e22658e2bd48b82.interact) && !function_9ee9db34a0643508(self)) {
    if(!isDefined(level.var_fc592a2a0271da96)) {
      level.var_fc592a2a0271da96 = 1500;
    }

    self.var_4e22658e2bd48b82.interact setuseholdduration(level.var_fc592a2a0271da96);

    if(self.var_4e22658e2bd48b82.interact tagexists("tag_hint")) {
      self.var_4e22658e2bd48b82.interact sethinttag("tag_hint");
    }
  } else {
    self.var_4e22658e2bd48b82.interact utility::function_7c10ea82c1e305b8("cp_mp_exfil_site", "ready");
  }

  self.var_4e22658e2bd48b82.interact.s_exfil = self;

  if(function_9aa9df8577941cb0()) {
    function_1cda128151c81f5(self);
    self.var_42ada65a735fd2f3 = utility::array_random(self.var_9af374cfc2dd171c);
    function_c6e8f7e52eb8d799(self);
    self.var_42ada65a735fd2f3.var_d7e282248e190b32 setscriptablepartstate("cp_mp_exfil_icon", "default_icon");
  }

  if(self.var_df00f5fbf4a6d195) {
    if(isDefined(self.var_4e22658e2bd48b82.interact)) {
      if(isent(self.var_4e22658e2bd48b82.interact)) {
        self.var_4e22658e2bd48b82.interact delete();
      } else {
        self.var_4e22658e2bd48b82.interact freescriptable();
      }
    }

    if(isDefined(self.var_4e22658e2bd48b82)) {
      if(isent(self.var_4e22658e2bd48b82)) {
        self.var_4e22658e2bd48b82 delete();
      } else {
        self.var_4e22658e2bd48b82 freescriptable();
      }
    }

    if(isDefined(self.var_42ada65a735fd2f3.var_d7e282248e190b32)) {
      if(isent(self.var_42ada65a735fd2f3.var_d7e282248e190b32)) {
        self.var_42ada65a735fd2f3.var_d7e282248e190b32 delete();
        return;
      }

      self.var_42ada65a735fd2f3.var_d7e282248e190b32 freescriptable();
    }

    return;
  }

  level.var_12b4cd9ef7a86c02[level.var_12b4cd9ef7a86c02.size] = self;
  function_ee13561bfe62be01();
}

function function_6aba9af785b78999(s_exfil) {
  if(!isDefined(s_exfil.var_4e22658e2bd48b82)) {
    if(function_9ee9db34a0643508(s_exfil) && isDefined(s_exfil.var_58e8d4230bad45f4)) {
      s_exfil.var_4e22658e2bd48b82 = content_manager::spawn_script_model(s_exfil, s_exfil.var_58e8d4230bad45f4, 0, 1);
      params = spawnStruct();
      params.var_4e22658e2bd48b82 = s_exfil.var_4e22658e2bd48b82;
      callback::callback("quest_exfil_spawned", params);
    } else if(function_9aa9df8577941cb0()) {
      if(!isDefined(level.var_96afffe9eb3c07da)) {
        level.var_96afffe9eb3c07da = "cp_mp_exfil_site_entityless";
      }

      s_exfil.var_4e22658e2bd48b82 = spawnscriptable(level.var_96afffe9eb3c07da, s_exfil.origin, s_exfil.angles);
    } else {
      s_exfil.var_4e22658e2bd48b82 = content_manager::spawn_script_model(s_exfil, s_exfil.var_9abb14c772c4203f, 0, 1);
    }
  }

  calloutmarkerping::function_6052d1ed5729bcfc(s_exfil.var_4e22658e2bd48b82);
}

function function_c6e8f7e52eb8d799(s_exfil) {
  if(isDefined(level.var_c81b9848be2307f4)) {
    level thread[[level.var_c81b9848be2307f4]](s_exfil);
    return;
  }

  if(!isDefined(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32)) {
    if(function_9aa9df8577941cb0() && isDefined(s_exfil.var_4e22658e2bd48b82)) {
      s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 = s_exfil.var_4e22658e2bd48b82;
      return;
    }

    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 = content_manager::spawn_script_model(s_exfil.var_42ada65a735fd2f3, "cp_mp_exfil_site_xmodel", 0, 1);
  }
}

function function_ee13561bfe62be01() {
  if(isDefined(level.var_86a37deb48edc350)) {
    self.var_4e22658e2bd48b82 thread[[level.var_86a37deb48edc350]]();
    return;
  }

  var_f0dffcaf24b4787a = "ui_icon_hud_exfil_chopper";

  if(function_9ee9db34a0643508(self)) {
    var_f0dffcaf24b4787a = "ui_map_icon_ob_quest_exfil";
  }

  if(level.var_c4d360df2f5424a6) {
    var_c6883f07ae9a466 = objidpoolmanager::requestobjectiveid(1);
    self.var_4e22658e2bd48b82.var_c6883f07ae9a466 = var_c6883f07ae9a466;
    objidpoolmanager::objective_add_objective(var_c6883f07ae9a466, "invisible", self.var_4e22658e2bd48b82.origin, var_f0dffcaf24b4787a, "icon_regular");

    if(isent(self.var_4e22658e2bd48b82)) {
      objidpoolmanager::update_objective_onentity(var_c6883f07ae9a466, self.var_4e22658e2bd48b82);
    }

    objidpoolmanager::function_a9c7f671147b1e21(var_c6883f07ae9a466, "icon_regular");
    objective_setlabel(var_c6883f07ae9a466, &"shared_hintstrings/exfil");
    objective_setplayintro(var_c6883f07ae9a466, 0);
    self.var_4e22658e2bd48b82 thread function_3a1acb3fdbffbadd(1024);
  }
}

function function_3a1acb3fdbffbadd(n_distance) {
  self notify(#"hash_f7cd46c8c96a184e");
  self endon(#"death");
  self endon(#"hash_f7cd46c8c96a184e");

  if(!isDefined(self.var_c6883f07ae9a466)) {
    return;
  }

  var_c6883f07ae9a466 = self.var_c6883f07ae9a466;
  var_8f9dbb00059bc083 = n_distance * n_distance;

  while(true) {
    objective_showtoplayersinmask(var_c6883f07ae9a466);

    foreach(player in level.players) {
      if(!isPlayer(player)) {
        continue;
      }

      if(isDefined(level.var_d1c505330bef7d45)) {
        if(!self[[level.var_d1c505330bef7d45]](player)) {
          if(isDefined(self.s_exfil.var_954ab25ca7274839)) {
            self.s_exfil.var_954ab25ca7274839 setscriptablepartstate("content_interact", "hidden");
          }

          self disableplayeruse(player);
          objective_removeclientfrommask(var_c6883f07ae9a466, player);
          continue;
        }

        self enableplayeruse(player);

        if(isDefined(self.s_exfil.var_954ab25ca7274839)) {
          self.s_exfil.var_954ab25ca7274839 setscriptablepartstate("content_interact", "visible");
        }
      }

      if(player function_fc901adb1952a733()) {
        objective_removeclientfrommask(var_c6883f07ae9a466, player);
        continue;
      }

      if(isDefined(self.s_exfil) && (self.s_exfil.var_7a3cef3763159f8d || self.s_exfil.var_df00f5fbf4a6d195)) {
        objective_removeclientfrommask(var_c6883f07ae9a466, player);
        continue;
      }

      if(distancesquared(player.origin, self.origin) <= var_8f9dbb00059bc083) {
        objective_addclienttomask(var_c6883f07ae9a466, player);
      } else {
        objective_removeclientfrommask(var_c6883f07ae9a466, player);
      }

      waitframe();
    }

    wait 0.5;
  }
}

function function_272013836b153a27(player) {
  if(!isDefined(self.s_exfil) || self.s_exfil.var_7a3cef3763159f8d) {
    if(isDefined(self.s_exfil)) {
      logstring("==CPMP EXFIL: Exfil " + self.s_exfil.name + " is already active and was never properly reset!");
      return;
    }

    logstring("==CPMP Exfil: Exfil at " + player.origin + " does not have a valid struct assigned!");
    return;
  }

  if(isDefined(level.var_d1c505330bef7d45)) {
    if(!self[[level.var_d1c505330bef7d45]](player)) {
      if(isent(self)) {
        self playsoundtoplayer(#"ui_zm_core_door_purchase_deny", player);
      }

      return;
    }
  }

  if(level.var_75cb3c4da4343267 && isDefined(level.var_b5de30d26ddb6403)) {
    params = spawnStruct();
    params.s_exfil = self.s_exfil;

    if(!player[[level.var_b5de30d26ddb6403]](#"hash_eea98455a74fc364", params)) {
      return;
    }
  }

  level.var_12b4cd9ef7a86c02 = arrayremove(level.var_12b4cd9ef7a86c02, self.s_exfil);
  function_c85a388074ac2fb0(0);
  level thread exfil_start(self.s_exfil, player);
}

function function_c85a388074ac2fb0(var_50eb5fee4315cf79 = 1) {
  if(isent(self) && !function_9ee9db34a0643508(self.s_exfil)) {
    self setusableenabled(var_50eb5fee4315cf79);
    return;
  }

  if(var_50eb5fee4315cf79) {
    utility::function_7c10ea82c1e305b8("cp_mp_exfil_site", "ready");
    return;
  }

  utility::function_7c10ea82c1e305b8("cp_mp_exfil_site", "standby");
}

function function_fc901adb1952a733() {
  if(isDefined(self.s_exfil) || self.var_28eba4283d3b4190) {
    return true;
  }

  return false;
}

function function_6c954b552067189f() {
  if(getdvarint(@ "hash_ab8956c864b4d3a4", 0)) {
    return true;
  }

  return false;
}

function function_73335ef7f523fb05(var_c930de9b95c7b6dd, s_exfil = level.var_c7e360f994ad771b) {
  if(isDefined(level.var_dbe95828c647bfa5)) {
    s_exfil.var_de40c16d7ce53e6f = [[level.var_dbe95828c647bfa5]]();
    return;
  }

  if(isDefined(s_exfil)) {
    s_exfil.var_de40c16d7ce53e6f = var_c930de9b95c7b6dd;
  }
}

function function_7759b15fe5ee89e9(s_exfil = level.var_c7e360f994ad771b) {
  if(isDefined(s_exfil)) {
    return (s_exfil.var_de40c16d7ce53e6f ?? 0);
  }

  return false;
}

function function_325d6fb86c92b4b7(s_exfil = level.var_c7e360f994ad771b) {
  var_c87074cff3e82c46 = function_7759b15fe5ee89e9(s_exfil);

  if(s_exfil.var_bca9cc9d4e28fff5 >= var_c87074cff3e82c46) {
    return true;
  }

  return false;
}

function function_7c921bb325ee0536(s_exfil = level.var_c7e360f994ad771b) {
  if(isDefined(s_exfil) && isarray(s_exfil.var_79507aedd281f84d)) {
    s_exfil.var_79507aedd281f84d = utility::array_removedead_or_dying(s_exfil.var_79507aedd281f84d);
    return s_exfil.var_79507aedd281f84d.size;
  }

  return 0;
}

function function_d3439734b6bf8cf6(s_exfil = level.var_c7e360f994ad771b) {
  if(isDefined(s_exfil)) {
    return s_exfil.var_ce318cb2d931ad92;
  }

  return 0;
}

function function_664072bb6ca45820(s_exfil = level.var_c7e360f994ad771b) {
  if(isDefined(s_exfil)) {
    var_6b65a417bf68bb31 = function_7759b15fe5ee89e9(s_exfil) - function_d3439734b6bf8cf6(s_exfil);
    var_6b65a417bf68bb31 = max(var_6b65a417bf68bb31, 0);
    return int(var_6b65a417bf68bb31);
  }

  return 0;
}

function function_3391d24a1603c47d() {}

function function_15fc7fba715d9f51() {}

function function_6c6e855b2bd7df12() {
  if(isDefined(self.s_exfil)) {
    if(isDefined(self.s_exfil.var_42ada65a735fd2f3)) {
      return self.s_exfil.var_42ada65a735fd2f3.origin;
    } else {
      return self.s_exfil.origin;
    }
  } else if(isDefined(level.var_c7e360f994ad771b)) {
    return level.var_c7e360f994ad771b.origin;
  }

  return (0, 0, 0);
}

function exfil_start(s_exfil, var_5a5626a7d4b2feb) {
  level utility::flag_set("exfil_start");
  level.var_c7e360f994ad771b = s_exfil;
  s_exfil.var_7a3cef3763159f8d = 1;
  var_71d0d3e50df16349 = level.var_a347479bbc614700 ?? "REV_OB_EXFIL";

  if(isDefined(s_exfil.var_b0a60f3dd6dac61a)) {
    var_71d0d3e50df16349 = s_exfil.var_b0a60f3dd6dac61a;
  }

  s_exfil.var_ef4bbec27b8c2609 = activity_instance_common::createactivityinstance("REV_OB_EXFIL", var_71d0d3e50df16349);
  s_exfil.var_ef4bbec27b8c2609.s_exfil = s_exfil;
  s_exfil.var_5a5626a7d4b2feb = var_5a5626a7d4b2feb;
  var_de83b0f21ea359d4 = function_8e375512a9e2e406(s_exfil, var_5a5626a7d4b2feb);
  s_exfil.var_957e9d25e3f9e03 = function_5713d46873b29625(s_exfil.var_957e9d25e3f9e03);

  if(!s_exfil.var_957e9d25e3f9e03.size || isDefined(var_de83b0f21ea359d4) && !var_de83b0f21ea359d4) {
    s_exfil.var_7a3cef3763159f8d = undefined;

    foreach(player in s_exfil.var_7db480c215b37745) {
      player.s_exfil = undefined;
    }

    s_exfil.var_5a5626a7d4b2feb = undefined;

    if(isDefined(s_exfil.var_4e22658e2bd48b82)) {
      s_exfil.var_4e22658e2bd48b82 notify(#"hash_f7cd46c8c96a184e");
    }

    if(!level.var_eb6c6cf97fb75559) {
      if(function_9aa9df8577941cb0()) {
        var_a30001e78fe9e2c0 = 1;
      } else {
        var_a30001e78fe9e2c0 = getdvarint(@ "hash_62412da41b8eaf67", 60);
      }

      logstring("==CPMP Exfil: Exfil " + s_exfil.name + " will reset in " + var_a30001e78fe9e2c0 + " seconds!");
      level utility::delaythread(var_a30001e78fe9e2c0, &reset_exfil, s_exfil);
    }

    logstring("==CPMP Exfil: Exfil " + s_exfil.name + " was unable to be opted into! Resetting Exfil in " + 60 + " seconds");
    level utility::flag_clear("exfil_start");
    return;
  }

  level callback::callback("on_exfil_start", s_exfil);
  s_exfil.var_df00f5fbf4a6d195 = undefined;

  if(isDefined(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32)) {}

  if(function_9ee9db34a0643508(s_exfil)) {
    if(isDefined(level.var_61a016357f2fd8df)) {
      self thread[[level.var_61a016357f2fd8df]](s_exfil, var_5a5626a7d4b2feb);
    }
  } else {
    if(!isDefined(s_exfil.var_7d45d2a1e824842)) {
      s_exfil.var_7d45d2a1e824842 = "exfil_called_acknowledged";
    }

    s_exfil.var_957e9d25e3f9e03 thread utility::delaythread(3.5, &function_8a8a9be80ffa5dc3, s_exfil, s_exfil.var_7d45d2a1e824842);

    foreach(player in s_exfil.var_957e9d25e3f9e03) {
      player callback::callback("exfil_acknowledged");
    }
  }

  if(isDefined(level.var_fb10399bedcdcf90)) {
    level thread[[level.var_fb10399bedcdcf90]](s_exfil, var_5a5626a7d4b2feb);
    return;
  }

  function_1cda128151c81f5(s_exfil);
  s_exfil.var_42ada65a735fd2f3 = function_dd5b11260a2eefa4(s_exfil);

  if(!isDefined(s_exfil.var_42ada65a735fd2f3.angles)) {
    s_exfil.var_42ada65a735fd2f3.angles = (0, 0, 0);
  }

  s_exfil.var_42ada65a735fd2f3.var_7a3cef3763159f8d = 1;
  var_a20c5ebdd5cc04bd = function_37bc2d9766d00340(s_exfil);
  s_exfil.var_77be3669189a4fe3 = var_a20c5ebdd5cc04bd;

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    if(isalive(player) && player.sessionstate == "playing") {
      if(!function_9aa9df8577941cb0()) {
        player thread function_10f671fce7e68abb(var_a20c5ebdd5cc04bd, s_exfil);
      }

      player thread function_694296349dc659ae(s_exfil);
    }
  }

  level thread function_b1e8db6ed72919da(s_exfil, var_5a5626a7d4b2feb);
  level thread function_6614b185550eb862(s_exfil, var_5a5626a7d4b2feb);
  level thread function_d0e1a00f67a1df6c(s_exfil);

  if(!function_9aa9df8577941cb0()) {
    level thread exfil_timer(s_exfil, var_a20c5ebdd5cc04bd);
  }

  level thread function_24e77cd5c2b8e218(s_exfil);
}

function function_6f2931d07a5bbd24(s_exfil, var_a20c5ebdd5cc04bd) {
  if(s_exfil.var_df00f5fbf4a6d195) {
    println("<dev string:x3c6>");
    return;
  }

  level utility::flag_set("exfil_start");
  level.var_c7e360f994ad771b = s_exfil;
  s_exfil.var_7a3cef3763159f8d = 1;
  var_71d0d3e50df16349 = level.var_a347479bbc614700 ?? "REV_OB_EXFIL";

  if(isDefined(s_exfil.var_b0a60f3dd6dac61a)) {
    var_71d0d3e50df16349 = s_exfil.var_b0a60f3dd6dac61a;
  }

  s_exfil.var_ef4bbec27b8c2609 = activity_instance_common::createactivityinstance("REV_OB_EXFIL", var_71d0d3e50df16349);
  s_exfil.var_ef4bbec27b8c2609.s_exfil = s_exfil;
  s_exfil.var_957e9d25e3f9e03 = [];

  foreach(player in level.players) {
    if(isalive(player) && player.sessionstate == "playing" && !isDefined(player.s_exfil)) {
      if(isDefined(s_exfil.var_3545f678237ae533) && s_exfil[[s_exfil.var_3545f678237ae533]](player)) {
        continue;
      }

      player.s_exfil = s_exfil;
      s_exfil.var_957e9d25e3f9e03[s_exfil.var_957e9d25e3f9e03.size] = player;
      activity_participation::function_bc67362dace4370c(s_exfil.var_ef4bbec27b8c2609, player);

      if(!s_exfil.var_b571585ab43de0b1) {
        player hud_message::showsplash("cp_mp_exfil_inbound");
      }
    }
  }

  level callback::callback("on_exfil_start", s_exfil);
  s_exfil utility::ent_flag_set("player_reached_exfil");

  if(!isDefined(s_exfil.var_7d45d2a1e824842)) {
    s_exfil.var_7d45d2a1e824842 = "exfil_called_acknowledged";
  }

  s_exfil.var_957e9d25e3f9e03 thread utility::delaythread(3, &function_8a8a9be80ffa5dc3, s_exfil, s_exfil.var_7d45d2a1e824842);

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    player callback::callback("exfil_acknowledged");
  }

  function_1cda128151c81f5(s_exfil);

  if(s_exfil.var_957e9d25e3f9e03.size > 0) {
    s_exfil.var_42ada65a735fd2f3 = function_dd5b11260a2eefa4(s_exfil);
  } else {
    s_exfil.var_42ada65a735fd2f3 = utility::array_random(s_exfil.var_9af374cfc2dd171c);
  }

  if(!isDefined(s_exfil.var_42ada65a735fd2f3.angles)) {
    s_exfil.var_42ada65a735fd2f3.angles = (0, 0, 0);
  }

  s_exfil.var_42ada65a735fd2f3.var_7a3cef3763159f8d = 1;
  s_exfil.var_77be3669189a4fe3 = var_a20c5ebdd5cc04bd;

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    if(isalive(player) && player.sessionstate == "playing") {
      if(!function_9aa9df8577941cb0()) {
        player thread function_10f671fce7e68abb(var_a20c5ebdd5cc04bd, s_exfil);
      }

      player thread function_694296349dc659ae(s_exfil);
    }
  }

  level thread function_b1e8db6ed72919da(s_exfil, undefined);
  level thread function_6614b185550eb862(s_exfil, undefined);
  level thread function_d0e1a00f67a1df6c(s_exfil);

  if(function_9aa9df8577941cb0()) {
    level thread function_5833d05cc059944d(s_exfil);
    return;
  }

  level thread exfil_timer(s_exfil, var_a20c5ebdd5cc04bd);
}

function function_1cda128151c81f5(s_exfil) {
  if(isDefined(s_exfil.target2) && !issubstr(s_exfil.target2, "exit")) {
    s_exfil.var_5c885eaadf6ac2cb = utility::getStructArray(s_exfil.target2, "targetname");

    if(isDefined(s_exfil.var_607f52acce04a484)) {
      s_exfil.var_9af374cfc2dd171c = [s_exfil.var_5c885eaadf6ac2cb[s_exfil.var_607f52acce04a484]];
      s_exfil.var_607f52acce04a484 = undefined;
    } else {
      foreach(var_42ada65a735fd2f3 in s_exfil.var_5c885eaadf6ac2cb) {
        if(!var_42ada65a735fd2f3.var_7a3cef3763159f8d) {
          s_exfil.var_9af374cfc2dd171c = arraycombineunique(s_exfil.var_9af374cfc2dd171c, [var_42ada65a735fd2f3]);
        }
      }
    }

    return;
  }

  s_exfil.var_7f75e127c1f57499 = 1;
  s_exfil.var_9af374cfc2dd171c = [s_exfil];
}

function function_f62bb05ee8ef1c6a(var_ccf2201249025ac0) {
  var_77be3669189a4fe3 = var_ccf2201249025ac0.currentprogressvalue;
  level notify(#"hash_5a809c9aa58073b2", var_77be3669189a4fe3, self.s_exfil);
  self.s_exfil.var_77be3669189a4fe3 = int(var_77be3669189a4fe3);

  foreach(player in self.s_exfil.var_957e9d25e3f9e03) {
    if(isDefined(player)) {
      player notify(#"hash_5a809c9aa58073b2", var_77be3669189a4fe3);
    }
  }
}

function function_8e375512a9e2e406(s_exfil, var_5a5626a7d4b2feb) {
  if(isDefined(level.var_332b3043c5d5ba49)) {
    var_de83b0f21ea359d4 = level[[level.var_332b3043c5d5ba49]](s_exfil, var_5a5626a7d4b2feb);
    return var_de83b0f21ea359d4;
  }

  var_9dc00de0bc176b3c = var_5a5626a7d4b2feb squad_utility::getsquadmembers(undefined, 1);
  s_exfil.var_7db480c215b37745 = arraycombineunique([var_5a5626a7d4b2feb], var_9dc00de0bc176b3c);

  foreach(player in level.players) {
    if(!player function_fc901adb1952a733() && distance(var_5a5626a7d4b2feb.origin, player.origin) <= 5000) {
      player.var_28eba4283d3b4190 = 1;
      s_exfil.var_7db480c215b37745 = arraycombineunique(s_exfil.var_7db480c215b37745, [player]);
    }
  }

  utility::array_thread(s_exfil.var_7db480c215b37745, &hud_message::showsplash, "cp_mp_exfil_ready");
  callback::callback("on_exfil_player_available", s_exfil);
  wait 3;
  utility::array_thread(s_exfil.var_7db480c215b37745, &function_e63dd85ee14b6641, s_exfil, 10, var_5a5626a7d4b2feb);

  if(s_exfil.var_957e9d25e3f9e03.size < s_exfil.var_7db480c215b37745.size) {
    s_exfil utility::waittill_any_timeout(10, "exfil_opt_in_done");
  }

  s_exfil notify(#"exfil_opt_in_done");
  s_exfil.var_957e9d25e3f9e03 = function_5713d46873b29625(s_exfil.var_957e9d25e3f9e03);

  if(!s_exfil.var_b571585ab43de0b1) {
    utility::array_thread(s_exfil.var_957e9d25e3f9e03, &hud_message::showsplash, "cp_mp_exfil_inbound");
  }

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    activity_participation::function_bc67362dace4370c(s_exfil.var_ef4bbec27b8c2609, player);
  }

  return 1;
}

function function_8f558ac84185c259(var_f9073b9a68fe2fe) {
  if(isbot(self)) {
    wait 4;

    if(getdvarint(@ "hash_6e8b31590c83b6", 0)) {
      self.var_62c769ea7a03f7b8 = 1;
      return;
    }

    if(level.var_abdc09fe56c52fe9) {
      self.var_62c769ea7a03f7b8 = 1;
      return;
    }

    self.var_5918064de972f502 = 1;
    return;
  }

  self endon(#"disconnect");
  self notifyonplayercommand("exfil_vote_accept", "-actionslot 1");
  self notifyonplayercommand("exfil_vote_decline", "-actionslot 2");

  if(!self usinggamepad()) {
    self notifyonplayercommand("exfil_vote_accept", "accept_vote");
    self notifyonplayercommand("exfil_vote_decline", "decline_vote");
  }

  msg = utility::waittill_any_timeout(var_f9073b9a68fe2fe, "exfil_vote_accept", "exfil_vote_decline", "exfil_opt_in_done");

  if(isDefined(level.var_91493985819d703b)) {
    self[[level.var_91493985819d703b]](msg);
  }

  if(msg == "exfil_vote_accept") {
    self.var_62c769ea7a03f7b8 = 1;
  } else if(msg == "exfil_vote_decline") {
    self.var_5918064de972f502 = 1;
  }

  self notifyonplayercommandremove("exfil_vote_accept", "-actionslot 1");
  self notifyonplayercommandremove("exfil_vote_decline", "-actionslot 2");
  self notifyonplayercommandremove("exfil_vote_accept", "accept_vote");
  self notifyonplayercommandremove("exfil_vote_decline", "decline_vote");
}

function function_e63dd85ee14b6641(s_exfil, n_time, var_5a5626a7d4b2feb, var_adaf055e5d71bfbc) {
  var_f9073b9a68fe2fe = n_time ?? 10;
  self.var_28eba4283d3b4190 = 1;
  self.var_acedaa77d2012e44 = hud_util::createtimer("hudsmall", 1);
  self.var_acedaa77d2012e44.x = 0;
  self.var_acedaa77d2012e44.y = 0;

  if(self usinggamepad()) {
    self.var_acedaa77d2012e44.label = &"shared_hintstrings/exfil_opt_in";
  } else {
    self.var_acedaa77d2012e44.label = &"shared_hintstrings/exfil_opt_in_kbm";
  }

  self.var_acedaa77d2012e44.alignx = "center";
  self.var_acedaa77d2012e44.aligny = "middle";
  self.var_acedaa77d2012e44.horzalign = "center";
  self.var_acedaa77d2012e44.vertalign = "middle";
  self.var_acedaa77d2012e44.alpha = 1;
  self.var_acedaa77d2012e44.glowalpha = 0;
  self.var_acedaa77d2012e44.archived = 0;
  self.var_acedaa77d2012e44 settimer(var_f9073b9a68fe2fe);
  thread function_bddc18d9927a5938(s_exfil);
  thread function_8f558ac84185c259(var_f9073b9a68fe2fe);

  while(isalive(self) && var_f9073b9a68fe2fe >= 0) {
    if(self.var_62c769ea7a03f7b8 || var_5a5626a7d4b2feb == self || s_exfil.var_957e9d25e3f9e03.size >= var_adaf055e5d71bfbc) {
      self.s_exfil = s_exfil;
      s_exfil.var_957e9d25e3f9e03 = arraycombineunique(s_exfil.var_957e9d25e3f9e03, [self]);
      self.var_acedaa77d2012e44.label = &"shared_hintstrings/exfil_opt_in_waiting_for_other_players";

      if(s_exfil.var_957e9d25e3f9e03.size >= s_exfil.var_7db480c215b37745.size) {
        s_exfil notify(#"exfil_opt_in_done");
      }

      callback::callback("on_exfil_player_joined", s_exfil);
      self notify(#"exfil_opt_in_done");
      break;
    } else if(self.var_5918064de972f502) {
      s_exfil.var_7db480c215b37745 = arrayremove(s_exfil.var_7db480c215b37745, self);
      self.var_acedaa77d2012e44.label = &"shared_hintstrings/exfil_opt_in_waiting_for_other_players";

      if(s_exfil.var_957e9d25e3f9e03.size >= s_exfil.var_7db480c215b37745.size) {
        s_exfil notify(#"exfil_opt_in_done");
      }

      self notify(#"exfil_opt_in_done");
      break;
    }

    waitframe();
    var_f9073b9a68fe2fe -= level.framedurationseconds;
  }

  if(isDefined(self)) {
    self.var_28eba4283d3b4190 = undefined;
    self.var_62c769ea7a03f7b8 = undefined;
    self.var_5918064de972f502 = undefined;
  }
}

function private function_bddc18d9927a5938(s_exfil) {
  self endon(#"disconnect");
  s_exfil waittill(#"exfil_opt_in_done");

  if(isDefined(self.var_acedaa77d2012e44)) {
    self.var_acedaa77d2012e44 destroy();
  }
}

function function_dd5b11260a2eefa4(s_exfil) {
  if(isDefined(level.var_890cd8c298d2e74f)) {
    var_42ada65a735fd2f3 = [[level.var_890cd8c298d2e74f]](s_exfil);
    return var_42ada65a735fd2f3;
  }

  var_e7c4c8fc148fcf79 = [];
  var_f28ba4a9b84600a4 = [];
  v_pos = (0, 0, 0);

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    v_pos += player.origin;
  }

  v_pos /= s_exfil.var_957e9d25e3f9e03.size;
  var_42ada65a735fd2f3 = utility::get_array_of_farthest(v_pos, s_exfil.var_9af374cfc2dd171c)[0];

  if(!isDefined(var_42ada65a735fd2f3)) {
    var_42ada65a735fd2f3 = utility::array_random(s_exfil.var_9af374cfc2dd171c);
  }

  return var_42ada65a735fd2f3;
}

function on_ai_killed(params) {
  if(isDefined(level.var_c345d20c7156a1d4)) {
    self[[level.var_c345d20c7156a1d4]](params);
    return;
  }

  if(self.var_8fc9a42738beb960 && !isDefined(self.var_bd22ba6c600a23a3)) {
    attacker = params.eattacker;
    player_attacker = isPlayer(attacker) ? attacker : undefined;
    var_7aad6d75262d979 = 0;

    if(!isDefined(attacker)) {
      return;
    }

    if(isDefined(attacker.var_bd22ba6c600a23a3)) {
      var_7aad6d75262d979 = 1;
      player_attacker = attacker.var_bd22ba6c600a23a3;
    }

    if(attacker vehicle::is_vehicle() && !var_7aad6d75262d979) {
      player_attacker = params.eattacker.owner;
    }

    var_2854080ef988f697 = isPlayer(player_attacker) && player_attacker.var_3560f6b1ef954e6f && player_attacker.s_exfil == self.s_exfil;
    var_95ac3c08b4b8af25 = !var_2854080ef988f697 && attacker function_220801213cd3f346(self.s_exfil);

    if(var_2854080ef988f697 || self.nuked || var_95ac3c08b4b8af25) {
      println("<dev string:x400>");
      function_359d50476a775d10(self.s_exfil);
    }
  }
}

function function_5e3e0df18122335a(params) {
  level.var_c8ab615737888686 = function_5713d46873b29625(level.var_c8ab615737888686);

  foreach(var_4cd5258d174c1e23 in level.var_c8ab615737888686) {
    if(function_6c954b552067189f() && var_4cd5258d174c1e23 palfa_shared::function_2f4a28086a3dcef2(self.origin)) {
      if(isDefined(self.var_605d110f0fe59dbf) && params.idamage >= self.health) {
        self.var_a13bed1ac47e1b2c = 1;
        self[[self.var_605d110f0fe59dbf]]();
      }
    }
  }
}

function function_85632c549469dd91(params) {
  if(isDefined(self.s_exfil)) {
    if(isDefined(level.var_a0d7720b6da9b277)) {
      self[[level.var_a0d7720b6da9b277]](params);
      return;
    }

    println("<dev string:x400>");
    function_359d50476a775d10(self.s_exfil);
  }
}

function function_359d50476a775d10(s_exfil = level.var_c7e360f994ad771b) {
  if(!isDefined(s_exfil.var_79507aedd281f84d)) {
    return;
  }

  s_exfil.var_79507aedd281f84d = utility::array_removedead_or_dying(s_exfil.var_79507aedd281f84d);

  if(s_exfil.var_7e65fa96ffdb7243) {
    return;
  }

  s_exfil.var_ce318cb2d931ad92++;
}

function function_37bc2d9766d00340(s_exfil) {
  v_start = (0, 0, 0);
  a_players = s_exfil.var_957e9d25e3f9e03;

  foreach(player in a_players) {
    v_start += player.origin;
  }

  v_start /= a_players.size;
  var_b6081b1b6ba5e8b5 = distance2d(s_exfil.var_42ada65a735fd2f3.origin, v_start);
  var_5f2612b6db0b2aa8 = var_b6081b1b6ba5e8b5 / 10000;

  if(isDefined(level.var_d3b3ca406bfc1284) && isDefined([[level.var_d3b3ca406bfc1284]](s_exfil))) {
    var_66a9278cfbd84465 = [[level.var_d3b3ca406bfc1284]](s_exfil);
  } else if(isDefined(level.var_d52bb6769ac8f826)) {
    var_66a9278cfbd84465 = level.var_d52bb6769ac8f826;
  } else {
    var_66a9278cfbd84465 = max(var_5f2612b6db0b2aa8 * 120, 120) + 60 + max(-30, min(30, 3 * (level.var_7c3fc19ce533bb2a ?? 1)));
  }

  return int(min(600, var_66a9278cfbd84465));
}

function function_d0e1a00f67a1df6c(s_exfil) {
  s_exfil endon(#"exfil_complete_kill_count");
  s_exfil endon(#"exfil_complete_timeout");

  while(true) {
    var_b0a20743a736f324 = 1;

    foreach(player in s_exfil.var_957e9d25e3f9e03) {
      if(isalive(player) && player.sessionstate == "playing") {
        var_b0a20743a736f324 = 0;
        break;
      }
    }

    if(var_b0a20743a736f324) {
      s_exfil notify(#"exfil_players_dead");
      break;
    }

    wait 1;
  }
}

function function_82f71643e34041a8(s_exfil, n_speed, var_c3b47bc557abe0e9, var_f8a26e870f502d22) {
  if(!isDefined(self)) {
    return;
  }

  self endon(#"death");

  if(self.leaving) {
    return;
  }

  if(!isDefined(n_speed)) {
    n_speed = 25;
  }

  if(!isDefined(var_c3b47bc557abe0e9)) {
    var_c3b47bc557abe0e9 = 15;
  }

  if(!isDefined(var_f8a26e870f502d22)) {
    var_f8a26e870f502d22 = "air";
  }

  if(self issuspendedvehicle()) {
    self function_d1d474a56d8b9441();
  }

  self notify(#"leaving");
  self.leaving = 1;
  self clearlookatent();
  self.var_300686ebe3a78e39 = 1;
  function_2cb1277f20ee1f9f(s_exfil);
  function_e375225728c23ec9();
  vehicle_code::vehicle_disable_navobstacles();

  if(s_exfil.var_ef0af734c85a355b) {
    function_71799ce2c69ce5a9(s_exfil.name);
    s_exfil.var_ef0af734c85a355b = undefined;
  }

  var_3704fe12947ac796 = undefined;

  if(isDefined(s_exfil.var_42ada65a735fd2f3.target2)) {
    var_97e82b8099275fb3 = utility::getStructArray(s_exfil.var_42ada65a735fd2f3.target2, "targetname");
    var_3704fe12947ac796 = utility::array_random(var_97e82b8099275fb3);
  }

  if(isstruct(var_3704fe12947ac796)) {
    while(isstruct(var_3704fe12947ac796)) {
      var_44616205278e62f2 = var_3704fe12947ac796.origin;
      n_speed = var_3704fe12947ac796.script_speed ?? n_speed;
      var_c3b47bc557abe0e9 = var_3704fe12947ac796.script_accel ?? var_c3b47bc557abe0e9;
      var_df57360b619a3222 = var_3704fe12947ac796.script_decel ?? var_c3b47bc557abe0e9 / 2;
      self vehicle_setspeed(n_speed, var_c3b47bc557abe0e9, var_df57360b619a3222);
      function_1e41fd9b66088249(var_44616205278e62f2, 0);
      self waittill(#"goal");

      if(isDefined(var_3704fe12947ac796.target)) {
        var_97e82b8099275fb3 = utility::getStructArray(var_3704fe12947ac796.target, "targetname");
        var_3704fe12947ac796 = utility::array_random(var_97e82b8099275fb3);
        continue;
      }

      break;
    }
  } else {
    if(var_f8a26e870f502d22 == "air") {
      self vehicle_setspeed(n_speed, var_c3b47bc557abe0e9);
      var_44616205278e62f2 = self.origin + (0, 0, 2000);
    } else {
      self vehicle_setspeed(n_speed, var_c3b47bc557abe0e9);
      var_44616205278e62f2 = self.origin + anglesToForward((0, randomint(360), 0)) * 500;
    }

    function_1e41fd9b66088249(var_44616205278e62f2, 1);
    self waittill(#"goal");
    pathrandomness = 150;
    halfdistance = 25000;
    yaw = self.angles[1];
    direction = (0, yaw, 0);
    v_end = self.origin + anglesToForward(direction) * halfdistance;

    if(var_f8a26e870f502d22 == "air") {
      var_c3c5c097a0c01ceb = max(v_end[2], getdvarfloat(@ "hash_7f6b2729e5a85bb5", 6000));
      v_end = (v_end[0], v_end[1], var_c3c5c097a0c01ceb);
    }

    self vehicle_setspeed(n_speed * 3);
    function_1e41fd9b66088249(v_end, 0);
    thread function_4f2b50cdb23bab82();
    self waittill(#"goal");
  }

  self stoploopsound();

  if(isDefined(self.var_e4b941f49bb1c132)) {
    self.var_e4b941f49bb1c132 delete();
  }

  function_25ebbe6e8a21f6b8();
  function_67ecd0b2b982cff2(s_exfil, 1);
  s_exfil notify(#"exfil_vehicle_gone");
  self notify(#"exfil_vehicle_gone");
  thread function_1fa2bbb515a1f68d(s_exfil);
}

function private function_f52dfe60d5e51588(s_exfil, var_c8a48176196124e5, iterations, var_4f512af748d44c9c = 0, distance = 1000) {
  self endon(#"death");
  var_187448a86b914658 = s_exfil.var_79507aedd281f84d;
  var_187448a86b914658 = arraycombineunique(var_187448a86b914658, getaiarrayinradius(self.origin, distance));

  for(iteration = 0; iteration < iterations; iteration++) {
    foreach(ai in var_187448a86b914658) {
      if(isalive(ai) && ai.team != var_c8a48176196124e5) {
        groundent = ai getgroundentity();

        if(var_4f512af748d44c9c || isDefined(groundent) && self == ai getgroundentity()) {
          ai.var_a13bed1ac47e1b2c = 1;

          if(isDefined(ai.var_605d110f0fe59dbf)) {
            ai[[ai.var_605d110f0fe59dbf]]();
          }

          ai kill();
          wait 0.2;
        }
      }
    }

    wait 1;
  }
}

function function_2cb1277f20ee1f9f(s_exfil) {
  if(isarray(self.var_13ccca8001231cf8)) {
    self.var_1f8510e8c2dfcedb = 1;
    var_c8a48176196124e5 = "allies";

    if(isDefined(s_exfil)) {
      if(isDefined(s_exfil.var_5a5626a7d4b2feb)) {
        var_c8a48176196124e5 = s_exfil.var_5a5626a7d4b2feb.team;
      }

      function_f52dfe60d5e51588(s_exfil, var_c8a48176196124e5, 1);
    }

    waitframe();

    foreach(var_209312d19153b6c7 in self.var_13ccca8001231cf8) {
      destroynavlink(var_209312d19153b6c7);
      waitframe();
    }

    var_187448a86b914658 = getaiarrayinradius(self.origin, 1000);

    foreach(ai in var_187448a86b914658) {
      ai clearpath();
    }

    wait 0.2;
    self.var_13ccca8001231cf8 = undefined;

    if(isDefined(s_exfil)) {
      function_f52dfe60d5e51588(s_exfil, var_c8a48176196124e5, 2);
      wait 1;
      function_f52dfe60d5e51588(s_exfil, var_c8a48176196124e5, 1, 1, 300);
    }

    self.var_1f8510e8c2dfcedb = undefined;
  }
}

function function_6e11aeaf5898bc82() {
  if(isDefined(self.e_navmesh)) {
    self.e_navmesh dockmovingplatform(undefined);
    self.var_8fa710da66a36be0 = 1;
  }
}

function function_e375225728c23ec9(var_4388bca50f7359e8) {
  if(isDefined(self.e_navmesh) && self.var_8fa710da66a36be0) {
    var_69154c7d4892e00e = getdvarint(@ "hash_272475e1eed3e1d0", var_4388bca50f7359e8 ?? 0);
    self.e_navmesh undockmovingplatform(var_69154c7d4892e00e);
    self.var_8fa710da66a36be0 = undefined;
  }
}

function function_2880df3073531a72(var_e976814839225a7c) {
  if(!isarray(var_e976814839225a7c)) {
    return;
  }

  foreach(str_targetname in var_e976814839225a7c) {
    var_e8917c8d35cbf13c = getEntArray(str_targetname, #targetname);

    if(!isDefined(var_e8917c8d35cbf13c) || !(var_e8917c8d35cbf13c.size > 0)) {
      var_e8917c8d35cbf13c = utility::getStructArray(str_targetname, "targetname");
    }

    foreach(var_f20cd3d5429d96d4 in var_e8917c8d35cbf13c) {
      var_f20cd3d5429d96d4 notsolid();
      var_f20cd3d5429d96d4 hide();
    }
  }
}

function function_620e1a672ca793b1(var_e976814839225a7c) {
  if(!isarray(var_e976814839225a7c)) {
    return;
  }

  foreach(str_targetname in var_e976814839225a7c) {
    var_e8917c8d35cbf13c = getEntArray(str_targetname, #targetname);

    foreach(var_f20cd3d5429d96d4 in var_e8917c8d35cbf13c) {
      if(!isDefined(var_f20cd3d5429d96d4.var_4cd5258d174c1e23)) {
        return var_f20cd3d5429d96d4;
      }
    }
  }
}

function function_8ae9818165e25a9c(var_8d423848a1600df0) {
  if(!isDefined(var_8d423848a1600df0)) {
    return false;
  }

  self.var_8affbb79c07337fb = 0;

  if(!isDefined(self.e_navmesh)) {
    var_e976814839225a7c = var_8d423848a1600df0.var_e976814839225a7c ?? [];
    var_f20cd3d5429d96d4 = function_620e1a672ca793b1(var_e976814839225a7c);

    if(isDefined(var_f20cd3d5429d96d4)) {
      self.e_navmesh = var_f20cd3d5429d96d4;
      var_f20cd3d5429d96d4.var_4cd5258d174c1e23 = self;
      var_f20cd3d5429d96d4.origin = self.origin;
      var_f20cd3d5429d96d4.angles = self.angles;
      var_f20cd3d5429d96d4 show();
      var_f20cd3d5429d96d4 solid();
      var_731d5d106a9fdcbd = var_8d423848a1600df0.var_731d5d106a9fdcbd ?? "tag_origin";
      var_5576c1583c24ff1 = var_8d423848a1600df0.var_5576c1583c24ff1 ?? (0, 0, -6);
      var_94d8b3084a534b9a = var_8d423848a1600df0.var_94d8b3084a534b9a ?? (0, 0, 0);
      var_f20cd3d5429d96d4 linkTo(self, var_731d5d106a9fdcbd, var_5576c1583c24ff1, var_94d8b3084a534b9a);
    }
  }

  if(!isDefined(self.e_navmesh)) {
    return false;
  }

  function_6e11aeaf5898bc82();
  self.e_navmesh.moverdoesnotkill = 1;
  self.e_navmesh.carriabletype = 1;
  var_97a796626baef1fa = var_8d423848a1600df0.var_97a796626baef1fa ?? [];

  if(var_97a796626baef1fa.size > 0) {
    if(!isDefined(level.var_9d359c138a6842e8)) {
      level.var_9d359c138a6842e8 = 0;
    }

    level.var_9d359c138a6842e8 += 1;
    n_ent_num = level.var_9d359c138a6842e8;

    if(!isDefined(self.var_13ccca8001231cf8)) {
      self.var_13ccca8001231cf8 = [];
    }

    foreach(var_95c276585be52171 in var_97a796626baef1fa) {
      var_ee619f7676464495 = var_95c276585be52171.var_ee619f7676464495 ?? 1;
      var_7cebfd482b9a48 = var_95c276585be52171.var_8d4b54dcafc0783d;
      var_db71d9cb68c4e277 = var_95c276585be52171.var_25bd03382414a6be + "_" + n_ent_num;
      self.var_13ccca8001231cf8[self.var_13ccca8001231cf8.size] = var_db71d9cb68c4e277;

      if(isDefined(var_7cebfd482b9a48)) {
        createnavlink(var_db71d9cb68c4e277, var_95c276585be52171.var_f9caa0c7d20e7548, var_95c276585be52171.var_718f23a0cfe40159, var_7cebfd482b9a48);
      } else {
        createnavlink(var_db71d9cb68c4e277, var_95c276585be52171.var_f9caa0c7d20e7548, var_95c276585be52171.var_718f23a0cfe40159);
      }

      if(var_ee619f7676464495) {
        var_5e106570b5f047a9 = var_95c276585be52171.var_25bd03382414a6be + "_reverse_" + n_ent_num;
        self.var_13ccca8001231cf8[self.var_13ccca8001231cf8.size] = var_5e106570b5f047a9;

        if(isDefined(var_7cebfd482b9a48)) {
          createnavlink(var_5e106570b5f047a9, var_95c276585be52171.var_718f23a0cfe40159, var_95c276585be52171.var_f9caa0c7d20e7548, var_7cebfd482b9a48);
          continue;
        }

        createnavlink(var_5e106570b5f047a9, var_95c276585be52171.var_718f23a0cfe40159, var_95c276585be52171.var_f9caa0c7d20e7548);
      }
    }
  }

  return true;
}

function function_25ebbe6e8a21f6b8() {
  if(!isDefined(self.e_navmesh)) {
    return;
  }

  while(self.var_1f8510e8c2dfcedb) {
    waitframe();
  }

  self.e_navmesh unlink();
  function_e375225728c23ec9();
  self.e_navmesh.var_4cd5258d174c1e23 = undefined;
  self.e_navmesh notsolid();
  self.e_navmesh hide();
  self.e_navmesh.origin -= (0, 0, 500);
  self.e_navmesh = undefined;
  self.var_13ccca8001231cf8 = undefined;
}

function function_3fb34074bdaba690() {
  var_431d5984a74feb4e = self gettagangles("tag_turret_rear") + (0, 90, 0);
  var_73d7f50737850384 = self gettagorigin("tag_turret_rear") + anglesToForward(var_431d5984a74feb4e) * 100;
  var_ab14142200434b06 = var_73d7f50737850384 + anglesToForward(var_431d5984a74feb4e) * 30;
  var_d8fcdfe2320d6571 = self gettagangles("tag_turret_left");
  var_1910870c7fa5c2b3 = self gettagorigin("tag_turret_left") + anglesToForward(var_d8fcdfe2320d6571) * -20 + anglesToForward(var_431d5984a74feb4e) * 10;
  var_93d751c22a197159 = var_1910870c7fa5c2b3 + anglesToForward(var_d8fcdfe2320d6571) * 80;
  var_f9b3ffd73a9a51d2 = self gettagangles("tag_turret_right");
  var_21af407e9f644d3c = self gettagorigin("tag_turret_right") + anglesToForward(var_f9b3ffd73a9a51d2) * -20 + anglesToForward(var_431d5984a74feb4e) * 10;
  var_b3eaf1a2770dcf1e = var_21af407e9f644d3c + anglesToForward(var_f9b3ffd73a9a51d2) * 80 + anglesToForward(var_431d5984a74feb4e) * -10;
  var_6fe30893fbf9dd8c = var_73d7f50737850384 + (0, 0, 4) + anglesToForward(var_d8fcdfe2320d6571) * 20;
  var_132b5c76d04e9dce = var_ab14142200434b06 + anglesToForward(var_d8fcdfe2320d6571) * 20;
  var_2207a78fe9c62f9 = var_73d7f50737850384 + (0, 0, 4) + anglesToForward(var_f9b3ffd73a9a51d2) * 20;
  var_dcb90e9f9a7c223f = var_ab14142200434b06 + anglesToForward(var_f9b3ffd73a9a51d2) * 20;
  var_308d44558d62db11 = self gettagangles("wheel_rear_left");
  var_6000aea434929f97 = self gettagorigin("wheel_rear_left") + (0, 0, 100);
  var_693689844f21451d = self gettagorigin("wheel_rear_left") + anglestoleft(var_308d44558d62db11) * 70;
  var_19bb1f507cead068 = self gettagangles("wheel_rear_right");
  var_97e387091b419776 = self gettagorigin("wheel_rear_right") + (0, 0, 100);
  var_e8caa3227446e898 = self gettagorigin("wheel_rear_right") + anglestoright(var_19bb1f507cead068) * 70;
  var_bfc6c9851b2d34f = self gettagorigin("wheel_rear_left") + (0, 0, 100) + anglesToForward(var_308d44558d62db11) * 60;
  var_e54dc6fe612367d5 = self gettagorigin("wheel_rear_left") + anglesToForward(var_308d44558d62db11) * 140;
  var_64d5c898ecdac76a = self gettagorigin("wheel_rear_right") + (0, 0, 100) + anglesToForward(var_19bb1f507cead068) * 60;
  var_80e4b60192330ddc = self gettagorigin("wheel_rear_right") + anglesToForward(var_19bb1f507cead068) * 140;
  var_97a796626baef1fa = [];
  var_97a796626baef1fa[0] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_6fe30893fbf9dd8c, #var_f9caa0c7d20e7548: var_132b5c76d04e9dce, #var_25bd03382414a6be: "traverse_helicopter_rear_left"};
  var_97a796626baef1fa[1] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_2207a78fe9c62f9, #var_f9caa0c7d20e7548: var_dcb90e9f9a7c223f, #var_25bd03382414a6be: "traverse_helicopter_rear_right"};
  var_97a796626baef1fa[2] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_1910870c7fa5c2b3 + (0, 0, 4), #var_f9caa0c7d20e7548: var_93d751c22a197159, #var_25bd03382414a6be: "traverse_helicopter_left"};
  var_97a796626baef1fa[3] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_21af407e9f644d3c + (0, 0, 4), #var_f9caa0c7d20e7548: var_b3eaf1a2770dcf1e, #var_25bd03382414a6be: "traverse_helicopter_right"};
  var_97a796626baef1fa[4] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_6000aea434929f97, #var_f9caa0c7d20e7548: var_693689844f21451d, #var_25bd03382414a6be: "traverse_helicopter_wing_left"};
  var_97a796626baef1fa[5] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_97e387091b419776, #var_f9caa0c7d20e7548: var_e8caa3227446e898, #var_25bd03382414a6be: "traverse_helicopter_wing_right"};
  var_97a796626baef1fa[6] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_bfc6c9851b2d34f, #var_f9caa0c7d20e7548: var_e54dc6fe612367d5, #var_25bd03382414a6be: "traverse_helicopter_wing_front_left"};
  var_97a796626baef1fa[7] = {
    #var_ee619f7676464495: 1, #var_718f23a0cfe40159: var_64d5c898ecdac76a, #var_f9caa0c7d20e7548: var_80e4b60192330ddc, #var_25bd03382414a6be: "traverse_helicopter_wing_front_right"};
  return {
    #var_97a796626baef1fa: var_97a796626baef1fa, #var_94d8b3084a534b9a: (0, 0, 0), #var_5576c1583c24ff1: (0, 0, -6), #var_731d5d106a9fdcbd: "tag_origin", #var_e976814839225a7c: ["walkable_heli_navmesh"]
  };
}

function exfil_timer(s_exfil, var_a20c5ebdd5cc04bd, var_b6cb4a3a261aea93) {
  s_exfil notify(#"hash_d6879b0126d1e3b3");
  s_exfil endon(#"hash_d6879b0126d1e3b3");
  s_exfil.var_b09c68be26c84664 = 1;

  if(utility::issharedfuncdefined(#"exfil", #"hash_f31fd3cb1a652981")) {
    level thread utility::callsharedfunc(#"exfil", #"hash_f31fd3cb1a652981", s_exfil, var_a20c5ebdd5cc04bd);
  } else {
    if(isDefined(s_exfil.var_ef4bbec27b8c2609.progresstrackers["exfil_timer"])) {
      s_exfil.var_ef4bbec27b8c2609 namespace_45ef22ffd1bf8e55::function_3ff7386bdfd71aca("exfil_timer");
    }

    s_exfil.var_ef4bbec27b8c2609 namespace_45ef22ffd1bf8e55::function_61568a80767f1652("exfil_timer", var_a20c5ebdd5cc04bd, &function_f62bb05ee8ef1c6a);
  }

  str_result = s_exfil utility::waittill_any_timeout(var_a20c5ebdd5cc04bd, "exfil_timer_force_complete", "exfil_players_dead");
  s_exfil notify(#"exfil_complete_timeout");
  s_exfil utility::ent_flag_set("exfil_complete_timeout");
  level notify(#"hash_5a809c9aa58073b2", 0, s_exfil);
  level callback::callback("on_exfil_complete_timeout", s_exfil);

  if(isDefined(s_exfil.var_4cd5258d174c1e23.interact) && !function_6c954b552067189f()) {
    s_exfil.var_4cd5258d174c1e23.interact setusableenabled(0);
  }

  if(isDefined(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466)) {
    if(isDefined(s_exfil.var_4e22658e2bd48b82)) {
      s_exfil.var_4e22658e2bd48b82 notify(#"hash_f7cd46c8c96a184e");
    }

    objidpoolmanager::returnobjectiveid(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466);
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466 = undefined;
  }

  waitframe();
  activity_instance_common::endactivity(s_exfil.var_ef4bbec27b8c2609, 0);

  if(isDefined(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32)) {
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 setscriptablepartstate("cp_mp_exfil_icon", "disabled_icon");
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 setscriptablepartstate("cp_mp_exfil_smoke", "stop");
  }

  s_exfil.var_42ada65a735fd2f3.var_7a3cef3763159f8d = undefined;
  s_exfil.var_7a3cef3763159f8d = undefined;

  if(!function_9aa9df8577941cb0() || function_9aa9df8577941cb0() && !getdvarint(@ "hash_fa33eaab52d52fd3", 0)) {
    s_exfil.var_4cd5258d174c1e23 thread function_82f71643e34041a8(s_exfil);
    wait 1;
  }

  if(!function_9aa9df8577941cb0() && isent(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32)) {
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 delete();
  }

  if(!function_9aa9df8577941cb0()) {
    s_exfil.var_42ada65a735fd2f3 = undefined;
  }

  s_exfil.var_ef4bbec27b8c2609 = undefined;

  foreach(ai in s_exfil.var_79507aedd281f84d) {
    ai.s_exfil = undefined;
  }

  s_exfil.var_79507aedd281f84d = [];
  s_exfil.var_957e9d25e3f9e03 = function_5713d46873b29625(s_exfil.var_957e9d25e3f9e03);

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    player.var_79507aedd281f84d = [];

    if(isDefined(player.var_62d3cc4a7517a8b8)) {
      player.var_62d3cc4a7517a8b8 destroy();
    }

    if(function_9aa9df8577941cb0()) {
      player setclientomnvar("ui_match_start_countdown", -1);
      player setclientomnvar("ui_is_exfil_countdown", 0);
    }
  }

  function_67ecd0b2b982cff2(s_exfil);

  if(isDefined(level.var_34a9951ec909c526) && !isDefined(var_b6cb4a3a261aea93)) {
    var_b6cb4a3a261aea93 = [[level.var_34a9951ec909c526]]();
  }

  var_a30001e78fe9e2c0 = var_b6cb4a3a261aea93 ?? getdvarint(@ "hash_62412da41b8eaf67", 60);
  logstring("==CPMP Exfil: Exfil " + s_exfil.name + " will reset in " + var_a30001e78fe9e2c0 + " seconds!");
  level utility::delaythread(var_a30001e78fe9e2c0, &reset_exfil, s_exfil);
}

function function_10f671fce7e68abb(var_a20c5ebdd5cc04bd, s_exfil) {
  self notify(#"hash_9475df1611cd2699");
  self endon(#"hash_9475df1611cd2699");

  if(function_9aa9df8577941cb0()) {
    thread function_948c43ade1302b3d(s_exfil);
  }

  str_notify = s_exfil utility::waittill_any_timeout(var_a20c5ebdd5cc04bd, "exfil_complete_timeout", "exfil_players_dead");

  if(isalive(self) && str_notify != "exfil_players_dead" && (self.var_5cd415442d3a3551 || self.var_22bd8935826c4bc5)) {
    if(function_6c954b552067189f()) {
      if(self.var_22bd8935826c4bc5) {
        var_9dc00de0bc176b3c = squad_utility::getsquadmembers();

        foreach(var_8a958389218cbbb3 in var_9dc00de0bc176b3c) {
          if(!isalive(var_8a958389218cbbb3)) {
            break;
          }
        }

        if(isDefined(level.var_459b210b1257abae)) {
          if(![[level.var_459b210b1257abae]](var_9dc00de0bc176b3c)) {
            thread function_db6cd5f3b6a797da(s_exfil);
          }
        } else {
          thread function_db6cd5f3b6a797da(s_exfil);
        }

        params = spawnStruct();
        params.s_exfil = s_exfil;
        callback::callback("on_exfil_exiting_ao", params);
        s_exfil.var_4cd5258d174c1e23.interact function_508d7657b4bfef45(self);
      } else if(self.var_5cd415442d3a3551) {
        if(function_9aa9df8577941cb0()) {
          function_6b19f08acf7937ab(s_exfil);
        } else {
          s_exfil.var_4cd5258d174c1e23 thread function_185c01ffe37a9db7(self, 1);
        }
      }
    }
  } else {
    function_6b19f08acf7937ab(s_exfil);
  }

  if(str_notify == "timeout" || str_notify == "exfil_complete_timeout") {
    self notify(#"hash_5a809c9aa58073b2", 0);
  }

  if(isDefined(self)) {
    self.s_exfil = undefined;
    self.var_3560f6b1ef954e6f = undefined;
  }
}

function function_db6cd5f3b6a797da(s_exfil) {
  if(function_9ee9db34a0643508(s_exfil)) {
    return;
  }

  if(!s_exfil.var_55fa9c1357e6134b) {
    var_7cc0a866e78bfd81 = function_d2d1fbcc599547e5(s_exfil);

    if(var_7cc0a866e78bfd81.size) {
      thread utility::delaythread(7, &function_8a8a9be80ffa5dc3, s_exfil, "exfil_called_exiting_ao_zombies_inside");
      return;
    }

    thread utility::delaythread(7, &function_8a8a9be80ffa5dc3, s_exfil, "exfil_called_exiting_ao");
  }
}

function function_6b19f08acf7937ab(s_exfil) {
  if(!isDefined(self)) {
    return;
  }

  self endon(#"disconnect");

  if(!isDefined(s_exfil.var_8760cc6fcd476652)) {
    s_exfil.var_8760cc6fcd476652 = "exfil_called_timeout";
  }

  if(!function_9ee9db34a0643508(s_exfil)) {
    thread function_8a8a9be80ffa5dc3(s_exfil, s_exfil.var_8760cc6fcd476652);
  }

  if(function_9aa9df8577941cb0() && function_6c954b552067189f()) {
    s_exfil utility::waittill_any_timeout(15, "exfil_vehicle_gone");

    if(isDefined(s_exfil.var_4cd5258d174c1e23) && isDefined(s_exfil.var_4cd5258d174c1e23.playersinside[self.guid]) && isalive(self)) {
      self.var_bdeeca1e699ddbdb = 1;
      s_exfil.var_4cd5258d174c1e23.interact function_508d7657b4bfef45(self);
      return;
    }
  }

  if(!level.var_a4fc99047bac7beb) {
    thread hud_message::showsplash("cp_mp_exfil_failure");
  }

  callback::callback("on_exfil_player_failure", s_exfil);

  if(isDefined(s_exfil.var_ef4bbec27b8c2609)) {
    s_exfil.var_ef4bbec27b8c2609 activity_participation::function_61aa2b2879f2c0a2(s_exfil.var_ef4bbec27b8c2609, self);
  }
}

function function_aa8c7bf68451dd7b(s_exfil = level.var_c7e360f994ad771b) {
  if(!isDefined(s_exfil.var_ef4bbec27b8c2609)) {
    return;
  }

  var_bc61f1601422ce32 = 0;

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    if(isalive(player) && player.sessionstate == "playing" && player.var_3560f6b1ef954e6f) {
      var_bc61f1601422ce32 = 1;
      break;
    }
  }

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    if(s_exfil.var_7e65fa96ffdb7243) {
      if(utility::issharedfuncdefined(#"exfil", #"hash_879c50917e34912")) {
        player utility::callsharedfunc(#"exfil", #"hash_879c50917e34912", s_exfil);
      } else {
        s_exfil.var_ef4bbec27b8c2609 namespace_3192fb6d0258167::function_14b649cbfe7ea3c4("exfil_get_to_vehicle", [player]);
        s_exfil.var_ef4bbec27b8c2609 namespace_3192fb6d0258167::function_14b649cbfe7ea3c4("exfil_kills_remaining", [player]);

        if(!function_9aa9df8577941cb0()) {
          s_exfil.var_ef4bbec27b8c2609 namespace_3192fb6d0258167::function_cb4750c84882dd07("exfil_board_vehicle", [player]);
        }
      }

      continue;
    }

    if(player.var_3560f6b1ef954e6f || level.var_a28325c5a7af814e && var_bc61f1601422ce32) {
      if(utility::issharedfuncdefined(#"exfil", #"hash_727362151127a027")) {
        player utility::callsharedfunc(#"exfil", #"hash_727362151127a027", s_exfil);
      } else if(function_9aa9df8577941cb0()) {
        if(player.var_22bd8935826c4bc5) {}
      } else {
        s_exfil.var_ef4bbec27b8c2609 namespace_3192fb6d0258167::function_14b649cbfe7ea3c4("exfil_get_to_vehicle", [player]);
        s_exfil.var_ef4bbec27b8c2609 namespace_3192fb6d0258167::function_cb4750c84882dd07("exfil_kills_remaining", [player]);
      }

      continue;
    }

    if(!player.var_3560f6b1ef954e6f || level.var_a28325c5a7af814e && !var_bc61f1601422ce32) {
      if(utility::issharedfuncdefined(#"exfil", #"hash_c5693f391aa3429c")) {
        player utility::callsharedfunc(#"exfil", #"hash_c5693f391aa3429c", s_exfil);
        continue;
      }

      if(function_9aa9df8577941cb0()) {
        continue;
      }

      s_exfil.var_ef4bbec27b8c2609 namespace_3192fb6d0258167::function_14b649cbfe7ea3c4("exfil_kills_remaining", [player]);
      s_exfil.var_ef4bbec27b8c2609 namespace_3192fb6d0258167::function_cb4750c84882dd07("exfil_get_to_vehicle", [player]);
    }
  }
}

function function_694296349dc659ae(s_exfil = level.var_c7e360f994ad771b) {
  s_exfil endon(#"exfil_complete_kill_count");
  s_exfil endon(#"exfil_complete_timeout");
  self endon(#"disconnect");

  if(!isDefined(s_exfil.var_957e9d25e3f9e03)) {
    s_exfil.var_957e9d25e3f9e03 = [];
  }

  s_exfil.var_957e9d25e3f9e03 = arraycombineunique(s_exfil.var_957e9d25e3f9e03, [self]);
  waitframe();

  if(function_220801213cd3f346(s_exfil)) {
    self.var_3560f6b1ef954e6f = 1;
    s_exfil utility::ent_flag_set("player_reached_exfil");
  }

  function_aa8c7bf68451dd7b(s_exfil);

  while(true) {
    if(isDefined(s_exfil.var_42ada65a735fd2f3)) {
      var_377bd4abb127e9c1 = self.var_3560f6b1ef954e6f;

      if(self.var_3560f6b1ef954e6f && (!isalive(self) || !function_220801213cd3f346(s_exfil))) {
        self.var_3560f6b1ef954e6f = undefined;
        function_aa8c7bf68451dd7b(s_exfil);
      } else if(!self.var_3560f6b1ef954e6f && function_220801213cd3f346(s_exfil)) {
        self.var_3560f6b1ef954e6f = 1;
        s_exfil utility::ent_flag_set("player_reached_exfil");
        function_aa8c7bf68451dd7b(s_exfil);
      }

      if(!(var_377bd4abb127e9c1 === self.var_3560f6b1ef954e6f)) {
        level callback::callback(#"hash_8a9c77a2d77b7469", {
          #var_3560f6b1ef954e6f: self.var_3560f6b1ef954e6f, #s_exfil: s_exfil, #player: self
        });
      }
    }

    wait 0.5;
  }
}

function function_220801213cd3f346(s_exfil) {
  if(isDefined(level.var_7862f3f9948a7589)) {
    return [[level.var_7862f3f9948a7589]](s_exfil);
  } else if(isDefined(s_exfil.var_42ada65a735fd2f3)) {
    return (distancesquared(self.origin, s_exfil.var_42ada65a735fd2f3.origin) <= 3062500);
  }

  return 0;
}

function function_b1e8db6ed72919da(s_exfil, var_5a5626a7d4b2feb) {
  if(isDefined(level.var_b278ea7214c9362f)) {
    level thread[[level.var_b278ea7214c9362f]](s_exfil, var_5a5626a7d4b2feb);
    return;
  }

  function_c6e8f7e52eb8d799(s_exfil);
  s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 setscriptablepartstate("cp_mp_exfil_site", "standby");

  if(function_9ee9db34a0643508(s_exfil)) {
    level thread br_contract_manager::utilflare_shootflare(s_exfil.var_42ada65a735fd2f3.origin, "dmz_exfil", undefined, 1);
  } else {
    level thread br_contract_manager::utilflare_shootflare(s_exfil.var_42ada65a735fd2f3.origin, "dmz_exfil");
  }

  if(!function_9aa9df8577941cb0() && isent(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32)) {
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 makeunusable();
  }

  if(level.var_c4d360df2f5424a6 && !s_exfil.var_98b77b5122d0fb93) {
    var_c6883f07ae9a466 = objidpoolmanager::requestobjectiveid(1);
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466 = var_c6883f07ae9a466;
    objidpoolmanager::objective_add_objective(var_c6883f07ae9a466, "invisible", s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32.origin, "ui_icon_hud_exfil_chopper", "icon_small");

    if(isent(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32)) {
      objidpoolmanager::update_objective_onentity(var_c6883f07ae9a466, s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32);
    }

    objidpoolmanager::update_objective_setzoffset(var_c6883f07ae9a466, 40);
    objidpoolmanager::update_objective_setbackground(var_c6883f07ae9a466, 1);
    objective_setlabel(var_c6883f07ae9a466, &"shared_hintstrings/exfil");

    foreach(player in s_exfil.var_957e9d25e3f9e03) {
      objective_addclienttomask(var_c6883f07ae9a466, player);
      objective_showtoplayersinmask(var_c6883f07ae9a466);
    }
  }

  level thread function_cd2b4547ffe3217a(s_exfil, var_5a5626a7d4b2feb);
  s_exfil utility::ent_flag_wait("exfil_complete_kill_count");
}

function function_2cbf325d4a811e3f(s_exfil) {
  self endon(#"leaving");
  s_exfil endon(#"exfil_complete_timeout");
  self waittill(#"death");

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    if(isDefined(player)) {
      player.s_exfil = undefined;
      player.var_3560f6b1ef954e6f = undefined;
    }
  }

  if(s_exfil.var_b09c68be26c84664) {
    s_exfil notify(#"exfil_timer_force_complete");
  } else {
    level thread exfil_timer(s_exfil, 1, 1);
    s_exfil notify(#"exfil_timer_force_complete");
  }

  if(isDefined(self)) {
    function_2cb1277f20ee1f9f(s_exfil);
    function_1fa2bbb515a1f68d(s_exfil);
  }
}

function function_768405811aaaff19(n_time, v_destination) {
  n_speed = 30;

  if(n_time > 0) {
    var_f6858a2e1bd83142 = n_time / 3600;
    var_86518ac39603b8fd = distance(self.origin, v_destination) / 63360;
    n_speed = var_86518ac39603b8fd / var_f6858a2e1bd83142;
  }

  return n_speed;
}

function function_cd2b4547ffe3217a(s_exfil, var_5a5626a7d4b2feb, var_f8a26e870f502d22) {
  n_speed = 150;
  var_c3b47bc557abe0e9 = 15;
  var_6ac06bc3285f7d0b = s_exfil.var_42ada65a735fd2f3.origin;

  if(!isDefined(var_f8a26e870f502d22)) {
    var_f8a26e870f502d22 = "air";
  }

  var_daa1fdc7ce6215c4 = undefined;

  if(isDefined(s_exfil.var_42ada65a735fd2f3.target) && !s_exfil.var_7f75e127c1f57499) {
    var_40cb63f2f7e8f711 = utility::getStructArray(s_exfil.var_42ada65a735fd2f3.target, "targetname");
    var_daa1fdc7ce6215c4 = utility::array_random(var_40cb63f2f7e8f711);
  }

  if(isDefined(level.var_a347479bbc614700) && isDefined(s_exfil.targetname) && isDefined(utility::getStruct(s_exfil.targetname, "script_noteworthy"))) {
    var_daa1fdc7ce6215c4 = utility::getStruct(s_exfil.targetname, "script_noteworthy");
  }

  if(isstruct(var_daa1fdc7ce6215c4)) {
    var_d410b42626c93c63 = var_daa1fdc7ce6215c4.origin;
    s_exfil.var_f0f45281dce70607 = var_daa1fdc7ce6215c4.angles;
  } else {
    var_4c08500dbe3113d9 = level.mapcenter - var_6ac06bc3285f7d0b;
    var_4c08500dbe3113d9 = vectorNormalize((var_4c08500dbe3113d9[0], var_4c08500dbe3113d9[1], 0));
    var_d410b42626c93c63 = var_4c08500dbe3113d9 * -30000 + (0, 0, 1) * 1000 * 2 + (0, 0, var_6ac06bc3285f7d0b[2]);
  }

  s_exfil.var_4cd5258d174c1e23 = function_df602fc35b49af39(s_exfil, var_5a5626a7d4b2feb, var_d410b42626c93c63);
  s_exfil.var_4cd5258d174c1e23 thread function_2cbf325d4a811e3f(s_exfil);
  s_exfil.var_4cd5258d174c1e23 endon(#"death");
  s_exfil.var_4cd5258d174c1e23 endon(#"leaving");
  s_exfil.var_4cd5258d174c1e23 function_15170ad2ec72fe5f(1);
  var_f6858a2e1bd83142 = getdvarint(@ "hash_eb873c5e99093d11", 50);

  if(isDefined(level.var_3ab1eb83383f8760)) {
    var_f6858a2e1bd83142 = level.var_3ab1eb83383f8760;
  }

  n_speed = s_exfil.var_4cd5258d174c1e23 function_768405811aaaff19(var_f6858a2e1bd83142, var_6ac06bc3285f7d0b);

  if(n_speed <= 15) {
    n_speed = 15;
  }

  n_start_time = gettime();
  s_exfil.var_4cd5258d174c1e23 thread function_7770f37bce8f446(s_exfil);

  if(isstruct(var_daa1fdc7ce6215c4)) {
    while(isstruct(var_daa1fdc7ce6215c4)) {
      var_44616205278e62f2 = var_daa1fdc7ce6215c4.origin;
      var_4b5d1df478302e55 = var_daa1fdc7ce6215c4.script_speed ?? n_speed;
      var_c3b47bc557abe0e9 = var_daa1fdc7ce6215c4.script_accel ?? var_c3b47bc557abe0e9;
      var_df57360b619a3222 = var_daa1fdc7ce6215c4.script_decel ?? var_c3b47bc557abe0e9 / 2;
      s_exfil.var_4cd5258d174c1e23 vehicle_setspeed(var_4b5d1df478302e55, var_c3b47bc557abe0e9, var_df57360b619a3222);
      s_exfil.var_4cd5258d174c1e23 function_1e41fd9b66088249(var_44616205278e62f2, !isDefined(var_daa1fdc7ce6215c4.target));
      msg = s_exfil.var_4cd5258d174c1e23 utility::waittill_any_timeout(40, "goal");

      if(isDefined(var_daa1fdc7ce6215c4.target)) {
        var_40cb63f2f7e8f711 = utility::getStructArray(var_daa1fdc7ce6215c4.target, "targetname");
        var_daa1fdc7ce6215c4 = utility::array_random(var_40cb63f2f7e8f711);
        continue;
      }

      break;
    }
  }

  if(!isDefined(var_8e96f231b0fedb41)) {
    var_8e96f231b0fedb41 = 0;
  }

  if(isDefined(level.var_786872eda5caaa89)) {
    var_8e96f231b0fedb41 = level.var_786872eda5caaa89;
  }

  if(isDefined(level.var_a347479bbc614700) && isDefined(s_exfil.targetname) && isDefined(utility::getStruct(s_exfil.targetname + "_dest", "script_noteworthy"))) {
    s_exfil.var_a9b7feac10578ed = utility::getStruct(s_exfil.targetname + "_dest", "script_noteworthy");
    s_exfil.var_52bb832d79c4ff38 = s_exfil.var_a9b7feac10578ed.origin;
    var_5dca6b0dcc66e09f = s_exfil.var_52bb832d79c4ff38 + (0, 0, 1000);
  } else {
    var_5dca6b0dcc66e09f = var_6ac06bc3285f7d0b + (0, 0, 1000);
  }

  s_exfil.var_4cd5258d174c1e23 vehicle_setspeed(n_speed, var_c3b47bc557abe0e9);
  s_exfil.var_4cd5258d174c1e23 function_1e41fd9b66088249(var_5dca6b0dcc66e09f, 1);
  str_return = s_exfil.var_4cd5258d174c1e23 utility::waittill_any_timeout(var_f6858a2e1bd83142 + 15, "goal");

  if(str_return == "timeout") {
    s_exfil.var_4cd5258d174c1e23.origin = var_5dca6b0dcc66e09f;
  } else if(str_return == "goal") {
    s_exfil notify(#"hash_a282e71b6caba2");
  }

  var_77aa2a7c23d641d9 = utility::function_6f5d2e1f1ff70482(gettime() - n_start_time);

  iprintln("<dev string:x410>" + s_exfil.name + "<dev string:x426>" + var_77aa2a7c23d641d9 + "<dev string:x42d>");

  logstring("Exfil Helicopter at: " + s_exfil.name + " took " + var_77aa2a7c23d641d9 + " seconds to arrive");
  s_exfil.var_4cd5258d174c1e23 utility::delaythread(6, &function_15170ad2ec72fe5f, 0);

  if(function_9aa9df8577941cb0()) {
    s_exfil utility::ent_flag_wait("player_reached_exfil");
  } else {
    s_exfil utility::ent_flag_wait("exfil_complete_kill_count");
  }

  if(!s_exfil.var_cfaf4da7160f1198) {
    if(isDefined(level.var_e018ed766dd5f4c2)) {
      foreach(player in s_exfil.var_957e9d25e3f9e03) {
        if(![[level.var_e018ed766dd5f4c2]](player)) {
          player thread function_8a8a9be80ffa5dc3(s_exfil, "exfil_called_landing");
        }
      }
    } else {
      s_exfil.var_957e9d25e3f9e03 thread function_8a8a9be80ffa5dc3(s_exfil, "exfil_called_landing");
    }
  }

  if(isDefined(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32)) {
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 setscriptablepartstate("cp_mp_exfil_smoke", "dissipate");
  }

  var_b53ad4385926463e = s_exfil.var_4cd5258d174c1e23 tagexists("tag_ground") ? "tag_ground" : "tag_origin_static";

  if(!isDefined(var_b53ad4385926463e)) {
    var_b53ad4385926463e = "tag_origin";
  }

  if(function_6c954b552067189f()) {
    if(isDefined(level.var_a347479bbc614700) && isDefined(s_exfil.var_52bb832d79c4ff38)) {
      var_9d6e5d2495d70979 = s_exfil.var_52bb832d79c4ff38;
      var_b53ad4385926463e = "tag_origin";
    } else {
      var_25d35403ba37c439 = s_exfil.var_4cd5258d174c1e23 getboundshalfsize();
      var_6985b265ccf6e04f = getgroundposition(var_6ac06bc3285f7d0b + (0, 0, 8), max(var_25d35403ba37c439[0], var_25d35403ba37c439[1])) + (0, 0, 4);
      var_9d6e5d2495d70979 = var_6985b265ccf6e04f;
    }
  } else {
    if(!level.var_d2eb1794cd937603) {
      s_exfil.var_4cd5258d174c1e23.var_e4b941f49bb1c132 = utility::spawn_model("br_plunder_extraction_delivery_rope", s_exfil.var_4cd5258d174c1e23.origin, s_exfil.var_4cd5258d174c1e23.angles);
      s_exfil.var_4cd5258d174c1e23.var_e4b941f49bb1c132 linkTo(s_exfil.var_4cd5258d174c1e23, var_b53ad4385926463e, (0, 0, 0), (0, 0, 0));
    }

    var_9d6e5d2495d70979 = var_6ac06bc3285f7d0b + (0, 0, (1000 + var_8e96f231b0fedb41) / 3.25);
  }

  var_1b3b2d85fddefd10 = s_exfil.var_4cd5258d174c1e23 function_768405811aaaff19(getdvarfloat(@ "hash_346baccb7a031727", 7), var_9d6e5d2495d70979);
  s_exfil.var_4cd5258d174c1e23 vehicle_setspeed(var_1b3b2d85fddefd10, 2);
  var_726007568e783dfa = undefined;

  if(isDefined(level.var_a347479bbc614700) && isDefined(s_exfil.var_a9b7feac10578ed)) {
    s_exfil.var_4cd5258d174c1e23 function_1e41fd9b66088249(var_9d6e5d2495d70979, 1, s_exfil.var_a9b7feac10578ed.angles);
    var_726007568e783dfa = s_exfil.var_a9b7feac10578ed.angles[1];
  } else {
    s_exfil.var_4cd5258d174c1e23 function_1e41fd9b66088249(var_9d6e5d2495d70979, 1, s_exfil.var_42ada65a735fd2f3.angles);
    var_726007568e783dfa = s_exfil.var_42ada65a735fd2f3.angles[1];
  }

  var_25d35403ba37c439 = s_exfil.var_4cd5258d174c1e23 getboundshalfsize();
  n_radius = max(var_25d35403ba37c439[0], var_25d35403ba37c439[1]);

  if(function_6c954b552067189f()) {
    s_exfil.var_4cd5258d174c1e23.interact = s_exfil.var_4cd5258d174c1e23;
    s_exfil.var_4cd5258d174c1e23.interact.s_exfil = s_exfil;
    s_exfil.var_4cd5258d174c1e23 thread function_5961d70a23314f7b(var_b53ad4385926463e, var_9d6e5d2495d70979);

    while(true) {
      var_9922884e75fbc5d = s_exfil.var_4cd5258d174c1e23 gettagorigin(var_b53ad4385926463e);
      var_a99e157fc596dfdd = s_exfil.var_4cd5258d174c1e23 vehicle_getspeed();
      var_d98fb546147f7794 = s_exfil.var_4cd5258d174c1e23.angles[1] - var_726007568e783dfa;
      var_7b8e9eede5489a8 = var_9922884e75fbc5d[2] - var_9d6e5d2495d70979[2];

      if(abs(var_7b8e9eede5489a8) <= 4 || s_exfil.var_4cd5258d174c1e23.var_e7e03d4a1a5a6363) {
        break;
      }

      foreach(player in level.players) {
        if(function_9aa9df8577941cb0()) {
          continue;
        }

        if(isalive(player) && player.sessionstate == "playing" && distance(player.origin, var_9d6e5d2495d70979) < n_radius) {
          dir = vectorNormalize(var_9d6e5d2495d70979 - player.origin);
          vel = dir * -150;
          player setvelocity(vel);
        }
      }

      var_52f92a588de11a5f = getentarrayinradius("script_vehicle", #code_classname, var_9d6e5d2495d70979, n_radius, 1);

      foreach(vehicle in var_52f92a588de11a5f) {
        if(vehicle == s_exfil.var_4cd5258d174c1e23) {
          continue;
        }

        if(isalive(vehicle)) {
          if(vehicle istouching(s_exfil.var_4cd5258d174c1e23)) {
            vehicle_occupancy::eject_all_occupants(vehicle);
            vehicle dodamage(vehicle.health + 666, vehicle.origin);
          }
        }
      }

      var_187448a86b914658 = getaiarrayinradius(var_9d6e5d2495d70979, n_radius);

      foreach(ai in var_187448a86b914658) {
        if(isalive(ai) && ai istouching(s_exfil.var_4cd5258d174c1e23)) {
          ai kill();
        }
      }

      waitframe();
    }
  } else {
    if(!isDefined(level.var_cfe1d326c601b127)) {
      level.var_cfe1d326c601b127 = 100;
    }

    s_exfil.var_4cd5258d174c1e23.interact = interaction::register_interact(s_exfil.var_42ada65a735fd2f3.origin + (0, 0, 16), level.var_cfe1d326c601b127, &function_508d7657b4bfef45, &"shared_hintstrings/exfil_complete_use");
    s_exfil.var_4cd5258d174c1e23.interact.s_exfil = s_exfil;
    s_exfil.var_4cd5258d174c1e23.interact interaction::function_e4a4753e6eac02d7();
    s_exfil.var_4cd5258d174c1e23.interact setusepriority(-1, 1);
    msg = s_exfil.var_4cd5258d174c1e23 utility::waittill_any_timeout(10, "goal");
  }

  s_exfil.var_4cd5258d174c1e23 utility::ent_flag_set("landed");
  s_exfil notify(#"hash_ea62694722f4a74c");

  if(isDefined(s_exfil.var_4e22658e2bd48b82) && isDefined(s_exfil.var_4cd5258d174c1e23)) {
    if(!isDefined(s_exfil.var_4cd5258d174c1e23.index)) {
      s_exfil.var_4cd5258d174c1e23.index = s_exfil.var_4cd5258d174c1e23 getentitynumber();
    }

    calloutmarkerping::function_9bd4bf4f8fe74b16(s_exfil.var_4e22658e2bd48b82, s_exfil.var_4cd5258d174c1e23, undefined, (0, 0, 72));
  }

  if(!s_exfil.var_1baaa59325724d73) {
    s_exfil.var_957e9d25e3f9e03 thread function_8a8a9be80ffa5dc3(s_exfil, "exfil_called_touchdown");
  }

  if(s_exfil.var_4cd5258d174c1e23 vehicle::ishelicopter() && function_6c954b552067189f()) {
    s_exfil.var_4cd5258d174c1e23 sethoverparams(0, 0, 0);
    s_exfil.var_4cd5258d174c1e23 cleargoalyaw();
    s_exfil.var_4cd5258d174c1e23 settargetyaw(utility::flat_angle(s_exfil.var_4cd5258d174c1e23.angles)[1]);
  }

  s_exfil.var_4cd5258d174c1e23 vehicle_code::vehicle_remove_navobstacle();
  s_exfil.var_4cd5258d174c1e23.navobstacleid = createnavbadplacebyent(s_exfil.var_4cd5258d174c1e23);
  wait 0.5;
  s_exfil.var_4cd5258d174c1e23 vehicle_code::vehicle_remove_navobstacle();
  s_exfil.var_4cd5258d174c1e23.navobstacleid = createnavbadplacebyent(s_exfil.var_4cd5258d174c1e23);
  var_187448a86b914658 = getaiarrayinradius(var_9d6e5d2495d70979, n_radius);

  foreach(ai in var_187448a86b914658) {
    if(isalive(ai) && ai istouching(s_exfil.var_4cd5258d174c1e23)) {
      ai kill();
      waitframe();
    }
  }

  if(function_9aa9df8577941cb0() && getdvarint(@ "hash_46e4f95ef8ccb491", 0)) {
    waitframe();
    var_8d423848a1600df0 = s_exfil.var_4cd5258d174c1e23 function_3fb34074bdaba690();
    s_exfil.var_4cd5258d174c1e23 function_8ae9818165e25a9c(var_8d423848a1600df0);
  }

  s_exfil.var_4cd5258d174c1e23 thread function_d4a2f444abe3af13(s_exfil);
}

function function_7770f37bce8f446(s_exfil) {
  self endon(#"death");
  self endon(#"landed");

  while(isDefined(s_exfil.var_42ada65a735fd2f3) && !s_exfil.var_b11444efae37456f) {
    var_182b3b7ab7a7525b = distance(self.origin, s_exfil.var_42ada65a735fd2f3.origin) / 63360 / max(1, self vehicle_getspeed());
    var_182b3b7ab7a7525b *= 3600;

    if(var_182b3b7ab7a7525b <= 15) {
      s_exfil.var_957e9d25e3f9e03 thread function_8a8a9be80ffa5dc3(s_exfil, "exfil_called_15_out");
      return;
    }

    wait 1;
  }
}

function function_1e41fd9b66088249(v_pos, var_fce200b1865853f7, v_ang) {
  if(isstruct(v_pos)) {
    v_ang = v_pos.angles;
    v_pos = v_pos.origin;
  }

  if(self vehicle_isphysveh() && self hascomponent("p2p")) {
    self function_eb88c4e66edbc855("p2p", "brakeAtGoal", istrue(var_fce200b1865853f7));
    self function_eb88c4e66edbc855("p2p", "goalPoint", v_pos);

    if(isDefined(v_ang)) {
      self function_eb88c4e66edbc855("p2p", "goalAngles", (0, v_ang[1], 0));
    }

    return;
  }

  self setvehgoalpos(v_pos, var_fce200b1865853f7);

  if(isDefined(v_ang)) {
    self setgoalyaw(utility::flat_angle(v_ang)[1]);
    self settargetyaw(utility::flat_angle(v_ang)[1]);
  }
}

function function_4f2b50cdb23bab82() {
  self endon(#"goal");
  self endon(#"death");

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, normalspeed, ent, partenum);

    if(!(isDefined(ent) && isDefined(ent.classname)) || ent.classname == "worldspawn") {
      self notify(#"goal");
      return;
    }
  }
}

function function_5961d70a23314f7b(var_b53ad4385926463e, var_9d6e5d2495d70979) {
  self endon(#"death");
  self endon(#"landed");
  var_5acab23e15b3222b = self gettagorigin(var_b53ad4385926463e);
  var_331320e31b6e8f89 = 0;
  var_6baa813a3e35a54 = 20;
  var_f4769272a26c06dc = 0;

  while(true) {
    var_cb965ed3a14c3a55 = self gettagorigin(var_b53ad4385926463e);
    var_7b8e9eede5489a8 = var_cb965ed3a14c3a55[2] - var_9d6e5d2495d70979[2];

    if(distance(var_cb965ed3a14c3a55, var_5acab23e15b3222b) < 5) {
      var_331320e31b6e8f89 += 1;
    } else {
      var_5acab23e15b3222b = var_cb965ed3a14c3a55;
      var_331320e31b6e8f89 = 0;
    }

    if(abs(var_7b8e9eede5489a8) <= 200) {
      var_f4769272a26c06dc += 1;
    }

    if(var_331320e31b6e8f89 >= 5 || var_f4769272a26c06dc >= var_6baa813a3e35a54) {
      self.var_e7e03d4a1a5a6363 = 1;
      break;
    }

    wait 1;
  }
}

function function_1fa2bbb515a1f68d(s_exfil) {
  function_25ebbe6e8a21f6b8();

  if(isent(self.var_e4b941f49bb1c132)) {
    self.var_e4b941f49bb1c132 delete();
  }

  if(isarray(self.pilots)) {
    foreach(pilot in self.pilots) {
      if(isent(pilot)) {
        pilot delete();
      }
    }
  }

  foreach(player in level.players) {
    if(player.liveragdoll && palfa_shared::function_2f4a28086a3dcef2(player.origin)) {
      player setOrigin(s_exfil.origin + (0, 0, 4));
    }
  }

  level.var_c8ab615737888686 = arrayremove(level.var_c8ab615737888686, self);
  thread vehicle_tracking::delete_vehicle(self);
  vehicle_tracking::reserve_vehicle();
}

function function_d4a2f444abe3af13(s_exfil) {
  self endon(#"death");

  if(!function_9aa9df8577941cb0() || getdvarint(@ "hash_46e4f95ef8ccb491", 0)) {
    return;
  }

  var_25d35403ba37c439 = self getboundshalfsize();
  n_radius = max(var_25d35403ba37c439[0], var_25d35403ba37c439[1]);

  if(isDefined(s_exfil.var_5a5626a7d4b2feb)) {
    var_c8a48176196124e5 = s_exfil.var_5a5626a7d4b2feb.team;
  } else {
    var_c8a48176196124e5 = "allies";
  }

  while(true) {
    a_ai = function_d2d1fbcc599547e5(s_exfil);

    foreach(ai in a_ai) {
      ai kill();
      waitframe();
    }

    wait 1;
  }
}

function function_d2d1fbcc599547e5(s_exfil) {
  var_25d35403ba37c439 = self getboundshalfsize();
  n_radius = max(var_25d35403ba37c439[0], var_25d35403ba37c439[1]);

  if(isDefined(s_exfil.var_5a5626a7d4b2feb)) {
    var_c8a48176196124e5 = s_exfil.var_5a5626a7d4b2feb.team;
  } else {
    var_c8a48176196124e5 = "allies";
  }

  a_ai = getaiarrayinradius(self.origin, n_radius);
  var_7cc0a866e78bfd81 = [];

  foreach(ai in a_ai) {
    if(isalive(ai) && ai.team != var_c8a48176196124e5 && palfa_shared::function_2f4a28086a3dcef2(ai.origin)) {
      var_7cc0a866e78bfd81[var_7cc0a866e78bfd81.size] = ai;
    }
  }

  return var_7cc0a866e78bfd81;
}

function function_15170ad2ec72fe5f(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e) {
    if(self vehicle_isphysveh()) {
      self function_d2b8ee2e1275daaf(var_f1fbc291f2430b1e);
    } else {
      self notsolid();
    }

    return;
  }

  if(self vehicle_isphysveh()) {
    self function_d2b8ee2e1275daaf(var_f1fbc291f2430b1e);
    return;
  }

  self solid();
}

function function_df602fc35b49af39(s_exfil, var_5a5626a7d4b2feb, var_d410b42626c93c63) {
  if(function_6c954b552067189f()) {
    var_4cd5258d174c1e23 = function_920ea0c844c7e00d(s_exfil, var_5a5626a7d4b2feb, var_d410b42626c93c63);
    var_4cd5258d174c1e23.var_ce834c472e64bb2 = 1;
    var_4cd5258d174c1e23 function_773d3c80518533c4();
  } else {
    spawndata = spawnStruct();
    spawndata.origin = function_be4318402c9c1594(var_d410b42626c93c63);
    spawndata.angles = (0, 0, 0);
    spawndata.spawntype = "GAME_MODE";
    spawndata.var_305ce2bb6ec0993d = s_exfil.var_1469030464b194a6;
    spawndata.script_modelname = level.var_efa59ce269f371c8;
    spawndata.var_499a16b493ff31ed = 1;
    spawndata.triggerrecycle = 1;
    var_7b6bd2b9ec2e6495 = function_3e68f7962cd82ad3(s_exfil);
    var_944b42c82cee9a53 = var_7b6bd2b9ec2e6495.var_48ea3f48f1624ab3 ?? "veh9_palfa";
    var_ace202d0c6b9306a = 0;

    while(true) {
      var_4cd5258d174c1e23 = vehicle::spawn(var_944b42c82cee9a53, spawndata);

      if(isDefined(var_4cd5258d174c1e23)) {
        break;
      }

      var_ace202d0c6b9306a++;
      wait 1;
      var_4c08500dbe3113d9 = level.mapcenter - s_exfil.var_42ada65a735fd2f3.origin;
      var_4c08500dbe3113d9 = vectorNormalize((var_4c08500dbe3113d9[0], var_4c08500dbe3113d9[1], 0));
      var_86518ac39603b8fd = -30000 + var_ace202d0c6b9306a * 2000;
      spawndata.origin = var_4c08500dbe3113d9 * var_86518ac39603b8fd + (0, 0, 1) * 1000 * 2;

      if(var_ace202d0c6b9306a > 15) {
        spawndata.origin = s_exfil.var_42ada65a735fd2f3.origin + (0, 0, 1000);
      }
    }

    vehicle_interact::allow_use(var_4cd5258d174c1e23, 0);
  }

  var_4cd5258d174c1e23.s_exfil = s_exfil;
  var_4cd5258d174c1e23.godmode = 1;
  var_4cd5258d174c1e23 val::set("exfil", "vehicle_disallow_lockon", 1);
  var_4cd5258d174c1e23 vehicle_code::vehicle_disable_navobstacles();
  level.var_c8ab615737888686[level.var_c8ab615737888686.size] = var_4cd5258d174c1e23;

  if(utility::issharedfuncdefined(#"exfil", #"hash_4b0ec51fa4b05300")) {
    [[utility::getsharedfunc(#"exfil", #"hash_4b0ec51fa4b05300")]](var_4cd5258d174c1e23);
  }

  var_4cd5258d174c1e23 callback::callback("on_exfil_vehicle_spawned");
  return var_4cd5258d174c1e23;
}

function private function_920ea0c844c7e00d(s_exfil, var_5a5626a7d4b2feb, var_d410b42626c93c63) {
  spawndata = spawnStruct();
  spawndata.origin = function_be4318402c9c1594(var_d410b42626c93c63);

  if(isDefined(s_exfil.var_f0f45281dce70607)) {
    var_f0f45281dce70607 = s_exfil.var_f0f45281dce70607;
  } else {
    var_f0f45281dce70607 = (0, 0, 0);
  }

  spawndata.angles = var_f0f45281dce70607;
  spawndata.spawntype = "GAME_MODE";
  spawndata.var_305ce2bb6ec0993d = s_exfil.var_1469030464b194a6;
  spawndata.var_499a16b493ff31ed = 1;
  spawndata.triggerrecycle = 1;
  var_7b6bd2b9ec2e6495 = function_3e68f7962cd82ad3(s_exfil);
  spawndata.vehicletype = var_7b6bd2b9ec2e6495.var_48ea3f48f1624ab3 ?? "veh9_palfa";
  heli = undefined;
  var_ace202d0c6b9306a = 0;

  while(true) {
    vehicle_tracking::function_4f76f5b4541acef1();
    faildata = {};
    heli = vehicle::spawn(spawndata.vehicletype, spawndata, faildata);

    if(isDefined(heli)) {
      break;
    }

    var_ace202d0c6b9306a++;
    vehicle_tracking::reserve_vehicle();
    logstring("==CPMP Exfil: Walkable vehicle failed to spawn at " + spawndata.origin + " for exfil: " + s_exfil.name + ". Attempts: " + var_ace202d0c6b9306a + ". Reason: " + (faildata.fail ?? "unknown"));
    wait 0.5;

    if(var_ace202d0c6b9306a > 60) {
      spawndata.origin = s_exfil.var_42ada65a735fd2f3.origin + (0, 0, 1000);
      continue;
    }

    var_4c08500dbe3113d9 = s_exfil.var_42ada65a735fd2f3.origin - level.mapcenter;
    var_4c08500dbe3113d9 = vectorNormalize((var_4c08500dbe3113d9[0], var_4c08500dbe3113d9[1], 0));
    var_86518ac39603b8fd = -30000 + var_ace202d0c6b9306a * 500;
    spawndata.origin = var_4c08500dbe3113d9 * var_86518ac39603b8fd + (0, 0, 1) * 1000 * 2;

    iprintln("<dev string:x440>" + s_exfil.name + "<dev string:x45e>" + distance(spawndata.origin, s_exfil.var_42ada65a735fd2f3.origin) + "<dev string:x463>");
  }

  vehicle_interact::allow_use(heli, 0);
  heli vehicle_damage::set_can_damage(0);
  heli.callingteam = isDefined(var_5a5626a7d4b2feb) ? var_5a5626a7d4b2feb.team : undefined;
  heli.playersinside = [];
  heli.onstartriding = &function_9fc64d712269c3b8;
  heli.onendriding = &function_5447956cdd6d64d6;
  heli.unload_land_offset = 255;
  heli.var_19a36b17776e8e85 = 1;
  heli.var_24dfe30364488f30 = 1;
  return heli;
}

function function_773d3c80518533c4(var_e555084b18a3253a) {
  var_7a9514a516d8f9ef = ["body_sp_ally_pilot_western_vm_fullbody", "body_sp_ally_pilot_western_vm_fullbody"];
  var_e882642c5a8f5ac9 = ["iw9_mp_heli_palfa_seat_0_idle", "iw9_heli_palfa_seat_1_idle"];
  var_e95121c0e4dc8c10 = ["tag_seat_0", "tag_seat_1"];
  self.pilots = [];
  var_e555084b18a3253a = isDefined(var_e555084b18a3253a) ? min(var_e555084b18a3253a, var_e95121c0e4dc8c10.size) : var_e95121c0e4dc8c10.size;
  var_60028551cd6c9b70 = 0;

  foreach(i, var_40d811ae13304e9a in var_7a9514a516d8f9ef) {
    if(var_60028551cd6c9b70 >= var_e555084b18a3253a) {
      break;
    }

    var_90d8386c4be2a54c = function_1ed3863eb7edf534(i, var_e95121c0e4dc8c10[i], var_e882642c5a8f5ac9[i], var_40d811ae13304e9a);

    if(isDefined(var_90d8386c4be2a54c)) {
      self.pilots[self.pilots.size] = var_90d8386c4be2a54c;
      var_60028551cd6c9b70++;
    }
  }
}

function function_1ed3863eb7edf534(posindex, tag, animname, model, headmodel) {
  v_pos = self gettagorigin(tag);
  v_ang = self gettagangles(tag);

  if(!(isDefined(v_pos) && isDefined(v_ang))) {
    return;
  }

  var_90d8386c4be2a54c = utility::spawn_model(model, v_pos, v_ang);
  v_pos = var_90d8386c4be2a54c gettagorigin("j_spine4");
  v_ang = var_90d8386c4be2a54c gettagangles("j_spine4");
  var_90d8386c4be2a54c.linkedents = [];

  if(isDefined(headmodel)) {
    head = spawn("script_model", v_pos);
    head.angles = v_ang;
    head setModel(headmodel);
    head linkTo(var_90d8386c4be2a54c, "j_spine4");
    var_90d8386c4be2a54c.linkedents[var_90d8386c4be2a54c.linkedents.size] = head;
    var_90d8386c4be2a54c.head = head;
  }

  var_90d8386c4be2a54c linkTo(self);

  if(isDefined(animname)) {
    var_90d8386c4be2a54c scriptmodelplayanim(animname);
  }

  return var_90d8386c4be2a54c;
}

function function_9fc64d712269c3b8(player) {
  thread function_ed5ec55bb5b1e961(player);
}

function private function_ed5ec55bb5b1e961(player) {
  player notify(#"hash_50e6f4d741bee789");
  player endon(#"hash_50e6f4d741bee789");
  player endon(#"disconnect");
  player.var_22bd8935826c4bc5 = 1;
  player.var_a10f7b74f982f0f0 = self;

  if(!isDefined(self)) {
    return;
  }

  s_exfil = self.s_exfil ?? player.s_exfil;

  if(!isDefined(s_exfil)) {
    logstring("==CPMP Exfil: Exfil vehicle exists, but can't get actual Exfil struct!");
    return;
  }

  utility::ent_flag_wait("landed");
  s_exfil.var_957e9d25e3f9e03 = arraycombineunique(s_exfil.var_957e9d25e3f9e03, [player]);
  s_exfil.var_957e9d25e3f9e03 = function_46f9072493651dc9(s_exfil.var_957e9d25e3f9e03);
  self.playersinside = function_dd31ebe361ca1538(self.playersinside);

  if(!isDefined(self.playersinside[player.guid])) {
    self.playersinside[player.guid] = player;
    outofbounds::enableoobimmunity(player);
    function_aa8c7bf68451dd7b(s_exfil);

    if(!function_9aa9df8577941cb0()) {
      player function_aafd590d53fc6ba4(s_exfil);
    }
  }

  if(function_9aa9df8577941cb0()) {
    if(!isDefined(s_exfil.var_5a5626a7d4b2feb)) {
      return;
    }

    var_9dc00de0bc176b3c = s_exfil.var_5a5626a7d4b2feb squad_utility::getsquadmembers(undefined, 1);
    var_615aa88f55b0277d = 0;
    var_e48d899bc1566656 = 0;

    foreach(var_8a958389218cbbb3 in var_9dc00de0bc176b3c) {
      if(var_8a958389218cbbb3.var_22bd8935826c4bc5) {
        var_e48d899bc1566656++;
      }
    }

    if(var_e48d899bc1566656 == var_9dc00de0bc176b3c.size) {
      var_615aa88f55b0277d = 1;
    } else {
      var_615aa88f55b0277d = 0;

      if(var_e48d899bc1566656 >= var_9dc00de0bc176b3c.size / 2) {
        var_1852ba9fa0ffcf45 = [];
        var_7ca960c5e4835de7 = [];

        foreach(var_8a958389218cbbb3 in var_9dc00de0bc176b3c) {
          if(var_8a958389218cbbb3.var_22bd8935826c4bc5) {
            var_1852ba9fa0ffcf45[var_1852ba9fa0ffcf45.size] = var_8a958389218cbbb3;
            continue;
          }

          var_7ca960c5e4835de7[var_7ca960c5e4835de7.size] = var_8a958389218cbbb3;
        }

        if(s_exfil.var_77be3669189a4fe3 > 5) {
          var_1852ba9fa0ffcf45 thread function_8a8a9be80ffa5dc3(s_exfil, "exfil_called_missing");
        }
      }
    }

    if(var_615aa88f55b0277d && !s_exfil.var_693d6f7949691721) {
      s_exfil.var_693d6f7949691721 = 1;

      if(s_exfil.var_77be3669189a4fe3 > 5) {
        if(!getdvarint(@ "hash_fa33eaab52d52fd3", 0)) {
          level thread function_4103414ca5f4f486(s_exfil);
        }

        return;
      }

      if(!s_exfil.var_9ed2304bd5fb8457) {
        s_exfil.var_957e9d25e3f9e03 thread utility::delaythread(6, &function_8a8a9be80ffa5dc3, s_exfil, "exfil_called_lastsecond");
      }
    }

    return;
  }

  foreach(var_fdad01f653c861f0 in s_exfil.var_957e9d25e3f9e03) {
    if(!var_fdad01f653c861f0.var_22bd8935826c4bc5) {
      return;
    }
  }

  foreach(var_fdad01f653c861f0 in s_exfil.var_957e9d25e3f9e03) {
    self.interact function_508d7657b4bfef45(var_fdad01f653c861f0);
  }

  if(!self.leaving && !getdvarint(@ "hash_fa33eaab52d52fd3", 0)) {
    activity_instance_common::endactivity(s_exfil.var_ef4bbec27b8c2609, 1);
    thread function_82f71643e34041a8(s_exfil);
  }
}

function function_948c43ade1302b3d(s_exfil) {
  self notify(#"hash_2d3712df058bf14b");
  self endon(#"hash_2d3712df058bf14b");
  self endon(#"death_or_disconnect");
  self setclientomnvar("ui_is_exfil_countdown", 1);
  var_23367f342abe5aed = s_exfil.var_ad0db8ace639b9b6 ?? 35;

  while(true) {
    self waittill(#"hash_5a809c9aa58073b2", var_77be3669189a4fe3);

    if(var_77be3669189a4fe3 <= var_23367f342abe5aed) {
      var_77be3669189a4fe3 = int(var_77be3669189a4fe3);
      self setclientomnvar("ui_match_start_countdown", var_77be3669189a4fe3);
      self setclientomnvar("ui_is_exfil_countdown", 1);

      if(var_77be3669189a4fe3 <= 0) {
        self setclientomnvar("ui_match_start_countdown", -1);
        self setclientomnvar("ui_is_exfil_countdown", 0);
        break;
      }
    }
  }
}

function function_4103414ca5f4f486(s_exfil) {
  var_29e56745d0bfa799 = 5;

  if(isPlayer(s_exfil.var_5a5626a7d4b2feb)) {
    var_9dc00de0bc176b3c = s_exfil.var_5a5626a7d4b2feb squad_utility::getsquadmembers();

    foreach(player in s_exfil.var_957e9d25e3f9e03) {
      if(isPlayer(player) && !player.var_22bd8935826c4bc5 && !arraycontains(var_9dc00de0bc176b3c, player)) {
        var_29e56745d0bfa799 = 10;
        break;
      }
    }
  }

  if(!function_9ee9db34a0643508(s_exfil)) {
    s_exfil.var_957e9d25e3f9e03 thread function_8a8a9be80ffa5dc3(s_exfil, "exfil_called_shortcut");
  }

  if(isDefined(s_exfil.var_ef4bbec27b8c2609.progresstrackers["exfil_timer"])) {
    s_exfil.var_ef4bbec27b8c2609 namespace_45ef22ffd1bf8e55::function_3ff7386bdfd71aca("exfil_timer");
  }

  s_exfil.var_ef4bbec27b8c2609 namespace_45ef22ffd1bf8e55::function_61568a80767f1652("exfil_timer", int(var_29e56745d0bfa799), &function_f62bb05ee8ef1c6a);
  wait var_29e56745d0bfa799 - 1;
  s_exfil notify(#"exfil_timer_force_complete");
}

function function_5447956cdd6d64d6(player) {
  if(player isjumping() && palfa_shared::function_2f4a28086a3dcef2(player.origin)) {
    thread function_b01b5bdf6465be22(player);
    return;
  }

  player notify(#"hash_50e6f4d741bee789");
  self.playersinside[player.guid] = undefined;

  if(outofbounds::isoobimmune(player)) {
    outofbounds::disableoobimmunity(player);
  }

  s_exfil = self.interact.s_exfil;
  player.var_22bd8935826c4bc5 = undefined;
  player.var_a10f7b74f982f0f0 = undefined;

  if(player.var_4c1251d28c2b0dde) {
    player val::reset("exfil", "damage");
  }

  function_aa8c7bf68451dd7b(s_exfil);
}

function function_b01b5bdf6465be22(player) {
  self endon(#"death");
  player notify(#"hash_ef4e465328342d7c");
  player endon(#"disconnect");
  player endon(#"hash_ef4e465328342d7c");

  while(player isjumping()) {
    waitframe();
  }

  if(!palfa_shared::function_2f4a28086a3dcef2(player.origin)) {
    function_5447956cdd6d64d6(player);
  }
}

function function_185c01ffe37a9db7(player, var_ae610f690ccaf2a1) {
  self endon(#"death");

  if(function_9aa9df8577941cb0() && !var_ae610f690ccaf2a1 && !self.leaving) {
    return;
  }

  if((self.leaving || var_ae610f690ccaf2a1) && !player.var_22bd8935826c4bc5) {
    game_utility::fadetoblackforplayerkeepui(player, 1, 0.25);
    player setOrigin(self gettagorigin("tag_seat_7"));
    level thread game_utility::fadetoblackforplayerkeepui(player, 0, 0.25);
  }
}

function function_67ecd0b2b982cff2(s_exfil, var_94ec9441c059e871) {
  if(function_9aa9df8577941cb0() && function_6c954b552067189f() && isDefined(s_exfil.var_4cd5258d174c1e23)) {
    foreach(player in level.players) {
      if(isalive(player) && player.sessionstate == "playing" && (s_exfil.var_4cd5258d174c1e23 palfa_shared::function_2f4a28086a3dcef2(player.origin) || isDefined(s_exfil.var_4cd5258d174c1e23.playersinside[player.guid])) && !player.var_1f12c6803897a86d) {
        logstring("==CPMP Exfil: Attempting to fallback complete exfil for " + (player.name ?? "unknown") + " at exfil " + s_exfil.name);

        if(var_94ec9441c059e871) {
          player.var_bdeeca1e699ddbdb = 1;
        }

        player.s_exfil = s_exfil;
        s_exfil.var_4cd5258d174c1e23.interact function_508d7657b4bfef45(player);
      }
    }
  }
}

function function_508d7657b4bfef45(player) {
  if(!isPlayer(player) || player.var_1f12c6803897a86d || getdvarint(@ "hash_fa33eaab52d52fd3", 0)) {
    return;
  }

  s_exfil = self.s_exfil ?? player.s_exfil;
  player function_aafd590d53fc6ba4(s_exfil);
  player.var_1f12c6803897a86d = 1;

  if(!isDefined(player.s_exfil)) {
    player.s_exfil = s_exfil;
  }

  logstring("==CPMP Exfil: Start of exfil completion for " + (player.name ?? "unknown") + " at " + s_exfil.name);
  level notify(#"hash_5872f13e4be1c312");

  if(isDefined(level.var_9f0a7ee32653dd0a)) {
    self thread[[level.var_9f0a7ee32653dd0a]](player);
    return;
  }

  player iprintlnbold("<dev string:x46e>");
}

function function_aafd590d53fc6ba4(s_exfil) {
  if(self.var_5cd415442d3a3551 || getdvarint(@ "hash_fa33eaab52d52fd3", 0)) {
    return;
  }

  self.var_5cd415442d3a3551 = 1;

  if(!function_9aa9df8577941cb0()) {
    thread hud_message::showsplash("cp_mp_exfil_success");
  }

  thread exfil_board_vehicle(s_exfil);
  callback::callback("on_exfil_board_vehicle", s_exfil);

  if(isDefined(s_exfil.var_ef4bbec27b8c2609)) {
    s_exfil.var_ef4bbec27b8c2609 activity_participation::function_61aa2b2879f2c0a2(s_exfil.var_ef4bbec27b8c2609, self);
  }
}

function exfil_board_vehicle(s_exfil) {
  if(self.var_22bd8935826c4bc5 || s_exfil.var_9ee6eba1bf8d756b) {
    return;
  }

  self endon(#"disconnect");
  self.var_5147067c69d8c534 = utility::spawn_model("tag_origin", self.origin, self.angles);
  self lerpviewangleclamp(1, 0, 0, 45, 45, 45, 45, 1);
  self playerlinktodelta(self.var_5147067c69d8c534, "tag_origin", 1, 60, 60, 45, 45, 1);
  var_33077839ea2718ce = 11;

  for(i = 2; i <= var_33077839ea2718ce; i++) {
    var_55c6991531b023e0 = "tag_seat_" + i;

    if(!isDefined(s_exfil.var_4cd5258d174c1e23.var_d95a8bc2e3979f97)) {
      s_exfil.var_4cd5258d174c1e23.var_d95a8bc2e3979f97 = [];
    }

    if(!arraycontains(s_exfil.var_4cd5258d174c1e23.var_d95a8bc2e3979f97, var_55c6991531b023e0) && s_exfil.var_4cd5258d174c1e23 tagexists(var_55c6991531b023e0)) {
      s_exfil.var_4cd5258d174c1e23.var_d95a8bc2e3979f97[s_exfil.var_4cd5258d174c1e23.var_d95a8bc2e3979f97.size] = var_55c6991531b023e0;
      level game_utility::fadetoblackforplayerkeepui(self, 1, 0.5);
      self.var_5147067c69d8c534 linkTo(s_exfil.var_4cd5258d174c1e23, var_55c6991531b023e0, (0, 0, 20), (0, 0, 0));
      level thread game_utility::fadetoblackforplayerkeepui(self, 0, 0.5);
      self.var_22bd8935826c4bc5 = 1;
      break;
    }
  }
}

function function_6614b185550eb862(s_exfil = level.var_c7e360f994ad771b, var_5a5626a7d4b2feb) {
  s_exfil endon(#"exfil_complete_kill_count");
  s_exfil endon(#"exfil_complete_timeout");

  if(isDefined(level.var_2fa29f760fb6ace5)) {
    level thread[[level.var_2fa29f760fb6ace5]](s_exfil, var_5a5626a7d4b2feb);
    return;
  }

  var_ac07512145efb190 = s_exfil.var_957e9d25e3f9e03.size;

  switch (var_ac07512145efb190) {
    case 1:
      function_73335ef7f523fb05(35, s_exfil);
      break;
    case 2:
      function_73335ef7f523fb05(int(46.9), s_exfil);
      break;
    case 3:
      function_73335ef7f523fb05(int(59.5), s_exfil);
      break;
    case 4:
    default:
      function_73335ef7f523fb05(int(71.4), s_exfil);
      break;
  }

  var_6ac06bc3285f7d0b = s_exfil.var_42ada65a735fd2f3.origin;
  team = "team_two_hundred";
  var_47d3b1e37aa70fc = 60;
  s_exfil.var_e8874d05e088458f = int(min(var_47d3b1e37aa70fc / (s_exfil.var_957e9d25e3f9e03.size + 1), var_47d3b1e37aa70fc / 3));

  if(!function_9aa9df8577941cb0()) {
    s_exfil.var_ef4bbec27b8c2609 namespace_45ef22ffd1bf8e55::function_c3f4671492898d76("exfil_kills_remaining", function_7759b15fe5ee89e9(s_exfil), 0);
  }

  function_aa8c7bf68451dd7b(s_exfil);
  var_24d22403a845290 = undefined;

  if(isDefined(level.var_e3788ed969087ff7)) {
    var_24d22403a845290 = [[level.var_e3788ed969087ff7]](s_exfil, 1);
  }

  level thread function_da1a47c00c185ac2(s_exfil);

  if(!function_9aa9df8577941cb0()) {
    level thread function_91dd8cb89f4e9f18(s_exfil, 3, 1, 1);
  }

  if(isDefined(var_24d22403a845290)) {
    if(!function_9aa9df8577941cb0()) {
      level thread function_5833d05cc059944d(s_exfil);
    }

    if(!getdvarint(@ "hash_3d3a3936aa88a240", 0)) {
      return;
    }

    s_exfil.var_957e9d25e3f9e03 = function_5713d46873b29625(s_exfil.var_957e9d25e3f9e03);
    s_exfil.var_a5ab8da4cabaa148 = ai_spawn_director::spawn_request(var_24d22403a845290, s_exfil.origin, 10000, 1, 0);

    if(isDefined(s_exfil.var_a5ab8da4cabaa148)) {
      function_b417a9d813542c31(s_exfil.var_a5ab8da4cabaa148, s_exfil.var_957e9d25e3f9e03);
      ai_spawn_director::function_c99d360d62c49a9c(s_exfil.var_a5ab8da4cabaa148, &function_ac641e45d6b777af, s_exfil);
      ai_spawn_director::function_71b3c575c1426546(s_exfil.var_a5ab8da4cabaa148, &function_1a288714a30f1c44, s_exfil);
      ai_spawn_director::function_53289c032f506bb1(s_exfil.var_a5ab8da4cabaa148, &function_2328bf7ff3278360, s_exfil);

      foreach(player in s_exfil.var_957e9d25e3f9e03) {
        player.var_c81a58ce8a0e6720 = s_exfil.var_a5ab8da4cabaa148;
      }
    }

    return;
  }

  if(!getdvarint(@ "hash_3d3a3936aa88a240", 0)) {
    return;
  }

  while(true) {
    if(function_7c921bb325ee0536(s_exfil) < function_664072bb6ca45820(s_exfil)) {
      foreach(player in s_exfil.var_957e9d25e3f9e03) {
        if(isalive(player) && player.sessionstate == "playing" && !player::isinlaststand(player)) {
          player thread function_89f6921bb760337f(s_exfil, var_6ac06bc3285f7d0b, team, s_exfil.var_e8874d05e088458f);
        }
      }
    }

    wait randomfloatrange(5, 10);
  }
}

function function_91dd8cb89f4e9f18(s_exfil, var_980827fef2b7d72e = 5, var_9e0e61606161c332 = 0, var_e1de2059933c45b1 = 0) {
  s_exfil notify(#"hash_ec789cf5180710d3");
  s_exfil endon(#"hash_ec789cf5180710d3");
  s_exfil endon(#"exfil_complete_kill_count");
  s_exfil endon(#"exfil_complete_timeout");

  while(true) {
    var_e0059352e51fce23 = function_54bc4b828652edac(s_exfil);

    if(var_9e0e61606161c332) {
      var_e43f57ff7888228e = max(function_664072bb6ca45820(s_exfil), var_e0059352e51fce23.size);
    } else {
      var_e43f57ff7888228e = function_664072bb6ca45820(s_exfil);
    }

    if(var_e43f57ff7888228e > 0) {
      if(utility::issharedfuncdefined(#"exfil", #"hash_727362151127a027")) {
        foreach(player in s_exfil.var_957e9d25e3f9e03) {
          if(isDefined(player)) {
            player utility::callsharedfunc(#"exfil", #"hash_727362151127a027", s_exfil);
            continue;
          }

          s_exfil.var_957e9d25e3f9e03 = function_5713d46873b29625(s_exfil.var_957e9d25e3f9e03);
        }
      } else {
        s_exfil.var_ef4bbec27b8c2609 progress_tracker_container::function_c47bfeecd65c7559("exfil_kills_remaining", var_e43f57ff7888228e);
      }
    }

    if(function_664072bb6ca45820(s_exfil) <= 0 && (!var_9e0e61606161c332 || var_e0059352e51fce23.size <= var_980827fef2b7d72e) && (!var_e1de2059933c45b1 || !s_exfil utility::ent_flag("exfil_boss_alive"))) {
      break;
    }

    wait 0.25;
  }

  level thread function_f910f5c95b5f9a04(s_exfil);
}

function function_1a288714a30f1c44(requestid, userdata, agent, data) {
  s_exfil = userdata;

  if(!function_9aa9df8577941cb0()) {
    s_exfil.var_957e9d25e3f9e03 = function_5713d46873b29625(s_exfil.var_957e9d25e3f9e03);
    closest_player = utility::get_array_of_closest(agent.origin, s_exfil.var_957e9d25e3f9e03)[0];
    function_7ab1f22f29a03979(s_exfil, agent, closest_player);
  } else {
    agent.s_exfil = s_exfil;
    s_exfil.var_79507aedd281f84d[s_exfil.var_79507aedd281f84d.size] = agent;
  }

  agent callback::callback("on_exfil_ai_spawned");
}

function function_fc75727f9e1e4bd3(requestid, userdata, agent, data) {
  s_exfil = userdata;

  if(!function_9aa9df8577941cb0()) {
    s_exfil.var_957e9d25e3f9e03 = function_5713d46873b29625(s_exfil.var_957e9d25e3f9e03);
    closest_player = utility::get_array_of_closest(agent.origin, s_exfil.var_957e9d25e3f9e03)[0];
    function_7ab1f22f29a03979(s_exfil, agent, closest_player);
  } else {
    agent.s_exfil = s_exfil;
    s_exfil.var_79507aedd281f84d = arraycombineunique(s_exfil.var_79507aedd281f84d, [agent]);
  }

  agent callback::callback("on_exfil_ai_spawned");
}

function function_2328bf7ff3278360(requestid, userdata) {
  s_exfil = userdata;

  if(getdvarint(@ "hash_3d3a3936aa88a240", 0)) {
    if(s_exfil utility::ent_flag("exfil_complete_timeout") || !s_exfil.var_7a3cef3763159f8d) {
      if(getdvarint(@ "hash_729c0e8d0666b374", 1)) {
        function_764e610b8936abfa(requestid);
        function_a8c7910253bb1f28(requestid);
      }

      return true;
    }

    return false;
  }

  if(function_325d6fb86c92b4b7(s_exfil)) {
    function_764e610b8936abfa(requestid);
    return true;
  }

  var_cc6eb3f82d727a8 = function_7a4ffce9b1d0a25f(s_exfil);

  if(var_cc6eb3f82d727a8 >= s_exfil.var_957e9d25e3f9e03.size * 0.75 || !s_exfil.var_7a3cef3763159f8d) {
    function_764e610b8936abfa(requestid);
    return true;
  }

  if(isDefined(s_exfil.var_4cd5258d174c1e23) && s_exfil.var_4cd5258d174c1e23 utility::ent_flag("landed") || s_exfil utility::ent_flag("exfil_complete_kill_count") || s_exfil utility::ent_flag("exfil_complete_timeout") || !s_exfil.var_7a3cef3763159f8d) {
    s_exfil.var_a5ab8da4cabaa148 = undefined;
    function_764e610b8936abfa(requestid);
    return true;
  }

  return false;
}

function function_727172fa132571db(requestid, userdata) {
  s_exfil = userdata;

  if(function_9aa9df8577941cb0()) {
    if(isDefined(s_exfil.var_4cd5258d174c1e23) && s_exfil.var_4cd5258d174c1e23.leaving || s_exfil utility::ent_flag("exfil_complete_timeout")) {
      s_exfil.var_c81a58ce8a0e6720 = undefined;

      if(getdvarint(@ "hash_729c0e8d0666b374", 1)) {
        function_a8c7910253bb1f28(requestid);
      }

      return true;
    }
  } else {
    if(function_664072bb6ca45820(s_exfil) <= 0) {
      s_exfil.var_c81a58ce8a0e6720 = undefined;

      if(getdvarint(@ "hash_729c0e8d0666b374", 1)) {
        function_a8c7910253bb1f28(requestid);
      }

      return true;
    }

    if(s_exfil utility::ent_flag("exfil_complete_kill_count") || s_exfil utility::ent_flag("exfil_complete_timeout") || !s_exfil.var_7a3cef3763159f8d) {
      s_exfil.var_c81a58ce8a0e6720 = undefined;

      if(getdvarint(@ "hash_729c0e8d0666b374", 1)) {
        function_a8c7910253bb1f28(requestid);
      }

      return true;
    }
  }

  return false;
}

function function_ac641e45d6b777af(requestid, userdata) {
  s_exfil = userdata;
  function_f06942fe55b334a8(s_exfil, requestid);

  if(getdvarint(@ "hash_3d3a3936aa88a240", 0)) {
    return !s_exfil utility::ent_flag("exfil_complete_timeout");
  }

  if(function_664072bb6ca45820(s_exfil) <= 0) {
    return false;
  }

  var_cc6eb3f82d727a8 = function_7a4ffce9b1d0a25f(s_exfil);

  if(var_cc6eb3f82d727a8 >= s_exfil.var_957e9d25e3f9e03.size * 0.5 || !s_exfil.var_7a3cef3763159f8d) {
    return false;
  }

  return true;
}

function function_7115188ee745d86a(requestid, userdata) {
  s_exfil = userdata;
  function_f06942fe55b334a8(s_exfil, requestid);

  if(function_9aa9df8577941cb0()) {
    if(gettime() - s_exfil.var_68017b70267b7bb8 > 30000 && !s_exfil.var_7a3cef3763159f8d) {
      return false;
    }
  } else if(function_664072bb6ca45820(s_exfil) <= 0) {
    return false;
  }

  return true;
}

function function_f06942fe55b334a8(s_exfil, requestid) {
  if(isDefined(s_exfil) && isarray(s_exfil.var_79507aedd281f84d)) {
    var_7d661e4f3393538f = 0;
    var_e0cbe19de521e663 = 0;
    s_exfil.var_79507aedd281f84d = utility::array_removedead_or_dying(s_exfil.var_79507aedd281f84d);

    foreach(ai in s_exfil.var_79507aedd281f84d) {
      if(isDefined(ai.aicategory)) {
        switch (ai.aicategory) {
          case #"hash_8c089e813083e510":
            var_7d661e4f3393538f++;
            break;
          case #"hash_7b0e2f2ed84f34":
            var_e0cbe19de521e663++;
            break;
        }
      }
    }

    if(var_7d661e4f3393538f >= s_exfil.var_cef5eb6c7161e00) {
      function_1a9d724a960fa19d(requestid, "exfil_bucket_zombie_special", 0);
    } else {
      function_1a9d724a960fa19d(requestid, "exfil_bucket_zombie_special", 1);
    }

    if(var_e0cbe19de521e663 >= s_exfil.var_c804e2b28c4fce40) {
      function_1a9d724a960fa19d(requestid, "exfil_bucket_zombie_elite", 0);
      return;
    }

    function_1a9d724a960fa19d(requestid, "exfil_bucket_zombie_elite", 1);
  }
}

function function_5833d05cc059944d(s_exfil) {
  s_exfil notify(#"hash_3e09930918537ad3");
  s_exfil endon(#"hash_3e09930918537ad3");
  s_exfil endon(#"exfil_complete_kill_count");
  s_exfil endon(#"exfil_complete_timeout");
  s_exfil.var_68017b70267b7bb8 = gettime();

  if(function_9aa9df8577941cb0()) {
    s_exfil utility::ent_flag_wait("player_reached_exfil");
    function_6f4ed4ebe04c84d6(s_exfil);
    level thread function_1212be9666e7e530(s_exfil);
    return;
  }

  s_exfil utility::ent_flag_wait("player_reached_exfil");
  function_6f4ed4ebe04c84d6(s_exfil);
}

function function_6f4ed4ebe04c84d6(s_exfil) {
  if(function_9ee9db34a0643508(s_exfil)) {
    return;
  }

  var_24d22403a845290 = undefined;

  if(isDefined(level.var_e3788ed969087ff7)) {
    var_24d22403a845290 = [[level.var_e3788ed969087ff7]](s_exfil, 0);
  }

  if(isDefined(var_24d22403a845290)) {
    s_exfil.var_c81a58ce8a0e6720 = ai_spawn_director::spawn_request(var_24d22403a845290, s_exfil.var_42ada65a735fd2f3.origin, 1500, 1, 0);

    if(isDefined(s_exfil.var_c81a58ce8a0e6720)) {
      if(getdvarint(@ "hash_faf56f135b3692d6", 0)) {
        s_exfil.var_ef0af734c85a355b = 1;
        function_1c4c7ef874191be2(s_exfil.name, s_exfil.origin, 1500, 1);
      }

      ai_spawn_director::function_c99d360d62c49a9c(s_exfil.var_c81a58ce8a0e6720, &function_7115188ee745d86a, s_exfil);
      ai_spawn_director::function_71b3c575c1426546(s_exfil.var_c81a58ce8a0e6720, &function_fc75727f9e1e4bd3, s_exfil);
      ai_spawn_director::function_53289c032f506bb1(s_exfil.var_c81a58ce8a0e6720, &function_727172fa132571db, s_exfil);
    }
  }
}

function function_e950f413292ddc8d(var_6ac06bc3285f7d0b) {
  var_e42f2fa7368bc5c1 = 1500;
  var_2266071f7b8d19db = self.origin;

  if(self.var_3560f6b1ef954e6f) {
    var_2266071f7b8d19db = var_6ac06bc3285f7d0b;
  } else {
    var_9767041b549a5f17 = function_2ce315fa468b9f14();
    v_dir = vectorNormalize(var_6ac06bc3285f7d0b - self.origin);
    var_2266071f7b8d19db = self.origin + v_dir * var_e42f2fa7368bc5c1;
  }

  min = 0;
  max = 250;

  while(true) {
    random_x = randomfloatrange(min, max) * (utility::cointoss() ? 1 : -1);
    random_y = randomfloatrange(min, max) * (utility::cointoss() ? 1 : -1);
    var_2266071f7b8d19db = getclosestpointonnavmesh(var_2266071f7b8d19db + (random_x, random_y, 0));

    if(isDefined(var_2266071f7b8d19db)) {
      break;
    }

    waitframe();
  }

  return var_2266071f7b8d19db;
}

function function_2ce315fa468b9f14() {
  velocity = self getvelocity();
  var_a58b9f66285b1c55 = 7;
  return velocity * var_a58b9f66285b1c55;
}

function function_7a4ffce9b1d0a25f(s_exfil) {
  var_cc6eb3f82d727a8 = 0;

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    if(player.var_3560f6b1ef954e6f) {
      var_cc6eb3f82d727a8++;
    }
  }

  return var_cc6eb3f82d727a8;
}

function function_89f6921bb760337f(s_exfil, var_6ac06bc3285f7d0b, var_d9ae8d38fd3d24d2, var_e8874d05e088458f) {
  self notify(#"hash_c26c386414e7e572");
  self endon(#"death");
  self endon(#"hash_c26c386414e7e572");
  s_exfil endon(#"exfil_complete_kill_count");
  s_exfil endon(#"exfil_complete_timeout");

  if(!isDefined(self.var_79507aedd281f84d)) {
    self.var_79507aedd281f84d = [];
  }

  self.var_79507aedd281f84d = utility::array_removedead_or_dying(self.var_79507aedd281f84d);

  while(self.var_79507aedd281f84d.size < var_e8874d05e088458f) {
    if(function_325d6fb86c92b4b7(s_exfil) && function_7c921bb325ee0536(s_exfil) >= function_664072bb6ca45820(s_exfil)) {
      waitframe();
      continue;
    }

    var_2266071f7b8d19db = function_e950f413292ddc8d(var_6ac06bc3285f7d0b);

    if(!isDefined(var_2266071f7b8d19db)) {
      waitframe();
      continue;
    }

    aitype = undefined;

    if(isDefined(level.var_9b826d9aa08bb857)) {
      aitype = [[level.var_9b826d9aa08bb857]]();
    } else if(getaitypecount() > 0) {
      aitype = utility::array_random(getarraykeys(getaitypenames()));
    }

    aitype = getDvar(@ "hash_5254c3fbd200d7ee", aitype);

    if(!isDefined(aitype) || aitype == "") {
      println("<dev string:x485>");
      return;
    }

    agent = mp_agent::spawnnewagentaitype(aitype, var_2266071f7b8d19db, (0, 0, 0), var_d9ae8d38fd3d24d2);

    if(isDefined(agent)) {
      function_7ab1f22f29a03979(s_exfil, agent, self);
      agent callback::callback("on_exfil_ai_spawned");
    }

    waitframe();
  }
}

function function_7ab1f22f29a03979(s_exfil = level.var_c7e360f994ad771b, ai, player, var_b6d67574188077e5) {
  ai.s_exfil = s_exfil;
  s_exfil.var_79507aedd281f84d[s_exfil.var_79507aedd281f84d.size] = ai;
  s_exfil.var_79507aedd281f84d = utility::array_removedead_or_dying(s_exfil.var_79507aedd281f84d);

  if(ai function_220801213cd3f346(s_exfil) || var_b6d67574188077e5) {
    ai function_f35054d6fe1fb8e(s_exfil);
  }

  if(isPlayer(player)) {
    if(!isDefined(player.var_79507aedd281f84d)) {
      player.var_79507aedd281f84d = [];
    }

    player.var_79507aedd281f84d[player.var_79507aedd281f84d.size] = ai;
    player.var_79507aedd281f84d = utility::array_removedead_or_dying(player.var_79507aedd281f84d);
    ai.var_d67b0672ab8c1f3a = player;
  }
}

function function_376be1634c46bac2(s_exfil) {
  var_a677c6c89d4a4ba1 = [];

  foreach(ai in s_exfil.var_79507aedd281f84d) {
    if((ai function_220801213cd3f346(s_exfil) || ai.var_8fc9a42738beb960) && !ai.ignore_enemy_count) {
      var_a677c6c89d4a4ba1[var_a677c6c89d4a4ba1.size] = ai;
    }
  }

  return var_a677c6c89d4a4ba1;
}

function function_f35054d6fe1fb8e(s_exfil) {
  if(!self.var_8fc9a42738beb960) {
    self.var_8fc9a42738beb960 = 1;
    s_exfil.var_bca9cc9d4e28fff5++;
  }
}

function function_f910f5c95b5f9a04(s_exfil) {
  s_exfil.var_7e65fa96ffdb7243 = 1;
  s_exfil utility::ent_flag_set("exfil_complete_kill_count");

  if(utility::issharedfuncdefined(#"exfil", #"hash_727362151127a027")) {
    foreach(player in s_exfil.var_957e9d25e3f9e03) {
      player utility::callsharedfunc(#"exfil", #"hash_727362151127a027", s_exfil);
    }
  } else {
    s_exfil.var_ef4bbec27b8c2609 progress_tracker_container::function_c47bfeecd65c7559("exfil_kills_remaining", 0);
  }

  level callback::callback("on_exfil_complete_kill_count", s_exfil);
  function_aa8c7bf68451dd7b(s_exfil);
}

function reset_exfil(s_exfil) {
  if(s_exfil.var_5a3f452b4dcd9add) {
    logstring("==CPMP Exfil: Exfil " + s_exfil.name + " has resetting disabled");
    return;
  }

  logstring("==CPMP Exfil: Exfil " + s_exfil.name + " is resetting");
  s_exfil utility::ent_flag_clear("exfil_complete_kill_count");
  s_exfil utility::ent_flag_clear("exfil_complete_timeout");
  s_exfil utility::ent_flag_clear("player_reached_exfil");
  calloutmarkerping::function_ab4e5514677fba94(s_exfil.var_4e22658e2bd48b82);

  if(isDefined(s_exfil.var_42ada65a735fd2f3)) {
    s_exfil.var_42ada65a735fd2f3.var_7a3cef3763159f8d = undefined;
    s_exfil.var_42ada65a735fd2f3 = undefined;
  }

  s_exfil.var_7db480c215b37745 = [];
  s_exfil.var_957e9d25e3f9e03 = [];
  s_exfil.var_79507aedd281f84d = [];
  s_exfil.var_9af374cfc2dd171c = [];
  s_exfil.var_ce318cb2d931ad92 = 0;
  s_exfil.var_bca9cc9d4e28fff5 = 0;
  s_exfil.var_86828435af3dd26f = undefined;
  s_exfil.var_7e65fa96ffdb7243 = undefined;
  s_exfil.var_693d6f7949691721 = undefined;
  s_exfil.var_b09c68be26c84664 = undefined;
  s_exfil.var_7a3cef3763159f8d = undefined;
  function_73335ef7f523fb05(0, s_exfil);

  if(isDefined(s_exfil.var_4e22658e2bd48b82.interact)) {
    s_exfil.var_4e22658e2bd48b82.interact function_c85a388074ac2fb0(1);
  } else {
    logstring("==CPMP Exfil: Exfil " + s_exfil.name + " interact was somehow deleted. Respawning and reenabling it");
    function_6aba9af785b78999(s_exfil);

    if(!isDefined(s_exfil.var_4e22658e2bd48b82.interact)) {
      if(isent(s_exfil.var_4e22658e2bd48b82) && !function_9ee9db34a0643508(s_exfil)) {
        s_exfil.var_4e22658e2bd48b82.interact = interaction::register_interact(s_exfil.var_4e22658e2bd48b82, s_exfil.radius, &function_272013836b153a27, level.var_cdacce741094543b ?? &"shared_hintstrings/exfil_start_use_generic");
        s_exfil.var_4e22658e2bd48b82.interact sethintonobstruction("show");
      } else {
        s_exfil.var_4e22658e2bd48b82.interact = interaction::function_2558ae94964fd952(s_exfil.var_4e22658e2bd48b82, &function_272013836b153a27);
      }

      s_exfil.var_4e22658e2bd48b82.interact interaction::function_e4a4753e6eac02d7();
    }

    s_exfil.var_4e22658e2bd48b82.interact function_c85a388074ac2fb0(1);
  }

  if(isDefined(s_exfil.var_4cd5258d174c1e23)) {
    s_exfil notify(#"exfil_vehicle_gone");
    self notify(#"exfil_vehicle_gone");
    s_exfil.var_4cd5258d174c1e23 function_1fa2bbb515a1f68d(s_exfil);
  }

  if(function_9aa9df8577941cb0()) {
    function_1cda128151c81f5(s_exfil);
    s_exfil.var_42ada65a735fd2f3 = utility::array_random(s_exfil.var_9af374cfc2dd171c);
    function_c6e8f7e52eb8d799(s_exfil);
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 setscriptablepartstate("cp_mp_exfil_smoke", "smoking");
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 setscriptablepartstate("cp_mp_exfil_icon", "default_icon");
    level thread function_5833d05cc059944d(s_exfil);
    s_exfil function_ee13561bfe62be01();
  }

  level.var_12b4cd9ef7a86c02[level.var_12b4cd9ef7a86c02.size] = s_exfil;
  level callback::callback("on_exfil_reset", s_exfil);
}

function function_f8fa6a3486e9ed21(s_exfil) {
  level endon(#"game_ended");

  if(!isDefined(s_exfil)) {
    s_exfil = level.var_c7e360f994ad771b;
  }

  if(isarray(s_exfil.var_79507aedd281f84d)) {
    s_exfil.var_79507aedd281f84d = utility::array_removedead_or_dying(s_exfil.var_79507aedd281f84d);

    foreach(zombie in s_exfil.var_79507aedd281f84d) {
      if(isalive(zombie)) {
        zombie dodamage(zombie.health + 990, zombie.origin);
      }
    }
  }

  var_ede607c3431eb6f9 = function_54bc4b828652edac(s_exfil);

  foreach(zombie in var_ede607c3431eb6f9) {
    if(isalive(zombie)) {
      zombie dodamage(zombie.health + 990, zombie.origin);
    }
  }
}

function function_24e77cd5c2b8e218(s_exfil) {
  s_exfil endon(#"exfil_complete_timeout");
  var_2936f60019c0bd1a = 875;

  if(isDefined(s_exfil.var_3256fb27cfbaa37d)) {
    var_2936f60019c0bd1a = s_exfil.var_3256fb27cfbaa37d;
  }

  while(true) {
    if(isDefined(s_exfil.var_4cd5258d174c1e23) && s_exfil.var_4cd5258d174c1e23.leaving) {
      break;
    }

    var_3c58501802b10b4a = utility::get_array_of_closest(s_exfil.var_42ada65a735fd2f3.origin, level.players, s_exfil.var_957e9d25e3f9e03, undefined, var_2936f60019c0bd1a);

    foreach(player in var_3c58501802b10b4a) {
      player thread function_e20be95da96bff4f(s_exfil);
    }

    wait 1;
  }
}

function function_e20be95da96bff4f(s_exfil) {
  self endon(#"disconnect");

  if(!isalive(self) || self.s_exfil == s_exfil || !isDefined(s_exfil.var_ef4bbec27b8c2609) || self.var_b652151f6e8ea354) {
    return;
  }

  self.var_b652151f6e8ea354 = 1;
  function_c628843257429820();
  self.s_exfil = s_exfil;
  activity_participation::function_bc67362dace4370c(s_exfil.var_ef4bbec27b8c2609, self);

  if(!s_exfil.var_b571585ab43de0b1) {
    thread hud_message::showsplash("cp_mp_exfil_inbound");
  }

  callback::callback("on_exfil_player_joined", s_exfil);
  function_4953d4926d0c96dc(s_exfil);
  thread function_694296349dc659ae(s_exfil);

  while(true) {
    level waittill(#"hash_5a809c9aa58073b2", var_77be3669189a4fe3, var_7ceba901f3315d70);

    if(self.s_exfil == var_7ceba901f3315d70) {
      thread function_10f671fce7e68abb(var_77be3669189a4fe3, s_exfil);
      self.var_b652151f6e8ea354 = undefined;
      break;
    }
  }
}

function function_c628843257429820() {
  if(isDefined(self.s_exfil.var_ef4bbec27b8c2609)) {
    var_c152bd93610ea1a = self.s_exfil;
    activity_participation::function_61aa2b2879f2c0a2(var_c152bd93610ea1a.var_ef4bbec27b8c2609, self);
    var_c152bd93610ea1a.var_957e9d25e3f9e03 = arrayremove(var_c152bd93610ea1a.var_957e9d25e3f9e03, self);
    self.s_exfil = undefined;
    self notify(#"hash_2d3712df058bf14b");
    self notify(#"hash_9475df1611cd2699");
    self setclientomnvar("ui_match_start_countdown", -1);
    self setclientomnvar("ui_is_exfil_countdown", 0);
  }
}

function function_4953d4926d0c96dc(s_exfil) {
  var_ac07512145efb190 = s_exfil.var_957e9d25e3f9e03.size;

  switch (var_ac07512145efb190) {
    case 1:
      function_73335ef7f523fb05(35, s_exfil);
      break;
    case 2:
      function_73335ef7f523fb05(int(46.9), s_exfil);
      break;
    case 3:
      function_73335ef7f523fb05(int(59.5), s_exfil);
      break;
    case 4:
    default:
      function_73335ef7f523fb05(int(71.4), s_exfil);
      break;
  }
}

function function_54bc4b828652edac(s_exfil) {
  a_ai = getaiarray();
  var_e0059352e51fce23 = [];
  s_exfil utility::ent_flag_clear("exfil_boss_alive");

  foreach(ai in a_ai) {
    if(isalive(ai) && ai.unittype == "zombie" && !isDefined(ai.var_bd22ba6c600a23a3) && ai function_220801213cd3f346(s_exfil) && !ai.ignore_enemy_count) {
      var_e0059352e51fce23 = arraycombineunique(var_e0059352e51fce23, [ai]);

      if(!isDefined(ai.s_exfil)) {
        s_exfil.var_957e9d25e3f9e03 = function_5713d46873b29625(s_exfil.var_957e9d25e3f9e03);
        closest_player = utility::get_array_of_closest(ai.origin, s_exfil.var_957e9d25e3f9e03)[0];
        function_7ab1f22f29a03979(s_exfil, ai, closest_player, 1);
        ai callback::callback("on_exfil_ai_spawned");
      }

      if(isDefined(ai.aicategory) && (ai.aicategory == "special" || ai.aicategory == "elite" || ai.aicategory == "hvt" || ai.aicategory == "boss")) {
        s_exfil utility::ent_flag_set("exfil_boss_alive");
      }
    }
  }

  s_exfil.var_79507aedd281f84d = utility::array_removedead_or_dying(s_exfil.var_79507aedd281f84d);
  return var_e0059352e51fce23;
}

function function_da1a47c00c185ac2(s_exfil) {
  s_exfil endon(#"exfil_complete_kill_count");
  s_exfil endon(#"exfil_complete_timeout");
  var_6682323a956dea1e = 3000;
  var_4e2ad070abd61af9 = 1000000;
  var_19d3292bbd9ed028 = 1;

  if(!isDefined(s_exfil.var_482ba6494422e10a)) {
    s_exfil.var_482ba6494422e10a = 0;
  }

  var_55adf79c3bd3fddb = 0;

  while(true) {
    waitframe();
    n_time = gettime();

    if(n_time < var_55adf79c3bd3fddb) {
      continue;
    }

    var_55adf79c3bd3fddb += var_6682323a956dea1e;
    var_35a76b9286aef10b = s_exfil.var_79507aedd281f84d;

    foreach(var_7654d704b9415bab in var_35a76b9286aef10b) {
      if(!isalive(var_7654d704b9415bab)) {
        continue;
      }

      if(s_exfil.var_482ba6494422e10a >= var_19d3292bbd9ed028) {
        s_exfil.var_482ba6494422e10a = 0;
        waitframe();
      }

      var_7654d704b9415bab function_1d1cd1889bf45607(s_exfil, var_4e2ad070abd61af9);
    }
  }
}

function function_1d1cd1889bf45607(s_exfil, var_4e2ad070abd61af9) {
  var_204d345c9382f138 = 5000;

  if(!isalive(self)) {
    return;
  }

  if(self.var_9f78b0e3702be663) {
    return;
  }

  if(!isDefined(self.spawntime)) {
    return;
  }

  var_fd7922680fcdef06 = gettime() - self.spawntime;

  if(var_fd7922680fcdef06 < var_204d345c9382f138) {
    return;
  }

  if(self.var_e7c55cc6f77d9b35) {
    return;
  }

  var_679c11a9b64e0bf8 = function_220801213cd3f346(s_exfil);
  s_exfil.var_482ba6494422e10a++;

  if(!var_679c11a9b64e0bf8) {
    var_e5c42b15190b3bf1 = 10000000;
    players = s_exfil.var_957e9d25e3f9e03;
    var_4629425b6bba982f = players[0];

    foreach(player in players) {
      if(!isalive(player) || player.sessionstate == "spectator") {
        continue;
      }

      var_92b21ca8efb6aef2 = distancesquared(self.origin, player.origin);

      if(var_92b21ca8efb6aef2 < var_e5c42b15190b3bf1) {
        var_e5c42b15190b3bf1 = var_92b21ca8efb6aef2;
        var_4629425b6bba982f = player;
      }
    }

    if(var_e5c42b15190b3bf1 >= var_4e2ad070abd61af9) {
      thread function_d1c39fadcd5c4f18(s_exfil);
    }
  }
}

function function_d1c39fadcd5c4f18(s_exfil) {
  self.var_e7c55cc6f77d9b35 = 1;
  function_9455d8a71b953564(s_exfil);

  if(isDefined(self)) {
    self.var_e7c55cc6f77d9b35 = undefined;
  }
}

function function_9455d8a71b953564(s_exfil) {
  if(self.var_cf4d8fe1a0734901) {
    return;
  }

  if(!self.takedamage) {
    return;
  }

  foreach(player in level.players) {
    if(!isalive(player) || player.sessionstate == "spectator") {
      continue;
    }

    if(utility_common::player_can_see_ai(player, self)) {
      return;
    }
  }

  function_44f5bec4abb163f1(s_exfil);
}

function function_44f5bec4abb163f1(s_exfil) {
  if(!isalive(self)) {
    println("<dev string:x4b2>");
    return;
  }

  self.var_48960fedb514aedd = 1;
  self.var_bde88f28bc9ee20e = 1;
  self.allowdeath = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.no_powerups = 1;
  s_exfil.var_79507aedd281f84d = arrayremove(s_exfil.var_79507aedd281f84d, self);

  if(self.var_8fc9a42738beb960) {
    s_exfil.var_bca9cc9d4e28fff5--;
  }

  self kill();
  waitframe();

  if(isDefined(self)) {
    if(isagent(self)) {
      agent_utils::despawnagent();
      return;
    }

    self delete();
  }
}

function function_8a8a9be80ffa5dc3(s_exfil, var_e6825e5508ff8094, var_3ec00ec063381cd6) {
  a_players = self;

  if(!isarray(a_players)) {
    a_players = [a_players];
  }

  if(var_3ec00ec063381cd6) {
    overlord::playconversation(var_e6825e5508ff8094, a_players);
    return;
  }

  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", var_e6825e5508ff8094, a_players);
}

function function_153d1cd81d33d63d(s_exfil, var_adff25dea87573fe) {
  if(!isDefined(s_exfil) || s_exfil.var_7a3cef3763159f8d) {
    return;
  }

  s_exfil.var_df00f5fbf4a6d195 = 1;
  s_exfil notify(#"hash_3e09930918537ad3");
  level.var_12b4cd9ef7a86c02 = arrayremove(level.var_12b4cd9ef7a86c02, s_exfil);

  if(isDefined(s_exfil.var_4e22658e2bd48b82)) {
    s_exfil.var_4e22658e2bd48b82 notify(#"hash_f7cd46c8c96a184e");

    if(isDefined(s_exfil.var_4e22658e2bd48b82.var_c6883f07ae9a466)) {
      objidpoolmanager::returnobjectiveid(s_exfil.var_4e22658e2bd48b82.var_c6883f07ae9a466);
      s_exfil.var_4e22658e2bd48b82.var_c6883f07ae9a466 = undefined;
    }

    if(isDefined(s_exfil.var_4e22658e2bd48b82.interact)) {
      if(isent(s_exfil.var_4e22658e2bd48b82.interact)) {
        if(s_exfil.var_4e22658e2bd48b82.interact isusable()) {
          s_exfil.var_4e22658e2bd48b82.interact setusableenabled(0);
        }
      } else {
        s_exfil.var_4e22658e2bd48b82.interact setscriptablepartstate("cp_mp_exfil_icon", var_adff25dea87573fe ? "empty_icon" : "disabled_icon");
        s_exfil.var_4e22658e2bd48b82.interact setscriptablepartstate("cp_mp_exfil_site", "standby");
        s_exfil.var_4e22658e2bd48b82.interact setscriptablepartstate("cp_mp_exfil_smoke", "stop");
      }
    }
  }

  if(isDefined(s_exfil.var_42ada65a735fd2f3) && isDefined(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32) && s_exfil.var_4e22658e2bd48b82 != s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32) {
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 setusableenabled(0);

    if(isDefined(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466)) {
      objidpoolmanager::returnobjectiveid(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466);
      s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466 = undefined;
    }
  }
}

function function_235569e211d4bc0e() {
  return level.var_e584ab91aed38e8c;
}

function function_28079b2922d86558() {
  return level.var_12b4cd9ef7a86c02;
}