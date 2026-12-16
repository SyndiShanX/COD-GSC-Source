/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e4bf9c603de9044.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\heartbeat;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_1a151feedc3cafec;

function private autoexec __init__system__() {
  system::register(#"hash_c086bf1fdc49e868", #"zm_quest", &function_64c919a3c3f4f9d9, &function_a9e47fbcbb37cade);
}

function private function_64c919a3c3f4f9d9() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level.var_938002c14e89645f = zm_quest::get_quest(#"hash_c086bf1fdc49e868");
  level.var_938002c14e89645f.fx_light = loadfxasset("vfx_sat_levels_zm_ruby_wall_lamp_moving");
  level.var_938002c14e89645f.var_7b0b64267cca2f22 = loadfxasset("vfx_sat_levels_zm_ruby_wall_lamp_upgraded_moving");
  level.var_938002c14e89645f.var_b9f485e65dc4ccda = loadfxasset("vfx_sat_levels_zm_ruby_wall_lamp_light_attack");
  level.var_938002c14e89645f.var_c72b39e141bbad57 = loadfxasset("vfx_sat_levels_zm_ruby_wall_lamp_light_attack_upgraded");
  zm_quest::register_quest_step(#"hash_c086bf1fdc49e868", #"take_light", &function_51db02ac9d413364);
  zm_quest::register_quest_step(#"hash_c086bf1fdc49e868", #"give_light", &function_f45645265985dbdd, &function_cd168fb93bd5497f);
}

function private function_a9e47fbcbb37cade() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_c086bf1fdc49e868");
}

function private function_51db02ac9d413364(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    level thread function_d88735a14a28f1ac();
    return;
  }

  function_d88735a14a28f1ac();
}

function private function_d88735a14a28f1ac() {
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("begin_round_logic");
  level.var_938002c14e89645f.var_7577de4db9f7afa0 = 64;
  level.var_938002c14e89645f.var_852b5e0f670dbc6e = "on";
  level.var_938002c14e89645f.var_cafc1e8d77bae3f5 = getentitylessscriptablearray("scriptable_zm_sat_ruby_ee_light", #classname);
  var_14ccbbb87eee7648 = zm_quest::function_73720cdf21c3cfd7(#"hash_c086bf1fdc49e868", #"starter");

  if(var_14ccbbb87eee7648) {
    level thread function_b218226f3eb24c5d(var_14ccbbb87eee7648);
    return;
  }

  level utility::flag_set("ee_la_save_restore_complete");
  starter = utility::array_random(level.var_938002c14e89645f.var_cafc1e8d77bae3f5);
  starter setscriptablepartstate("vfx", "on");
  starter.var_e12f26713e8411c0 = 1;
  zm_quest::function_4eefe6de31f5ddab(#"hash_c086bf1fdc49e868", #"starter", int(starter.script_noteworthy));

  level thread function_435fad18c7985434(starter);

  starter function_d52fc63c6b7aa4ba();
}

function private function_b218226f3eb24c5d(var_14ccbbb87eee7648) {
  level utility::flag_wait("initial_player_spawned");

  foreach(var_77370fbfd915fa28 in level.var_938002c14e89645f.var_cafc1e8d77bae3f5) {
    var_22754e38a04d6172 = zm_quest::function_73720cdf21c3cfd7(#"hash_c086bf1fdc49e868", getxhash(var_77370fbfd915fa28.script_noteworthy));

    if(var_22754e38a04d6172 == 1) {
      var_77370fbfd915fa28 thread function_d52fc63c6b7aa4ba();
    } else if(var_22754e38a04d6172 == 0) {
      var_77370fbfd915fa28.var_e12f26713e8411c0 = undefined;
      var_77370fbfd915fa28 setscriptablepartstate("vfx", "recharging");
      var_77370fbfd915fa28 thread function_65c6856b31f678a();
    }

    if(zm_quest::function_73720cdf21c3cfd7(#"hash_c086bf1fdc49e868", hashcat(#"hash_17658c8cf4a56018", var_77370fbfd915fa28.script_noteworthy))) {
      var_77370fbfd915fa28 function_2247b874d7369e02(level.players[0]);
    }
  }

  level utility::flag_set("ee_la_save_restore_complete");
}

function private function_f45645265985dbdd(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    level thread function_4be78f4da774ec8b();
    return;
  }

  function_4be78f4da774ec8b();
  function_a26f1150f7ed9875();
}

function private function_cd168fb93bd5497f(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_f4045f310806c7be(b_skipped);
}

function private function_f4045f310806c7be(b_skipped) {
  level utility::flag_wait("ee_la_save_restore_complete");

  foreach(player in level.players) {
    player playsoundtoplayer("evt_ee_complete_success_stinger", player);

    if(player.var_861e3c3dc470a34) {
      foreach(light in player.var_861e3c3dc470a34) {
        killfxontag(level.var_938002c14e89645f.fx_light, light, "tag_origin");
        playFXOnTag(level.var_938002c14e89645f.var_7b0b64267cca2f22, light, "tag_origin");
      }
    }
  }

  level.var_938002c14e89645f.var_7577de4db9f7afa0 = 100;
  level.var_938002c14e89645f.var_852b5e0f670dbc6e = "maxed";
  level.var_938002c14e89645f.fx_light = level.var_938002c14e89645f.var_7b0b64267cca2f22;

  foreach(var_77370fbfd915fa28 in level.var_938002c14e89645f.var_cafc1e8d77bae3f5) {
    if(b_skipped && getdvarint(@ "hash_ed7fc32c2c41431c", 0)) {
      var_77370fbfd915fa28 thread function_d52fc63c6b7aa4ba();
      continue;
    }

    if(var_77370fbfd915fa28.var_e12f26713e8411c0) {
      var_77370fbfd915fa28 setscriptablepartstate("vfx", level.var_938002c14e89645f.var_852b5e0f670dbc6e);
      continue;
    }

    var_77370fbfd915fa28 setscriptablepartstate("vfx", "recharging");
  }
}

function private function_4be78f4da774ec8b() {
  level utility::flag_wait("ee_la_save_restore_complete");

  foreach(var_77370fbfd915fa28 in level.var_938002c14e89645f.var_cafc1e8d77bae3f5) {
    if(!var_77370fbfd915fa28.var_e12f26713e8411c0) {
      var_77370fbfd915fa28 thread function_edb57f576ef436f7();
      waitframe();
    }
  }
}

function private function_a26f1150f7ed9875() {
  while(true) {
    b_complete = 1;
    level waittill(#"on_round_end");
    wait 5;

    foreach(var_77370fbfd915fa28 in level.var_938002c14e89645f.var_cafc1e8d77bae3f5) {
      if(!var_77370fbfd915fa28.var_e12f26713e8411c0) {
        b_complete = 0;
        break;
      }
    }

    if(b_complete) {
      break;
    }
  }
}

function private function_edb57f576ef436f7() {
  self waittill(#"hash_bc9405126ce29d38", params);
  self.var_e12f26713e8411c0 = 1;
  params.e_light moveTo(self.origin, 0.3);
  params.e_light waittill(#"movedone");
  killfxontag(level.var_938002c14e89645f.fx_light, params.e_light, "tag_origin");
  params.e_light delete();
  thread function_d52fc63c6b7aa4ba();
}

function private function_d52fc63c6b7aa4ba() {
  self setscriptablepartstate("vfx", level.var_938002c14e89645f.var_852b5e0f670dbc6e);
  self.var_e12f26713e8411c0 = 1;
  self.var_ea4981edf5c9dfdf = undefined;
  zm_quest::function_4eefe6de31f5ddab(#"hash_c086bf1fdc49e868", getxhash(self.script_noteworthy), 1);

  if(!isDefined(self.trigger)) {
    self.trigger = spawn("noent_volume_trigger_radius", self.origin - (0, 0, 200), 0, 200, 200);
  }

  function_227751973d4e0a70();
}

function private function_65c6856b31f678a() {
  self endon(#"death");
  self.var_ea4981edf5c9dfdf = 1;
  wait 3;
  level waittill(#"on_round_end");

  if(self.var_e12f26713e8411c0) {
    return;
  }

  thread function_d52fc63c6b7aa4ba();
}

function private function_227751973d4e0a70() {
  self notify(#"hash_1507ced386a7411d");
  self endon(#"hash_1507ced386a7411d");

  while(true) {
    self.trigger waittill(#"trigger", player);

    if(player.var_861e3c3dc470a34 && player.var_861e3c3dc470a34.size == 5) {
      continue;
    }

    if(!isPlayer(player)) {
      continue;
    }

    n_count = 0;

    while(isalive(player) && player playerads() == 1 && n_count < 3) {
      v_start = player utility::function_cb612570614b3();
      v_end = v_start + anglesToForward(player getplayerangles()) * 200;
      trace = trace::ray_trace(v_start, v_end, player);

      if(distance(trace["position"], self.origin) > 16) {
        break;
      }

      wait 1;
      n_count++;
      player thread function_4170be547daf45d7();
    }

    if(n_count == 3 && isalive(player) && player playerads() == 1) {
      self.var_e12f26713e8411c0 = undefined;
      self setscriptablepartstate("vfx", "recharging");
      zm_quest::function_4eefe6de31f5ddab(#"hash_c086bf1fdc49e868", getxhash(self.script_noteworthy), 0);
      thread function_2247b874d7369e02(player);
      break;
    }
  }
}

function private function_4170be547daf45d7() {
  self endon(#"death_or_disconnect");
  childthread heartbeat::function_8dc91616e5f2c60("heartbeatLight");
}

function private function_2247b874d7369e02(player) {
  var_f0d54a763da1d83d = utility::spawn_model("tag_origin", player getcentroid());
  var_f0d54a763da1d83d linkTo(player);
  player.var_5ef7ec4051bc62ff = var_f0d54a763da1d83d;

  if(!isDefined(player.var_60a5924ebae9c069)) {
    player.var_60a5924ebae9c069 = 0;
  }

  player.var_60a5924ebae9c069++;
  zm_quest::function_4eefe6de31f5ddab(#"hash_c086bf1fdc49e868", hashcat(#"hash_17658c8cf4a56018", self.script_noteworthy), 1);
  e_light = utility::spawn_model("tag_origin", self.origin);
  e_light.var_bb849638673c8188 = self;
  e_light playsoundonmovingent("evt_ruby_ee_light_absorb");
  playFXOnTag(level.var_938002c14e89645f.fx_light, e_light, "tag_origin");
  e_light playLoopSound("evt_trail_lp");

  do {
    var_44616205278e62f2 = function_2ac1cef0fcea2bf5(player);
    e_light moveTo(var_44616205278e62f2, 0.25, 0.1);
    wait 0.25;
  }
  while(distance(var_44616205278e62f2, e_light.origin) > 32);

  if(!isalive(player)) {
    e_light delete();
    thread function_65c6856b31f678a();
    return;
  }

  if(!player.var_99a9f9a29f376728) {
    player.var_99a9f9a29f376728 = 1;
    player playLoopSound("amb_ruby_ee_light_circling_plr_lp");
  }

  player thread function_853957fb5c5cc5ca();

  if(!isDefined(player.var_861e3c3dc470a34)) {
    player.var_861e3c3dc470a34 = [];
  }

  player.var_861e3c3dc470a34[player.var_861e3c3dc470a34.size] = e_light;
  e_light linkTo(var_f0d54a763da1d83d);
  var_f0d54a763da1d83d function_f137e973856d34d9((0, 360000, 0), 3000);
}

function private function_2ac1cef0fcea2bf5(player) {
  var_44616205278e62f2 = player utility::function_cb612570614b3() + anglesToForward(player getplayerangles(1)) * 24 + (0, 0, -18);
  return var_44616205278e62f2;
}

function private function_853957fb5c5cc5ca() {
  self notify(#"hash_77f8fecbd33fe281");
  self endon(#"hash_77f8fecbd33fe281");
  self notifyonplayercommand("launch_light", "+melee");
  self notifyonplayercommand("launch_light", "+melee_zoom");
  self notifyonplayercommand("launch_light", "+melee_sprint");
  self notifyonplayercommand("launch_light", "+melee_breath");

  while(isalive(self)) {
    str_notify = utility::waittill_any_return("death", "disconnect", "launch_light");

    if(str_notify == "death" || str_notify == "disconnect") {
      if(self.var_861e3c3dc470a34) {
        foreach(light in self.var_861e3c3dc470a34) {
          if(light) {
            light.var_bb849638673c8188 thread function_65c6856b31f678a();
            light delete();
          }
        }
      }

      if(self.var_5ef7ec4051bc62ff) {
        self.var_5ef7ec4051bc62ff delete();
      }

      return;
    }

    e_light = utility::array_random(self.var_861e3c3dc470a34);
    self.var_861e3c3dc470a34 = arrayremove(self.var_861e3c3dc470a34, e_light);
    zm_quest::function_6265be8d0549e1b1(#"hash_c086bf1fdc49e868", hashcat(#"hash_17658c8cf4a56018", e_light.var_bb849638673c8188.script_noteworthy));
    level callback::callback(#"hash_b61059e638cec9a3", {
      #ent: e_light
    });
    level thread function_615360b63eaa6154(self, e_light);

    if(self.var_861e3c3dc470a34.size == 0) {
      break;
    }

    wait 1;
    continue;
  }

  self notifyonplayercommandremove("launch_light", "+melee");
  self notifyonplayercommandremove("launch_light", "+melee_zoom");
  self notifyonplayercommandremove("launch_light", "+melee_sprint");
  self notifyonplayercommandremove("launch_light", "+melee_breath");
}

function private function_615360b63eaa6154(player, e_light) {
  if(!e_light) {
    return;
  }

  killfxontag(level.var_938002c14e89645f.fx_light, e_light, "tag_origin");
  player.var_60a5924ebae9c069--;

  if(player playerads() < 1) {
    wait 0.3;
  }

  if(player.var_99a9f9a29f376728 && player.var_60a5924ebae9c069 == 0) {
    player.var_99a9f9a29f376728 = undefined;
    player stoploopsound("amb_ruby_ee_light_circling_plr_lp");
  }

  e_light unlink();
  waitframe();
  playFXOnTag(level.var_938002c14e89645f.fx_light, e_light, "tag_origin");

  if(player) {
    player playSound("evt_ruby_ee_light_attack_launch");
    v_start = player utility::function_cb612570614b3();
    v_end = v_start + anglesToForward(player getplayerangles()) * 4000;
    contents = trace::create_default_contents(1);
    trace = trace::ray_trace(v_start, v_end, player, contents);
    var_6c269b1b35003e9e = trace["position"] ?? v_end;
    n_move_time = distance(v_start, var_6c269b1b35003e9e) / 500;
    e_light.origin = v_start;
    e_light moveTo(var_6c269b1b35003e9e, n_move_time);
    level thread function_4e7799d557475dd0(e_light);
    e_light utility::waittill_any_timeout(n_move_time, "light_hit");
    function_271c810c7ec2ba39(player, e_light, var_6c269b1b35003e9e, v_end, v_start);

    if(e_light && getdvarint(@ "hash_ed7fc32c2c41431c", 0) == 2) {
      var_9ef55d6a3b1d94e4 = function_2ac1cef0fcea2bf5(player);
      e_light dontinterpolate();
      e_light.origin = var_9ef55d6a3b1d94e4;
      e_light linkTo(player.var_5ef7ec4051bc62ff);
      playFXOnTag(level.var_938002c14e89645f.fx_light, e_light, "<dev string:x24>");
      player.var_861e3c3dc470a34[player.var_861e3c3dc470a34.size] = e_light;
      player thread function_853957fb5c5cc5ca();
      return;
    }
  }

  e_light.var_bb849638673c8188 thread function_65c6856b31f678a();

  if(!e_light.var_3f6190b912cf0989 && !e_light.b_hit) {
    e_light delete();
  }
}

function private function_271c810c7ec2ba39(player, e_light, var_6c269b1b35003e9e, v_end, v_start) {
  if(level.var_6877527cd881ec30 && var_6c269b1b35003e9e == v_end) {
    v_dir = vectorNormalize(v_end - v_start);
    b_success = withinfov(v_end, vectortoangles(v_dir), level.var_6877527cd881ec30.origin, cos(2));

    if(b_success) {
      iprintlnbold("<dev string:x2f>");

      e_light forcenetfieldhighlod(1);
      playFXOnTag(level.var_938002c14e89645f.fx_light, e_light, "tag_origin");

      while(e_light && level.var_6877527cd881ec30 && player) {
        var_b6081b1b6ba5e8b5 = distance(e_light.origin, level.var_6877527cd881ec30.origin);

        if(var_b6081b1b6ba5e8b5 < 50000) {
          break;
        }

        n_move_time = var_b6081b1b6ba5e8b5 / 9999;
        e_light moveTo(level.var_6877527cd881ec30.origin, n_move_time);
        wait 0.5;
      }

      if(level.var_6877527cd881ec30 && player) {
        level.var_6877527cd881ec30 notify(#"hash_7563563629108fc4", player);
      }
    }
  }
}

function private function_4e7799d557475dd0(e_light) {
  e_light endon(#"move_done");

  while(e_light) {
    var_78cbbb4aaeb402c3 = e_light.origin;
    a_ai = getaiarrayinradius(var_78cbbb4aaeb402c3, 64, level.var_ece703e3d116381c);

    if(a_ai.size) {
      a_ai = sortbydistance(a_ai, var_78cbbb4aaeb402c3);

      foreach(ai in a_ai) {
        if(!ai.var_b8b917e2d1b6d019 && (issubstr(ai.subclass, "zombie_base") || issubstr(ai.subclass, "zombie_shade")) && ai istouchingpoint(var_78cbbb4aaeb402c3)) {
          ai thread function_57fcb6429fa68049(e_light);
          e_light.b_hit = 1;
          var_7611c3e3955fbbd7 = ai;
          break;
        }
      }

      if(e_light.b_hit) {
        e_light notify(#"light_hit");

        if(level.var_938002c14e89645f.var_852b5e0f670dbc6e != "maxed") {
          playFX(level.var_938002c14e89645f.var_b9f485e65dc4ccda, e_light.origin);
          playsoundatpos(e_light.origin, "evt_ruby_ee_light_attack_impact");
        } else {
          playFX(level.var_938002c14e89645f.var_c72b39e141bbad57, e_light.origin);
          playsoundatpos(e_light.origin, "evt_ruby_ee_upgraded_light_attack_impact");
        }

        var_9474e0531b2efda1 = getaiarrayinradius(var_78cbbb4aaeb402c3, level.var_938002c14e89645f.var_7577de4db9f7afa0, level.var_ece703e3d116381c);

        foreach(var_774dd748c02bc2b6 in var_9474e0531b2efda1) {
          if(var_774dd748c02bc2b6 != var_7611c3e3955fbbd7 && (issubstr(var_774dd748c02bc2b6.subclass, "zombie_base") || issubstr(var_774dd748c02bc2b6.subclass, "zombie_shade"))) {
            waitframe();

            if(isalive(var_774dd748c02bc2b6) && !var_774dd748c02bc2b6.var_b8b917e2d1b6d019) {
              var_774dd748c02bc2b6 thread function_57fcb6429fa68049();
            }
          }
        }

        return;
      }
    }

    var_ef5669bc916c8697 = getentitylessscriptablearray("scriptable_zm_sat_ruby_ee_light", #classname, var_78cbbb4aaeb402c3, 48);

    if(var_ef5669bc916c8697.size && var_ef5669bc916c8697[0] getscriptablepartstate("vfx") == "off") {
      e_light.var_3f6190b912cf0989 = 1;
      var_ef5669bc916c8697[0] notify(#"hash_bc9405126ce29d38", {
        #e_light: e_light
      });
      return;
    }

    waitframe();
  }
}

function private function_57fcb6429fa68049(e_light) {
  self.var_b8b917e2d1b6d019 = 1;

  if(e_light) {
    e_light moveTo(self gettagorigin("j_spine4"), 0.35);
    e_light thread utility::function_439f7faeb95d2028(0.3);
  }

  self setscriptablepartstate("simple_dissolve", "fade_out_long", 0);
  asm::function_d82cb83c9c260d49(0.2);
  val::set("hit_by_light", "ignoreall", 1);
  val::set("hit_by_light", "ignoreme", 1);
  thread zombie_knockdown::function_6fc167d4a3590991(e_light.origin ?? self.origin);
  wait 0.9;
  self function_e8726d980fa12944();
  wait 1;

  while(isalive(self)) {
    self.var_a13bed1ac47e1b2c = 1;
    self invisiblenotsolid();
    self kill(e_light.origin);
    waitframe();
  }
}

function private function_435fad18c7985434(starter) {
  if(!getdvarint(@ "hash_ed7fc32c2c41431c", 0)) {
    return;
  }

  wait 3;
  zm_utility::open_sesame();
  v_dest = starter.origin - (0, 0, 64) + anglesToForward(starter.angles) * 100;
  level.players[0] setOrigin(getclosestpointonnavmesh(v_dest));
  level.players[0] setplayerangles((starter.angles[0], starter.angles[1] + 180, starter.angles[2]));

  while(true) {
    foreach(var_77370fbfd915fa28 in level.var_938002c14e89645f.var_cafc1e8d77bae3f5) {
      if(var_77370fbfd915fa28.var_e12f26713e8411c0) {
        print3d(var_77370fbfd915fa28.origin, "<dev string:x40>", (0, 1, 0), 1, 3, 1, 1);
        continue;
      }

      if(var_77370fbfd915fa28.var_ea4981edf5c9dfdf) {
        print3d(var_77370fbfd915fa28.origin, "<dev string:x42>", (1, 1, 0), 1, 3, 1, 1);
        continue;
      }

      print3d(var_77370fbfd915fa28.origin, "<dev string:x44>", (1, 0, 0), 1, 3, 1, 1);
    }

    waitframe();
  }
}

# /