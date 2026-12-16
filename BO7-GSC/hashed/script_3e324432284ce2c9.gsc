/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e324432284ce2c9.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\mp_agent;

#namespace namespace_abe3c6a0d1969d3c;

function function_cd44eebeae7412f5() {
  function_4a1c8c5acb9060c0();

  if(getdvarint(@ "hash_3def865b1007aa0a", 0) <= 0) {
    return;
  }

  level thread function_29e8ec99b1a0e758();
}

function private function_29e8ec99b1a0e758() {
  level endon(#"game_ended");
  ai_spawned = [];
  var_9f4fa755097b2803 = 0;
  setdvarifuninitialized(@ "hash_644b3f4397fa5d18", 10);
  setdvarifuninitialized(@ "hash_d01329968e8441bf", 500);

  while(true) {
    if(getdvarint(@ "hash_3def865b1007aa0a", 0) <= 0) {
      foreach(ai in ai_spawned) {
        if(isalive(ai)) {
          ai kill();
        }
      }

      return;
    }

    var_6a0c87b694612322 = getdvarint(@ "hash_644b3f4397fa5d18");
    var_6a0c87b694612322 = int(clamp(var_6a0c87b694612322, 0, 1000));
    setDvar(@ "hash_644b3f4397fa5d18", var_6a0c87b694612322);
    radius = getdvarint(@ "hash_d01329968e8441bf");
    radius = int(clamp(radius, 100, 1000));
    setDvar(@ "hash_d01329968e8441bf", radius);
    alive_ai = [];

    foreach(ai in ai_spawned) {
      if(isalive(ai)) {
        alive_ai[alive_ai.size] = ai;
      }
    }

    ai_spawned = alive_ai;

    if(ai_spawned.size > var_6a0c87b694612322 && ai_spawned.size > 0) {
      for(ai_index = var_6a0c87b694612322; ai_index < ai_spawned.size; ai_index++) {
        if(isalive(ai_spawned[ai_index])) {
          ai_spawned[ai_index] kill();
        }
      }
    } else if(ai_spawned.size < var_6a0c87b694612322) {
      var_9f4fa755097b2803++;

      if(level.players.size > 0) {
        target_player = level.players[var_9f4fa755097b2803 % level.players.size];

        if(isalive(target_player)) {
          radius = getdvarint(@ "hash_d01329968e8441bf");
          spawn_point = getrandomnavpoint(target_player.origin, radius);

          if(isDefined(spawn_point)) {
            spawn_point = getgroundposition(spawn_point, 8);
          }

          if(isDefined(spawn_point)) {
            aitype = getDvar(@ "hash_7c41690a3ff1013", "none");

            if(aitype != "none") {
              team = utility::get_enemy_team(target_player.team);
              team_override = getDvar(@ "hash_fa5440523090320", "none");

              if(team_override != "none") {
                team = team_override;
              }

              agent = mp_agent::spawnnewagentaitype(aitype, spawn_point, (0, 0, 0), team);

              if(isDefined(agent)) {
                agent.var_104b92bfbd83cbbb = "dev_spawned";
                ai_spawned[ai_spawned.size] = agent;
              }
            }
          }
        }
      }
    }

    waitframe();
  }
}

function private function_4a1c8c5acb9060c0() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a>", "<dev string:x49>", &function_175f6c764a47cb3f);
  devgui::function_581b7f2e243b8ae4("<dev string:x5c>", "<dev string:x65>");
  devgui::function_581b7f2e243b8ae4("<dev string:x7d>", "<dev string:x8a>");
  function_48fbfa25432a428a();
  devgui::function_77df7fe7dd273e10();
}

function private function_175f6c764a47cb3f() {
  iprintlnbold("<dev string:xa3>" + !getdvarint(@ "hash_3def865b1007aa0a", 0));
  setDvar(@ "hash_3def865b1007aa0a", !getdvarint(@ "hash_3def865b1007aa0a", 0));

  if(getdvarint(@ "hash_3def865b1007aa0a", 0) > 0) {
    level thread function_29e8ec99b1a0e758();
  }
}

function function_c3a83dd24de3fe0b(aitype) {
  if(!isDefined(level.var_1e26ddd83e046dab)) {
    level.var_1e26ddd83e046dab = [];
  }

  if(isDefined(level.var_1e26ddd83e046dab[aitype])) {
    return;
  }

  level.var_1e26ddd83e046dab[level.var_1e26ddd83e046dab.size] = aitype;
  devgui::function_9082edeb5db93280("<dev string:xbf>");
  devgui::function_cd4e263c1f3018ae(aitype, "<dev string:xe3>" + aitype, &function_d16e4bb39ed144dd);
  devgui::function_77df7fe7dd273e10();
  setdvarifuninitialized(@ "hash_7c41690a3ff1013", aitype);
}

function private function_d16e4bb39ed144dd(param) {
  aitype = param[0];
  setDvar(@ "hash_7c41690a3ff1013", aitype);
}

function private function_48fbfa25432a428a() {
  var_c289eb3d88bbddb7 = getaitypenames();

  foreach(var_53d1e26e735f3bc4 in var_c289eb3d88bbddb7) {
    aitypescriptbundle = getaitypescriptbundle(var_53d1e26e735f3bc4);
    var_b9e5e2d0fd71c15e = [];

    for(i = 0; i < aitypescriptbundle.charactertypes.size; i++) {
      var_fb4a0ee0ff160759 = aitypescriptbundle.charactertypes[i].character;

      if(var_fb4a0ee0ff160759 != "<dev string:x101>") {
        var_b9e5e2d0fd71c15e[var_b9e5e2d0fd71c15e.size] = var_fb4a0ee0ff160759;
      }
    }

    if(var_b9e5e2d0fd71c15e.size == 1) {
      devgui::function_cd4e263c1f3018ae("<dev string:x102>" + var_53d1e26e735f3bc4, "<dev string:x115>" + var_53d1e26e735f3bc4 + "<dev string:x123>" + i, &function_26adc60c062db44f);
      continue;
    }

    for(i = 0; i < var_b9e5e2d0fd71c15e.size; i++) {
      devgui::function_cd4e263c1f3018ae("<dev string:x102>" + var_53d1e26e735f3bc4 + "<dev string:x125>" + var_b9e5e2d0fd71c15e[i], "<dev string:x115>" + var_53d1e26e735f3bc4 + "<dev string:x123>" + i, &function_26adc60c062db44f);
    }
  }
}

function private function_26adc60c062db44f(params) {
  aitype = params[0];
  characterindex = int(params[1]);

  if(!isaitypenamevalid(aitype)) {
    println("<dev string:x127>" + aitype + "<dev string:x13e>");
    return;
  }

  origin = devgui::function_97024c0a6d1256a6();

  if(isDefined(origin)) {
    team = issubstr(aitype, "<dev string:x16f>") ? "<dev string:x176>" : undefined;
    agent = mp_agent::spawnnewagentaitype(aitype, origin, (0, 0, 0), team, undefined, undefined, characterindex);

    if(agent) {
      agent.var_104b92bfbd83cbbb = "<dev string:x187>";
      agent setgoalpos(agent.origin, getdvarint(@ "hash_7605218c522f333d", 500));
    }
  }
}

# /