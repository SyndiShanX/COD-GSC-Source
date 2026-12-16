/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68b97d9e79132ec0.gsc
**********************************************/

#using scripts\common\anim;
#using scripts\common\values;

#namespace anim_scene;
#using_animtree("script_model");

function anim_scene_create_actor(entity, animname, is_player, player_rig_visible, disable_weapons, maintain_swimming) {
  actor = spawnStruct();
  actor.entity = entity;
  actor.animname = animname;
  actor.interruptable = 0;
  actor.interrupted = 0;
  actor.endscene = 0;
  actor.forceendscene = 0;

  if(is_player) {
    actor.is_player = is_player;

    if(isDefined(player_rig_visible)) {
      actor.player_rig_visible = player_rig_visible;
    } else {
      actor.player_rig_visible = 1;
    }

    if(isDefined(disable_weapons)) {
      actor.disable_weapons = disable_weapons;
    } else {
      actor.disable_weapons = 1;
    }

    if(isDefined(maintain_swimming)) {
      actor.maintain_swimming = maintain_swimming;
    } else {
      actor.maintain_swimming = 0;
    }
  } else {
    actor.is_player = 0;
    actor.entity.animname = actor.animname;
    actor.entity useanimtree(#animtree);
  }

  return actor;
}

function anim_scene_set_actor_interruptable(var_594e5a5aff720a2, interrupt_anime, first_frame) {
  self.interruptable = var_594e5a5aff720a2;

  if(isDefined(interrupt_anime)) {
    self.interrupt_anime = interrupt_anime;

    if(isDefined(first_frame)) {
      self.interrupt_first_frame = first_frame;
      return;
    }

    self.interrupt_first_frame = 0;
  }
}

function anim_scene(actors, anime, start_scene, end_scene, tag, blend_in_time, var_7fe2cc866c70cb5, var_f1621873095a52a8) {
  foreach(actor in actors) {
    actor.interrupted = 0;
    actor.endscene = 0;
  }

  result = _anim_scene_internal(actors, anime, 0, tag, start_scene, end_scene, blend_in_time, var_7fe2cc866c70cb5, var_f1621873095a52a8);

  if(result) {
    return 1;
  }

  return 0;
}

function anim_scene_loop(actors, anime, start_scene, end_scene, tag, blend_in_time, var_7fe2cc866c70cb5, var_f1621873095a52a8) {
  foreach(actor in actors) {
    actor.interrupted = 0;
    actor.endscene = 0;
  }

  _anim_scene_internal(actors, anime, 1, tag, start_scene, end_scene, blend_in_time, var_7fe2cc866c70cb5, var_f1621873095a52a8);
  var_5dfe84eb0216d802 = 1;

  foreach(actor in actors) {
    if(!actor.endscene) {
      var_5dfe84eb0216d802 = 0;
      break;
    }
  }

  return var_5dfe84eb0216d802;
}

function anim_scene_stop(force_end_scene) {
  if(force_end_scene) {
    self notify(#"anim_scene_force_end");
    return;
  }

  self notify(#"stop_scene");
}

function anim_scene_stop_actor(actor) {
  actor.endscene = 1;
}

function _anim_scene_internal(actors, anime, looping, tag, start_scene, end_scene, blend_in_time, var_7fe2cc866c70cb5, var_f1621873095a52a8) {
  self endon(#"hash_8a7be52b44206c1e");

  if(!isDefined(start_scene)) {
    start_scene = 1;
  }

  if(!isDefined(end_scene)) {
    end_scene = 1;
  }

  assert(isarray(actors));

  foreach(actor in actors) {
    assert(isstruct(actor), "<dev string:x24>");
    assert(isDefined(actor.entity), "<dev string:x86>");
    assert(!actor.is_player || isalive(actor.entity) && !isDefined(actor.entity.fauxdead), "<dev string:xb5>");
  }

  if(!end_scene && !looping) {
    function_4910321691ca305e(actors, anime);
  }

  thread _anim_scene_ender_think(actors);
  thread _anim_scene_force_end_think(actors);
  scene_duration = 0;
  thread _anim_scene_interrupt_think(actors, tag, end_scene);

  if(start_scene) {
    if(!isDefined(blend_in_time)) {
      blend_in_time = 0.4;
    }

    if(!isDefined(var_7fe2cc866c70cb5)) {
      var_7fe2cc866c70cb5 = 0.8;
    }

    _anim_scene_internal_blend_in(actors, anime, tag, blend_in_time, var_f1621873095a52a8);
    _anim_scene_internal_finish_blend(actors, blend_in_time, var_7fe2cc866c70cb5);
  }

  _anim_scene_internal_start_anims(actors, anime, looping, tag);

  if(!looping) {
    foreach(actor in actors) {
      actor.animduration = _anim_scene_internal_get_anim_duration(actor, anime);

      if(actor.animduration > scene_duration) {
        scene_duration = actor.animduration;
      }
    }

    foreach(actor in actors) {
      if(actor.animduration < scene_duration) {
        thread _anim_scene_actor_end_interrupt_think(actor);
      }
    }
  }

  if(looping) {
    self waittill(#"never");
  } else {
    wait scene_duration;
  }

  waittillframeend();
  self notify(#"hash_a269e2d575ee4c57");

  if(end_scene) {
    _anim_scene_internal_end(actors);
  }

  return true;
}

function _anim_scene_internal_blend_in(actors, anime, tag, blend_in_time, var_f1621873095a52a8) {
  foreach(actor in actors) {
    if(actor.is_player) {
      if(var_f1621873095a52a8) {
        rig_model = "viewhands_base_iw8";
        actor.player_rig = spawn("script_model", actor.entity.origin);
        actor.player_rig setModel(rig_model);
        actor.player_rig.animname = actor.animname;
        actor.player_rig useanimtree(#animtree);
        actor.player_rig hide();
      } else {
        actor.player_rig = spawn("script_arms", actor.entity.origin, 0, 0, actor.entity);
        actor.player_rig.animname = actor.animname;
        actor.player_rig useanimtree(#animtree);
        actor.player_rig hide();
        actor.player_rig.entity = actor.entity;
      }

      animation::anim_first_frame_solo(actor.player_rig, anime, tag);
      actor.entity setstance(get_actor_stance(actor));
      actor.entity playerlinktoblend(actor.player_rig, "tag_player", blend_in_time, 0, 0, 1, 1, actor.maintain_swimming);

      if(actor.disable_weapons) {
        actor.entity val::set("anim_scene", "weapon", 0);
        actor.entity val::set("anim_scene", "weapon_switch", 0);
      }
    }
  }
}

function get_actor_stance(actor) {
  var_7237854e3be197ca = actor.entity.anim_scene_stance_override;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return "stand";
}

function _anim_scene_internal_finish_blend(actors, blend_in_time, var_7fe2cc866c70cb5) {
  waitdiff = var_7fe2cc866c70cb5 - blend_in_time;

  if(waitdiff > 0) {
    wait blend_in_time;

    foreach(actor in actors) {
      if(actor.interrupted) {
        continue;
      }

      if(actor.is_player) {
        actor.entity playerlinktodelta(actor.player_rig, "tag_player", 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, actor.maintain_swimming);
      }
    }

    wait waitdiff;

    foreach(actor in actors) {
      if(actor.interrupted) {
        continue;
      }

      if(actor.is_player) {}
    }

    return;
  }

  wait blend_in_time;

  foreach(actor in actors) {
    if(actor.interrupted) {
      continue;
    }

    if(actor.is_player) {
      actor.entity playerlinktodelta(actor.player_rig, "tag_player", 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, actor.maintain_swimming);
    }
  }
}

function _anim_scene_internal_get_anim_duration(actor, anime) {
  scene_duration = 0;

  if(actor.is_player) {
    thisduration = getanimlength(level.scr_anim[actor.player_rig.animname][anime]);

    if(thisduration > scene_duration) {
      scene_duration = thisduration;
    }
  } else {
    thisduration = getanimlength(level.scr_anim[actor.animname][anime]);

    if(thisduration > scene_duration) {
      scene_duration = thisduration;
    }
  }

  return scene_duration;
}

function _anim_scene_internal_start_anims(actors, anime, looping, tag) {
  foreach(actor in actors) {
    if(actor.interrupted) {
      continue;
    }

    if(actor.is_player) {
      if(looping) {
        assert(isarray(level.scr_eventanim[actor.animname][anime]) && level.scr_eventanim[actor.animname][anime].size == 1, "<dev string:xdf>" + actor.animname + "<dev string:x11b>" + anime + "<dev string:x120>");
        actor.entity playanimscriptsceneevent("scripted_scene", level.scr_eventanim[actor.animname][anime][0]);
      } else {
        assert(!isarray(level.scr_eventanim[actor.animname][anime]), "<dev string:xdf>" + actor.animname + "<dev string:x11b>" + anime + "<dev string:x186>");
        actor.entity playanimscriptsceneevent("scripted_scene", level.scr_eventanim[actor.animname][anime]);
      }

      if(isDefined(level.scr_viewmodelanim[actor.animname][anime]) && !actor.entity.blockviewmodelanim) {
        if(looping) {
          assert(isarray(level.scr_viewmodelanim[actor.animname][anime]) && level.scr_viewmodelanim[actor.animname][anime].size == 1, "<dev string:x1b3>" + actor.animname + "<dev string:x11b>" + anime + "<dev string:x120>");
          actor.entity playviewmodelanim(level.scr_viewmodelanim[actor.animname][anime][0]);
        } else {
          assert(!isarray(level.scr_viewmodelanim[actor.animname][anime]), "<dev string:x1b3>" + actor.animname + "<dev string:x11b>" + anime + "<dev string:x186>");
          actor.entity playviewmodelanim(level.scr_viewmodelanim[actor.animname][anime]);
        }
      }

      if(actor.player_rig_visible && isDefined(actor.player_rig) && !actor.entity getcamerathirdperson()) {
        actor.player_rig showonlytoplayer(actor.entity);
      }

      if(looping) {
        thread animation::anim_loop_solo(actor.player_rig, anime, "stop_scene", tag);
      } else {
        thread animation::anim_single_solo(actor.player_rig, anime, tag);
      }

      continue;
    }

    if(looping) {
      thread animation::anim_loop_solo(actor.entity, anime, "stop_scene", tag);
      continue;
    }

    thread animation::anim_single_solo(actor.entity, anime, tag);
  }
}

function _anim_scene_internal_end(actors) {
  foreach(actor in actors) {
    if(actor.interrupted) {
      continue;
    }

    if(actor.is_player) {
      actor.entity val::reset_all("anim_scene");
      actor.entity unlink();
      actor.player_rig delete();
      actor.player_rig = undefined;
    }
  }
}

function _anim_scene_ender_think(actors) {
  self endon(#"hash_a269e2d575ee4c57");
  self endon(#"hash_8a7be52b44206c1e");
  self waittill(#"stop_scene");

  foreach(actor in actors) {
    actor.endscene = 1;
  }
}

function _anim_scene_force_end_think(actors) {
  self endon(#"hash_a269e2d575ee4c57");
  self endon(#"hash_8a7be52b44206c1e");
  self waittill(#"anim_scene_force_end");

  foreach(actor in actors) {
    actor.forceendscene = 1;
  }
}

function _anim_scene_actor_end_interrupt_think(actor) {
  self endon(#"hash_a269e2d575ee4c57");
  self endon(#"hash_8a7be52b44206c1e");
  wait actor.animduration;

  if(!actor.interrupted) {
    actor.endscene = 1;
  }
}

function _anim_scene_interrupt_think(actors, tag, end_scene) {
  self endon(#"hash_a269e2d575ee4c57");
  self endon(#"hash_8a7be52b44206c1e");

  while(true) {
    interrupted = 0;

    while(true) {
      wait 0.05;

      foreach(actor in actors) {
        if(actor.endscene || actor.forceendscene || !isDefined(actor.entity) || actor.is_player && !isalive(actor.entity) || actor.is_player && isDefined(actor.entity.fauxdead)) {
          if(!actor.interrupted) {
            interrupted = 1;
            break;
          }
        }
      }

      if(interrupted) {
        break;
      }
    }

    var_c884404062a0c5b3 = 1;

    foreach(actor in actors) {
      actordead = 0;

      if(!isDefined(actor.entity) || actor.is_player && !isalive(actor.entity) || actor.is_player && isDefined(actor.entity.fauxdead)) {
        actordead = 1;
      }

      if(!actordead && !actor.endscene && !actor.forceendscene && !actor.interruptable) {
        var_c884404062a0c5b3 = 0;
        continue;
      }

      actor.interrupted = 1;

      if(actordead && !actor.is_player) {
        continue;
      }

      if(actor.is_player) {
        if((end_scene || actor.forceendscene) && !actordead) {
          actor.entity val::reset_all("anim_scene");
          actor.entity stopanimscriptsceneevent();
          actor.entity unlink();
          actor.entity setOrigin(actor.entity.origin + (0, 0, 1));
        }

        if(end_scene || actor.forceendscene || actordead) {
          if(isent(actor.player_rig)) {
            actor.player_rig delete();
            actor.player_rig = undefined;
          }
        }

        continue;
      }

      if(isDefined(actor.interrupt_anime)) {
        if(actor.interrupt_first_frame) {
          thread animation::anim_first_frame_solo(actor.entity, actor.interrupt_anime, tag);
        } else {
          actor.entity stopanimScripted();
          thread animation::anim_single_solo(actor.entity, actor.interrupt_anime, tag);
        }

        continue;
      }

      actor.entity stopanimScripted();

      if(actor.entity.classname == "script_model" || actor.entity.code_classname == "script_model") {
        actor.entity scriptmodelclearanim();
      }
    }

    if(var_c884404062a0c5b3) {
      self notify(#"hash_8a7be52b44206c1e");
      return;
    }
  }
}

function function_4910321691ca305e(actors, anime) {
  scenelength = 0;

  for(i = 0; i < actors.size; i++) {
    actor = actors[i];
    thisduration = getanimlength(level.scr_anim[actor.animname][anime]);

    if(i == 0) {
      scenelength = thisduration;
      continue;
    }

    if(thisduration != scenelength) {
      iprintlnbold("<dev string:x1f3>");
    }
  }
}

# /