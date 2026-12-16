/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7a62a760eea61a84.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_18c2f6d91cbc576a;
#using script_315aa86810d944c;
#using script_353e34c229ca1589;
#using script_4f7cbc7a2a2ba890;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\common\focus.gsc;
#using script_7f23d8e377c5b6c4;
#using scripts\anim\dialogue;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\outofbounds;
#using scripts\mp\supers;
#using scripts\mp\teams;

#namespace namespace_47bdc2ae1bd4d592;

function function_2943c40f56fbdcdb(player) {
  player.var_68169330f77d572d = 0;

  while(true) {
    if(player function_7239e2e16c61fb97()) {
      player.var_68169330f77d572d = 1;
      wait 4;
      player.var_68169330f77d572d = 0;
    }

    waitframe();
  }
}

function function_3df391fe6ea56e70(player) {
  player.var_68169330f77d572d = 0;

  while(true) {
    if(player function_5fbb364a716a6530()) {
      player.var_68169330f77d572d = 1;
      wait 4;
      player.var_68169330f77d572d = 0;
    }

    waitframe();
  }
}

function function_e25883e9414255b4(player) {
  return player getstance() == "crouch";
}

function issprinting(player) {
  return player issprinting();
}

function function_ea0c6158d187ce84(player) {
  return player issprintsliding() || player isdiving();
}

function function_a35365e18eb01e84(player) {
  return player issprintsliding();
}

function isdiving(player) {
  return player isdiving();
}

function function_cd38eb9937fdb136(player) {
  velocity = vectorNormalize(player getvelocity());
  direction_vector = vectorNormalize(anglestoright(player getplayerangles()));
  return vectordot(velocity, direction_vector) >= 0.8;
}

function function_e7096335df6c927d(player) {
  velocity = vectorNormalize(player getvelocity());
  direction_vector = vectorNormalize(anglestoleft(player getplayerangles()));
  return vectordot(velocity, direction_vector) >= 0.8;
}

function function_a6e3df72999a3b25(player) {
  velocity = vectorNormalize(player getvelocity());
  direction_vector = vectorNormalize(anglesToForward(player getplayerangles()));
  return vectordot(velocity, direction_vector) <= -0.8;
}

function function_d77cbbfc99789ed(attacker, meansofdeath, weapon) {
  return !attacker player::isplayerads() && utility::isbulletdamage(meansofdeath);
}

function function_d492e313412afcee(attacker, meansofdeath, weapon) {
  return attacker player::isplayerads() && utility::isbulletdamage(meansofdeath);
}

function function_d775cb09650ab0f9(attacker, meansofdeath, weapon) {
  return attacker focus::function_5f61a257be5ed024(gettime()) && utility::isbulletdamage(meansofdeath);
}

function function_68c70ac70582a0ba(attacker, meansofdeath, weapon) {
  return attacker getstance() == "crouch" && utility::isbulletdamage(meansofdeath);
}

function function_44f847700d0d15e8(attacker, meansofdeath, weapon) {
  return utility::ismeleedamage(meansofdeath) && weapon_utility::isknifeonly(weapon.basename);
}

function function_47a8618216dcc012(attacker, meansofdeath, weapon) {
  return attacker getstance() == "prone" && utility::isbulletdamage(meansofdeath);
}

function function_2ef22378faf05561(attacker, meansofdeath, weapon) {
  return attacker playermount() >= 0.5 && utility::isbulletdamage(meansofdeath);
}

function function_b3c46dc14c991111(attacker, meansofdeath, weapon) {
  return attacker issprintsliding() && utility::isbulletdamage(meansofdeath);
}

function function_86648380ea353c7a(attacker, meansofdeath, weapon) {
  return attacker isdiving() && utility::isbulletdamage(meansofdeath);
}

function function_81291bca475e9c3d(attacker, meansofdeath, weapon) {
  return isdiving(attacker) && function_cd38eb9937fdb136(attacker);
}

function function_97b0156c068d8d48(attacker, meansofdeath, weapon) {
  return isdiving(attacker) && function_e7096335df6c927d(attacker);
}

function function_5683194eb74523fc(attacker, meansofdeath, weapon) {
  return isdiving(attacker) && function_a6e3df72999a3b25(attacker);
}

function function_469c0a99e6ef3c84(attacker, meansofdeath, weapon) {
  return false;
}

function function_a6e8c085165e0898(player, var_76087e430ea48b62, objective_type) {
  if(player.var_74936259d5c25c68) {
    player = player.spectating_player;
  }

  player setclientomnvar("training_course_current_objective_string_index", getlocstringindex(var_76087e430ea48b62));
  player setclientomnvar("training_course_current_objective_type", objective_type);
}

function function_5e3e773127f754db(player) {
  if(player.var_74936259d5c25c68) {
    player = player.spectating_player;
  }

  player setclientomnvar("training_course_current_objective_string_index", -1);
  player setclientomnvar("training_course_current_objective_type", -1);
}

function function_1c1639bf73457e80(player) {
  if(player.var_74936259d5c25c68) {
    player = player.spectating_player;
  }

  return player getclientomnvar("training_course_current_objective_string_index") != -1;
}

function function_a2366cbc680198d4(player, objective_marker, origin) {
  objidpoolmanager::update_objective_position(objective_marker.objidnum, origin);
  objidpoolmanager::objective_playermask_addshowplayer(objective_marker.objidnum, player);
  objidpoolmanager::function_a9c7f671147b1e21(objective_marker.objidnum, "icon_medium");
  objective_marker.origin = origin;
  thread function_9099e762beedc948(player, objective_marker);
}

function function_1e7bef24ea2f4123(objective_marker) {
  objidpoolmanager::function_47538e88c008b84b(objective_marker.objidnum);
  objective_marker notify(#"hidden");
}

function function_49422e31150c2fc9(player) {
  return player.var_f19b28380e4692c4;
}

function function_7107038b2232bbb2(player, objective_marker, waypoint_position, var_2194257a90af9f5c = undefined, var_ffe88c8069146e21) {
  if(function_124de228f3c03556(player, waypoint_position)) {
    return;
  }

  function_a6e8c085165e0898(player, var_2194257a90af9f5c ? var_2194257a90af9f5c : &"t10_training_course/next_objective", 3);
  function_a2366cbc680198d4(player, objective_marker, waypoint_position);
  objective_marker waittill(#"hash_fc0d26dcd2b34574");
  function_1e7bef24ea2f4123(objective_marker);
  function_5e3e773127f754db(player);
  player playlocalsound(var_ffe88c8069146e21);
}

function function_9a1f8c96d379aa34(player, objective_marker, var_b714b0cdb71d53f9, trigger, waypoint_position, var_2194257a90af9f5c = undefined, var_ffe88c8069146e21) {
  if(function_124de228f3c03556(player, waypoint_position)) {
    return;
  }

  trigger.origin = waypoint_position;
  function_a6e8c085165e0898(player, var_2194257a90af9f5c ? var_2194257a90af9f5c : &"sat_training_course/active_roll_objective", 3);
  function_a2366cbc680198d4(player, objective_marker, var_b714b0cdb71d53f9);
  function_a2366cbc680198d4(player, player.var_2ffb2cee2c0ca829, waypoint_position);

  while(true) {
    objective_marker waittill(#"hash_fc0d26dcd2b34574");

    if(player isactiverolling()) {
      break;
    }
  }

  function_1e7bef24ea2f4123(objective_marker);
  function_1e7bef24ea2f4123(player.var_2ffb2cee2c0ca829);
  function_5e3e773127f754db(player);
  player playlocalsound(var_ffe88c8069146e21);
}

function function_5affed654bd85d67(player, objective_marker, waypoint_position, var_6d0231761b33aac5, trigger, var_2194257a90af9f5c = undefined, var_ffe88c8069146e21, var_b36caf63636ff679 = 0, var_8572982e37f6c36) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  var_be1024dafa17d644 = utility::getfx(var_8572982e37f6c36);
  trigger.origin = var_6d0231761b33aac5;

  if(var_b36caf63636ff679) {
    childthread function_3df391fe6ea56e70(player);
  } else {
    childthread function_2943c40f56fbdcdb(player);
  }

  trigger.var_b36caf63636ff679 = var_b36caf63636ff679;
  ground = trace::ray_trace(waypoint_position, waypoint_position + (0, 0, -1000));
  player.var_9e4ea32e1350d9a7 = utility::spawn_model("tag_origin", ground["position"] + (0, 0, 1));
  waitframe();
  waitframe();
  playfxontagforclients(var_be1024dafa17d644, player.var_9e4ea32e1350d9a7, "tag_origin", player);
  function_a6e8c085165e0898(player, var_2194257a90af9f5c ? var_2194257a90af9f5c : var_b36caf63636ff679 ? &"sat_training_course/walldive_prompt" : &"sat_training_course/walljump_prompt", 3);
  function_a2366cbc680198d4(player, objective_marker, waypoint_position);

  while(!player.var_68169330f77d572d) {
    function_a2366cbc680198d4(player, player.var_2ffb2cee2c0ca829, var_6d0231761b33aac5);
    objective_marker waittill(#"hash_fc0d26dcd2b34574");

    if(!player.var_69c89982de370a0f) {
      player.var_68169330f77d572d = 0;
    }

    player.var_69c89982de370a0f = 0;
  }

  function_1e7bef24ea2f4123(objective_marker);
  function_1e7bef24ea2f4123(player.var_2ffb2cee2c0ca829);
  function_5e3e773127f754db(player);
  player notify(#"hash_280285be4946893d");
  player playlocalsound(var_ffe88c8069146e21);
  stopfxontagforclients(var_be1024dafa17d644, player.var_9e4ea32e1350d9a7, "tag_origin", player);
  wait 0.7;
  player.var_9e4ea32e1350d9a7 delete();
}

function function_95a092e082485aa3(player, trigger) {
  player endon(#"hash_280285be4946893d");
  player endon(#"disconnect");
  player endon(#"hash_ab82ae52a4052a44");

  if(!trigger.var_b36caf63636ff679 && player function_7239e2e16c61fb97() || trigger.var_b36caf63636ff679 && player function_5fbb364a716a6530()) {
    player.var_69c89982de370a0f = 1;
    function_1e7bef24ea2f4123(player.var_2ffb2cee2c0ca829);
  }

  wait 4;

  if(player.var_2ffb2cee2c0ca829) {
    function_a2366cbc680198d4(player, player.var_2ffb2cee2c0ca829, trigger.origin);
  }
}

function private function_9099e762beedc948(player, objective_marker, var_e620d5604e2870d = 150) {
  level endon(#"game_ended");
  objective_marker endon(#"hidden");
  player endon(#"disconnect");
  objective_marker notify(#"end");
  objective_marker endon(#"end");

  while(true) {
    if(function_124de228f3c03556(player, objective_marker.origin, var_e620d5604e2870d)) {
      objective_marker notify(#"hash_fc0d26dcd2b34574");
    }

    waitframe();
  }
}

function private function_124de228f3c03556(player, marker_position, var_e620d5604e2870d = 150) {
  return distance(player.origin, marker_position) <= var_e620d5604e2870d;
}

function function_5310120afb8b29a0(player, var_1eb21c6c806c259c, var_3c25ca2a247a6dee = undefined, amount_time = undefined, var_9525fa9f700d8874 = 1) {
  timer = 0;

  while(true) {
    if([[var_1eb21c6c806c259c]](player)) {
      if(!isDefined(var_3c25ca2a247a6dee) || [[var_3c25ca2a247a6dee]](player)) {
        timer += level.framedurationseconds;

        if(!isDefined(amount_time) || timer > amount_time) {
          break;
        }
      }
    } else {
      timer = 0;
    }

    waitframe();
  }

  if(var_9525fa9f700d8874) {
    player playlocalsound("uin_t10_training_course_objective_success");
  }
}

function function_7b785364ecb1775c(var_349ee6f8c30659f1) {
  return function_dc97518781842988(var_349ee6f8c30659f1, "training_course_scene_intro");
}

function function_d18dd74017e9db87(var_349ee6f8c30659f1) {
  return function_dc97518781842988(var_349ee6f8c30659f1, "training_course_scene_outro");
}

function function_acd7b230b1df93c1(var_349ee6f8c30659f1) {
  return function_dc97518781842988(var_349ee6f8c30659f1, "training_course_scene_idle");
}

function private function_dc97518781842988(var_349ee6f8c30659f1, struct_targetname) {
  var_49255a1f4a4e4a18 = level.var_714c7ea0347def6a[var_349ee6f8c30659f1];

  if(isDefined(var_49255a1f4a4e4a18)) {
    return var_49255a1f4a4e4a18[struct_targetname];
  }
}

function function_61061c166ccecf71(player, npc_agent, var_af1469d9bb98703c) {
  player endon(#"disconnect");

  if(!level.var_5c715da980592563) {
    return;
  }

  player.var_a7207ed3c6b7e0b6 = 1;
  childthread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 0);
  player.npc_agent.var_5c11ace5ae14ad8 show();

  if(isDefined(player.npc_agent.var_31a461ef76afc85b)) {
    player.npc_agent.var_31a461ef76afc85b scene::stop();
  }

  player.npc_agent.var_31a461ef76afc85b = var_af1469d9bb98703c;
  var_af1469d9bb98703c scene::function_b95eab90f9ebc981([player]);
  var_af1469d9bb98703c thread scene::play([player, player.npc_agent, player.npc_agent.wheelchair, player.npc_agent.var_5c11ace5ae14ad8], undefined, "t10_mp_training_course_intro_scripted_scene");
  function_3f46a4fd28a17454(player, undefined);
  function_6427cfa4077010bd(var_af1469d9bb98703c, player.var_349ee6f8c30659f1);
  player waittill(#"hash_f1ae9ff5b761ff0c");
  childthread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 0, 2);
  player waittill(#"hash_818ca1c95534e144");

  foreach(weap in player.primaryweapons) {
    if(weaponclass(weap) == "rifle") {
      player switchtoweaponimmediate(weap);
      break;
    }
  }

  function_b6d7c2e57831f94d(var_af1469d9bb98703c, player.var_349ee6f8c30659f1);
  function_649644d8af5d56f(player, undefined);
  player.npc_agent.var_5c11ace5ae14ad8 hide();
  thread function_991489897b68327f(player, function_acd7b230b1df93c1(player.var_349ee6f8c30659f1), player.npc_agent);
  function_acd7b230b1df93c1(player.var_349ee6f8c30659f1) thread function_904e69c6ea7095f1(player.npc_agent, 0);
  player.var_a7207ed3c6b7e0b6 = 0;
}

function private function_991489897b68327f(player, var_af1469d9bb98703c, npc_agent) {
  level endon(#"game_ended");
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"death_or_disconnect");
  npc_agent endon(#"death");
  npc_agent endon(#"hash_5bd6fd3710aeca33");
  timer = 0;

  while(true) {
    if(player getvelocity() != 0) {
      timer = 0;
      waitframe();
      continue;
    }

    timer += level.framedurationseconds;

    if(timer >= 10) {
      var_af1469d9bb98703c thread function_904e69c6ea7095f1(npc_agent, 1);
      break;
    }

    waitframe();
  }
}

function function_904e69c6ea7095f1(npc_agent, var_c4e052625118bfa0) {
  self notify(#"hash_69e8a8b3884e4a9d");
  self endon(#"hash_69e8a8b3884e4a9d");
  var_af1469d9bb98703c = self;
  level endon(#"game_ended");
  npc_agent endon(#"death");
  npc_agent endon(#"hash_5bd6fd3710aeca33");
  npc_agent endon(#"hash_12c1fdad821de6c0");
  npc_agent notify(#"hash_a252f3f036d289b1");
  npc_agent.var_31a461ef76afc85b = var_af1469d9bb98703c;

  if(var_c4e052625118bfa0) {
    var_af1469d9bb98703c scene::stop();
    var_af1469d9bb98703c scene::play([npc_agent, npc_agent.wheelchair], "shot_020", "t10_mp_training_course_intro_woods_idle_nag");
  }

  while(true) {
    var_af1469d9bb98703c scene::play([npc_agent, npc_agent.wheelchair], "shot_010", "t10_mp_training_course_intro_woods_idle_nag");
  }
}

function private function_f16a23237304761a(npc_agent) {
  self notify(#"hash_7097b3e20b5a4c47");
  self endon(#"hash_7097b3e20b5a4c47");
  var_af1469d9bb98703c = self;
  level endon(#"game_ended");
  npc_agent endon(#"death");
  npc_agent endon(#"hash_5bd6fd3710aeca33");
  npc_agent endon(#"hash_a252f3f036d289b1");
  npc_agent notify(#"hash_12c1fdad821de6c0");

  while(true) {
    npc_agent.var_31a461ef76afc85b = var_af1469d9bb98703c;
    var_af1469d9bb98703c scene::play([npc_agent, npc_agent.wheelchair], "shot_030", "t10_mp_training_course_intro_woods_idle_nag");
  }
}

function function_5b3639edf841fc69(player, npc_agent, var_af1469d9bb98703c) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  npc_agent endon(#"death");
  npc_agent endon(#"hash_5bd6fd3710aeca33");
  npc_agent endon(#"hash_a252f3f036d289b1");

  while(true) {
    if(distancesquared(player.origin, npc_agent.origin) > 250000) {
      trace = trace::ray_trace(player getEye(), npc_agent.origin + (0, 0, 50), player, undefined);

      if(!withinfov(player.origin, player.angles, npc_agent.origin, 0.9) || !isDefined(trace["entity"]) || trace["entity"] != npc_agent) {
        var_af1469d9bb98703c thread function_f16a23237304761a(npc_agent);
        break;
      }
    }

    waitframe();
  }
}

function function_1c1d2c09775c2bea() {
  return false;
}

function function_d39dfc7ac04716ef(player) {
  return level.var_5c715da980592563 && !player.var_c9f47db434eca171 && (getdvarint(@ "hash_f44d74c5114354c1", 0) || player.training_course_completed);
}

function function_816ecee4d7db0c68(player, var_af1469d9bb98703c, var_d3a838736eab42ad = 1) {
  if(!level.var_5c715da980592563) {
    return;
  }

  player.var_c9f47db434eca171 = 1;

  if(isDefined(player.current_tutorial)) {
    namespace_7bae35317183c034::exittutorial(player, player.current_tutorial, 0, undefined, 0);
  }

  if(outofbounds::isoob(player)) {
    outofbounds::clearoob(player, 0);
  }

  player.npc_agent notify(#"hash_5bd6fd3710aeca33");
  function_48b7033aa12c2f72(player, 1);
  wait 1;
  player.npc_agent dialogue::stop_dialogue();
  player.npc_agent notify(#"hash_6643ac25fca32e44");
  function_3f46a4fd28a17454(player, undefined);
  player.npc_agent.var_5c11ace5ae14ad8 show();

  if(isDefined(player.npc_agent.var_31a461ef76afc85b)) {
    player.npc_agent.var_31a461ef76afc85b scene::stop();
  }

  function_6427cfa4077010bd(var_af1469d9bb98703c, player.var_349ee6f8c30659f1);
  function_471eaf1a49ed9cc9(player, 3);
  player.npc_agent.var_31a461ef76afc85b = var_af1469d9bb98703c;
  var_af1469d9bb98703c scene::function_b95eab90f9ebc981([player]);
  var_af1469d9bb98703c thread scene::play([player, player.npc_agent, player.npc_agent.wheelchair, player.npc_agent.var_5c11ace5ae14ad8], undefined, "t10_mp_training_course_outro_scripted_scene");
  player waittill(#"outro_fade");
  function_48b7033aa12c2f72(player, 1.5);
  function_b6d7c2e57831f94d(var_af1469d9bb98703c, player.var_349ee6f8c30659f1);
  player disableweapons();
  player.npc_agent hidefromplayer(player);
  player.npc_agent.wheelchair hidefromplayer(player);
  wait 3;

  if(var_d3a838736eab42ad) {
    if(game_utility_mp::matchmakinggame()) {
      current_value = player getclientomnvar("training_course_leave_game_request");
      player setclientomnvar("training_course_leave_game_request", !current_value);
    } else {
      level notify(#"hash_ee6c6cbce51ca4db");
      exitlevel(0);
    }
  }

  player.var_c9f47db434eca171 = 0;
}

function function_6427cfa4077010bd(var_af1469d9bb98703c, var_349ee6f8c30659f1) {
  if(isDefined(var_af1469d9bb98703c.var_39d10f5c75ffa8dd)) {
    activateworldevent(var_af1469d9bb98703c.var_39d10f5c75ffa8dd, 1);
  }

  if(isDefined(level.var_714c7ea0347def6a[var_349ee6f8c30659f1])) {
    var_ed1cfa23b1cef2c6 = level.var_714c7ea0347def6a[var_349ee6f8c30659f1]["cinematic_shadowcaster"];

    if(isDefined(var_ed1cfa23b1cef2c6)) {
      var_ed1cfa23b1cef2c6 show();
    }
  }
}

function function_b6d7c2e57831f94d(var_af1469d9bb98703c, var_349ee6f8c30659f1) {
  if(isDefined(var_af1469d9bb98703c.var_39d10f5c75ffa8dd)) {
    deactivateworldevent(var_af1469d9bb98703c.var_39d10f5c75ffa8dd, 1);
  }

  if(isDefined(level.var_714c7ea0347def6a[var_349ee6f8c30659f1])) {
    var_ed1cfa23b1cef2c6 = level.var_714c7ea0347def6a[var_349ee6f8c30659f1]["cinematic_shadowcaster"];

    if(isDefined(var_ed1cfa23b1cef2c6)) {
      var_ed1cfa23b1cef2c6 hide();
    }
  }
}

function function_ae849778a0fd4b66(player, enemy, tutorial, var_3585171bd7e4c1a) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  enemy waittill(#"death");
  tutorial.enemy_array = arrayremove(tutorial.enemy_array, enemy);

  if(tutorial.enemy_array.size == 0) {
    player notify(#"targets_dead");
  }
}

function function_9222038b45795d0b(player) {
  player endon(#"death_or_disconnect");
  player waittill(#"giveloadout");
  waitframe();
  thread function_2cb67c7fc6e3fed5(player, function_f0999c39797a8308() ? level.var_2ca80bcc5333a5a4["tactical_br"] : level.var_2ca80bcc5333a5a4["tactical_mp"], level.var_2ca80bcc5333a5a4["lethal"], level.var_2ca80bcc5333a5a4["primary"], [level.var_2ca80bcc5333a5a4["primary_attachments"]], level.var_2ca80bcc5333a5a4["secondary"], [level.var_2ca80bcc5333a5a4["secondary_attachments"]], level.var_7e2babf8409a9c23);
}

function function_740cfce5f00967a5(player) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  player.killstreak waittill(#"death");
  wait 1;
  player notify(#"killstreak_death");
}

function function_28b3ec81efa51820(player, slot, wait_time) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"targets_dead");
  player endon(#"disconnect");

  while(true) {
    player waittill(#"grenade_fire", grenade);
    wait wait_time;
    player equipment_mp::setequipmentslotammo(slot, 1);
  }
}

function function_c4f5af3bc71978ee(killstreak) {
  player = self;
  player.killstreak = killstreak;
}

function killstreak_end(killstreak) {
  player = self;
  player.killstreak = undefined;
}

function function_5fec3b2add1b94e0(streakinfo) {
  streakinfo.disablemarker = 1;
}

function function_98702f770499bea1(player, var_4161185f7913769c, var_3e798f5e5d58dd8d) {
  function_baee265bb13dd11e(player, var_4161185f7913769c, var_3e798f5e5d58dd8d);
  player setclientomnvar("training_course_show_target_counter", 1);
}

function function_c58312077098c9c8(player, delay = 0) {
  if(delay > 0) {
    wait delay;
  }

  player setclientomnvar("training_course_show_target_counter", 0);
}

function function_baee265bb13dd11e(player, var_4161185f7913769c, var_3e798f5e5d58dd8d) {
  packed_index = var_4161185f7913769c << 8 | var_3e798f5e5d58dd8d;
  player setclientomnvar("training_course_current_targets_hit", packed_index);
}

function function_ce08700870078f55(player) {
  return player getclientomnvar("training_course_show_target_counter");
}

function function_3f5c1e59764b640d(var_2c240cccdbc45e6f) {
  return {
    #var_49411d93b2ea3681: [], #var_b6b6603ac7a33cd1: var_2c240cccdbc45e6f
  };
}

function function_402d34de715b6a70(var_37fbd8ffcf5239db) {
  if(var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1.size == 0) {
    var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1 = var_37fbd8ffcf5239db.var_49411d93b2ea3681;
    var_37fbd8ffcf5239db.var_49411d93b2ea3681 = [];
  }

  var_e0582ca146e9dcc1 = randomintrange(0, var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1.size);
  random_element = var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1[var_e0582ca146e9dcc1];

  if(var_37fbd8ffcf5239db.var_9987219c72fa8017) {
    var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1[var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1.size] = var_37fbd8ffcf5239db.var_9987219c72fa8017;
    var_37fbd8ffcf5239db.var_9987219c72fa8017 = undefined;
  }

  if(var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1.size - 1 == 0 && var_37fbd8ffcf5239db.var_49411d93b2ea3681.size > 0) {
    var_37fbd8ffcf5239db.var_9987219c72fa8017 = random_element;
  } else {
    var_37fbd8ffcf5239db.var_49411d93b2ea3681[var_37fbd8ffcf5239db.var_49411d93b2ea3681.size] = random_element;
  }

  var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1[var_e0582ca146e9dcc1] = undefined;

  if(isint(var_e0582ca146e9dcc1)) {
    function_cdc669dbc8ea2101(var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1);
  }

  return random_element;
}

function function_e79357e1bec9adad(entity, var_29691d75e54312f0, should_interrupt = 1, var_6060be762a9e08e6 = undefined, var_81626ca7ebc7e102 = undefined) {
  if(!isDefined(entity)) {
    return;
  }

  if(isPlayer(entity)) {
    entity endon(#"disconnect");
  }

  entity endon(#"hash_6643ac25fca32e44");

  if(var_6060be762a9e08e6) {
    wait var_6060be762a9e08e6;
  }

  for(i = 0; i < var_29691d75e54312f0.size; i++) {
    if(entity) {
      entity dialogue::say(var_29691d75e54312f0[i], should_interrupt, 2.5, 0, var_81626ca7ebc7e102);
    }
  }
}

function private function_7adb5b9ebd7540c3(player) {
  if(player.black_overlay) {
    return player.black_overlay;
  }

  black_overlay = newclienthudelem(player);
  black_overlay.x = 0;
  black_overlay.y = 0;
  black_overlay setshader("black", 640, 480);
  black_overlay.alignx = "left";
  black_overlay.aligny = "top";
  black_overlay.sort = 1;
  black_overlay.horzalign = "fullscreen";
  black_overlay.vertalign = "fullscreen";
  black_overlay.foreground = 1;
  player.black_overlay = black_overlay;
  return player.black_overlay;
}

function function_48b7033aa12c2f72(player, time_seconds) {
  black_overlay = function_7adb5b9ebd7540c3(player);

  if(time_seconds <= 0) {
    black_overlay.alpha = 1;
    return;
  }

  black_overlay.alpha = 0;
  black_overlay fadeovertime(time_seconds);
  black_overlay.alpha = 1;
}

function function_471eaf1a49ed9cc9(player, time_seconds) {
  black_overlay = function_7adb5b9ebd7540c3(player);

  if(time_seconds <= 0) {
    black_overlay.alpha = 0;
    return;
  }

  black_overlay.alpha = 1;
  black_overlay fadeovertime(time_seconds);
  black_overlay.alpha = 0;
}

function function_52ff81cfdbb3f234(original_origin, original_angles, var_349ee6f8c30659f1) {
  return [function_d58310d0f1d16d43(original_origin, var_349ee6f8c30659f1), function_2e52e3ebd7fff7bd(original_angles, var_349ee6f8c30659f1)];
}

function function_d58310d0f1d16d43(original_origin, var_349ee6f8c30659f1) {
  var_49255a1f4a4e4a18 = level.var_714c7ea0347def6a[var_349ee6f8c30659f1];

  if(var_49255a1f4a4e4a18) {
    offset_struct = var_49255a1f4a4e4a18["instance_offset"];

    if(offset_struct) {
      return (original_origin + offset_struct.origin);
    }
  }

  return original_origin;
}

function function_2e52e3ebd7fff7bd(original_angles, var_349ee6f8c30659f1) {
  var_49255a1f4a4e4a18 = level.var_714c7ea0347def6a[var_349ee6f8c30659f1];

  if(var_49255a1f4a4e4a18) {
    offset_struct = var_49255a1f4a4e4a18["instance_offset"];

    if(offset_struct.angles) {
      return (original_angles + offset_struct.angles);
    }
  }

  return original_angles;
}

function function_21095a8908de4687() {
  self.station_number = self.current_tutorial.order_number + 1;
  self.last_station_entered = self.current_tutorial.order_number + 1;
  self.start_time = gettime();
  self.failed_attempts = 0;
}

function function_ae1b81443a485a25(was_completed = 0, var_eabad01659bc4f2e = 0) {
  if(isbot(self)) {
    return;
  }

  if(var_eabad01659bc4f2e && self.last_station_entered != -1) {
    var_782d4c83be36216c = "dlog_event_mp_player_training_course_last_station_entered";
    self dlog_recordplayerevent(var_782d4c83be36216c, ["last_station_entered", self.last_station_entered]);
  }

  if(!isDefined(self.station_number) || self.station_number == -1) {
    return;
  }

  var_782d4c83be36216c = "dlog_event_mp_player_training_course_station_data";
  ending_reason = was_completed ? "completed" : "quit";
  self dlog_recordplayerevent(var_782d4c83be36216c, ["station_number", self.station_number, "time_spent", gettime() - self.start_time, "failed_attempts", self.failed_attempts, "ending_reason", ending_reason, "disconnected", var_eabad01659bc4f2e]);
  function_4ea1ebb34b0e0d13();
}

function private function_4ea1ebb34b0e0d13() {
  self.station_number = -1;
  self.time_spent = 0;
  self.failed_attempts = 0;
}

function function_ac53a17fd5b74658(player, var_76087e430ea48b62) {
  thread function_b06367ba6447e8f9(player, var_76087e430ea48b62);
}

function private function_b06367ba6447e8f9(player, var_76087e430ea48b62) {
  player endon(#"disconnect");
  player endon(#"hash_47e8102cc99b102a");
  wait 1;

  if(player) {
    player setclientomnvar("training_course_current_hint_string_index", getlocstringindex(var_76087e430ea48b62));
  }
}

function function_55099ffa73b4eff1(player) {
  player notify(#"hash_47e8102cc99b102a");
  player setclientomnvar("training_course_current_hint_string_index", -1);
}

function function_33427acbfd53222(player) {
  return player getclientomnvar("training_course_current_hint_string_index") != -1;
}

function function_aca5b13d0a9a8b5e(player, tutorial) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!function_32d334aad6bf0ad3(tutorial)) {
    return;
  }

  player setclientomnvar("training_course_fail_hint_string_index", function_d654ebca885f4644(tutorial));
  function_6c0ff087784b7b0(tutorial, undefined);
  wait 5;
  function_df581661be9ca5c5(player);
}

function function_df581661be9ca5c5(player) {
  if(player getclientomnvar("training_course_fail_hint_string_index") != -1) {
    player setclientomnvar("training_course_fail_hint_string_index", -1);
  }
}

function function_6c0ff087784b7b0(tutorial, string_reference) {
  if(string_reference) {
    tutorial.var_a9ecb0261b0cf3cf = getlocstringindex(string_reference);
    return;
  }

  tutorial.var_a9ecb0261b0cf3cf = undefined;
}

function private function_d654ebca885f4644(tutorial) {
  return tutorial.var_a9ecb0261b0cf3cf;
}

function function_32d334aad6bf0ad3(tutorial) {
  return isDefined(function_d654ebca885f4644(tutorial));
}

function function_bf3e729263fcc10(bot, agent, var_51148b3a280f33e6) {
  bot.spectating_player endon(#"hash_ab82ae52a4052a44");
  bot endon(#"death_or_disconnect");
  agent endon(#"death");
  wait var_51148b3a280f33e6;

  if(bot) {
    weapon = bot getcurrentweapon();

    if(weapon) {
      wait_time = 0.05;
      var_820e0086791bef74 = weaponfiretime(weapon);

      if(var_820e0086791bef74) {
        wait_time = max(wait_time, var_820e0086791bef74);
      }

      while(isDefined(bot)) {
        bot botpressbutton("attack");
        wait wait_time;
      }
    }
  }
}

function function_fd6bf4c76734b916(bot, entity) {
  bot endon(#"death_or_disconnect");
  bot endon(#"stop_looking");
  entity endon(#"death");
  var_d7c6dfbb9ba6c365 = cos(45);

  while(true) {
    bot botlookatpoint(entity getEye() - (0, 0, 15), 0.1, "script_forced");

    if(function_7517ebd4fc6719f0(bot, entity, var_d7c6dfbb9ba6c365)) {
      bot notify(#"entity_in_view");
    }

    waitframe();
  }
}

function function_7517ebd4fc6719f0(bot, entity, var_d7c6dfbb9ba6c365) {
  trace = trace::ray_trace(bot getEye(), entity getEye(), bot, undefined);

  if(trace["entity"] === entity) {
    return withinfov(bot.origin, bot.angles, entity.origin, var_d7c6dfbb9ba6c365);
  }

  return 0;
}

function function_729244fb63340d85(player) {
  bots = function_8658dfb45f6b84c8(player.var_349ee6f8c30659f1);

  foreach(bot in bots) {
    if(!function_1acdd48d868bc909(bot)) {
      return bot;
    }
  }
}

function private function_c8702ddd4540ea28(player) {
  bots = function_8658dfb45f6b84c8(player.var_349ee6f8c30659f1);

  foreach(bot in bots) {
    if(function_1acdd48d868bc909(bot) && isalive(bot)) {
      return bot;
    }
  }
}

function spawnbot(origin, angles, team = "allies", purpose) {
  fixedspawndata = spawnStruct();
  fixedspawndata.origin = origin;
  fixedspawndata.angles = angles;
  level thread[[level.bot_funcs["bots_spawn"]]](1, team, undefined, undefined, undefined, undefined, fixedspawndata);

  do {
    level waittill(#"player_spawned", newai);
  }
  while(!isbot(newai));

  newai.purpose = purpose;
  function_f84dc38c3e66bb65(newai);
  newai setOrigin(origin);
  newai setplayerangles(angles);
  return newai;
}

function function_f84dc38c3e66bb65(bot) {
  bot sethidenameplate(1);
  bot botsetpathingstyle("scripted");
  bot botsetawareness(0);
  bot botsetstance("stand");
  bot botsetflag("force_sprint", 1);
  bot.var_7358fcc567dd7fa7 = &utility::empty_init_func;
  bot.sessionstate = "playing";
  bot.skipspawncamera = 1;
  bot.ignoreall = 1;
  bot botsetflag("disable_movement", 1);
  bot botsetflag("disable_rotation", 1);
  bot botsetflag("dont_path_to_enemy", 1);
  bot botsetflag("disable_random_goal", 1);
  bot botsetflag("no_enemy_search", 1);
  bot botsetscriptmove(0, 0, 1);
  bot botlookatpoint(undefined);
}

function private function_1acdd48d868bc909(bot) {
  return istrue(bot.var_8fb8f45c364f280b);
}

function function_8658dfb45f6b84c8(var_349ee6f8c30659f1) {
  return level.bot_pool[var_349ee6f8c30659f1];
}

function function_3e92b89fd90af5ab(player) {
  return player.team == "allies" ? "axis" : "allies";
}

function function_2cb67c7fc6e3fed5(player, tactical, lethal, primary_weapon_name, primary_attachments, secondary_weapon_name, secondary_attachments, var_7e2babf8409a9c23) {
  player endon(#"death_or_disconnect");
  player takeallweapons();
  player equipment_mp::giveequipment(lethal, "primary");
  player equipment_mp::giveequipment(tactical, "secondary");

  if(player.current_tutorial.var_85a7b95bc3de3767) {
    [[player.current_tutorial.var_85a7b95bc3de3767]](player, player.current_tutorial);
  } else {
    player equipment_mp::setequipmentslotammo("primary", 0);
    player equipment_mp::setequipmentslotammo("secondary", 0);
    player supers_mp::clearsuper();
    player equipment_mp::takeequipment("super");
  }

  player class::loadout_clearperks();
  waitframe();
  primary_weapon = weapon::buildweapon(primary_weapon_name, primary_attachments);
  player givemaxammo(primary_weapon);
  player setweaponammostock(primary_weapon, weaponmaxammo(primary_weapon));
  player giveweapon(primary_weapon, 0, 0, 0, 1);
  secondary_weapon = weapon::buildweapon(secondary_weapon_name, secondary_attachments);
  player giveweapon(secondary_weapon, 0, 0, 0, 1);

  if(var_7e2babf8409a9c23) {
    melee_weapon = weapon::buildweapon(var_7e2babf8409a9c23);
    player giveweapon(melee_weapon, 0, 0, 0, 1);
    player assignweaponmeleeslot(melee_weapon);
  }

  player switchtoweapon(primary_weapon);
}

function setplayerviewmodel(player, operator, operator_skin) {
  models = operator::function_fb2ad6ca3c6b708d(operator_skin);
  player clearcustomization(1);
  player setoperatorcustomization(operator, operator_skin);
  player teams::setcharactermodels(models[0], models[1], models[2]);

  if(!isDefined(player.operatorcustomization)) {
    player operator::createoperatorcustomization();
  }

  player.operatorcustomization.body = models[0];
  player.operatorcustomization.head = models[1];
}

function function_224cad2522f7a2c2() {
  if(!isxhashasset(level.var_d6e283ab87c93e88)) {
    return getxhashasset(getDvar(@ "hash_37a6f04d4b24d7be", level.var_d6e283ab87c93e88));
  }

  operator_skin = getDvar(@ "hash_37a6f04d4b24d7be");

  if(!isDefined(operator_skin) || operator_skin == "") {
    return level.var_d6e283ab87c93e88;
  }

  return getxhashasset(operator_skin);
}

function function_b5652b920118c443() {
  var_a36d62a331c67428 = [%"hash_42d7cecef9793e32"];
  return utility::array_random(var_a36d62a331c67428);
}

function function_aa4c8736e7957afd(params) {
  player = params.player;

  if(!isPlayer(player)) {
    return;
  }

  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  weapon = player getcurrentweapon();

  while(player isreloading()) {
    waitframe();
  }

  player givemaxammo(weapon);
  player setweaponammostock(weapon, weaponmaxammo(weapon));
}

function function_f0999c39797a8308() {
  return isbrgamemode() || getdvarint(@ "hash_83b81973446a1575", 0);
}

function function_95583a45b8caaba9(player) {
  player endon(#"disconnect");
  player utility::ent_flag_wait("loading_over");
  player utility::ent_flag_wait("training_course_tutorials_created");
  var_85ea2813ba4c6456 = [];

  if(level.var_37f10e1572a7803b) {
    foreach(id_string, tutorial in player.tutorial_dictionary) {
      if(id_string != "emote") {
        var_85ea2813ba4c6456[id_string] = tutorial;
      }
    }
  } else {
    var_85ea2813ba4c6456 = player.tutorial_dictionary;
  }

  function_e6c0ed093a236b20(player, function_1c1d2c09775c2bea() ? 15 : 1, var_85ea2813ba4c6456);
}

function function_3f46a4fd28a17454(player, tutorial) {
  if(!isDefined(player.var_66c542c324b6cb43)) {
    player.var_66c542c324b6cb43 = 0;
  }

  player setclientomnvar("ui_hide_hud", 1);
  player.var_66c542c324b6cb43 = 1;
}

function function_649644d8af5d56f(player, tutorial) {
  if(!isDefined(player.var_66c542c324b6cb43)) {
    player.var_66c542c324b6cb43 = 0;
  }

  if(player.var_66c542c324b6cb43) {
    player setclientomnvar("ui_hide_hud", 0);
    player.var_66c542c324b6cb43 = 0;
  }
}

function function_dc85cd6a6bf80d4b(player, splash_ref, delay) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  wait delay;
  player hud_message::function_ccbbac80e736b9f9(splash_ref, undefined, undefined, undefined, undefined, level.gametypebundle.var_e662dd7f27d462eb);
}

function function_dfb331efe033ac6c(player, tutorial, should_show, play_sound) {
  packed_index = namespace_7bae35317183c034::function_8b878dec24bedc0e(tutorial) << 8 | tutorial.order_number;
  player setclientomnvar("show_training_course_triptychs", should_show ? packed_index : -1);

  if(play_sound) {
    player playlocalsound("uin_t10_training_course_triptych_screen");
  }
}

function function_faa438d8de9a4dc9(player) {
  return player getclientomnvar("show_training_course_triptychs") != -1;
}

function function_3a0aec7f1e9988a3(player, tutorial) {
  player hud_message::function_c7ef9b0007b5092d();
  player hud_message::clearsplashqueue();

  if(player.var_bb4f4ac000751f63 == tutorial.order_number) {
    namespace_7bae35317183c034::function_8becb86703380fc7(player, tutorial, 0, 1);
  }

  player setclientomnvar("training_course_in_station_range", namespace_7bae35317183c034::function_8b878dec24bedc0e(tutorial) << 8 | tutorial.order_number);
}

function function_5c1689103ca32d82(player, tutorial) {
  if(player getclientomnvar("training_course_in_station_range") != -1) {
    player setclientomnvar("training_course_in_station_range", -1);

    if(player.var_bb4f4ac000751f63 == tutorial.order_number) {
      namespace_7bae35317183c034::function_8becb86703380fc7(player, tutorial, 1, 1);
    }
  }
}

function function_fb000aeabac687eb() {
  return function_f0999c39797a8308() ? 9 : 0;
}

function function_e2157f3642beec77(var_689f2422a0e3a729) {
  labels = [ &"t10_training_course/station_1_label", &"t10_training_course/station_2_label", &"t10_training_course/station_3_label", &"t10_training_course/station_4_label", &"t10_training_course/station_5_label", &"t10_training_course/station_6_label", &"t10_training_course/station_7_label", &"t10_training_course/station_8_label"];
  assert(var_689f2422a0e3a729 < labels.size, "<dev string:x24>" + var_689f2422a0e3a729 + "<dev string:x70>");
  return labels[var_689f2422a0e3a729];
}

function function_e6c0ed093a236b20(player, var_51148b3a280f33e6, tutorial_dictionary) {
  wait var_51148b3a280f33e6;
  tutorial_array = [];

  foreach(tutorial in tutorial_dictionary) {
    tutorial_array[tutorial_array.size] = tutorial;
  }

  var_889beba20932b29b = arraysort(tutorial_array, undefined, &function_c25960b107824fa7);
  assert(var_889beba20932b29b.size <= 15, "<dev string:x72>");
  var_1bee7348e8012def = int(ceil(var_889beba20932b29b.size / 6));

  for(i = 0; i < var_1bee7348e8012def; i++) {
    right_side = int(min(var_889beba20932b29b.size, 6 * (i + 1)));
    left_side = 1 + 6 * i;
    sent_size = right_side - left_side + 1;
    packed_number = namespace_7bae35317183c034::function_8b878dec24bedc0e(var_889beba20932b29b[left_side - 1]);

    for(j = left_side; j < right_side; j++) {
      packed_number = packed_number << 4 | namespace_7bae35317183c034::function_8b878dec24bedc0e(var_889beba20932b29b[j]);
    }

    packed_number = packed_number << 4 | sent_size;
    player setclientomnvar("training_course_update_tutorial_list", packed_number);
    wait 1.5;
  }
}

function function_c25960b107824fa7(leftelement, rightelement) {
  return leftelement.order_number < rightelement.order_number;
}

function luinotifylistener(player) {
  player endon(#"disconnect");

  while(true) {
    player waittill(#"luinotifyserver", msg, arg);

    if(msg == "training_course_leave_game") {
      if(function_d39dfc7ac04716ef(player)) {
        function_816ecee4d7db0c68(player, function_d18dd74017e9db87(player.var_349ee6f8c30659f1), 1);
      } else {
        current_value = player getclientomnvar("training_course_leave_game_request");
        player setclientomnvar("training_course_leave_game_request", !current_value);
      }

      continue;
    }

    tutorial = player.current_tutorial;

    if(!isDefined(tutorial)) {
      continue;
    }

    while(player isinexecutionvictim() || player isinexecutionattack()) {
      waitframe();
    }

    if(msg == "exit_current_training_course_station" && (namespace_7bae35317183c034::function_d1d2cf69e63f6596(tutorial) || namespace_7bae35317183c034::function_cbcead310c3cf8bd(tutorial) || function_faa438d8de9a4dc9(player))) {
      if(namespace_7bae35317183c034::function_cbcead310c3cf8bd(tutorial)) {
        tutorial.fail_state = 1;
      } else {
        thread namespace_7bae35317183c034::exittutorial(player, tutorial, 1, undefined, undefined, player.isdisconnecting);
      }

      continue;
    }

    if(msg == "triptychs_training_course_station_start") {
      tutorial notify(#"triptychs_training_course_station_start");
      continue;
    }

    if(msg == "tutorial_station_instructions_training_course" && (namespace_7bae35317183c034::function_d1d2cf69e63f6596(tutorial) || namespace_7bae35317183c034::function_cbcead310c3cf8bd(tutorial))) {
      if(namespace_7bae35317183c034::function_cbcead310c3cf8bd(tutorial)) {
        tutorial.fail_state = 2;
      } else {
        thread namespace_7bae35317183c034::restarttutorial(player, tutorial, 0, 1, 0, undefined);
      }

      continue;
    }

    if(msg == "restart_current_tutorial" && namespace_7bae35317183c034::function_d1d2cf69e63f6596(tutorial)) {
      thread namespace_7bae35317183c034::restarttutorial(player, tutorial, 0, 1, 0, undefined);
      continue;
    }

    if(level.var_9b65db225ac25b95 && msg == "training_course_preview_station") {
      if(function_faa438d8de9a4dc9(player)) {
        function_dfb331efe033ac6c(player, tutorial, 0, 0);
      }

      if(namespace_7bae35317183c034::function_cbcead310c3cf8bd(tutorial)) {
        tutorial.fail_state = 0;
      } else {
        thread namespace_7bae35317183c034::starttutorial(player, tutorial, 0, 1, 1, 0, undefined);
      }

      continue;
    }

    if(tutorial.order_number == 5 && msg == "use_spray") {
      player notify(#"hash_3cfef8fe440a7a42");
    }
  }
}

function function_347c90461fb33c06(player) {
  thread namespace_a4e869218d89862b::function_18eb5a324873d647(player, 0);
  thread namespace_6826532b84b72321::function_eccd82ae06166efe(player, 1);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:xbb>", "<dev string:xc7>", &maprestart, ["<dev string:xdd>"]);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:xe0>", "<dev string:xc7>", &namespace_ea83ef75335221dd::function_6f4cc32a47b35564, ["<dev string:xee>"]);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:xf0>", "<dev string:xc7>", &namespace_ea83ef75335221dd::function_6d90b52e7f66709a, ["<dev string:x10b>"]);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:x112>", "<dev string:xc7>", &namespace_ea83ef75335221dd::function_6cf247353c5bcf3, ["<dev string:x132>"]);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:x138>", "<dev string:xc7>", &namespace_ea83ef75335221dd::function_a7dd34380de169ca);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:x14c>", "<dev string:xc7>", &namespace_ea83ef75335221dd::function_6d778e3befe26811);
  namespace_ea83ef75335221dd::function_abeeb86ec4c08184(player);
}

function initdevgui(tutorial_dictionary) {
  devgui::function_9082edeb5db93280("<dev string:x15c>");

  foreach(tutorial in tutorial_dictionary) {
    tutorial_name = namespace_7bae35317183c034::function_399e310dabe4c2cc(tutorial);
    devgui::function_cd4e263c1f3018ae("<dev string:x175>" + tutorial_name, "<dev string:x182>" + tutorial_name, &function_97c3481032bc4794);
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x18c>", "<dev string:x1a5>", &function_e0bc9800d93004d9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1be>", "<dev string:x1d4>", &function_ea7141d81b8cd774);

  if(level.var_37f10e1572a7803b) {
    devgui::function_502a7d5e4d9dfa5b("<dev string:x1ea>", "<dev string:x1ff>", &function_941a5eef5ac77191);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_97c3481032bc4794(params) {
  if(!isDefined(level.players[0])) {
    return;
  }

  tutorial_name = string(params[0]);
  tutorial = level.players[0].tutorial_dictionary[tutorial_name];

  if(isDefined(tutorial)) {
    level.players[0] setOrigin(tutorial.respawn_position);
    level.players[0] setplayerangles(tutorial.respawn_angles);
  }
}

function private function_e0bc9800d93004d9() {
  if(isDefined(level.players[0]) && isDefined(level.players[0].current_tutorial)) {
    thread namespace_7bae35317183c034::completetutorial(level.players[0], level.players[0].current_tutorial);
  }
}

function private function_941a5eef5ac77191() {
  if(!isDefined(level.players[0])) {
    return;
  }

  if(!level.var_37f10e1572a7803b || !namespace_7bae35317183c034::function_3c77ed00cac74efe(level.players[0].tutorial_dictionary["<dev string:x214>"])) {
    return;
  }

  if(isDefined(level.players[0].current_tutorial)) {
    function_e0bc9800d93004d9();
    waitframe();
  }

  foreach(tutorial in level.players[0].tutorial_dictionary) {
    if(!namespace_7bae35317183c034::function_faefa119842f585b(tutorial) && namespace_7bae35317183c034::function_8b878dec24bedc0e(tutorial) != 5) {
      thread namespace_7bae35317183c034::starttutorial(level.players[0], tutorial, 0, 0, 0, 0, undefined);
      waitframe();
      thread namespace_7bae35317183c034::completetutorial(level.players[0], tutorial, 0);
      waitframe();
    }
  }

  function_97c3481032bc4794(["<dev string:x214>"]);
}

function private function_ea7141d81b8cd774() {
  if(isDefined(level.players[0].current_tutorial)) {
    function_e0bc9800d93004d9();
    waitframe();
  }

  foreach(tutorial in level.players[0].tutorial_dictionary) {
    if(!namespace_7bae35317183c034::function_faefa119842f585b(tutorial)) {
      thread namespace_7bae35317183c034::starttutorial(level.players[0], tutorial, 0, 0, 0, 0, undefined);
      waitframe();
      thread namespace_7bae35317183c034::completetutorial(level.players[0], tutorial, 0);
      waitframe();
    }
  }
}

function private maprestart() {
  adddebugcommand("<dev string:x21a>");
}

function function_7464143c7de6c610(targets) {
  level endon(#"game_ended");

  while(true) {
    foreach(index, targetdata in targets) {
      target = targetdata.target;

      if(isDefined(target)) {
        print3d(target.origin, "<dev string:x227>" + index + 1, (0, 1, 0), 1, 1, 1, 1);
      }
    }

    waitframe();
  }
}

function function_10cc2b82142318c3() {
  tutorials = [];

  foreach(tutorial in level.players[0].tutorial_dictionary) {
    if(isDefined(tutorial.var_fe1e173811f47789)) {
      tutorials[tutorials.size] = tutorial;
    }
  }

  return tutorials;
}