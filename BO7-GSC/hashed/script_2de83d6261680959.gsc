/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2de83d6261680959.gsc
**********************************************/

#using script_4fb7a9021a570c8a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_6d4c5bf7d72d6d4a;
#using script_79edb4ed1f52fb62;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace namespace_146a55a1d6991dbf;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_diana";
  metabone::function_7b57cab1f2311c7b(var_fb56e56d94279338, &function_7af73e5c3e2c4b17);
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function function_380db743947ddada() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_99c318ec735167a1);

  function_e0642fc003bc2e1();
}

function function_c1f2bcd9055aec34() {
  metabone::function_b68bd9932f284448(&function_b31215cb1ebba807);
  self.var_8a4cf753af86eda5 = [];
  self.var_dd5923317ef414fb = [];
  self.var_204d3dbbe1801350 = [];
  self.var_d1ce161ba454368f = 0;
  var_a47b68258c6574a9 = metabone::get_metabones_def(self.metabones.bundle_name);

  foreach(metabone in var_a47b68258c6574a9.metabones) {
    if(issubstr(metabone.name, "eye")) {
      continue;
    }

    details = {
      #state: "default"};

    if(metabone.tags && metabone.tags.size > 0) {
      details.tagname = metabone.tags[0].tagname;
    }

    self.var_8a4cf753af86eda5[metabone.name] = details;
  }

  thread function_7925a3d7192404f3();
}

function function_c81c5911220ba718() {
  var_fb56e56d94279338 = "zombie_diana";
  metabone::function_18cd355aaa8fb938(var_fb56e56d94279338, &function_7af73e5c3e2c4b17);
  metabone::function_1024597ed2932aba(var_fb56e56d94279338, &on_metabone_destroyed);
  metabone::function_b68bd9932f284448(undefined);
  self.var_d1ce161ba454368f = 0;
  self notify(#"hash_2defb0488eb77181");
  utility::ent_flag_wait_or_timeout("zombie_diana_armor_ent_init_complete", 3);
  function_99c318ec735167a1();
  callback::get_template(self.animsetname) callback::remove("on_zombie_ai_killed", &function_99c318ec735167a1);
}

function function_324024ba7d02c81c(enabled) {
  self.var_d1ce161ba454368f = enabled;
}

function function_c6fe3062616ddd88(var_22eb0b5daf4cd404, var_b8a198f4acbcb8a4) {
  var_233e27fa80c1124 = [];
  var_411972c3b5eb19d2 = [];

  foreach(name, details in self.var_8a4cf753af86eda5) {
    if(details.state == "scarred") {
      continue;
    }

    if(name == "wing_left" || name == "wing_right") {
      var_411972c3b5eb19d2 = arraycombineunique(var_411972c3b5eb19d2, [name]);
      continue;
    }

    var_233e27fa80c1124 = arraycombineunique(var_233e27fa80c1124, [name]);
  }

  var_13f1c8b0ac29f1c8 = [];
  var_a3abf00000d46a67 = var_233e27fa80c1124.size < var_22eb0b5daf4cd404 ? var_233e27fa80c1124.size : var_22eb0b5daf4cd404;

  for(i = 0; i < var_a3abf00000d46a67; i++) {
    var_13f1c8b0ac29f1c8 = arraycombineunique(var_13f1c8b0ac29f1c8, [var_233e27fa80c1124[i]]);
  }

  var_56a078c6c72ffeca = var_22eb0b5daf4cd404 - var_a3abf00000d46a67;
  var_56a078c6c72ffeca = var_411972c3b5eb19d2.size < var_56a078c6c72ffeca ? var_411972c3b5eb19d2.size : var_56a078c6c72ffeca;

  for(i = 0; i < var_56a078c6c72ffeca; i++) {
    var_13f1c8b0ac29f1c8 = arraycombineunique(var_13f1c8b0ac29f1c8, [var_411972c3b5eb19d2[i]]);
  }

  var_b229ec12f139e193 = self.var_47d084561e9513ca || var_b8a198f4acbcb8a4 ? "destroyed_during_flight" : "destroyed";

  foreach(name, details in self.var_8a4cf753af86eda5) {
    if(details.state == "scarred") {
      continue;
    }

    var_7f7fc1dc3fb8991a = 0;

    foreach(var_88f483661b18afa8 in var_13f1c8b0ac29f1c8) {
      if(var_88f483661b18afa8 == name) {
        var_7f7fc1dc3fb8991a = 1;
        break;
      }
    }

    if(!var_7f7fc1dc3fb8991a) {
      metabone::set_metabone_state(name, "scarred");
      self.var_8a4cf753af86eda5[name].state = "scarred";
      metabone::function_169ab69956ed127(name, 1);
      utility::function_7c10ea82c1e305b8(name, "off");

      if(isDefined(self.var_d609e53af6fe370f[name])) {
        self.var_d609e53af6fe370f[name] delete();
        self.var_d609e53af6fe370f[name] = undefined;
      }

      continue;
    }

    metabone::set_metabone_state(name, var_b229ec12f139e193);
    self.var_8a4cf753af86eda5[name].state = var_b229ec12f139e193;
    metabone::function_169ab69956ed127(name, 1);
    utility::function_32b24db3127bff40(name, "destroyed_shifted_to");

    if(isDefined(self.var_d609e53af6fe370f[name])) {
      self.var_d609e53af6fe370f[name] setscriptablepartstate("armor", "destroyed");
    }
  }
}

function function_258cc64099d507fc(var_6881972729a6995c) {
  if(!self.var_d1ce161ba454368f) {
    return;
  }

  foreach(targetname in var_6881972729a6995c) {
    if(self.var_8a4cf753af86eda5[targetname] && self.var_8a4cf753af86eda5[targetname].state == "scarred") {
      var_f6c3c316347a9f52 = targetname;
      break;
    }
  }

  if(!var_f6c3c316347a9f52) {
    return;
  }

  foreach(name, details in self.var_8a4cf753af86eda5) {
    if(details.state != "destroyed" && details.state != "destroyed_during_flight") {
      continue;
    }

    istarget = 0;

    foreach(targetname in var_6881972729a6995c) {
      if(name == targetname) {
        istarget = 1;
        break;
      }
    }

    if(!istarget) {
      var_5c34f4f31e0e500b = name;
      var_fbb582fedb7dc8ac = details.state;
      break;
    }
  }

  if(!var_5c34f4f31e0e500b) {
    return;
  }

  var_5ca210e58833f44b = metabone::function_906751e54d1bf5b3(var_5c34f4f31e0e500b);
  metabone::set_metabone_state(var_5c34f4f31e0e500b, "scarred");
  self.var_8a4cf753af86eda5[var_5c34f4f31e0e500b].state = "scarred";
  metabone::function_169ab69956ed127(var_5c34f4f31e0e500b, 1);
  utility::function_7c10ea82c1e305b8(var_5c34f4f31e0e500b, "off");

  if(isDefined(self.var_d609e53af6fe370f[var_5c34f4f31e0e500b])) {
    self.var_d609e53af6fe370f[var_5c34f4f31e0e500b] delete();
    self.var_d609e53af6fe370f[var_5c34f4f31e0e500b] = undefined;
  }

  metabone::set_metabone_state(var_f6c3c316347a9f52, var_fbb582fedb7dc8ac);
  self.var_8a4cf753af86eda5[var_f6c3c316347a9f52].state = var_fbb582fedb7dc8ac;
  metabone::function_169ab69956ed127(var_f6c3c316347a9f52, 1);
  utility::function_7c10ea82c1e305b8(var_f6c3c316347a9f52, "destroyed_shifted_to");
  metabone::function_13685edc76d22c67(var_f6c3c316347a9f52, var_5ca210e58833f44b);
  tagname = self.var_8a4cf753af86eda5[var_f6c3c316347a9f52].tagname;
  tagorigin = self gettagorigin(tagname);
  var_63414d6dfa06c961 = utility::spawn_model(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_35d4d2204f8cf1c4, tagorigin, self.angles);
  var_63414d6dfa06c961 setscriptablepartstate("armor", "destroyed");
  var_63414d6dfa06c961 linkTo(self, tagname, (0, 0, 0), (0, 0, 0));
  var_63414d6dfa06c961.tagname = tagname;
  var_63414d6dfa06c961 enableaimassist();
  self.var_d609e53af6fe370f[var_f6c3c316347a9f52] = var_63414d6dfa06c961;
  self.var_204d3dbbe1801350[var_f6c3c316347a9f52] = undefined;
  self.var_5b2e5d869a66b0ce = var_5c34f4f31e0e500b;
  self.var_c9e6fc3340c7b73 = var_fbb582fedb7dc8ac;
  self.var_7ac3216aade0bcb5 = var_f6c3c316347a9f52;
  self.var_93cfbff487c22c71 = var_6881972729a6995c;
  self notify(#"hash_9c092781280007b3", var_5c34f4f31e0e500b, var_f6c3c316347a9f52);
}

function function_7be0540f93d9f77f() {
  if(!self.var_5b2e5d869a66b0ce || !self.var_7ac3216aade0bcb5) {
    return;
  }

  var_51877874f563e17b = self.var_5b2e5d869a66b0ce;
  tostate = self.var_c9e6fc3340c7b73;
  var_6e0b1c64d6bad316 = self.var_7ac3216aade0bcb5;
  var_6881972729a6995c = self.var_93cfbff487c22c71;
  self.var_5b2e5d869a66b0ce = undefined;
  self.var_c9e6fc3340c7b73 = undefined;
  self.var_7ac3216aade0bcb5 = undefined;
  self.var_93cfbff487c22c71 = undefined;
  var_5d600eba56951db = self.var_8a4cf753af86eda5[var_6e0b1c64d6bad316].state;

  if(var_5d600eba56951db != "destroyed" && var_5d600eba56951db != "destroyed_during_flight") {
    return;
  }

  if(self.var_8a4cf753af86eda5[var_51877874f563e17b].state != "scarred") {
    var_10ec2e7c699451a4 = undefined;

    foreach(name, details in self.var_8a4cf753af86eda5) {
      if(details.state != "scarred") {
        continue;
      }

      istarget = 0;

      foreach(targetname in var_6881972729a6995c) {
        if(name == targetname) {
          istarget = 1;
          break;
        }
      }

      if(!istarget) {
        var_10ec2e7c699451a4 = name;
        break;
      }
    }

    if(!var_10ec2e7c699451a4) {
      foreach(targetname in var_6881972729a6995c) {
        if(targetname != var_6e0b1c64d6bad316 && isDefined(self.var_8a4cf753af86eda5[targetname]) && self.var_8a4cf753af86eda5[targetname].state == "scarred") {
          var_10ec2e7c699451a4 = targetname;
          break;
        }
      }
    }

    if(!var_10ec2e7c699451a4) {
      return;
    }

    var_51877874f563e17b = var_10ec2e7c699451a4;
    tostate = self.var_8a4cf753af86eda5[var_6e0b1c64d6bad316].state;
  }

  var_5ca210e58833f44b = metabone::function_906751e54d1bf5b3(var_6e0b1c64d6bad316);
  metabone::set_metabone_state(var_6e0b1c64d6bad316, "scarred");
  self.var_8a4cf753af86eda5[var_6e0b1c64d6bad316].state = "scarred";
  metabone::function_169ab69956ed127(var_6e0b1c64d6bad316, 1);
  utility::function_7c10ea82c1e305b8(var_6e0b1c64d6bad316, "off");

  if(isDefined(self.var_d609e53af6fe370f[var_6e0b1c64d6bad316])) {
    self.var_d609e53af6fe370f[var_6e0b1c64d6bad316] delete();
    self.var_d609e53af6fe370f[var_6e0b1c64d6bad316] = undefined;
  }

  metabone::set_metabone_state(var_51877874f563e17b, tostate);
  self.var_8a4cf753af86eda5[var_51877874f563e17b].state = tostate;
  metabone::function_169ab69956ed127(var_51877874f563e17b, 1);
  utility::function_7c10ea82c1e305b8(var_51877874f563e17b, "destroyed_shifted_to");
  metabone::function_13685edc76d22c67(var_51877874f563e17b, var_5ca210e58833f44b);
  tagname = self.var_8a4cf753af86eda5[var_51877874f563e17b].tagname;
  tagorigin = self gettagorigin(tagname);
  var_63414d6dfa06c961 = utility::spawn_model(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_35d4d2204f8cf1c4, tagorigin, self.angles);
  var_63414d6dfa06c961 setscriptablepartstate("armor", "destroyed");
  var_63414d6dfa06c961 linkTo(self, tagname, (0, 0, 0), (0, 0, 0));
  var_63414d6dfa06c961.tagname = tagname;
  var_63414d6dfa06c961 enableaimassist();
  self.var_d609e53af6fe370f[var_51877874f563e17b] = var_63414d6dfa06c961;
  self.var_204d3dbbe1801350[var_51877874f563e17b] = undefined;
  self notify(#"hash_9c092781280007b3");
  thread function_290de70b76b55754(var_51877874f563e17b);
}

function function_18dadfe96dbc0e42() {
  foreach(ent in self.var_d609e53af6fe370f) {
    ent setscriptablepartstate("armor", "armored");
  }
}

function private function_7925a3d7192404f3() {
  self endon(#"death");
  utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 1);
  var_35e27aaa3934f43c = [];
  var_a47b68258c6574a9 = metabone::get_metabones_def(self.metabones.bundle_name);

  var_865421e311a1b382 = getdvarint(@ "hash_fa5ceebc80902f57", 0);

  foreach(metabone in var_a47b68258c6574a9.metabones) {
    metabonename = metabone.name;

    if(metabone.tags) {
      foreach(tag in metabone.tags) {
        tagorigin = self gettagorigin(tag.tagname);

        if(issubstr(metabonename, "eye")) {
          var_63414d6dfa06c961 = utility::spawn_model(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9c51a44148abb7de, tagorigin, self.angles);
        } else {
          var_63414d6dfa06c961 = utility::spawn_model(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_35d4d2204f8cf1c4, tagorigin, self.angles);
          var_63414d6dfa06c961 setscriptablepartstate("armor", "off");
          var_35e27aaa3934f43c[metabone.name] = var_63414d6dfa06c961;
        }

        if(var_865421e311a1b382) {
          var_63414d6dfa06c961 thread function_543e4811689c99e6(var_63414d6dfa06c961, tag.radius);
        }

        var_63414d6dfa06c961 linkTo(self, tag.tagname, (0, 0, 0), (0, 0, 0));
        var_63414d6dfa06c961.tagname = tag.tagname;
        var_63414d6dfa06c961 enableaimassist();
      }
    }
  }

  self.var_d609e53af6fe370f = var_35e27aaa3934f43c;
  utility::ent_flag_set("zombie_diana_armor_ent_init_complete");
}

function private function_b31215cb1ebba807(dmgstruct) {
  if(self.var_382b3e1f72536e3c) {
    return;
  }

  if(!(isDefined(dmgstruct.shitloc) && isDefined(dmgstruct.vpoint)) || !(isDefined(self.metabones) && isDefined(self.metabones.info))) {
    return;
  }

  if(dmgstruct.vpoint == self.origin) {
    return;
  }

  var_4dd08761c0225cab = undefined;

  if(dmgstruct.sweapon.ismelee || dmgstruct.sweapon.classname == "rocketlauncher" || dmgstruct.sweapon.classname == "beam") {
    var_16023fbab228140e = 5;
    var_a47b68258c6574a9 = metabone::get_metabones_def(self.metabones.bundle_name);

    if(!issentient(dmgstruct.eattacker)) {
      return;
    }

    eyepos = dmgstruct.eattacker getEye();

    foreach(metabone in var_a47b68258c6574a9.metabones) {
      attackdir = vectorNormalize(dmgstruct.vpoint - eyepos);

      if(isDefined(metabone.tags)) {
        foreach(tag in metabone.tags) {
          tagorigin = self gettagorigin(tag.tagname);
          var_ef490ef4e6c474fc = attackdir * var_16023fbab228140e;

          if(!math::segmentvssphere(dmgstruct.vpoint, dmgstruct.vpoint + var_ef490ef4e6c474fc, tagorigin, tag.radius)) {
            continue;
          }

          if(!isDefined(var_4dd08761c0225cab)) {
            var_4dd08761c0225cab = metabone.name;
            var_4cecce0b1dc714da = tagorigin;
            continue;
          }

          if(isDefined(tagorigin) && isDefined(var_4cecce0b1dc714da) && distancesquared(dmgstruct.vpoint, tagorigin) < distancesquared(dmgstruct.vpoint, var_4cecce0b1dc714da)) {
            var_4dd08761c0225cab = metabone.name;
            var_4cecce0b1dc714da = tagorigin;
          }
        }
      }
    }
  } else {
    var_4dd08761c0225cab = metabone::get_metabone_name(dmgstruct.shitloc, dmgstruct.partname, dmgstruct.vpoint, dmgstruct.vdir);
  }

  return var_4dd08761c0225cab;
}

function private function_7af73e5c3e2c4b17(params) {
  if((self.var_7daf7e8bd9f744b4 || self getaiblackboarddynamic("in_hibernation_phase") || self getaiblackboarddynamic("in_move") || self getaiblackboarddynamic("in_summon_agni_zombies") || self getaiblackboarddynamic("in_necrotic_beam") || self getaiblackboarddynamic("in_necrotic_fan") || self getaiblackboarddynamic("in_winged_tornado_attack")) && params.damage >= params.health) {
    metabonename = params.metabone_name;

    if(metabone::function_30716bbed991d974(metabonename)) {
      var_202a8c9c54c5086f = "default_during_flight";
    } else {
      var_202a8c9c54c5086f = "destroyed_during_flight";
    }

    metabone::set_metabone_state(params.metabone_name, var_202a8c9c54c5086f);
    self.var_8a4cf753af86eda5[params.metabone_name].state = var_202a8c9c54c5086f;
    thread function_d4fd180e90f079c3(metabonename, var_202a8c9c54c5086f);
  }

  if(!metabone::function_30716bbed991d974(params.metabone_name) && params.health > 0 && self.var_8a4cf753af86eda5[params.metabone_name].state == "destroyed") {
    if(!self.var_204d3dbbe1801350[params.metabone_name]) {
      self.var_204d3dbbe1801350[params.metabone_name] = params.health + params.damage;
    }

    initialhealth = self.var_204d3dbbe1801350[params.metabone_name];

    if(params.health <= initialhealth * 0.3) {
      function_286823bb8b46ec7(params.metabone_name);
    }
  }
}

function private function_d4fd180e90f079c3(metabonename, var_202a8c9c54c5086f) {
  self endon(#"death");
  utility::waittill_any_in_array_or_timeout(["diana_move_end", "no_armor_break_during_projectile_end", "summon_agnis_end", "necrotic_beam_anim_end", "necrotic_fan_end", "winged_tornado_attack_end", "idle_loop_end"], 25);

  if(self.var_ccfda1adf717360) {
    utility::waittill_notify_or_timeout("move_fly_over_complete", 5.5);
  }

  switch (var_202a8c9c54c5086f) {
    case #"hash_b9f8efe12f3aabc5":
      metabone::set_metabone_state(metabonename, "default");
      self.var_8a4cf753af86eda5[metabonename].state = "default";
      break;
    case #"hash_24ea42bda0ae4df7":
      metabone::set_metabone_state(metabonename, "destroyed");
      self.var_8a4cf753af86eda5[metabonename].state = "destroyed";
      break;
  }
}

function private on_metabone_destroyed(params) {
  metabonename = params.metabone_name;

  if(metabone::function_30716bbed991d974(metabonename)) {
    if(!self.var_47d084561e9513ca) {
      metabone::set_metabone_state(metabonename, "destroyed");
      self.var_8a4cf753af86eda5[metabonename].state = "destroyed";
    } else {
      metabone::set_metabone_state(metabonename, "destroyed_during_flight");
      self.var_8a4cf753af86eda5[metabonename].state = "destroyed_during_flight";
    }

    metabone::function_169ab69956ed127(metabonename, 1);
    var_d4d6c6567fc1b3c6 = self.var_d609e53af6fe370f[metabonename];
    var_d4d6c6567fc1b3c6 setscriptablepartstate("armor", "destroyed");
    utility::function_32b24db3127bff40(metabonename, "destroyed");
    level callback::callback("on_hornet_boss_weakpoint_damaged", {
      #player: params.eattacker
    });
    thread function_290de70b76b55754(metabonename);
  } else {
    metabone::set_metabone_state(metabonename, "scarred");
    self.var_8a4cf753af86eda5[metabonename].state = "scarred";
    metabone::function_169ab69956ed127(metabonename, 1);
    utility::function_32b24db3127bff40(metabonename, "scarred");
    var_d4d6c6567fc1b3c6 = self.var_d609e53af6fe370f[metabonename];
    var_d4d6c6567fc1b3c6 delete();
    self.var_d609e53af6fe370f[metabonename] = undefined;
  }

  if(!self.var_47d084561e9513ca && self.var_aaa137c3d26e323e <= 2 && function_df84ce0861cf66e() <= 2) {
    foreach(var_eb08429b9a811997 in function_c8f45b7834363f2d()) {
      metabone::set_metabone_state(var_eb08429b9a811997, "destroyed_during_flight");
      self.var_8a4cf753af86eda5[var_eb08429b9a811997].state = "destroyed_during_flight";
    }

    self.var_47d084561e9513ca = 1;
  }

  if(isalive(self) && !self.var_fbd2b9707b5bd16f && (!isDefined(self.var_80521f0adf3a76b9) || utility::time_has_passed(self.var_80521f0adf3a76b9, 12))) {
    thread function_f825ed7eaf3ddeee(params.eattacker);
    self.var_80521f0adf3a76b9 = gettime();
  }
}

function private function_f825ed7eaf3ddeee(var_e216086757da7be6) {
  self endon(#"death");
  var_1553510b4417cdff = 10;
  asm::function_7256f5ba459c840b("special_pain_in");
  utility::waittill_notify_or_timeout("special_pain_end", 5);
  thread function_5bf7cdfdb618d11d(self.var_d07837715994c833, self.var_5dec4cc95b2ae8a3);
  namespace_3333f15122a725d8::function_a9e1d8f1b636a60e(1);
  namespace_e32f30a543f3334::function_e633291064c1db36(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d07837715994c833);
  namespace_c88bf786cf91c1f0::function_5604e602ee0499f(var_e216086757da7be6, var_1553510b4417cdff);
}

function private function_5bf7cdfdb618d11d(var_80fc43ccfb926bd1, var_8866d878aea9295) {
  self endon(#"death");
  utility::waittill_any_in_array_or_timeout(["necrotic_projectile_end", "necrotic_beam_end"], 6);
  namespace_e32f30a543f3334::function_e633291064c1db36(var_80fc43ccfb926bd1);
  namespace_3333f15122a725d8::function_a9e1d8f1b636a60e(var_8866d878aea9295);
}

function private function_99c318ec735167a1(params) {
  var_a47b68258c6574a9 = metabone::get_metabones_def(self.metabones.bundle_name);

  foreach(metabone in var_a47b68258c6574a9.metabones) {
    metabonename = metabone.name;
    utility::function_32b24db3127bff40(metabonename, "off");
  }

  foreach(var_d4d6c6567fc1b3c6 in self.var_d609e53af6fe370f) {
    var_d4d6c6567fc1b3c6 delete();
  }
}

function private function_735d0570f84c112a() {
  result = [];

  foreach(name, details in self.var_8a4cf753af86eda5) {
    if(details.state == "scarred") {
      result = arraycombineunique(result, [name]);
    }
  }

  return result;
}

function private function_c8f45b7834363f2d() {
  result = [];

  foreach(name, details in self.var_8a4cf753af86eda5) {
    if(details.state == "destroyed") {
      result = arraycombineunique(result, [name]);
    }
  }

  return result;
}

function private function_df84ce0861cf66e() {
  count = 0;

  foreach(details in self.var_8a4cf753af86eda5) {
    if(details.state != "scarred") {
      count++;
    }
  }

  return count;
}

function private function_83efcd29c36d45d6(metabonename) {
  if(!self.var_d1ce161ba454368f) {
    return false;
  }

  if(isDefined(self.var_dd5923317ef414fb[metabonename]) && gettime() - self.var_dd5923317ef414fb[metabonename] <= utility::function_4b74c15943231980(8)) {
    return false;
  }

  if(function_735d0570f84c112a().size == 0) {
    return false;
  }

  return true;
}

function private function_286823bb8b46ec7(var_2accd3d673badee2) {
  if(!function_83efcd29c36d45d6(var_2accd3d673badee2)) {
    return false;
  }

  destinations = function_735d0570f84c112a();

  if(destinations.size == 0) {
    return false;
  }

  var_3e799658694d229b = utility::array_random(destinations);
  var_5ca210e58833f44b = metabone::function_906751e54d1bf5b3(var_2accd3d673badee2);
  metabone::set_metabone_state(var_2accd3d673badee2, "scarred");
  self.var_8a4cf753af86eda5[var_2accd3d673badee2].state = "scarred";
  metabone::function_169ab69956ed127(var_2accd3d673badee2, 1);
  utility::function_7c10ea82c1e305b8(var_2accd3d673badee2, "off");

  if(isDefined(self.var_d609e53af6fe370f[var_2accd3d673badee2])) {
    self.var_d609e53af6fe370f[var_2accd3d673badee2] delete();
    self.var_d609e53af6fe370f[var_2accd3d673badee2] = undefined;
  }

  metabone::set_metabone_state(var_3e799658694d229b, "destroyed");
  self.var_8a4cf753af86eda5[var_3e799658694d229b].state = "destroyed";
  metabone::function_169ab69956ed127(var_3e799658694d229b, 1);
  utility::function_7c10ea82c1e305b8(var_3e799658694d229b, "destroyed_shifted_to");
  metabone::function_13685edc76d22c67(var_3e799658694d229b, var_5ca210e58833f44b);
  tagname = self.var_8a4cf753af86eda5[var_3e799658694d229b].tagname;
  tagorigin = self gettagorigin(tagname);
  var_63414d6dfa06c961 = utility::spawn_model(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_35d4d2204f8cf1c4, tagorigin, self.angles);
  var_63414d6dfa06c961 setscriptablepartstate("armor", "destroyed");
  var_63414d6dfa06c961 linkTo(self, tagname, (0, 0, 0), (0, 0, 0));
  var_63414d6dfa06c961.tagname = tagname;
  var_63414d6dfa06c961 enableaimassist();
  self.var_d609e53af6fe370f[var_3e799658694d229b] = var_63414d6dfa06c961;
  self.var_204d3dbbe1801350[var_3e799658694d229b] = undefined;
  self.var_dd5923317ef414fb[var_3e799658694d229b] = gettime();
  self notify(#"hash_9c092781280007b3", var_2accd3d673badee2, var_3e799658694d229b);
  thread function_290de70b76b55754(var_3e799658694d229b);
  return true;
}

function private function_290de70b76b55754(metabonename) {
  self endon(#"death");
  self endon(#"hash_2defb0488eb77181");
  self endon(#"hash_9c092781280007b3");

  while(true) {
    wait 15;

    if(self.var_8a4cf753af86eda5[metabonename].state != "destroyed" && self.var_8a4cf753af86eda5[metabonename].state != "destroyed_during_flight") {
      return;
    }

    if(!function_83efcd29c36d45d6(metabonename)) {
      continue;
    }

    thread function_286823bb8b46ec7(metabonename);
  }
}

function function_e0642fc003bc2e1() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b>", "<dev string:x4e>", &function_546edbce196e451d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x61>", "<dev string:x77>", &function_4c6b7f9fa83020bd);
  devgui::function_77df7fe7dd273e10();
}

function function_546edbce196e451d(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x8d>");

  if(isalive(var_50ae732bcc047b35)) {
    var_5c3a7e312d2b5b27 = randomint(6);
    metabonename = function_2d941ed3950a9ab8(var_5c3a7e312d2b5b27);
    var_50ae732bcc047b35 thread function_f825ed7eaf3ddeee(level.players[0]);
    var_50ae732bcc047b35 utility::function_32b24db3127bff40(metabonename, "<dev string:x9a>");
  }
}

function private function_2d941ed3950a9ab8(randomint) {
  if(randomint == 0) {
    return "<dev string:xa4>";
  } else if(randomint == 1) {
    return "<dev string:xb5>";
  } else if(randomint == 2) {
    return "<dev string:xc7>";
  } else if(randomint == 3) {
    return "<dev string:xd7>";
  } else if(randomint == 4) {
    return "<dev string:xe8>";
  } else if(randomint == 5) {
    return "<dev string:xf2>";
  }

  return "<dev string:xfd>";
}

function function_4c6b7f9fa83020bd(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x8d>");

  if(isalive(var_50ae732bcc047b35)) {
    var_aeb05d8c6aff31dd = var_50ae732bcc047b35 function_c8f45b7834363f2d();

    if(var_aeb05d8c6aff31dd.size == 0) {
      return;
    }

    var_18f92eb1396cdcb1 = utility::array_random(var_aeb05d8c6aff31dd);
    var_50ae732bcc047b35 function_286823bb8b46ec7(var_18f92eb1396cdcb1);
  }
}

function private function_543e4811689c99e6(var_d4d6c6567fc1b3c6, radius) {
  self endon(#"death");

  while(true) {
    sphere(var_d4d6c6567fc1b3c6.origin, radius);
    waitframe();
  }
}

# /