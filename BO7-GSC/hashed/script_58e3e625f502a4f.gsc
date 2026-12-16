/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58e3e625f502a4f.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_6b10011ac07f7291;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_2bfee0fa87a9007a;

function function_e5f99734eba5a893() {
  callback::add(#"on_ai_killed", &function_db44c39fad9647);
  self.var_6eaba06e400e8633 = spawn("script_model", (0, 0, 0));
  self.var_6eaba06e400e8633 setModel("tag_origin_libra_mech_beam_tip");
  self.var_6eaba06e400e8633 utility::function_7c10ea82c1e305b8("beam_tip", "off");
  thread utility::delete_on_death(self.var_6eaba06e400e8633);
}

function function_722da2bb68e35dd1(var_14ffe7c7ff1f1f40) {
  thread beam_attack_loop(var_14ffe7c7ff1f1f40);
}

function function_5ca73646589da3d9() {
  self notify(#"beam_attack_loop_finished");
}

function private function_c5f4f07396fd2e9c(var_90ec0886f9ccf215) {
  var_f170b524015f6863 = 12;

  if(isPlayer(var_90ec0886f9ccf215) && !var_90ec0886f9ccf215 utility::ent_flag("mech_beam_shocked")) {
    if(level.players.size <= 1 && var_90ec0886f9ccf215 != self.focustarget) {
      var_f170b524015f6863 = 100;
    } else {
      var_f170b524015f6863 = 48;
    }
  }

  return var_f170b524015f6863;
}

function private beam_attack_loop(var_14ffe7c7ff1f1f40) {
  self endon(#"death");
  self endon(#"beam_attack_loop_finished");
  thread function_c0141e7b7dc00fa4();
  mech = self;
  self.var_6eaba06e400e8633 dontinterpolate();
  var_2c391b0fe785455b = 0;
  var_c5b5bb741c705530 = 0;
  var_1e447795546d17fb = (mech.origin[0], mech.origin[1], mech.origin[2] + 30) + function_5eb04f294bb80783() * 3000;
  fx = utility::getfx("vfx_sat_wc_libra_mech_beam");
  self.beam_fx = playfxontagsbetweenclients(fx, mech, "tag_aim", self.var_6eaba06e400e8633, "tag_origin");

  if(isDefined(self.beam_fx)) {
    self.beam_fx namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
  }

  self.var_6eaba06e400e8633 utility::function_7c10ea82c1e305b8("beam_tip", "start");

  while(true) {
    assert(isDefined(self.var_6eaba06e400e8633));
    source_pos = self gettagorigin("tag_aim");
    var_1e447795546d17fb = mech function_71fee8d899cf71ef(var_1e447795546d17fb, source_pos, var_14ffe7c7ff1f1f40);
    end_pos = var_1e447795546d17fb;
    var_42d66caabe0b20db = trace::ray_trace(source_pos, var_1e447795546d17fb);
    var_90ec0886f9ccf215 = var_42d66caabe0b20db["entity"];
    var_925c7adfed1216b4 = var_42d66caabe0b20db["fraction"] < 1;

    if(var_925c7adfed1216b4) {
      end_pos = var_42d66caabe0b20db["position"];

      if(!var_90ec0886f9ccf215) {
        if(gettime() >= var_c5b5bb741c705530) {
          function_24f6c6f448bbc089(end_pos);
          var_c5b5bb741c705530 = gettime() + 200;
        }
      } else if(var_90ec0886f9ccf215 == self.var_b9ccc2459bdce040) {
        self.var_34dfdc3a2bdefe96 = 1;
      }
    }

    function_62eea6d7453a70c5(source_pos, end_pos, var_1e447795546d17fb);

    self.var_6eaba06e400e8633.origin = end_pos;
    var_d608a6a96dfb440 = self.var_6eaba06e400e8633 getscriptablepartstate("beam_tip") == "off";

    if(var_d608a6a96dfb440 || var_925c7adfed1216b4 != var_2c391b0fe785455b) {
      if(var_925c7adfed1216b4) {
        self.var_6eaba06e400e8633 utility::function_7c10ea82c1e305b8("beam_tip", "hit");
      } else {
        self.var_6eaba06e400e8633 utility::function_7c10ea82c1e305b8("beam_tip", "hit_nothing");
      }
    }

    var_2c391b0fe785455b = var_925c7adfed1216b4;

    if(isDefined(var_90ec0886f9ccf215)) {
      function_1064736eb7636cd7(var_90ec0886f9ccf215);
    }

    waitframe();
  }
}

function private function_6db185f129dffac() {
  var_c88f9d65da71ed85 = function_5eb04f294bb80783();
  bestplayer = undefined;
  bestdot = 0.8;

  foreach(player in level.players) {
    if(namespace_49f5e05301c3fe38::function_59fb39487166f319(player)) {
      if(!function_b1187ccaea28decd(player)) {
        direction = vectornormalize2(player.origin - self.origin);
        dot = vectordot2(var_c88f9d65da71ed85, direction, 0);

        if(dot > bestdot) {
          bestplayer = player;
        }
      }
    }
  }

  return bestplayer;
}

function private function_b1187ccaea28decd(target_ent) {
  if(target_ent.var_bdd74df2bc62c24 && target_ent.var_bdd74df2bc62c24 + 3000 > gettime()) {
    return true;
  }

  return false;
}

function private function_9da25f3da83b7c51(target_ent) {
  if(isDefined(target_ent) && self.var_c2b07ad93e615476) {
    var_c88f9d65da71ed85 = function_5eb04f294bb80783();
    direction = vectornormalize2(target_ent.origin - self.origin);
    dot = vectordot2(var_c88f9d65da71ed85, direction, 0);

    if(dot >= 0.8) {
      source_pos = self gettagorigin("tag_aim");
      end_pos = (target_ent.origin[0], target_ent.origin[1], target_ent.origin[2] + 30);
      var_42d66caabe0b20db = trace::ray_trace(source_pos, end_pos);

      if(var_42d66caabe0b20db["fraction"] >= 0.97) {
        return true;
      }
    }
  }

  return false;
}

function private function_5eb04f294bb80783() {
  var_b9225ba88644ec25 = combineangles(self.angles, (0, self.var_59354e9a25240953, 0));
  return anglesToForward(var_b9225ba88644ec25);
}

function private function_2d1f0a05836f311b() {
  if(namespace_49f5e05301c3fe38::function_59fb39487166f319(self.focustarget)) {
    self.var_b9ccc2459bdce040 = undefined;
    self.var_34dfdc3a2bdefe96 = undefined;
    return self.focustarget;
  }

  if(self.var_b9ccc2459bdce040) {
    if(namespace_49f5e05301c3fe38::function_59fb39487166f319(self.var_b9ccc2459bdce040) && self.var_a4e5bde9b01f2aa4 >= gettime()) {
      if(function_9da25f3da83b7c51(self.var_b9ccc2459bdce040)) {
        self.var_29ad6ead5d3765a1 = gettime();
        return self.var_b9ccc2459bdce040;
      } else if(self.var_29ad6ead5d3765a1 > gettime() - 2000) {
        return self.var_b9ccc2459bdce040;
      }
    }

    self.var_b9ccc2459bdce040 = undefined;
    self.var_34dfdc3a2bdefe96 = undefined;
  }

  new_target = function_6db185f129dffac();

  if(function_9da25f3da83b7c51(new_target)) {
    self.var_a4e5bde9b01f2aa4 = gettime() + 3000;
    self.var_b9ccc2459bdce040 = new_target;
    self.var_34dfdc3a2bdefe96 = undefined;
    return new_target;
  }
}

function private function_71fee8d899cf71ef(var_5e649a8e7a0e789c, source_pos, var_14ffe7c7ff1f1f40) {
  sourceorigin = self.origin;
  target_ent = function_2d1f0a05836f311b();

  if(target_ent) {
    target_ent.var_bdd74df2bc62c24 = gettime();
    distance = distance(target_ent.origin, source_pos);
    point = (sourceorigin[0], sourceorigin[1], target_ent.origin[2] + 30) + function_5eb04f294bb80783() * distance;
  } else {
    point = (sourceorigin[0], sourceorigin[1], self.origin[2] + 30) + function_5eb04f294bb80783() * 1000;
  }

  direction = vectorNormalize(point - source_pos);
  desired = source_pos + direction * 3000;

  if(var_5e649a8e7a0e789c[2] < desired[2]) {
    var_f3e5e744a2c67e3a = min(var_5e649a8e7a0e789c[2] + 50 * var_14ffe7c7ff1f1f40, desired[2]);
  } else {
    var_f3e5e744a2c67e3a = max(var_5e649a8e7a0e789c[2] - 50 * var_14ffe7c7ff1f1f40, desired[2]);
  }

  return (desired[0], desired[1], var_f3e5e744a2c67e3a);
}

function private function_1064736eb7636cd7(var_90ec0886f9ccf215) {
  if(!var_90ec0886f9ccf215 utility::ent_flag("mech_beam_hit")) {
    var_a0684ccb4c773bce = isai(var_90ec0886f9ccf215) && isDefined(var_90ec0886f9ccf215.subclass) && issubstr(var_90ec0886f9ccf215.subclass, "zombie_base");
    damage = function_c5f4f07396fd2e9c(var_90ec0886f9ccf215);
    var_90ec0886f9ccf215 dodamage(damage, self.origin, self, self, "MOD_PROJECTILE");

    if(var_a0684ccb4c773bce && damage > var_90ec0886f9ccf215.health) {
      var_90ec0886f9ccf215 utility::ent_flag_set("dissolve");
    }

    if(namespace_49f5e05301c3fe38::function_59fb39487166f319(var_90ec0886f9ccf215)) {
      if(!var_90ec0886f9ccf215 utility::ent_flag("mech_beam_shocked")) {
        var_90ec0886f9ccf215 utility::ent_flag_set("mech_beam_shocked");
        var_90ec0886f9ccf215 thread utility::ent_flag_clear_delayed("mech_beam_shocked", 3);
        thread function_9ecbc648a314f6dc(var_90ec0886f9ccf215);
      }

      level notify(#"mech_beam_hit_player");
      var_90ec0886f9ccf215 playsoundevent(%"sndevent_abom_beam_hit_player");
    }

    var_90ec0886f9ccf215 utility::ent_flag_set("mech_beam_hit");
    var_90ec0886f9ccf215 thread utility::ent_flag_clear_delayed("mech_beam_hit", 0.2);
  }
}

function private function_24f6c6f448bbc089(end_pos) {
  radiusdamage(end_pos, 5, 12, 12, self, undefined, undefined, 1);
}

function private function_c0141e7b7dc00fa4() {
  self endon(#"death");
  self waittill(#"beam_attack_loop_finished");

  if(isDefined(self.beam_fx)) {
    self.beam_fx delete();
  }

  if(isDefined(self.var_6eaba06e400e8633)) {
    self.var_6eaba06e400e8633 utility::function_7c10ea82c1e305b8("beam_tip", "end");
  }
}

function private function_db44c39fad9647(params) {
  if(isDefined(self.beam_fx)) {
    self.beam_fx delete();
  }

  if(isDefined(self.var_6eaba06e400e8633)) {
    self.var_6eaba06e400e8633 delete();
  }
}

function private function_9ecbc648a314f6dc(target) {
  if(isnullweapon(target getcurrentweapon())) {
    return;
  }

  target endon(#"death");
  target shellshock("cer_electric_damage_sp", 2.5, 1, 1);
  target forceplaygestureviewmodel("vm_ges_shockstick_react");
  playfxontagforclients(level._effect["shock_hit_player"], target, "j_head", target);
  playfxontagforclients(level._effect["shock_hit_player_arms"], target, "j_wrist_le", target);
  target.Shocked = 1;
  target val::set("beam_shocked_player", "weapon_switch", 0);
  target val::set("beam_shocked_player", "reload", 0);
  target val::set("beam_shocked_player", "fire", 0);
  target val::set("beam_shocked_player", "mount_side", 0);
  target val::set("beam_shocked_player", "mount_top", 0);
  target val::set("beam_shocked_player", "mantle", 0);
  target val::set("beam_shocked_player", "offhand_weapons", 0);
  target val::set("beam_shocked_player", "supers", 0);
  target val::set("beam_shocked_player", "melee", 0);
  target val::set("beam_shocked_player", "ads", 0);
  target val::set("beam_shocked_player", "slide", 0);
  target val::set("beam_shocked_player", "sprint", 0);
  target val::set("beam_shocked_player", "supersprint", 0);
  wait 3;
  target.Shocked = undefined;
  target val::reset_all("beam_shocked_player");
  target stopgestureviewmodel("vm_ges_shockstick_react", 2);
  stopfxontagforclients(level._effect["shock_hit_player"], target, "j_head", target);
  stopfxontagforclients(level._effect["shock_hit_player_arms"], target, "j_wrist_le", target);
}

function private function_62eea6d7453a70c5(source_pos, end_pos, var_1e447795546d17fb) {
  if(getdvarint(@ "hash_2684e970daf84a6b", 0) > 0) {
    point = (self.origin[0], self.origin[1], self.origin[2] + 30) + function_5eb04f294bb80783() * 1000;
    sphere(point, 30, (1, 0, 0), 0, 1);
    sphere(var_1e447795546d17fb, 30, (0, 1, 0), 0, 1);
    sphere(end_pos, 30, (0, 0, 1), 0, 1);
    line(source_pos, point, (1, 0, 0), 1, 0);
  }
}

# /