/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_livingworld_vo.gsc
*******************************************************/

#using scripts\anim\dialogue;

#namespace namespace_592326a704e90ee3;

function function_897af5e2d6e4c0ce(human) {
  human endon(#"death");
  var_bf9e5f176507cd2a = randomintrange(1, 2);
  var_74f399cf58ad792d = [];
  var_74f399cf58ad792d[0] = 40;
  var_74f399cf58ad792d[1] = 500;
  var_74f399cf58ad792d[2] = 1000;
  sparams = function_264d08628743231c(var_74f399cf58ad792d, human.origin);

  if(!isDefined(sparams)) {
    return;
  }

  var_9cf99be27864dcab = 0;
  var_2c710eabb71e5cb4 = 0;

  foreach(enemy in sparams.var_26f1293839b73db4) {
    if(isPlayer(enemy)) {
      var_9cf99be27864dcab = 1;
      continue;
    }

    if(enemy.type == "zombie") {
      var_2c710eabb71e5cb4 = 1;
    }
  }

  if(var_9cf99be27864dcab && var_2c710eabb71e5cb4) {
    sparams.var_187651f72e52ddd4 = 2;
  } else if(var_9cf99be27864dcab) {
    sparams.var_187651f72e52ddd4 = 1;
  } else {
    sparams.var_187651f72e52ddd4 = 0;
  }

  var_43108200ba8cdde = [["_srtargetzombiecqb", "_srtargetplayercqb", "_srtargetmixedcqb"], ["_srtargetzombienoncqb", "_srtargetplayernoncqb", "_srtargetmixednoncqb"], ["_lrtargetzombie", "_lrtargetplayer", "_lrtargetmixed"]][sparams.var_149fffb1d20f87d0][sparams.var_187651f72e52ddd4];
  dialogue = "dx_zm_aigr_jnsg_jng" + var_bf9e5f176507cd2a + var_43108200ba8cdde;
  human dialogue::say_global(dialogue);
}

function private function_264d08628743231c(var_74f399cf58ad792d, origin) {
  player_team = level.players[0].team;

  if(!isDefined(player_team)) {
    return;
  }

  while(true) {
    foreach(var_149fffb1d20f87d0, max_dist in var_74f399cf58ad792d) {
      var_6f5c0bece5deb66e = getplayersandaiarrayinradius(origin, max_dist, player_team, "team_two_hundred");

      if(!isDefined(var_6f5c0bece5deb66e) || var_6f5c0bece5deb66e.size == 0) {
        continue;
      }

      var_26f1293839b73db4 = sortbydistance(var_6f5c0bece5deb66e, origin);
      return {
        #var_26f1293839b73db4: var_26f1293839b73db4, #var_149fffb1d20f87d0: var_149fffb1d20f87d0
      };
    }

    waitframe();
  }
}

function function_fff44f2c6fb01ef3(human) {
  human endon(#"death");
  var_bf9e5f176507cd2a = randomintrange(1, 2);
  dialogue = "dx_zm_aigr_jnsg_jng" + var_bf9e5f176507cd2a + "_teleportpanic";
  human dialogue::stop_dialogue();
  human dialogue::say_global(dialogue);
}