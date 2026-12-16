/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_35439e42e052044a.gsc
**********************************************/

#using scripts\mp\anim_scene.gsc;
#using scripts\common\scriptable;

#namespace namespace_f3c239118aea59ac;

function main() {
  function_aca3937c689bb737();
  scriptable::scriptable_addusedcallbackbypart("usable_left", &function_b4bae45cc0e61ecb);
  scriptable::scriptable_addusedcallbackbypart("usable_right", &function_b4bae45cc0e61ecb);
  scriptable::scriptable_addusedcallbackbypart("usable_front", &function_b4bae45cc0e61ecb);
}

function function_f3c239118aea59ac(samsite, player, dir) {
  level endon(#"game_ended");
  samsite setscriptablepartstate("usable_left", "unusable");
  samsite setscriptablepartstate("usable_front", "unusable");
  samsite setscriptablepartstate("usable_right", "unusable");
  samsite.scenenode = spawnStruct();
  samsite.scenenode.origin = samsite.origin;
  samsite.scenenode.angles = samsite.angles;

  if(isDefined(level.var_658bf7997c9582ee)) {
    if(isDefined(player)) {
      player thread[[level.var_658bf7997c9582ee]]();
    }
  }

  actorplayer = anim_scene::anim_scene_create_actor(player, "player_rig_sm", 1);
  c4 = spawn("script_model", actorplayer.entity gettagorigin("tag_accessory_right"));
  c4 hide();
  c4.angles = actorplayer.entity gettagangles("tag_accessory_right");
  c4 dontinterpolate();
  c4 linkTo(actorplayer.entity, "tag_accessory_right");

  if(isDefined(level.var_7af19f06db8f07ab)) {
    c4 setModel(level.var_7af19f06db8f07ab);
  } else {
    c4 setModel("offhand_2h_c4_prop_cp");
  }

  thread showc4(c4);
  c4 thread function_e162c795b774fd62();

  if(level.var_9a5624a6b320a884) {
    player.var_656c75764302edc1 = 1;
  }

  if(dir == "right") {
    anim_scene_finished = samsite.scenenode anim_scene::anim_scene([actorplayer], "samsite_plant_l");
  } else if(dir == "left") {
    anim_scene_finished = samsite.scenenode anim_scene::anim_scene([actorplayer], "samsite_plant_r");
  } else {
    anim_scene_finished = samsite.scenenode anim_scene::anim_scene([actorplayer], "samsite_plant_f");
  }

  if(level.var_9a5624a6b320a884) {
    player.var_656c75764302edc1 = 0;
    c4.var_70cd500a8c9cc0b5 = anim_scene_finished;
  }

  c4 unlink();
  actorplayer = undefined;

  if(isDefined(level.var_befa6e0ff93e696f)) {
    if(isDefined(player)) {
      player thread[[level.var_befa6e0ff93e696f]]();
    }
  }

  if(isDefined(level.var_dc5319508ce3eabe)) {
    detonate_success = [[level.var_dc5319508ce3eabe]](c4, samsite, player);

    if(!detonate_success) {
      c4 hide();
      return;
    }
  } else {
    function_a28c172366fab605(c4);
  }

  c4 setscriptablepartstate("effects", "explode");

  if(isDefined(level.var_f77217549447c32)) {
    if(isDefined(player)) {
      player thread[[level.var_f77217549447c32]]();
    }
  }

  wait 0.5;
  c4 delete();
}

function function_e162c795b774fd62() {
  wait 1;

  if(soundexists("weap_samsite_plant_c4")) {
    self playSound("weap_samsite_plant_c4");
  }
}

function showc4(c4) {
  c4 endon(#"death");
  wait 1;
  c4 show();
}

function function_b4bae45cc0e61ecb(instance, part, state, player, bautouse, usestring) {
  dir = "left";

  if(part == "usable_right") {
    dir = "right";
  } else if(part == "usable_front") {
    dir = "front";
  }

  function_f3c239118aea59ac(instance, player, dir);
}

function function_a28c172366fab605(c4) {
  currenttime = gettime();
  bombendtime = int(currenttime + 5000);
  var_f4f3f0356fef8102 = bombendtime - currenttime;

  while(var_f4f3f0356fef8102 > 0) {
    currenttime = gettime();
    var_f4f3f0356fef8102 = bombendtime - currenttime;

    if(var_f4f3f0356fef8102 < 1500) {
      if(var_f4f3f0356fef8102 <= 250) {
        if(soundexists("breach_warning_beep_05")) {
          c4 playSound("breach_warning_beep_05");
        }
      } else if(var_f4f3f0356fef8102 < 500) {
        if(soundexists("breach_warning_beep_04")) {
          c4 playSound("breach_warning_beep_04");
        }
      } else if(var_f4f3f0356fef8102 < 1500) {
        if(soundexists("breach_warning_beep_03")) {
          c4 playSound("breach_warning_beep_03");
        }
      } else if(soundexists("breach_warning_beep_02")) {
        c4 playSound("breach_warning_beep_02");
      }

      wait 0.25;
    } else if(var_f4f3f0356fef8102 < 3500) {
      if(soundexists("breach_warning_beep_02")) {
        c4 playSound("breach_warning_beep_02");
      }

      wait 0.5;
    } else {
      if(soundexists("breach_warning_beep_01")) {
        c4 playSound("breach_warning_beep_01");
      }

      wait 1;
    }

    if(var_f4f3f0356fef8102 < 0) {
      break;
    }
  }
}

#using_animtree("script_model");

function function_aca3937c689bb737() {
  level.scr_animtree["player_rig_sm"] = #animtree;
  level.scr_anim["player_rig_sm"]["samsite_plant_l"] = % iw9_sam_breach_charge_left;
  level.scr_eventanim["player_rig_sm"]["samsite_plant_l"] = % "iw9_sam_breach_charge_left";
  level.scr_anim["player_rig_sm"]["samsite_plant_r"] = % iw9_sam_breach_charge_right;
  level.scr_eventanim["player_rig_sm"]["samsite_plant_r"] = % "iw9_sam_breach_charge_right";
  level.scr_anim["player_rig_sm"]["samsite_plant_f"] = % iw9_cp_sam_breach_charge_front;
  level.scr_eventanim["player_rig_sm"]["samsite_plant_f"] = % "hash_7e94c3dd66a3eca0";
  level.scr_animtree["c4_prop"] = #animtree;
  level.scr_anim["c4_prop"]["samsite_plant_l"] = % iw9_cp_sam_breach_charge_left_c4;
  level.scr_anim["c4_prop"]["samsite_plant_r"] = % iw9_cp_sam_breach_charge_right_c4;
  level.scr_anim["c4_prop"]["samsite_plant_f"] = % iw9_cp_sam_breach_charge_front_c4;
}