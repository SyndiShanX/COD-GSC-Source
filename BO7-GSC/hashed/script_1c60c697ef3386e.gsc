/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c60c697ef3386e.gsc
*********************************************/

#using scripts\mp\zm\points.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_2ac59eca80f26e71;

function private autoexec __init__system__() {
  system::register(#"hash_9253cd1059ac8b54", "profit_sharing", &pre_main, undefined);
}

function private pre_main() {
  utility::registersharedfunc("profit_sharing", #"add_to_player_score_override", &function_ed911cdbb38c6719);
}

function function_ed911cdbb38c6719(var_eb8fc40490886d0a, var_18484ecb85b885be, var_f73031792a7a61f4) {
  if(!isDefined(var_18484ecb85b885be)) {
    return false;
  }

  switch (var_18484ecb85b885be) {
    case #"profit_sharing":
    case #"powerup_bonus_points_team":
    case #"hash_495c0c1b33d9b414":
    case #"bgb_gift_card":
    case #"hash_94a335b456789386":
    case #"hash_9fbcf64817cd3e0c":
    case #"powerup_nuke":
    case #"hash_f0666fbe26b6cffa":
      return false;
    default:
      break;
  }

  if(!var_f73031792a7a61f4) {
    foreach(e_player in level.players) {
      if(isDefined(e_player) && self.team == e_player.team && e_player bgb::is_enabled("profit_sharing")) {
        if(isDefined(e_player.var_d2d61a0b77c6612) && arraycontains(e_player.var_d2d61a0b77c6612, self)) {
          e_player points::function_dba92d8d0d986e4d(#"profit_sharing", var_eb8fc40490886d0a);
          e_player playlocalsound(#"hash_12138bab37bdc070");
        }
      }
    }
  } else if(self.var_d2d61a0b77c6612.size > 0) {
    foreach(e_player in self.var_d2d61a0b77c6612) {
      if(isDefined(e_player) && self.team == e_player.team) {
        e_player points::function_dba92d8d0d986e4d(#"profit_sharing", var_eb8fc40490886d0a);
        e_player playlocalsound(#"hash_12138bab37bdc070");
      }
    }
  }

  return false;
}