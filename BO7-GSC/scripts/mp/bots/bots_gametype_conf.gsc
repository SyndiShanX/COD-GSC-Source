/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_conf.gsc
**************************************************/

#using script_6276e85e5a96fa38;
#using script_66a15b717418650a;
#using scripts\common\weapon;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_personality;
#using scripts\mp\bots\bots_util;
#using scripts\mp\class;
#using scripts\mp\gameobjects;

#namespace bots_gametype_conf;

function main() {
  setup_callbacks();
  setup_bot_conf();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_conf_think;
  autopilot::initialize(undefined, undefined, ["bot_conf_think", "clear_script_goal_on"]);
}

function setup_bot_conf() {
  level.bot_tag_obj_radius = 200;
  level.bot_tag_allowable_jump_height = 38;

  thread function_9c6405dc99cc4646();
}

function function_9c6405dc99cc4646() {
  bots_util::bot_waittill_bots_enabled();
  setdevdvarifuninitialized(@ "hash_242f40f6d99b93e9", "<dev string:x24>");
  setdevdvarifuninitialized(@ "hash_934b83a4466df87a", "<dev string:x24>");

  while(true) {
    if(getdvarint(@ "hash_9cac85d6351e1df") == 1) {
      if(getdvarint(@ "hash_242f40f6d99b93e9") == 0) {
        foreach(tag in level.dogtags) {
          if(tag bot_can_tag_interact_with("<dev string:x26>") || tag bot_can_tag_interact_with("<dev string:x2d>")) {
            namespace_c54aa8935cdfac9f::bot_draw_circle(tag.curorigin, level.bot_tag_obj_radius, (1, 0, 0), 0, 16);
          }
        }
      } else {
        foreach(tag in level.dogtags) {
          if(tag bot_can_tag_interact_with("<dev string:x26>") || tag bot_can_tag_interact_with("<dev string:x2d>")) {
            namespace_c54aa8935cdfac9f::bot_draw_circle(tag.curorigin, 10, (0, 1, 0), 1, 16);
          }
        }

        foreach(player in level.participants) {
          if(!isDefined(player.team)) {
            continue;
          }

          if(isalive(player) && isDefined(player.tags_seen)) {
            foreach(tag in player.tags_seen) {
              if(tag.tag bot_can_tag_interact_with(player.team)) {
                linecolor = undefined;

                if(player.team != tag.tag.victim.team) {
                  linecolor = (1, 0, 0);
                } else {
                  linecolor = (0, 0, 1);
                }

                line(tag.tag.curorigin, player.origin + (0, 0, 20), linecolor, 1, 1);
              }
            }
          }
        }
      }
    }

    if(getdvarint(@ "hash_934b83a4466df87a") == 1) {
      foreach(tag in level.dogtags) {
        if(tag bot_can_tag_interact_with("<dev string:x26>") || tag bot_can_tag_interact_with("<dev string:x2d>")) {
          if(isDefined(tag.nearest_tacpoint)) {
            namespace_c54aa8935cdfac9f::bot_draw_cylinder(tag.nearest_tacpoint.groundpos, 10, 10, 0.05, undefined, (0, 0, 1), 1, 4);
            line(tag.curorigin, tag.nearest_tacpoint.groundpos, (0, 0, 1), 1, 1);
          }
        }
      }
    }

    wait 0.05;
  }
}

function bot_conf_think() {
  self notify(#"bot_conf_think");
  self endon(#"bot_conf_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.next_time_check_tags = gettime() + 500;
  self.tags_seen = [];
  childthread bot_watch_new_tags();

  if(self.personality == "camper") {
    self.conf_camper_camp_tags = randomint(100) < 70;

    if(!isDefined(self.conf_camping_tag)) {
      self.conf_camping_tag = 0;
    }
  }

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    var_e684562e1a7bb7c0 = isDefined(self.tag_getting);
    var_e3d7d9be2c1ccea6 = 0;

    if(var_e684562e1a7bb7c0 && self bothasscriptgoal()) {
      script_goal = self botgetscriptgoal();

      if(namespace_c54aa8935cdfac9f::bot_vectors_are_equal(self.tag_getting.ground_pos, script_goal)) {
        if(self botpursuingscriptgoal()) {
          var_e3d7d9be2c1ccea6 = 1;
        }
      } else if(namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8("kill_tag") && self.tag_getting bot_can_tag_interact_with(self.team)) {
        self.tag_getting = undefined;
        var_e684562e1a7bb7c0 = 0;
      }
    }

    self botsetflag("force_sprint", var_e3d7d9be2c1ccea6);
    self.tags_seen = bot_remove_invalid_tags(self.tags_seen);
    best_tag = bot_find_best_tag_from_array(self.tags_seen, 1);
    var_255bfc05d16a6c8 = isDefined(best_tag);

    if(var_e684562e1a7bb7c0 && !var_255bfc05d16a6c8 || !var_e684562e1a7bb7c0 && var_255bfc05d16a6c8 || var_e684562e1a7bb7c0 && var_255bfc05d16a6c8 && self.tag_getting != best_tag) {
      self.tag_getting = best_tag;
      self botclearscriptgoal();
      self notify(#"hash_e936cf932f4308e2");
      bots_personality::clear_camper_data();
      namespace_e66958b802aa4fc3::function_aa5538686842c98e("kill_tag");
    }

    if(isDefined(self.tag_getting)) {
      self.conf_camping_tag = 0;

      if(self.personality == "camper" && self.conf_camper_camp_tags) {
        var_1fe66d3ef9596bfd = 1;
        currentweapon = self getcurrentprimaryweapon();

        if(!isweapon(currentweapon) || weapon::isfistweapon(currentweapon) || class::ismeleeweapon(currentweapon)) {
          var_1fe66d3ef9596bfd = 0;
        }

        if(var_1fe66d3ef9596bfd) {
          self.conf_camping_tag = 1;

          if(bots_personality::should_select_new_ambush_point()) {
            if(bots_personality::function_d92294d5559340fd(self.tag_getting.ground_pos, 1000)) {
              childthread bot_camp_tag(self.tag_getting, "camp");
            } else {
              self.conf_camping_tag = 0;
            }
          }
        }
      }

      if(!self.conf_camping_tag) {
        if(!namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8("kill_tag")) {
          extra_params = spawnStruct();
          extra_params.script_goal_type = "objective";
          extra_params.objective_radius = level.bot_tag_obj_radius;
          extra_params.short_term_goal = 1;
          namespace_e66958b802aa4fc3::function_c26e2e035338c78e("kill_tag", self.tag_getting.ground_pos, 25, extra_params);
        }
      }
    }

    var_1b63e2d182bb9748 = 0;

    if(isDefined(self.additional_tactical_logic_func)) {
      var_1b63e2d182bb9748 = self[[self.additional_tactical_logic_func]]();
    }

    if(!isDefined(self.tag_getting)) {
      if(!var_1b63e2d182bb9748) {
        self[[self.personality_update_function]]();
      }
    }

    if(gettime() > self.next_time_check_tags) {
      self.next_time_check_tags = gettime() + 500;
      var_37f84fd64acda0d7 = bot_find_visible_tags();
      self.tags_seen = bot_combine_tag_seen_arrays(var_37f84fd64acda0d7, self.tags_seen);
    }

    if(getdvarint(@ "hash_9cac85d6351e1df") == 1 && getdvarint(@ "hash_242f40f6d99b93e9") == 0) {
      if(isDefined(self.tag_getting) && self.health > 0) {
        color = (0.5, 0, 0.5);

        if(self.team == "<dev string:x26>") {
          color = (1, 0, 1);
        }

        if(self.conf_camper_camp_tags) {
          color = (1, 0, 0);
        }

        line(self.origin + (0, 0, 40), self.tag_getting.curorigin + (0, 0, 10), color, 1, 1, 1);
      }
    }

    wait 0.05;
  }
}

function bot_can_tag_interact_with(team) {
  return gameobjects::caninteractwith(team);
}

function bot_check_tag_above_head(tag) {
  if(tag.on_navmesh) {
    self_eye_pos = self.origin + (0, 0, 55);

    if(distance2dsquared(tag.curorigin, self_eye_pos) < 144) {
      var_d224eee05dcdd4c4 = tag.curorigin[2] - self_eye_pos[2];

      if(var_d224eee05dcdd4c4 > 0) {
        if(var_d224eee05dcdd4c4 < level.bot_tag_allowable_jump_height) {
          if(!isDefined(self.last_time_jumped_for_tag)) {
            self.last_time_jumped_for_tag = 0;
          }

          if(gettime() - self.last_time_jumped_for_tag > 3000) {
            self.last_time_jumped_for_tag = gettime();
            thread bot_jump_for_tag();
          }
        } else {
          tag.on_navmesh = 0;
          return true;
        }
      }
    }
  }

  return false;
}

function bot_jump_for_tag() {
  self endon(#"death_or_disconnect");
  self botsetstance("stand");
  wait 1;
  self botpressbutton("jump");
  wait 1;
  self botsetstance("none");
}

function bot_watch_new_tags() {
  while(true) {
    if(isDefined(level.collectiblesettings)) {
      level waittill(#"hash_89391d390b578c05", newcollectible);
      level thread function_cca68727458cd14c(self, newcollectible);
      continue;
    }

    level waittill(#"hash_5ee4041e9fe23723", newtag);
    level thread function_cca68727458cd14c(self, newtag);
  }
}

function function_2a921d2771b99df4(tag_testing) {
  if(isDefined(tag_testing.on_navmesh)) {
    return false;
  }

  if(tag_testing.calculations_in_progress) {
    return false;
  }

  if(tag_testing.tag_moving) {
    return false;
  }

  return true;
}

function function_cca68727458cd14c(bot, newtag) {
  bot.next_time_check_tags = -1;

  if(isDefined(newtag)) {
    if(newtag.owner == bot || newtag.victim == bot || newtag.attacker == bot) {
      if(function_2a921d2771b99df4(newtag)) {
        thread function_22060d6b0e45b330(newtag);
        function_21311ed64055b55b(newtag);

        if(newtag.on_navmesh) {
          new_tag_struct = spawnStruct();
          new_tag_struct.origin = newtag.curorigin;
          new_tag_struct.tag = newtag;
          var_3df76df80cadd7a3[0] = new_tag_struct;
          bot.tags_seen = bot_combine_tag_seen_arrays(var_3df76df80cadd7a3, bot.tags_seen);
        }
      }
    }
  }
}

function bot_combine_tag_seen_arrays(var_36283f9a84ffc7f5, var_1e3c3cca4e0c8458) {
  new_array = var_1e3c3cca4e0c8458;

  foreach(new_tag in var_36283f9a84ffc7f5) {
    var_da06c42f5ee251c8 = 0;

    foreach(old_tag in var_1e3c3cca4e0c8458) {
      if(new_tag.tag == old_tag.tag && namespace_c54aa8935cdfac9f::bot_vectors_are_equal(new_tag.origin, old_tag.origin)) {
        var_da06c42f5ee251c8 = 1;
        break;
      }
    }

    if(!var_da06c42f5ee251c8) {
      new_array[new_array.size] = new_tag;
    }
  }

  return new_array;
}

function bot_is_tag_visible(tag, nearest_tacpoint_self) {
  if(function_2a921d2771b99df4(tag)) {
    thread function_22060d6b0e45b330(tag);
  }

  if(isDefined(tag.calculations_in_progress)) {
    return false;
  }

  if(!tag.on_navmesh) {
    return false;
  }

  if(!tag.var_4dcf5412f280ffd2) {
    tag.nearest_tacpoint = findclosesttacpointinsight(tag.curorigin);
    tag.var_4dcf5412f280ffd2 = 1;
  }

  var_8e3ad9939348b676 = tag.nearest_tacpoint;
  var_a81cd529caed79d4 = !isDefined(tag.on_navmesh);

  if(isDefined(var_8e3ad9939348b676) && (var_a81cd529caed79d4 || tag.on_navmesh)) {
    tacpoint_visible = var_8e3ad9939348b676 == nearest_tacpoint_self || tacpointsvisible(var_8e3ad9939348b676, nearest_tacpoint_self, 1);

    if(tacpoint_visible) {
      if(self function_6c6e0a8bb89a022e(tag.curorigin)) {
        return true;
      }
    }
  }

  return false;
}

function bot_find_visible_tags() {
  nearest_tacpoint_self = self getnearesttacpoint();
  visible_tags = [];

  if(isDefined(nearest_tacpoint_self) && isDefined(level.dogtags)) {
    foreach(tag in level.dogtags) {
      if(tag bot_can_tag_interact_with(self.team)) {
        add_tag = 0;

        if(tag.attacker == self || tag.victim == self) {
          if(function_2a921d2771b99df4(tag)) {
            level thread function_22060d6b0e45b330(tag);
            function_21311ed64055b55b(tag);
            add_tag = tag.on_navmesh;
          }
        } else if(bot_is_tag_visible(tag, nearest_tacpoint_self)) {
          add_tag = 1;
        }

        if(add_tag) {
          new_tag_struct = spawnStruct();
          new_tag_struct.origin = tag.curorigin;
          new_tag_struct.tag = tag;
          visible_tags[visible_tags.size] = new_tag_struct;
        }
      }
    }
  }

  if(isDefined(level.collectiblesettings)) {
    if(isDefined(nearest_tacpoint_self) && isDefined(level.collectibles)) {
      foreach(collectible in level.collectibles) {
        if(collectible bot_can_tag_interact_with(self.team)) {
          add_tag = 0;

          if(collectible.attacker == self || collectible.owner == self) {
            if(function_2a921d2771b99df4(collectible)) {
              level thread function_22060d6b0e45b330(collectible);
              function_21311ed64055b55b(collectible);
              var_f608a4c8a4ca546c = collectible.on_navmesh;
            }
          } else if(bot_is_tag_visible(collectible, nearest_tacpoint_self)) {
            var_f608a4c8a4ca546c = 1;
          }

          if(var_f608a4c8a4ca546c) {
            var_a739f0652646fb33 = spawnStruct();
            var_a739f0652646fb33.origin = collectible.origin;
            var_a739f0652646fb33.collectible = collectible;
            visible_tags[visible_tags.size] = var_a739f0652646fb33;
          }
        }
      }
    }
  }

  return visible_tags;
}

function function_22060d6b0e45b330(tag) {
  tag endon(#"reset");
  tag.calculations_in_progress = 1;
  tag.on_navmesh = bots_util::function_443e66298844a5a(tag.curorigin, 16, level.bot_tag_allowable_jump_height + 55);

  if(tag.on_navmesh) {
    tag.ground_pos = getgroundposition(tag.curorigin, 0, 256, 32);

    if(!isDefined(tag.ground_pos)) {
      tag.on_navmesh = 0;
    }
  }

  tag.calculations_in_progress = undefined;
}

function function_21311ed64055b55b(tag) {
  while(!isDefined(tag.on_navmesh)) {
    wait 0.05;
  }
}

function bot_find_best_tag_from_array(tag_array, var_ac99dbd403290005) {
  best_tag = undefined;

  if(tag_array.size > 0) {
    var_ae2b0e09ef126685 = 9999800001;

    foreach(tag_struct in tag_array) {
      num_allies_getting_tag = get_num_allies_getting_tag(tag_struct.tag);

      if(!var_ac99dbd403290005 || num_allies_getting_tag < 2) {
        var_be5e39729ed388c9 = distancesquared(tag_struct.tag.ground_pos, self.origin);

        if(var_be5e39729ed388c9 < var_ae2b0e09ef126685) {
          best_tag = tag_struct.tag;
          var_ae2b0e09ef126685 = var_be5e39729ed388c9;
        }
      }
    }
  }

  return best_tag;
}

function bot_remove_invalid_tags(tags) {
  valid_tags = [];

  foreach(tag_struct in tags) {
    if(!isDefined(tag_struct.tag.on_navmesh)) {
      continue;
    }

    if(tag_struct.tag.is_collected) {
      continue;
    }

    if(tag_struct.tag bot_can_tag_interact_with(self.team) && namespace_c54aa8935cdfac9f::bot_vectors_are_equal(tag_struct.tag.curorigin, tag_struct.origin)) {
      if(!bot_check_tag_above_head(tag_struct.tag)) {
        valid_tags[valid_tags.size] = tag_struct;
      }
    }
  }

  return valid_tags;
}

function get_num_allies_getting_tag(tag) {
  num = 0;

  foreach(player in level.participants) {
    if(!isDefined(player.team)) {
      continue;
    }

    if(player.team == self.team && player != self) {
      if(isai(player)) {
        if(player.tag_getting == tag) {
          num++;
        }

        continue;
      }

      if(distancesquared(player.origin, tag.curorigin) < 160000) {
        num++;
      }
    }
  }

  return num;
}

function bot_camp_tag(tag, goal_type, optional_endon) {
  self notify(#"bot_camp_tag");
  self endon(#"bot_camp_tag");
  self endon(#"hash_e936cf932f4308e2");

  if(isDefined(optional_endon)) {
    self endon(optional_endon);
  }

  self botsetscriptgoal(self.var_624c9f3d7225954, 0, goal_type, self.ambush_yaw);
  result = bots_util::bot_waittill_goal_or_fail();

  if(result == "goal") {
    var_8e3ad9939348b676 = tag.nearest_tacpoint;

    if(isDefined(var_8e3ad9939348b676)) {
      var_ee2b73b69a2b2e6f = self getnearesttacpoint();

      if(isDefined(var_ee2b73b69a2b2e6f)) {
        var_75ed9ce4d5888c0f = bots_util::function_f3e86dad4d2f79dc("bot_camp_tag -> tacpoint nearest bot", var_ee2b73b69a2b2e6f);
      } else {
        var_75ed9ce4d5888c0f = bots_util::function_f3e86dad4d2f79dc("bot_camp_tag -> self origin", self.origin);
      }

      var_75ed9ce4d5888c0f[var_75ed9ce4d5888c0f.size] = var_8e3ad9939348b676;
      childthread namespace_c54aa8935cdfac9f::bot_watch_tacpoints(var_75ed9ce4d5888c0f);
    }
  }
}