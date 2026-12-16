/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_667d9902397e299f.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace skill_track_starter;

function autoexec main() {
  if(!common_item::items_isenabled()) {
    return;
  }

  utility::flag_wait("common_items_init");
  utility::registersharedfunc(#"skill_track_starter", #"hash_8c200c58339ff58a", &function_bdb3d8148f957d8e);
}

function private function_bdb3d8148f957d8e(params) {
  player = params.player;

  if(!isPlayer(player)) {
    return 0;
  }

  player endon(#"disconnect");

  if(params.bundle.subtype != "skill_track_starter") {
    return 0;
  }

  player utility::callsharedfunc(#"skills", #"hash_caf936d46b7e8c96");
  skilltrack = getscriptbundle(params.bundle.skilltrack);

  if(skilltrack && skilltrack.skills[0]) {
    player.skilllevel = 0;
    player.skilltrack = skilltrack;

    if(params.bundle.var_ac96606b616dd7b9) {
      foreach(skill in skilltrack.skills) {
        skillbundle = getscriptbundle(skill.skillbundle);

        if(skillbundle) {
          player.skilllevel++;
          player utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel);
          continue;
        }

        assertmsg("<dev string:x24>" + skill.skillbundle + "<dev string:x41>" + skill.ref + "<dev string:x4d>" + skilltrack.ref + "<dev string:x5e>");
      }
    } else if(skilltrack.skills[0] && skilltrack.skills[0].var_361cdcaa190a34e3) {
      var_7f95c4d13c35cdd5 = getscriptbundle(skilltrack.skills[0].skillbundle);

      if(var_7f95c4d13c35cdd5) {
        player.skilllevel++;
        player utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_7f95c4d13c35cdd5.skillref, var_7f95c4d13c35cdd5.skilllevel);
      } else {
        assertmsg("<dev string:x24>" + skill.skillbundle + "<dev string:x41>" + skill.ref + "<dev string:x4d>" + skilltrack.ref + "<dev string:x5e>");
      }
    }

    return;
  }

  assertmsg("<dev string:x83>" + skilltrack.ref + "<dev string:x8f>");
}