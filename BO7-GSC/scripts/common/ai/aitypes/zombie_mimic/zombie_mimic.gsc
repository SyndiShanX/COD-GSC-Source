/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_mimic\zombie_mimic.gsc
*******************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_1bfe8e965532ee8a;
#using script_2b2668e14790af3f;
#using script_40510196b9a59795;
#using script_5133812eb5db429a;
#using scripts\common\ai\aitypes\zombie_mimic\zombie_mimic_prop_spawn.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_mimic;

function precache(classname, aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("player_grabbed_by_mimic_fx", settings.var_b25f3bcabe238bd8);
    utility::add_fx("player_bitten_by_mimic_fx", settings.var_3c526f9cc68fe4b4);
    utility::add_fx("player_hit_by_mimic_ranged_attack_fx", settings.var_b2c1e3de26fca6ef);

    if(settings.weakpointvfx) {
      utility::add_fx("mimic_weakspot_impact_fx", settings.weakpointvfx);
    }
  }

  namespace_a3764ff99ce0cd56::function_2ff4d4f70bcc117c(aitypescriptbundle);
}

function private function_605e0a8069ae6367(params) {
  namespace_91008ffc8e6a145f::function_8f05b2a89b922dd6();
  zombie_melee::function_7919d25c0559f49a();
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_d5250e7181797cd0);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add(#"on_ai_killed", &function_8aa77779eb1a5e0b);
  callback::get_template(self.animsetname) callback::add("on_entity_revealed", &function_c324319cb0998b2a);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_2802303eac82dd24);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_f31324b865459466);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("poisoned", &function_91e753b101229a2);
  callback::get_template(self.animsetname) callback::add("poisoned_end", &function_8c2a60ae74d8ce34);
  callback::get_template(self.animsetname) callback::add("wraith_burned", &function_9a92f215ba32b261);
  callback::get_template(self.animsetname) callback::add("wraith_burned_end", &function_c9afe0de75edf987);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("zombie_melee_pre", &function_228e8912965dd65f);
}

function function_8b0cbc74310f3dab(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_605e0a8069ae6367);
  self.allowpain = 0;
  self.var_f579b144d4fc9343 = 0;
  self.var_f973cd6411ffa6e2 = squared(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.grabattackdistance);
  self.var_5fe4d069d4c73e7c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.grabattackdamage * (self.var_fe048a2106d8ef00[#"grab_damage"] ?? 1);
  self.var_58097281ffdb687d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3daf0e351ab38c71 * 1000;
  self.var_56bfff892004a1af = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_27fe4da3d0d73b63;
  self.var_75a5a99c161237dc = tan(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b127ae6083ddef23);
  self.var_78d263837707ae0 = "player_grabbed_by_mimic_fx";
  zombie_melee::function_2cc3729a3cdeadbf("walk", 100);
  zombie_melee::function_2cc3729a3cdeadbf("run", 120);
  callback::add("on_zombie_ai_spawned", &function_67c29d368b137cf9);
  callback::add("on_entity_hidden_in_prop", &function_f600831f6db0c4de);
  zombie_melee::function_81d434ad7966b6f4();
  function_6145630ffcbccf2a(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f96fdf1a5c1afe1d);
  namespace_91008ffc8e6a145f::function_574b40e97ae60290();
  thread initscriptable();
  return anim.success;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  utility::function_32b24db3127bff40("base", "base_on");
  utility::function_32b24db3127bff40("mouth", "mouth_on");
}

function private function_8aa77779eb1a5e0b(params) {
  if(isPlayer(params.eattacker) && !self.var_d83ee93b825fe910) {
    params.eattacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"mimic_swindled");
  }
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    if(utility::ent_flag("locust_ww_burned")) {
      body utility::function_32b24db3127bff40("burned_locust_ww", "burned_dead");
    } else if(utility::ent_flag("locust_ww_burned_pap")) {
      body utility::function_32b24db3127bff40("burned_locust_ww_pap", "burned_dead");
    }

    body utility::function_32b24db3127bff40("gib_head", "gibbed");
    wait 1.5;
    body = zombie_utils::function_4e99fb1239980783(params);

    if(isDefined(body)) {
      body hide();
    }

    wait 1;
    body = zombie_utils::function_4e99fb1239980783(params);

    if(isDefined(body)) {
      body delete();
    }
  }
}

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
}

function private function_91e753b101229a2(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("poisoned", "poisoned_on");
}

function private function_8c2a60ae74d8ce34(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("poisoned");
  utility::function_7c10ea82c1e305b8("poisoned", "poisoned_off");
}

function private function_9a92f215ba32b261(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("wraith_burned", "wraith_burned_on");
}

function private function_c9afe0de75edf987(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("wraith_burned");
  utility::function_7c10ea82c1e305b8("wraith_burned", "wraith_burned_off");
}

function private function_2080c9a8a657bc17(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_on");
}

function private function_ef6cb4c9a207699d(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_2b8879e19ccaeef3(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
}

function private function_aa4be0297708a8fa(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on_thermite");
}

function private function_8b959aabb4069e99(var_33fdfc6a4e62e0b3) {
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_2802303eac82dd24(attacker) {
  self.var_2dfd8b4c56744f49 = 1;
  self.var_cab75db7e9e5b64c = self.maxhealth * 0.2;
  zombie_utils::function_a8ce00e0448cb6f0("run", "turned", 26);
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
  utility::function_32b24db3127bff40("mouth", "mouth_turned");
}

function private function_f31324b865459466(params) {
  utility::function_32b24db3127bff40("mouth", "mouth_on");
}

function private function_d5250e7181797cd0(params) {
  if(params.metabonename == "weakspot_mouth") {
    if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.weakpointvfx) {
      playFXOnTag(utility::getfx("mimic_weakspot_impact_fx"), self, "tag_weakpoint_mouth");
    }
  }
}

function function_228e8912965dd65f(params) {
  var_5ddea964f429e3cf = params.meleetarget;
  n_damage = self.var_cab75db7e9e5b64c ?? params.meleedamage;

  if(isai(var_5ddea964f429e3cf) && n_damage >= var_5ddea964f429e3cf.health) {
    var_5ddea964f429e3cf.ragdollimpactvector = (anglesToForward(self.angles) + (0, 0, 0.4)) * 6000;
    var_5ddea964f429e3cf.ragdollhitloc = "torso_lower";
    var_5ddea964f429e3cf.do_immediate_ragdoll = 1;
  }
}

function function_f3f333a97d05526f(taskid, params) {
  if(!isDefined(self.var_82209d06b3fad29d) || !self.var_82209d06b3fad29d.size) {
    namespace_a3764ff99ce0cd56::function_3d3b310d86c29df7(self);
  }

  namespace_3f4302086f947316::function_47a568ea856f2a8e();
  return anim.success;
}

function function_345b519ddc376e4(taskid, params) {
  if(asm::asm_ephemeraleventfired("finish_hide", "end")) {
    return anim.success;
  }

  return anim.running;
}

function function_e8e4d11ba280454(taskid, params) {
  function_edd0941fe9acf103();
  namespace_a3764ff99ce0cd56::function_e51a7d37ed94f968(self);
}

function function_fd0636371f71d2e6() {
  if(level.var_67625bb718718d94 && !self.var_2dfd8b4c56744f49 && !self.hidden_in_prop && (isDefined(self.var_82209d06b3fad29d) || namespace_a3764ff99ce0cd56::function_c773aa6557802d5(1))) {
    self function_786bb6aa1b76c7ee("should_hide", 1);
    return true;
  }

  return false;
}

function function_edd0941fe9acf103() {
  if(self.hidden_in_prop) {
    return;
  }

  self function_786bb6aa1b76c7ee("should_hide", 0);

  if(isDefined(self.var_82209d06b3fad29d)) {
    self.var_82209d06b3fad29d = function_5713d46873b29625(self.var_82209d06b3fad29d);
  }

  props = self.var_82209d06b3fad29d;
  var_b1f3dccf5a1b9bb7 = self.var_b1f3dccf5a1b9bb7;
  var_558a437baac21cc3 = !isDefined(var_b1f3dccf5a1b9bb7);

  if(isDefined(var_b1f3dccf5a1b9bb7) && isDefined(var_b1f3dccf5a1b9bb7.var_c47c1baf88389769)) {
    level thread namespace_a3764ff99ce0cd56::function_c727c09ec08aed83(var_b1f3dccf5a1b9bb7);
    props = arrayremove(props, var_b1f3dccf5a1b9bb7);
    var_b1f3dccf5a1b9bb7 = undefined;
    var_558a437baac21cc3 = props.size == 0;
  }

  if(var_558a437baac21cc3 && namespace_a3764ff99ce0cd56::function_c773aa6557802d5(1, self)) {
    namespace_a3764ff99ce0cd56::function_c6b4aadecefb2d63(self.origin, self, undefined, self.var_df2abbdf0dd862f7);
    return;
  }

  if(isDefined(var_b1f3dccf5a1b9bb7)) {
    var_b1f3dccf5a1b9bb7.origin = self.origin;
  } else if(isDefined(props)) {
    var_b1f3dccf5a1b9bb7 = props[0];
  } else {
    return;
  }

  namespace_a3764ff99ce0cd56::function_c9f4c7f5803b1ce5(props, self, var_b1f3dccf5a1b9bb7);
}

function private function_67c29d368b137cf9(params) {
  callback::callback("mimic_spawned");
  self endon(#"death");
  waitframe();

  if(level.var_67625bb718718d94 && !self.hidden_in_prop && self.var_e1994f7442414a09) {
    namespace_a3764ff99ce0cd56::function_3d3b310d86c29df7(self);
    function_edd0941fe9acf103();
    namespace_a3764ff99ce0cd56::function_e51a7d37ed94f968(self);
  }
}

function private function_f600831f6db0c4de(prop) {
  self clearpath();
  self function_786bb6aa1b76c7ee("hidden_in_prop", 1);
  val::set("mimic", "hide", 1);
  val::set("mimic", "ignore_cleanup", 1);
  val::set("mimic", "damage", 0);
  val::set("mimic", "ignoreme", 1);
}

function private function_c324319cb0998b2a(params) {
  self endon(#"death");
  self function_786bb6aa1b76c7ee("hidden_in_prop", 0);
  var_d29aafaaeff765cd = utility::array_random(params.var_ea8a8c50c7c7f096);
  self.favoriteenemy = var_d29aafaaeff765cd;
  prop = self.var_b1f3dccf5a1b9bb7;
  angles = prop.angles ?? self.angles;
  origin = prop.origin ?? self.origin;
  activator = undefined;

  if(isDefined(params.var_ea8a8c50c7c7f096) && isent(params.var_ea8a8c50c7c7f096[0])) {
    activator = params.var_ea8a8c50c7c7f096[0];
    angles = vectortoangles(activator.origin - origin);
  }

  playFX(utility::getfx("mimic_prop_emerge_fx"), origin, anglesToForward(angles));
  self forceteleport(origin, angles, 10000, 1);
  wait 0.5;
  val::reset_all("mimic");
  self setsolid(1);
  self.hidden_in_prop = undefined;
  dist_sq = 0;

  if(isDefined(activator)) {
    dist_sq = distancesquared(activator.origin, self.origin);
  }

  if(isPlayer(activator) && dist_sq < self.var_f973cd6411ffa6e2 && activator val::get("allow_grab") && !function_4c376f4e2258a53(self gettagorigin("j_spine4"), self.angles) && self tagexists("tag_player")) {
    thread mimic_emerge_grab(activator);
  } else {
    animname = "emerge";

    if(dist_sq > squared(200)) {
      if(isDefined(activator)) {
        var_81bff42b2b23515c = self getcentroid();
        end_point = var_81bff42b2b23515c + vectorNormalize(activator getcentroid() - var_81bff42b2b23515c) * 200;

        if(trace::ray_trace_passed(var_81bff42b2b23515c, end_point, undefined, trace::create_default_contents(1))) {
          animname = "emerge_sprint";
        }
      }
    }

    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc(animname, animname, origin, angles);
  }

  function_ed482d425e7163d1();
}

function function_ed482d425e7163d1() {
  players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(self.origin, 200);

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player utility::knockback_flat(player.origin - self.origin, 400);
  }
}

function function_6145630ffcbccf2a(var_1c8f88e35704cf91) {
  thread function_c1583b59d9b9ef64();

  if(var_1c8f88e35704cf91) {
    thread function_c4dfb86154d91b24();
  }

  self._blackboard.var_3c7d7ae944556d92 = int(self.var_d6894f01a36b4ff3.var_26c04115883926d8 * 1000);
  self._blackboard.var_3c5a84e9442f3bd8 = int(self.var_d6894f01a36b4ff3.var_26e35715885f9ef2 * 1000);
  self._blackboard.var_d751dec818290f98 = self.var_d6894f01a36b4ff3.var_9d909c03fc59c1b1;
}

function private function_c1583b59d9b9ef64() {
  self endon(#"death");

  while(true) {
    self waittill(#"ranged_attack_enemy_start");
    self.var_acf8b972ccf4d256 = self.enemy;
    namespace_ad26fae8b8e8dfb9::function_8b1372bc3a2d158e();
  }
}

function private function_c4dfb86154d91b24() {
  self endon(#"death");
  self.var_78171ffded5f0cf1 = 0;

  while(true) {
    wait 0.5;

    if(self.hidden_in_prop || !isDefined(self.enemy) || isDefined(self.target_attractor)) {
      continue;
    }

    if(self.var_78171ffded5f0cf1 > gettime() || distancesquared(self.enemy.origin, self.origin) < 90000) {
      continue;
    }

    if(!function_cec1a4b7de22b436(self.enemy, 15)) {
      continue;
    }

    var_2fe5a7fc8f3b7a0 = [self.enemy];
    var_62014cf6653d5664 = physics_querypoint(self.enemy.origin, 500, physics_createcontents(["physicscontents_characterproxy"]), [self, self.enemy], "physicsquery_all");

    foreach(potential_target in var_62014cf6653d5664) {
      target_ent = potential_target["entity"];

      if(function_cec1a4b7de22b436(target_ent, 60)) {
        var_2fe5a7fc8f3b7a0[var_2fe5a7fc8f3b7a0.size] = target_ent;
      }
    }

    self.var_acf8b972ccf4d256 = self.enemy;
    namespace_ad26fae8b8e8dfb9::function_8b1372bc3a2d158e(var_2fe5a7fc8f3b7a0);
    self.var_78171ffded5f0cf1 = gettime() + 10000;
  }
}

function private function_cec1a4b7de22b436(var_e1b150b361aa0993, var_e31e02e087ee15be) {
  if(!isalive(var_e1b150b361aa0993) || self.team == var_e1b150b361aa0993.team) {
    return false;
  }

  if(distancesquared(var_e1b150b361aa0993.origin, self.origin) > 2000000) {
    return false;
  }

  var_cb6de2fade2f67d5 = vectortoyaw(var_e1b150b361aa0993.origin - self.origin);

  if(absangleclamp180(self.angles[1] - var_cb6de2fade2f67d5) > var_e31e02e087ee15be) {
    return false;
  }

  var_f280fa5d32548e48 = vectortopitch(var_e1b150b361aa0993.origin - self.origin);

  if(absangleclamp180(var_f280fa5d32548e48) > 50) {
    return false;
  }

  if(!self cansee(var_e1b150b361aa0993)) {
    return false;
  }

  return true;
}

function function_4c376f4e2258a53(origin, angles) {
  v_forward = anglesToForward(angles);
  end_origin = origin + v_forward * 202;
  ignore_ents = arraycombine(level.players, [self]);
  contents = trace::create_contents(1, 1, 1, 1, 0, 1, 1);
  b_passed = trace::sphere_trace_passed(origin, end_origin, 30, ignore_ents, contents);

  if(getdvarint(@ "hash_e71f45f0a0cebdbe", 0)) {
    debugstar(end_origin, (1, 0, 1), 40);
    line(origin, end_origin, (1, 0, 1), 1, 1, 40);

    if(!b_passed) {
      print3d(end_origin, "<dev string:x24>", (1, 0, 0), 1, 1, 40);
    }
  }

  if(!b_passed) {
    return true;
  }

  var_896d090a38a6408a = origin + vectorNormalize((v_forward[0], v_forward[1], self.var_75a5a99c161237dc)) * 80;
  b_passed = trace::sphere_trace_passed(origin, var_896d090a38a6408a, 30, ignore_ents, contents);

  if(getdvarint(@ "hash_e71f45f0a0cebdbe", 0)) {
    debugstar(var_896d090a38a6408a, (1, 0, 1), 40);
    line(origin, var_896d090a38a6408a, (1, 0, 1), 1, 1, 40);

    if(!b_passed) {
      print3d(var_896d090a38a6408a, "<dev string:x3d>", (1, 0, 0), 1, 1, 40);
    }
  }

  return !b_passed;
}

function mimic_emerge_grab(player) {
  self endon(#"death");
  level endon(#"game_ended");
  thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("emerge_attack", "emerge_attack", self.origin, self.angles, "mimic_emerge_grab");
  utility::function_adae3a467e19ce3("mimic_emerge_grab");

  if(isalive(player) && distancesquared(self.origin, player.origin) < self.var_f973cd6411ffa6e2 && absangleclamp180(vectortoyaw(player.origin - self.origin) - self.angles[1]) < 30) {
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("emerge_attack_hit", "emerge_attack_hit", self.origin, self.angles, "grab_end");
    player thread function_78ed5da600a0065f("ai_jup_zm_mimic_com_emerge_prop_atk_bite_f_01_hit_player", self, self.origin, self.angles);
  } else {
    thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("emerge_attack_miss", "emerge_attack_miss", self.origin, self.angles);
  }

  self.var_f579b144d4fc9343 = gettime() + self.var_58097281ffdb687d;
}

function function_78ed5da600a0065f(var_889fcdcdb5def3cd, Mimic, origin, angles) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_5acd2f6fd6c4c28b = utility::spawn_model("tag_origin", Mimic gettagorigin("tag_player"), Mimic gettagangles("tag_player"));
  var_5acd2f6fd6c4c28b linkTo(Mimic, "tag_player", (0, 0, -40), (0, 0, 0));
  thread utility::delete_on_death(var_5acd2f6fd6c4c28b);
  Mimic thread utility::delete_on_death(var_5acd2f6fd6c4c28b);
  params = spawnStruct();
  params.attacker = Mimic;
  callback::callback("on_mimic_player_grab_start", params);
  val::set("ai_mimic_grab", "ignoreme", 1);
  val::set("ai_mimic_grab", "freezecontrols", 1);
  val::set("ai_mimic_grab", "armor", 0);
  val::set("ai_mimic_grab", "killstreaks", 0);
  val::set("ai_mimic_grab", "weapon", 0);
  Mimic.var_8cb3c9f5176399ed = self;
  Mimic.var_d83ee93b825fe910 = 1;
  self setstance("stand", 1, 1);

  if(self.insertingarmorplate) {
    self notify(#"try_armor_cancel", "mimic_grab");
  }

  if(self.revivingteammate) {
    self.var_3ded14e19d81ef7e = 1;
  }

  if(!self islinked()) {
    self setvelocity((0, 0, 0));
    self playerlinktoblend(var_5acd2f6fd6c4c28b, "tag_origin", 0.3, 0.1, 0.05);
  }

  if(!self getcamerathirdperson() && isDefined(Mimic.var_78d263837707ae0)) {
    playfxontagforclients(utility::getfx(Mimic.var_78d263837707ae0), self, "j_head", self);
  }

  if(isnullweapon(self gethighpriorityweapon())) {
    self playviewmodelanim(var_889fcdcdb5def3cd, 1);
  }

  waitframe();

  if(isalive(Mimic) && Mimic getaiblackboarddynamic("in_grab_attack")) {
    Mimic thread utility::function_31522db4303bffeb("mimic_bite", "grab_end", &function_8ecb9bb35e82388e);
    b_ended = Mimic utility::function_31522db4303bffeb("mimic_throw", "grab_end");
  } else {
    b_ended = 1;
  }

  if(isDefined(self)) {
    if(self isviewmodelanimplaying()) {
      self stopviewmodelanim();
    }

    if(self islinked() && self getlinkedparent() === var_5acd2f6fd6c4c28b) {
      self unlink();
      var_1ea4bfa2bd61a698 = 1;
    }

    callback::callback("on_mimic_player_grab_end", params);

    if(isalive(Mimic) && b_ended) {
      Mimic.var_8cb3c9f5176399ed = undefined;

      if(var_1ea4bfa2bd61a698) {
        var_c51215b779b5fe59 = vectornormalize2(self.origin - Mimic.origin);
        self setOrigin(self.origin + (0, 0, 5));
        self knockback((var_c51215b779b5fe59[0], var_c51215b779b5fe59[1], Mimic.var_75a5a99c161237dc), Mimic.var_56bfff892004a1af);
        Mimic notify(#"vox_pushback_scream");
        thread function_f8ef3671ec42ae8b();
      }
    }

    if(var_1ea4bfa2bd61a698) {
      self earthquakeforplayer(0.5, 0.8, self.origin, 500);
      utility::delaythread(0.5, &val::reset_all, "ai_mimic_grab");
    } else {
      val::reset_all("ai_mimic_grab");
    }
  }

  if(isDefined(var_5acd2f6fd6c4c28b)) {
    var_5acd2f6fd6c4c28b delete();
  }
}

function function_f8ef3671ec42ae8b() {
  self endon(#"death_or_disconnect");

  while(true) {
    wait 0.1;
    a_zombies = getaiarrayinradius(self.origin, 64);

    foreach(zombie in a_zombies) {
      if(zombie.aicategory == "normal" && !zombie zombie_knockdown::function_19d6107cb6bdff5c()) {
        zombie zombie_knockdown::function_6fc167d4a3590991(self.origin);
      }
    }

    if(self isonground()) {
      stealtheventbroadcastsimple("custom", self, self.origin, 500);
      break;
    }
  }
}

function function_8ecb9bb35e82388e() {
  if(isPlayer(self.var_8cb3c9f5176399ed)) {
    playfxontagforclients(utility::getfx("player_bitten_by_mimic_fx"), self.var_8cb3c9f5176399ed, "j_head", self.var_8cb3c9f5176399ed);
    self.var_8cb3c9f5176399ed dodamage(self.var_5fe4d069d4c73e7c, self.origin, self, self, "MOD_MELEE", self.weapon);
    self.var_8cb3c9f5176399ed earthquakeforplayer(0.5, 0.8, self.var_8cb3c9f5176399ed.origin, 500);
  }
}

function function_9d4d2460cec1603e() {
  if(!self tagexists("tag_player")) {
    return false;
  }

  player = function_47c86977a18df38b(level.players, self gettagorigin("tag_player"));

  if(isalive(player) && !isDefined(player.vehicle) && player val::get("allow_grab") && !player.inlaststand && !killstreak_shared::isremotekillstreakweapon(player getcurrentweapon()) && distancesquared(self.origin, player.origin) < self.var_f973cd6411ffa6e2 && absangleclamp180(vectortoyaw(player.origin - self.origin) - self.angles[1]) < 30 && abs(self.origin[2] - player.origin[2]) < 64) {
    content = ["physicscontents_playerclip", "physicscontents_aiclip"];
    var_7d3632b7dcf723d0 = physics_createcontents(content);
    var_a075a4fd47d961ab = self.origin + 64 * anglesToForward(self.angles) + (0, 0, 16);
    trace_result = trace::capsule_get_closest_point(var_a075a4fd47d961ab, 16, 72, undefined, 0, [self, player], var_7d3632b7dcf723d0);
    trace_passed = trace_result["hittype"] == "hittype_none";

    if(getdvarint(@ "hash_e71f45f0a0cebdbe", 0)) {
      utility::draw_capsule(var_a075a4fd47d961ab, 16, 72, undefined, trace_passed ? (0, 1, 0) : (1, 0, 0), 1, 300);
    }

    if(trace_passed) {
      player thread function_78ed5da600a0065f("ai_jup_zm_mimic_com_stn_atk_grab_01_hit_player", self, self.origin, self.angles);
      return true;
    }
  }

  return false;
}

function function_b07996844a45accd(taskid, params) {
  curr_time = gettime();

  if(self.var_f579b144d4fc9343 > curr_time || level.var_fa5af4b8fd716cf5 > curr_time || effect_slow::function_6fab6266b5f636c3()) {
    return false;
  }

  if(!isPlayer(self.enemy) || distancesquared(self.enemy.origin, self.origin) > squared(130)) {
    return false;
  }

  if(!self tagexists("tag_player")) {
    return false;
  }

  if(!self.enemy val::get("allow_grab")) {
    return false;
  }

  if(isDefined(self.var_4b3b61ac890b2d4a) && ![[self.var_4b3b61ac890b2d4a]](self.enemy)) {
    return false;
  }

  if(function_4c376f4e2258a53(self.origin + (0, 0, 40), self.angles)) {
    return false;
  }

  return true;
}

function function_422d24b630d8e5(taskid, params) {
  self notify(#"hash_27b101979d2f3863");
  namespace_c0ac77745b091869::function_acf2298db14eb020();
  var_aead62e4adde9ac3 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_94ba1a44137cba42;

  if(var_aead62e4adde9ac3 > 0) {
    var_fa5af4b8fd716cf5 = gettime() + var_aead62e4adde9ac3 * 1000;

    if(!isDefined(level.var_fa5af4b8fd716cf5) || var_fa5af4b8fd716cf5 > level.var_fa5af4b8fd716cf5) {
      level.var_fa5af4b8fd716cf5 = var_fa5af4b8fd716cf5;
    }
  }

  return anim.success;
}

function function_cc28d59a7a51b23e(taskid, params) {
  if(self getaiblackboarddynamic("in_grab_attack") <= 0) {
    return anim.success;
  }

  return anim.running;
}

function function_3bb6a0135cb7d4ca(taskid, params) {
  self.var_f579b144d4fc9343 = gettime() + self.var_58097281ffdb687d;
  var_aead62e4adde9ac3 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_94ba1a44137cba42;

  if(var_aead62e4adde9ac3 > 0) {
    var_fa5af4b8fd716cf5 = gettime() + var_aead62e4adde9ac3 * 1000;

    if(!isDefined(level.var_fa5af4b8fd716cf5) || var_fa5af4b8fd716cf5 > level.var_fa5af4b8fd716cf5) {
      level.var_fa5af4b8fd716cf5 = var_fa5af4b8fd716cf5;
    }
  }

  self clearpath();
}