/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_47dfdc6ed6920774.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_twotwo_gulag.gsc;
#using script_6962ddc481c4af49;
#using script_762e73cd6088bff;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace namespace_e3920327cb54c3db;

function function_47f365ba09943ac5() {
  if(getdvarint(@ "hash_77e2efb75e6cc8ca", 0)) {
    return;
  }

  level.gulag.var_b204c046659b461c = getdvarint(@ "scr_br_fc_overtime_ascender", 1);
  br::function_44274c8d804a57fd(&function_54ed78cc17357cf7);
  br::function_c4ab1bb15d73f6e(&function_d69bd0745a606a64);
  br_gulag::function_9d1513fbb2a21c4f("setupArena", &function_35ec7dfedf80f333);

  if(level.gulag.var_b204c046659b461c) {
    br_gulag::function_9d1513fbb2a21c4f("beginNewFight", &function_7702bb79c11c53a4);
    br_gulag::function_9d1513fbb2a21c4f("handleEndArena", &function_5c995ec822643cf5);
    br_gulag::function_9d1513fbb2a21c4f("respawnCleanup", &function_7d8f74486b574fb7);
    br_gulag::function_9d1513fbb2a21c4f("gulagWaittillOvertime", &function_ff2dbf303acbb71a);
    br_gulag::function_c8f7b364fdc4f2d2("overtimeStart", &function_952d1b07de47c66c);
    br_gulag::function_c8f7b364fdc4f2d2("overtimeWait", &function_5b296b4a69eaafb1);
  }
}

function function_f8b8053c0f685cb0(arena) {
  return isDefined(arena.ascenders) && arena.ascenders.size;
}

function function_35ec7dfedf80f333(arena) {
  arena.ascenders = [];
  scriptable_targets = getentitylessscriptablearray(arena.target, #targetname);

  foreach(scriptable_target in scriptable_targets) {
    switch (scriptable_target.script_noteworthy) {
      case #"hash_32d233f7333dcec":
        scriptable_target.arena = arena;
        arena.ascenders[arena.ascenders.size] = scriptable_target;
        function_ba0f6da3b2ecc5d6(scriptable_target);
        break;
      default:
        break;
    }
  }
}

function function_ba0f6da3b2ecc5d6(instance) {
  instance.var_6a59f5d4a841951b = 1;
  targets = getEntArray(instance.target, #targetname);

  foreach(target in targets) {
    switch (target.script_noteworthy) {
      case #"hash_4d993e901822ff8d":
        assert(!isDefined(instance.rope));
        rope = spawnscriptable("jup_overtime_rope", target.origin);
        target hide();
        instance.rope = rope;
        function_8c4de7c0d5fbf03d(target, rope);
        break;
      default:
        break;
    }
  }

  instance.gulagstate = "down";
  thread function_8adf9421b35c7975(instance);
}

function function_8c4de7c0d5fbf03d(staticrope, rope) {
  rope.down_origin = rope.origin;
  targets = staticrope utility::getStructArray(staticrope.target, "targetname");

  foreach(target in targets) {
    switch (target.script_noteworthy) {
      case #"hash_f0c78255b6b37d51":
        rope.up_origin = target.origin;
        break;
      default:
        break;
    }
  }

  upvec = (0, 0, rope.up_origin[2] - rope.down_origin[2]);
  rope.origin += upvec;
  rope.angles = vectortoangles(upvec) + (0, 0, 90);
  rope.upvec = upvec;
}

function function_8adf9421b35c7975(instance) {
  if(instance.gulagstate == "up" || instance.gulagstate == "raising") {
    return;
  }

  function_6c444ed7000a8a7a(instance);
  instance.gulagstate = "raising";
  instance.rope setscriptablepartstate("rope", "up");
  instance.gulagstate = "up";
}

function function_951f199b74754198(arena, instance) {
  arena endon(#"hash_e17e3924863f1752");

  if(instance.gulagstate == "down" || instance.gulagstate == "lowering") {
    return;
  }

  instance.gulagstate = "lowering";
  instance.rope setscriptablepartstate("rope", "down");
  wait 1;
  function_790f76a47f82ee8b(instance);
  instance.gulagstate = "down";
}

function function_790f76a47f82ee8b(instance) {
  instance.objidnum = objidpoolmanager::requestobjectiveid();

  if(instance.objidnum == -1) {
    return;
  }

  objidpoolmanager::objective_add_objective(instance.objidnum, "current", instance.rope.origin, "ui_map_icon_obj_ascender_rope");
  objidpoolmanager::update_objective_setbackground(instance.objidnum, 1);
  objidpoolmanager::update_objective_setzoffset(instance.objidnum, instance.rope.upvec[2] * -1 + 100);
  objidpoolmanager::function_eb808b97701a4793(instance.objidnum);

  foreach(player in instance.arena.arenaplayers) {
    objidpoolmanager::objective_playermask_addshowplayer(instance.objidnum, player);
  }
}

function function_6c444ed7000a8a7a(instance) {
  objidpoolmanager::returnobjectiveid(instance.objidnum);
  instance.objidnum = -1;
}

function function_54ed78cc17357cf7(instance, player, edgeindex, isvertical, isinverted, isgoingup) {
  if(instance.var_6a59f5d4a841951b && instance.gulagstate != "down") {
    s = spawnStruct();
    s.type = "HINT_NOBUTTON";
    s.string = &"";
    return s;
  }
}

function function_d69bd0745a606a64(instance, player, edgeindex, isinverted) {
  if(instance.var_6a59f5d4a841951b && instance.gulagstate != "down") {
    return 0;
  }
}

function function_7702bb79c11c53a4(arena) {
  foreach(ascender in arena.ascenders) {
    level thread function_8adf9421b35c7975(ascender);
    ascender setscriptablepartstate("top", "use");
  }
}

function function_5c995ec822643cf5(arena) {
  foreach(ascender in arena.ascenders) {
    ascender setscriptablepartstate("top", "off");

    if(ascender.gulagstate != "up") {
      ascender.rope setscriptablepartstate("rope", "end");
    }

    function_6c444ed7000a8a7a(ascender);
  }

  foreach(player in arena.arenaplayers) {
    if(!isDefined(player)) {
      continue;
    }

    if(isDefined(player.perks["specialty_ascender_scale"])) {
      player perk::removeperk("specialty_ascender_scale");
    }
  }
}

function function_7d8f74486b574fb7(player) {
  if(isDefined(player.perks["specialty_ascender_scale"])) {
    player perk::removeperk("specialty_ascender_scale");
  }
}

function function_ff2dbf303acbb71a(arena, overtimelength) {
  if(!function_f8b8053c0f685cb0(arena) || arena.var_897dad76b9210a1b) {
    return;
  }

  foreach(ascender in arena.ascenders) {
    if(ascender.gulagstate == "up" && arena.time <= overtimelength + 1) {
      level thread function_951f199b74754198(arena, ascender);
    }
  }
}

function function_952d1b07de47c66c(arena) {
  if(!function_f8b8053c0f685cb0(arena) || arena.var_897dad76b9210a1b) {
    return false;
  }

  foreach(player in arena.arenaplayers) {
    player perk::giveperk("specialty_ascender_scale");
    thread function_8e60e891027dcdd4(arena, player);
  }

  thread function_e9a48c687862a353(arena);
  return true;
}

function function_e9a48c687862a353(arena) {
  arena endon(#"hash_e17e3924863f1752");

  while(true) {
    if(function_2a8f38e613b32df6(arena)) {
      break;
    }

    waitframe();
  }

  foreach(ascender in arena.ascenders) {
    ascender.rope setscriptablepartstate("rope", "idle");
  }
}

function function_5b296b4a69eaafb1(arena) {
  if(!function_f8b8053c0f685cb0(arena) || arena.var_897dad76b9210a1b) {
    return false;
  }

  while(true) {
    if(function_2a8f38e613b32df6(arena)) {
      waitframe();
      continue;
    }

    if(arena.fightover) {
      waitframe();
      continue;
    }

    break;
  }

  return true;
}

function function_2a8f38e613b32df6(arena) {
  foreach(player in arena.arenaplayers) {
    if(player isonascender()) {
      return true;
    }
  }

  return false;
}

function function_8e60e891027dcdd4(arena, player) {
  arena endon(#"hash_e17e3924863f1752");

  while(true) {
    player waittill(#"ascender_detached", jumpdetach);

    if(!jumpdetach) {
      break;
    }
  }

  thread function_2004cbf0b57e0754(arena, player);
}

function function_2004cbf0b57e0754(arena, winner) {
  foreach(player in arena.arenaplayers) {
    if(isalive(player) && player != winner) {
      if(namespace_a8afdcd7738e364e::function_373b8665fd6de550()) {
        player thread br_gulag::gulagplayerlost(arena, "br_twotwo_gulag_lost_flag", 1);
        continue;
      }

      player thread br_gulag::gulagplayerlost(arena);
    }
  }

  foreach(ascender in arena.ascenders) {
    ascender setscriptablepartstate("top", "off");
  }

  arena notify(#"hash_e17e3924863f1752");

  if(namespace_a8afdcd7738e364e::function_373b8665fd6de550()) {
    winner br_twotwo_gulag::function_b206b7d8424937ba(arena, "br_twotwo_gulag_win_flag");
  }

  br_gulag::handleendarena(arena);
  arena notify(#"hash_6c9030906c04e6a4");
}