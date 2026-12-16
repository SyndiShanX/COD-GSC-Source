/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7a31930dec384c2a.gsc
**********************************************/

#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace ww_ruby;

function private autoexec __init__system__() {
  system::register(#"ww_ruby", undefined, &pre_main, &post_main);
}

function private pre_main() {
  init();
}

function private post_main() {
  level.var_5c6a1be6410e35ff = [];
  utility::registersharedfunc(#"ww_ruby", #"hash_eacf089357dac29a", &function_5245c98dfe405b07);
  utility::registersharedfunc(#"ww_ruby", #"hash_2bb2c25b0c628369", &function_ec45696ae0c9838a);

  function_e6db43c156bf5d9e();
}

function private function_5245c98dfe405b07(params) {
  if(!isent(params.obj) && !params.obj isscriptable()) {
    assert(0, "<dev string:x24>");
    return;
  }

  level.var_5c6a1be6410e35ff[level.var_5c6a1be6410e35ff.size] = params.obj;
}

function private function_ec45696ae0c9838a(params) {
  if(!isent(params.obj) && !params.obj isscriptable()) {
    assert(0, "<dev string:x4d>");
    return;
  }

  level.var_5c6a1be6410e35ff = arrayremove(level.var_5c6a1be6410e35ff, params.obj);
}

function private init() {
  if(!isDefined(weapon_name)) {
    weapon_name = utility::function_d0cb6b33aff40a94(#"ufo_gun");
  }

  level.var_ae556c4438969a6b = weapon_name;
  level callback::add(#"player_weapon_change", &function_ab0c0f452b6b3b76);
  level callback::add("killed_body_cloned", &function_b66b291ea8b82e0);
  level zombie_utils::function_dfae6a5bd222c586(&function_3e84bb338b4e6617);

  if(!level callback::exists(#"hash_73183322369e0f9c", &function_219c6e751329f17f)) {
    level callback::add(#"hash_73183322369e0f9c", &function_219c6e751329f17f);
  }

  if(!level callback::exists(#"hash_b02776c64786db5b", &function_362e1bf76c57b568)) {
    level callback::add(#"hash_b02776c64786db5b", &function_362e1bf76c57b568);
  }

  level.var_c06318765e19f55f = trace::create_contents(0, 1, 0, 1);
  level callback::add("on_add_pap_attachments", &on_add_pap_attachments, weapon_name);
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add(#"hash_eee96f780807d870", &function_b0f156fc0ed522a5);
}

function private on_player_spawned(params) {
  self.var_36b82b69658ac2c6 = 1;

  if(isweapon(params.weapon) && params.weapon.basename != level.var_ae556c4438969a6b) {
    utility::function_7c10ea82c1e305b8("ww_ruby_ambient", "off");
  }
}

function private function_3e84bb338b4e6617(params) {
  if(params.eattacker && params.objweapon.basename == level.var_ae556c4438969a6b && params.idamage >= self.health) {
    if(params.eattacker ww_shared::function_3f47706f13684728(level.var_ae556c4438969a6b).var_100d3ff729063068) {
      utility::ent_flag_set("glow_fade_away_pap");
    } else {
      utility::ent_flag_set("glow_fade_away");
    }
  }

  return params.idamage;
}

function private function_b66b291ea8b82e0(params) {
  if(params.eattacker.currentweapon.basename == level.var_ae556c4438969a6b) {
    if(params.aicategory != "normal") {
      return;
    }

    body = zombie_utils::function_4e99fb1239980783(params);

    if(body) {
      body endon(#"corpse_deleted");
      body function_dd258a3da9a2b4a1(5);
      wait 5;

      if(body) {
        body delete();
      }
    }
  }
}

function private function_b6759d5040e13258(str) {
  return ww_shared::function_3f47706f13684728(level.var_ae556c4438969a6b).var_100d3ff729063068 ? str + "_pap" : str;
}

function private function_ab0c0f452b6b3b76(params) {
  if(!isweapon(params.weapon)) {
    return;
  }

  if(params.weapon.basename == level.var_ae556c4438969a6b) {
    thread function_3c44feb44bb45855();
    data = ww_shared::function_3f47706f13684728(level.var_ae556c4438969a6b);
    data.var_100d3ff729063068 = utility::callsharedfunc(#"zombie", #"get_pap_level", params.weapon) > 0;
    thread ww_shared::function_3472b693f638483a(level.var_ae556c4438969a6b, "ww_ruby_ambient", function_b6759d5040e13258("on"), "off", 0.9);
    thread function_c929cc8093388fbe();

    if(self.var_36b82b69658ac2c6) {
      clip_size = weaponclipsize(params.weapon);
      self setweaponammoclip(params.weapon, clip_size);
      self.var_36b82b69658ac2c6 = 0;
    }

    return;
  }

  self notify(#"hash_55bd6ee279035ae9");
  thread ww_shared::function_50a43e11790d1a15(level.var_ae556c4438969a6b, "ww_ruby_ambient", "off");
  utility::function_32b24db3127bff40("ww_ruby_replenish", "off");
}

function private function_c929cc8093388fbe() {
  self notify(#"hash_184cd95a7e91a43e");
  self endon(#"hash_184cd95a7e91a43e");
  self endon(#"death_or_disconnect");
  self endon(#"hash_55bd6ee279035ae9");

  while(true) {
    self waittill(#"weapon_switch_started");
    utility::function_32b24db3127bff40("ww_ruby_replenish", "off");
    waitframe();
  }
}

function private function_b0f156fc0ed522a5(params) {
  weaponobj = params.objweapon;

  if(weaponobj.basename == level.var_ae556c4438969a6b) {
    clip_size = weaponclipsize(weaponobj);
    self setweaponammoclip(weaponobj, clip_size);
  }
}

function private function_219c6e751329f17f(params) {
  if(params.item.weaponobj.basename == level.var_ae556c4438969a6b) {
    clip_size = weaponclipsize(params.item.weaponobj);
    self setweaponammoclip(params.item.weaponobj, clip_size);
  }
}

function private function_362e1bf76c57b568(params) {
  if(isweapon(params.weapon) && params.weapon.basename == level.var_ae556c4438969a6b) {
    self.var_36b82b69658ac2c6 = 1;
  }
}

function private function_74a40eb437c0c86d(var_da3959ce92379897, var_5daf71431dd688bf, offset_up) {
  target_position = rotatevector((var_da3959ce92379897, var_5daf71431dd688bf, offset_up), self getplayerangles());
  return self getvieworigin() + target_position;
}

function private function_16fb3b1913ca9add() {
  if(!isalive(self)) {
    return;
  }

  if(self getcamerathirdperson()) {
    start = self gettagorigin("tag_flash", 1);
  } else {
    start = function_74a40eb437c0c86d(50, -2, -3);
  }

  return start;
}

function private function_3c44feb44bb45855() {
  self notify(#"hash_1be158967896fe18");
  self endon(#"hash_1be158967896fe18");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_55bd6ee279035ae9");

  while(true) {
    self waittill(#"weapon_fired", weapon);

    if(weapon.basename == level.var_ae556c4438969a6b) {
      var_1d4e5571e4c963c7 = spawnStruct();
      position = function_16fb3b1913ca9add();

      if(!position) {
        continue;
      }

      var_1d4e5571e4c963c7.angles = self getplayerangles();
      var_1d4e5571e4c963c7.entity = utility::spawn_model(%"wpn_sat_wm_ww_ruby_squadron", position, var_1d4e5571e4c963c7.angles);
      var_1d4e5571e4c963c7.target = undefined;
      var_1d4e5571e4c963c7.owner = self;
      var_1d4e5571e4c963c7.weapon = weapon;
      var_1d4e5571e4c963c7.var_4380b5913ea23066 = self getEye();
      var_1d4e5571e4c963c7.var_3b035b7204475b94 = self.origin;

      if(!isDefined(self.var_c4e968598d81f3a5)) {
        self.var_c4e968598d81f3a5 = [];
      }

      self.var_c4e968598d81f3a5[self.var_c4e968598d81f3a5.size] = var_1d4e5571e4c963c7;
      var_1d4e5571e4c963c7 thread launch();
    }
  }
}

function private launch() {
  level endon(#"game_ended");
  self.owner endon(#"death_or_disconnect");
  self.target = function_9b34148faddde308();
  var_82691f89b53bf8 = MARCH();

  if(var_82691f89b53bf8) {
    if(function_927d86585b9a5ff7(self.target)) {
      attack();
    } else if(function_d13816ca24711db7(self.target)) {
      function_e1bba1a3800480bd();
    }
  }

  Destruct();
}

function private function_d13816ca24711db7(target) {
  return arraycontains(level.var_5c6a1be6410e35ff, target);
}

function private function_927d86585b9a5ff7(target) {
  if(function_d13816ca24711db7(target)) {
    return false;
  }

  if(target.classname != "scriptable") {
    if(isagent(target) && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
      if(!utility::callsharedfunc(#"zm", #"hash_8e5cbc74839b479b", self.owner, target)) {
        return false;
      }
    } else if(isPlayer(target) && utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
      if(!utility::callsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4", self.owner, target)) {
        return false;
      }
    }
  }

  if(target.type == "zombie") {
    if(isalive(target) && target.team != self.owner.team && !target.ignore_ufogun) {
      return true;
    }
  } else if(isstartstr(target.type, "zm_loot_crystal")) {
    if(target getscriptablepartstate("loot_crystal") == "healthy") {
      return true;
    }
  } else if(target.type == "sat_zm_relic_event_mr_peeks") {
    if(target getscriptablepartstate("damage") == "alive") {
      return true;
    }
  }

  return false;
}

function private function_cbcc9ac91e51a3f8(target) {
  if(isent(target)) {
    if(target tagexists("j_spine4")) {
      return target gettagorigin("j_spine4");
    } else {
      return target getcentroid();
    }
  }

  return target.origin;
}

function private function_f4cdb58d37033114(target) {
  if(!isent(target)) {
    return;
  }

  if(target tagexists("j_spine4")) {
    return "j_spine4";
  }

  return "tag_origin";
}

function private MARCH() {
  var_82691f89b53bf8 = 0;
  self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("marching"));
  var_5f3ff598ed8f4108 = 50;
  var_b89ef3468d874c96 = squared(var_5f3ff598ed8f4108);
  var_90cdd9383c99b520 = self.entity.origin;
  var_623d3627251b53dd = self.weapon.weaponcustomsettings.ufosquadron.range;

  while(distancesquared(self.entity.origin, var_90cdd9383c99b520) < var_623d3627251b53dd * var_623d3627251b53dd) {
    if(self.target) {
      if(function_927d86585b9a5ff7(self.target) || function_d13816ca24711db7(self.target)) {
        var_12f0aa7b9c4b122 = self.entity.origin;
        var_f3f6040025ee64ad = function_cbcc9ac91e51a3f8(self.target);

        if(distancesquared(var_12f0aa7b9c4b122, var_f3f6040025ee64ad) > var_b89ef3468d874c96) {
          move_distance = min(var_5f3ff598ed8f4108, distance(var_12f0aa7b9c4b122, var_f3f6040025ee64ad));
          self.entity moveby(vectorNormalize(var_f3f6040025ee64ad - var_12f0aa7b9c4b122) * move_distance, 0.05);
        } else {
          if(isent(self.target)) {
            self.entity linkTo(self.target, function_f4cdb58d37033114(self.target));
          }

          var_82691f89b53bf8 = 1;
          break;
        }
      } else {
        break;
      }
    } else {
      var_c0fbf5d393610dce = self.entity.origin;
      forward = anglesToForward(self.angles);
      var_9a2fc82f57c4fc3b = var_c0fbf5d393610dce + forward * var_5f3ff598ed8f4108;
      var_ee80ee94c8e51f6c = physics_raycast(var_c0fbf5d393610dce, var_9a2fc82f57c4fc3b, level.var_c06318765e19f55f, undefined, 0, "physicsquery_closest", 1);

      if(var_ee80ee94c8e51f6c.size > 0) {
        break;
      }

      self.entity moveby(forward * var_5f3ff598ed8f4108, 0.05);
    }

    wait 0.05;
  }

  if(!var_82691f89b53bf8) {
    function_733f6d6f9f67a55e();
  }

  return var_82691f89b53bf8;
}

function private function_e1bba1a3800480bd() {
  if(self.target) {
    self.target callback::callback("ww_ruby_revolve_start", {
      #target: self.target
    });
    self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("attacking_sm"));
    wait self.weapon.weaponcustomsettings.var_ac236b6941c79edf;
    self.target callback::callback("ww_ruby_revolve_end", {
      #target: self.target
    });
    function_733f6d6f9f67a55e();
  }
}

function private function_437727a930b9d163(origin, radius, damage, attacker, weapon) {
  if(!isDefined(level.var_e8353f058bac3561)) {
    level.var_e8353f058bac3561 = throttle::throttle_initialize("wwruby_damage", 4);
  }

  ents = getaiarrayinradius(origin, radius);

  foreach(ent in ents) {
    if(!function_927d86585b9a5ff7(ent)) {
      continue;
    }

    var_b8ae4d2ff58a050e = spawnStruct();
    throttle::throttle_wait_in_queue(level.var_e8353f058bac3561, var_b8ae4d2ff58a050e);

    if(!function_927d86585b9a5ff7(ent)) {
      continue;
    }

    ent dodamage(damage, function_cbcc9ac91e51a3f8(ent), attacker, attacker, "MOD_RIFLE_BULLET", weapon, "torso_upper");
  }

  if(level.var_29ef5ee86d8d60ba) {
    foreach(var_d02ad6c664efd3e0 in level.var_29ef5ee86d8d60ba) {
      if(distancesquared(var_d02ad6c664efd3e0.origin, origin) <= squared(radius)) {
        var_d02ad6c664efd3e0 scriptabledodamage(damage);
      }
    }
  }

  if(level.var_91763476a6e378fe) {
    if(distancesquared(level.var_91763476a6e378fe.origin, origin) <= squared(radius)) {
      level.var_91763476a6e378fe scriptabledodamage(damage);
    }
  }
}

function private function_9130a9f46ec651ee(target) {
  if(!isent(target)) {
    return "sm";
  }

  if(target.aicategory == "boss") {
    if(target.subclass == "zombie_neptune" && target.model == "c_sat_zmb_neptune_3") {
      return "xxl";
    }

    return "xl";
  }

  if(target.aicategory == "hvt" || target.aicategory == "elite" || target.aicategory == "special") {
    return "lg";
  }

  if(target.aicategory == "normal") {
    return "md";
  }

  return "sm";
}

function private attack() {
  var_b695b0255a1cec51 = function_9130a9f46ec651ee(self.target);

  if(var_b695b0255a1cec51 == "xxl") {
    self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("attacking_xxl"));
  } else if(var_b695b0255a1cec51 == "xl") {
    self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("attacking_xl"));
  } else if(var_b695b0255a1cec51 == "lg") {
    self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("attacking_lg"));
  } else if(var_b695b0255a1cec51 == "md") {
    self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("attacking_md"));
  } else {
    self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("attacking_sm"));
  }

  for(i = 0; i < self.weapon.weaponcustomsettings.var_419d75552cb91d25 / self.weapon.weaponcustomsettings.var_5bb9f78b58ad63bd; i++) {
    if(!self.owner) {
      break;
    }

    var_2cb9fba4482b9d09 = self.weapon.weaponcustomsettings.var_3238c5abe60ca7fe ?? 500;
    function_437727a930b9d163(self.target.origin, self.weapon.weaponcustomsettings.var_c86ed46ac4780eeb, var_2cb9fba4482b9d09, self.owner, self.weapon);

    if(!function_927d86585b9a5ff7(self.target) || distancesquared(self.entity.origin, function_cbcc9ac91e51a3f8(self.target)) > squared(self.weapon.weaponcustomsettings.ufosquadron.range)) {
      function_733f6d6f9f67a55e();
      return;
    }

    wait self.weapon.weaponcustomsettings.var_5bb9f78b58ad63bd;
  }

  function_733f6d6f9f67a55e();
}

function private function_733f6d6f9f67a55e() {
  self.owner endon(#"death_or_disconnect");
  callback::callback("ww_ruby_revolve_end", {
    #target: self.target
  });

  if(self.entity) {
    var_b695b0255a1cec51 = function_9130a9f46ec651ee(self.target);

    if(var_b695b0255a1cec51 == "xxl") {
      self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("disappearing_xxl"));
    } else if(var_b695b0255a1cec51 == "xl") {
      self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("disappearing_xl"));
    } else if(var_b695b0255a1cec51 == "lg") {
      self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("disappearing_lg"));
    } else if(var_b695b0255a1cec51 == "md") {
      self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("disappearing_md"));
    } else {
      self.entity utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("disappearing_sm"));
    }

    self.var_60ec2fd03e40ad74 = utility::spawn_model(%"wpn_sat_wm_ww_ruby_squadron", self.entity.origin, self.owner getplayerangles() + (0, 180, 0));
    self.var_60ec2fd03e40ad74 utility::function_32b24db3127bff40("form", self.owner function_b6759d5040e13258("warping_back"));

    if(self.owner getcamerathirdperson() && self.owner tagexists("tag_flash")) {
      var_71b0b06a3c55d43 = self.owner gettagorigin("tag_flash");
    } else {
      var_71b0b06a3c55d43 = self.owner function_74a40eb437c0c86d(0, 0, -2);
    }

    var_48f9a9934e762f99 = self.weapon.weaponcustomsettings.var_1ab0f0de0762225b ?? 0.25;
    self.var_60ec2fd03e40ad74 moveTo(var_71b0b06a3c55d43, var_48f9a9934e762f99);
    wait var_48f9a9934e762f99;
    replenish();
  }
}

function private replenish() {
  level endon(#"game_ended");
  self.owner endon(#"death_or_disconnect");
  data = self.owner ww_shared::function_3f47706f13684728(level.var_ae556c4438969a6b);

  if(!data.is_switching) {
    self.owner utility::function_32b24db3127bff40("ww_ruby_replenish", self.owner function_b6759d5040e13258("on"));
  }

  wait self.weapon.weaponcustomsettings.landingtime + self.weapon.weaponcustomsettings.var_a942870dc311c4fc;
  self.owner setweaponammoclip(self.weapon, self.owner getweaponammoclip(self.weapon) + 1);
}

function private Destruct() {
  self.owner.var_c4e968598d81f3a5 = arrayremove(self.owner.var_c4e968598d81f3a5, self);

  if(self.entity) {
    self.entity delete();
  }

  if(self.var_60ec2fd03e40ad74) {
    self.var_60ec2fd03e40ad74 delete();
  }
}

function private function_7dfe4bcf8191ae6(ent, var_f12e8e1f7ede8335) {
  if(!ent || !ent.origin) {
    return false;
  }

  if(withinfov(self.var_4380b5913ea23066, self.angles, ent.origin, var_f12e8e1f7ede8335)) {
    return true;
  }

  if(self.entity) {
    var_5f3ff598ed8f4108 = 50;
    var_4da7970f239e053 = distancesquared(self.entity.origin, ent.origin);

    if(var_4da7970f239e053 <= squared(var_5f3ff598ed8f4108 / 2)) {
      return true;
    }
  }

  return false;
}

function private function_fd390314b2ed67af(ent) {
  if(!ent || !ent.origin) {
    return false;
  }

  if(distancesquared(self.var_3b035b7204475b94, ent.origin) > squared(800)) {
    return false;
  }

  if(withinfov(self.var_4380b5913ea23066, self.angles, ent.origin, 0.996195)) {
    return true;
  }

  return false;
}

function private function_2ceeaa38e922cec(start, angles, fov) {
  end_origin = self.origin;
  return withinfov2d(start, angles, end_origin, cos(fov));
}

function private function_33dc74eb3206973b(start_pos, target_ent) {
  if(!target_ent) {
    return 0;
  }

  return utility::can_trace_to_ai(start_pos, target_ent);
}

function private function_d476f96e14f19495(radius, fov) {
  ents = [];
  var_10039f04fc4de0c5 = getaiarrayinradius(self.var_3b035b7204475b94, radius);

  foreach(ent in var_10039f04fc4de0c5) {
    if(ent function_2ceeaa38e922cec(self.var_4380b5913ea23066, self.angles, fov) && function_33dc74eb3206973b(self.var_4380b5913ea23066, ent)) {
      ents[ents.size] = ent;
    }
  }

  return ents;
}

function private function_8eab07fb877fce9b(radius, fov) {
  closest_target = undefined;
  closest_distance_squared = squared(radius);
  ents = function_d476f96e14f19495(radius, fov);
  var_f12e8e1f7ede8335 = abs(cos(fov));

  if(isDefined(level.var_29ef5ee86d8d60ba)) {
    foreach(var_d02ad6c664efd3e0 in level.var_29ef5ee86d8d60ba) {
      if(function_7dfe4bcf8191ae6(var_d02ad6c664efd3e0, var_f12e8e1f7ede8335)) {
        ents[ents.size] = var_d02ad6c664efd3e0;
      }
    }
  }

  if(level.var_91763476a6e378fe) {
    if(function_7dfe4bcf8191ae6(level.var_91763476a6e378fe, var_f12e8e1f7ede8335)) {
      ents[ents.size] = level.var_91763476a6e378fe;
    }
  }

  foreach(var_61a33860ffa3d1a0 in level.var_5c6a1be6410e35ff) {
    if(function_7dfe4bcf8191ae6(var_61a33860ffa3d1a0, var_f12e8e1f7ede8335) && function_fd390314b2ed67af(var_61a33860ffa3d1a0)) {
      ents[ents.size] = var_61a33860ffa3d1a0;
    }
  }

  foreach(ent in ents) {
    if(!function_927d86585b9a5ff7(ent) && !arraycontains(level.var_5c6a1be6410e35ff, ent)) {
      continue;
    }

    distance_squared = distancesquared(self.entity.origin, ent.origin);

    if(distance_squared < closest_distance_squared) {
      closest_distance_squared = distance_squared;
      closest_target = ent;
    }
  }

  return closest_target;
}

function private function_9b34148faddde308() {
  target = function_8eab07fb877fce9b(self.weapon.weaponcustomsettings.targetingcone.closeradius, self.weapon.weaponcustomsettings.targetingcone.closefov);

  if(!isDefined(target)) {
    target = function_8eab07fb877fce9b(self.weapon.weaponcustomsettings.targetingcone.normalradius, self.weapon.weaponcustomsettings.targetingcone.normalfov);
  }

  return target;
}

function private on_add_pap_attachments(params, weapon_name) {
  if(!isweapon(params.weapon) || params.weapon.basename != weapon_name) {
    return;
  }

  if(params.weapon canuseattachment("sat_rec_ww_ruby_pap")) {
    index = function_f02c63b99c9614c9(params.attachments, "sat_rec_ww_ruby");

    if(isDefined(index)) {
      var_fd98dfe6f63a2c95 = params.var_f1614eef81f0bdd2["sat_rec_ww_ruby"];
      params.attachments[index] = undefined;
      params.attachments = function_5713d46873b29625(params.attachments);
      params.attachments[params.attachments.size] = "sat_rec_ww_ruby_pap";
      params.var_f1614eef81f0bdd2["sat_rec_ww_ruby_pap"] = var_fd98dfe6f63a2c95;
      params.var_f1614eef81f0bdd2["sat_rec_ww_ruby"] = undefined;
    }
  }
}

function function_e6db43c156bf5d9e() {
  devgui::function_9082edeb5db93280("<dev string:x78>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8f>", "<dev string:xa1>", &function_366f34a5ed926517);
  devgui::function_77df7fe7dd273e10();
}

function function_366f34a5ed926517() {
  if(level.var_c9f24514dc9b3d) {
    level.var_c9f24514dc9b3d = 0;
  } else {
    level.var_c9f24514dc9b3d = 1;
  }

  iprintlnbold(level.var_c9f24514dc9b3d ? "<dev string:xba>" : "<dev string:xd1>");
}

function function_7d7e131b2a5b6fb8(msg, color) {
  if(!level.var_c9f24514dc9b3d) {
    return;
  }

  if(!isDefined(color)) {
    color = (1, 1, 1);
  }

  print3d(self.origin + (0, 0, 60), msg, color, 1, 1, 40);
}

# /