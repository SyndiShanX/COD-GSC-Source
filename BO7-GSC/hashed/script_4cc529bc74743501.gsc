/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4cc529bc74743501.gsc
**********************************************/

#using scripts\common\system;

#namespace namespace_e33a9a1692d253eb;

function private autoexec __init__system__() {
  system::register(#"hash_85cceb72b0d862df", #"safe_area", undefined, &post_main);
}

function private post_main() {
  if(isofflinetoolrun(31)) {
    return;
  }

  interactions = [];

  foreach(node in level.safe_area.nodes) {
    if(node.enter.script_flag_set == "foot_rap" || node.enter.script_flag_set == "shoulder_rap") {
      interactions[interactions.size] = node.enter;
    }
  }

  level.var_db1ca16030498d75 = {
    #interactions: interactions
  };
}