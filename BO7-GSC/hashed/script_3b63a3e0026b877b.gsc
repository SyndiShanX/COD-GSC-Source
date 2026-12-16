/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b63a3e0026b877b.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_boss_fight.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_a2abfbbbd7a9852f;

function function_26586a1abc6350ac() {
  level endon(#"game_ended");
  level endon(#"hash_45c8729688962b7d");

  while(true) {
    if(!isalive(self.empowered_ai)) {
      spawn_pos = utility::function_8ae0ea62537eafc5(self.var_3265c02e579208ea.origin, 150);

      if(isDefined(spawn_pos)) {
        self.empowered_ai = function_d57cc51ef347f4f3(self.origin, spawn_pos);

        if(!isDefined(self.empowered_ai)) {
          wait 1;
          continue;
        }

        thread zm_quest::update_guidance([[self.empowered_ai, 70, undefined, &"zm_sat_mantis_post/protect"]], #"hash_89e7be40d85af903", #"hash_2779ce97f29bfa34");

        if(!level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_e622cff9ef923dd2) {
          self.empowered_ai thread function_3a22798776fee0fc();
        }

        self.empowered_ai thread function_8ab8a5081b984d80();
        self.empowered_ai thread function_7888890ade31ea46();
        zm_quest::function_cd1f2fee4749fb0a(1, #"mantis_mq", #"hash_62f0c8070b60a671");
        zm_quest::function_9f49b2a045ece8ae(100, 1, #"mantis_mq", #"hash_62f0c8070b60a671");
        self.empowered_ai callback::add("on_zombie_ai_damaged", &function_98acdd656e4f8675);
        self.empowered_ai val::set("empowered_ai", "ammomod_immune");
        self.empowered_ai val::set("empowered_ai", "ignoreme");
        self.empowered_ai callback::add("on_zombie_ai_killed", &function_4d8b237d50f0f7a4);
        self.empowered_ai waittill(#"death", attacker);

        if(isPlayer(attacker)) {
          function_5b23eef175d403fd(self.empowered_ai.origin);
        }

        if(!self.var_dd5147eb36a3795b[0].var_e61c44d82036fd3e || !self.var_dd5147eb36a3795b[1].var_e61c44d82036fd3e || !self.var_dd5147eb36a3795b[2].var_e61c44d82036fd3e) {
          thread zm_quest::update_guidance(undefined, #"hash_89e7be40d85af903", #"hash_2779ce97f29bfa34");
        }

        self.empowered_ai = undefined;
        wait level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_610b3fe3c8e4f1c;
      }
    }

    wait 1;
  }
}

function private function_4d8b237d50f0f7a4(params) {
  zm_quest::function_fba942a1cfd85f5d(0, 1, #"mantis_mq", #"hash_62f0c8070b60a671");
  level zm_quest::function_317ab028e5aff982();
  entity_num = self getentitynumber();

  if(isDefined(level.var_617d007621979019[entity_num])) {
    foreach(beam in level.var_617d007621979019[entity_num]) {
      if(isDefined(beam)) {
        beam delete();
      }
    }

    level.var_617d007621979019[entity_num] = function_5713d46873b29625(level.var_617d007621979019[entity_num]);
  }
}

function function_ea94f089dea743aa(var_4ff2d51debdd3547, impact_position, var_9867cb3f8b621dc4, var_ebf491e91ff66705, var_e3d7c110acac3ebd, var_814c97285ebe980b) {
  level endon(#"game_ended");

  if(!isDefined(var_9867cb3f8b621dc4)) {
    var_9867cb3f8b621dc4 = 3;
  }

  if(!isDefined(var_ebf491e91ff66705)) {
    var_ebf491e91ff66705 = 400;
  }

  if(!isDefined(var_e3d7c110acac3ebd)) {
    var_e3d7c110acac3ebd = 300;
  }

  if(!isDefined(var_814c97285ebe980b)) {
    var_814c97285ebe980b = 200;
  }

  self.Fireball = utility::spawn_model("tag_origin", var_4ff2d51debdd3547);
  self.Fireball.angles = vectortoangles(impact_position - var_4ff2d51debdd3547);
  self.Fireball thread function_a889dbaed0c5596c();
  self.Fireball utility::function_8001268940441423(var_4ff2d51debdd3547, impact_position, averagepoint([var_4ff2d51debdd3547, impact_position]) + (0, 0, 300), var_9867cb3f8b621dc4, 0, 1);

  if(self.Fireball) {
    self.Fireball delete();
  }

  if(!isDefined(level.var_d61ad599a05754c7.var_d04878becc8d2dbc)) {
    level.var_d61ad599a05754c7.var_d04878becc8d2dbc = utility::spawn_model("tag_origin", level.var_d61ad599a05754c7.origin);
  }

  radiusdamage(impact_position, var_ebf491e91ff66705, var_e3d7c110acac3ebd, var_814c97285ebe980b, level.var_d61ad599a05754c7.var_d04878becc8d2dbc);
  zm_utility::function_1d82e63812f9640a(impact_position, var_ebf491e91ff66705, 0.5);
}

function function_a889dbaed0c5596c() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(!isDefined(self.last_pos)) {
      self.last_pos = self.origin;
    } else if(self.last_pos != self.origin) {
      angles = vectortoangles(self.origin - self.last_pos);
      self.angles = angles;
      self.last_pos = self.origin;
    }

    waitframe();
  }
}

function function_d57cc51ef347f4f3(var_4ff2d51debdd3547, spawn_pos) {
  level endon(#"game_ended");
  function_ea94f089dea743aa(var_4ff2d51debdd3547, spawn_pos);
  waitframe();
  empowered_ai = zm_quest::function_75b5ce2a6ca0c943(level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_f0707219edffbcc3, spawn_pos, 1, 0, undefined, 1, undefined, 1)[0];

  if(!isDefined(empowered_ai)) {
    return;
  }

  empowered_ai utility::callsharedfunc(#"w_mod", #"hash_7e27e1ea99105179", "mantis_boss_fight");
  empowered_ai thread function_3ca9cf0a9c84279c();
  empowered_ai thread function_8d79e0a2550fc82();
  empowered_ai thread utility::delaythreadendon(getdvarfloat(@ "hash_fdc4f4a8bc38d1b9", 3.1), "death", &function_24cdf85728043f90);
  empowered_ai setscriptablepartstate("mantis_empowered_ai", "active");
  empowered_ai.var_19238dbcc969affa = 0;

  if(isDefined(level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_819e711fd86e9bf5)) {
    empowered_ai ai::function_38dbe69f03da5207(level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_819e711fd86e9bf5);
    empowered_ai.health = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_819e711fd86e9bf5;
  }

  if(isDefined(level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_523df0729fca20bd)) {
    empowered_ai thread zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_523df0729fca20bd == "super_sprint" || level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_523df0729fca20bd == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_523df0729fca20bd == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_523df0729fca20bd == "sprint" ? "run" : level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_523df0729fca20bd, "zm_quest", 6);
  }

  empowered_ai.var_ee697eaba1724382 = 1;
  return empowered_ai;
}

function function_f95bc11eec5178ec(params) {
  if(function_fd01dedacb92ac4a()) {
    return 0;
  }

  return params.idamage;
}

function function_fd01dedacb92ac4a() {
  new_array = [];

  foreach(zombie in self.var_864becc3d59643d0) {
    if(isalive(zombie) && zombie.var_873309f049548b1d) {
      new_array[new_array.size] = zombie;
    }
  }

  self.var_864becc3d59643d0 = new_array;

  if(self.var_864becc3d59643d0.size == 0) {
    return false;
  }

  return true;
}

function function_3a22798776fee0fc() {
  self endon(#"death");

  while(true) {
    if(!zm_quest::function_c003bcea47ed77fe(level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_1cd2b52533b87957, 1)) {
      zombie_stun::stun_ai(0.5);
    }

    wait 0.5;
  }
}

function private function_8ab8a5081b984d80() {
  self endon(#"death");
  self.var_864becc3d59643d0 = [];
  var_8554155703d37111 = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_9d7b4a10d69f9380;
  var_aeff9b6ecaaf2005 = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_bd5f7a0bd01553b;
  var_88086def77f4ba4c = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_9ad4cffa5d51f032;
  var_8554155703d37111 = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_9d7b4a10d69f9380;
  var_f4cf709b0a6d32f9 = namespace_cace12b3d18a26e6::function_d15951201200bcaa(level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"]);

  while(true) {
    var_92c084d589447cb8 = getaiarrayinradius(self.origin, level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_1cd2b52533b87957, "team_two_hundred");
    var_92c084d589447cb8 = arrayrandomize(var_92c084d589447cb8);

    if(var_92c084d589447cb8.size != 0) {
      i = 0;

      while(i < var_92c084d589447cb8.size && i < var_aeff9b6ecaaf2005) {
        self.var_864becc3d59643d0 = function_46f9072493651dc9(self.var_864becc3d59643d0);
        self.var_864becc3d59643d0 = function_5713d46873b29625(self.var_864becc3d59643d0);

        if(!arraycontains(self.var_864becc3d59643d0, var_92c084d589447cb8[i]) && isalive(var_92c084d589447cb8[i]) && self != var_92c084d589447cb8[i] && var_92c084d589447cb8[i].aicategory == "normal" && !var_92c084d589447cb8[i].var_66f3cbed3259b86f) {
          var_92c084d589447cb8[i] thread function_c1c310c7731a070(self, var_8554155703d37111, var_f4cf709b0a6d32f9);
          self.var_864becc3d59643d0[self.var_864becc3d59643d0.size] = var_92c084d589447cb8[i];
        }

        i++;
        waitframe();
      }
    }

    wait var_88086def77f4ba4c;
  }
}

function private function_7888890ade31ea46() {
  self endon(#"death");
  self.var_864becc3d59643d0 = [];
  var_8554155703d37111 = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_9d7b4a10d69f9380;
  var_8554155703d37111 = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_9d7b4a10d69f9380;
  var_f4cf709b0a6d32f9 = level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_601edadcf590dc7d;

  while(true) {
    foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
      if(var_576d220b01160c72.var_e61c44d82036fd3e || var_576d220b01160c72.var_6eb21481f208c57f) {
        continue;
      }

      if(distance(self.origin, var_576d220b01160c72.origin) < level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_1cd2b52533b87957) {
        var_576d220b01160c72 thread function_c1c310c7731a070(self, var_8554155703d37111, var_f4cf709b0a6d32f9);
        break;
      }
    }

    wait 0.1;
  }
}

function function_c1c310c7731a070(empowered_ai, var_8554155703d37111, var_f4cf709b0a6d32f9) {
  level endon(#"game_ended");

  if(isagent(self)) {
    self endon(#"death");
  }

  empowered_ai endon(#"death");

  if(!isDefined(level.var_617d007621979019)) {
    level.var_617d007621979019 = [];
  }

  if(!isDefined(level.var_617d007621979019[empowered_ai getentitynumber()])) {
    level.var_617d007621979019[empowered_ai getentitynumber()] = [];
  }

  var_e3e2385a6c35e4b0 = 0;

  if(isDefined(level.var_617d007621979019)) {
    foreach(var_75b0d3f2fa34de7a in level.var_617d007621979019) {
      foreach(b in var_75b0d3f2fa34de7a) {
        if(isDefined(b)) {
          var_e3e2385a6c35e4b0++;
        }
      }
    }
  }

  var_4922110b760451f4 = undefined;

  if(isagent(self)) {
    if(var_e3e2385a6c35e4b0 < 20) {
      var_4922110b760451f4 = playfxontagsbetweenclients(utility::getfx("empowered_ai_beam"), empowered_ai, "j_spineupper", self, "j_spineupper");
    }
  } else if(isstruct(self)) {
    if(!isDefined(self.mdl)) {
      return;
    }

    if(self.var_b9778202078a174) {
      return;
    }

    self.var_b9778202078a174 = 1;

    if(var_e3e2385a6c35e4b0 < 20) {
      var_4922110b760451f4 = playfxontagsbetweenclients(utility::getfx("empowered_ai_beam"), empowered_ai, "j_spineupper", self.mdl, "tag_origin");
    }
  }

  if(isDefined(var_4922110b760451f4)) {
    level.var_617d007621979019[empowered_ai getentitynumber()][level.var_617d007621979019[empowered_ai getentitynumber()].size] = var_4922110b760451f4;
  }

  self.var_873309f049548b1d = 1;
  wait var_8554155703d37111;
  self.var_873309f049548b1d = 0;

  if(isDefined(var_4922110b760451f4)) {
    var_4922110b760451f4 delete();
  }

  if(isstruct(self)) {
    self.var_b9778202078a174 = 0;
    return;
  }

  if(isagent(self)) {
    empowered_ai.var_864becc3d59643d0 = arrayremove(empowered_ai.var_864becc3d59643d0, self);
  }

  if(!isDefined(level.var_d61ad599a05754c7.var_d04878becc8d2dbc)) {
    level.var_d61ad599a05754c7.var_d04878becc8d2dbc = utility::spawn_model("tag_origin", level.var_d61ad599a05754c7.origin);
  }

  empowered_ai dodamage(empowered_ai.maxhealth * var_f4cf709b0a6d32f9, empowered_ai.origin, level.var_d61ad599a05754c7.var_d04878becc8d2dbc);
}

function function_5b23eef175d403fd(var_4ff2d51debdd3547) {
  level endon(#"game_ended");

  foreach(var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    if(distance(var_4ff2d51debdd3547, var_576d220b01160c72.origin) < level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_3"].var_1cd2b52533b87957) {
      var_679b917165026a2f = utility::spawn_model("tag_origin", var_4ff2d51debdd3547);
      var_679b917165026a2f zm_quest::function_b8743f5a9219cf9b(var_4ff2d51debdd3547, var_576d220b01160c72.origin, "new_zombie_soul_trail", 50);
      var_576d220b01160c72 namespace_cace12b3d18a26e6::function_3176083662ac618d(0);
      level notify(#"boss_fight_phase3_release_musical_items");
      return;
    }
  }
}

function private function_3ca9cf0a9c84279c() {
  self.var_a193f4ff7cbcf694 = utility::spawn_model("tag_origin", self.origin);
  self.var_a193f4ff7cbcf694 endon(#"death");
  thread utility::delete_on_death(self.var_a193f4ff7cbcf694);
  thread function_a5610bf29545e35b(self.var_a193f4ff7cbcf694, self);
  playFXOnTag(level._effect["empowered_ai_tornado_spawn"], self.var_a193f4ff7cbcf694, "tag_origin");
  wait getdvarfloat(@ "hash_a98db014b04bef00", 3);
  playFXOnTag(level._effect["empowered_ai_tornado"], self.var_a193f4ff7cbcf694, "tag_origin");
}

function private function_a5610bf29545e35b(Tornado, empowered_ai) {
  Tornado endon(#"death");
  empowered_ai endon(#"death");

  while(true) {
    navmesh_pos = getclosestpointonnavmesh(empowered_ai.origin, empowered_ai);

    if(navmesh_pos) {
      ground_pos = getgroundposition(navmesh_pos, 1, 100, 0);

      if(ground_pos) {
        Tornado.origin = ground_pos;
      }
    }

    waitframe();
  }
}

function private function_7095ed115679f1b3() {
  var_d981cebbe5db0ec0 = "j_spine4";

  if(isDefined(self.model) && !modelhastag(self.model, var_d981cebbe5db0ec0)) {
    var_d981cebbe5db0ec0 = "tag_origin";
  }

  self.var_9c3fb3c5d6844db1 = utility::spawn_model("tag_origin", self gettagorigin(var_d981cebbe5db0ec0));
  thread utility::delete_on_death(self.var_9c3fb3c5d6844db1);
  self.var_9c3fb3c5d6844db1 linkTo(self, var_d981cebbe5db0ec0);
  playFXOnTag(level._effect["empowered_ai_aura"], self.var_9c3fb3c5d6844db1, "tag_origin");
  self playLoopSound("evt_wwq_fire_zombie_tether");
}

function private function_98acdd656e4f8675(params) {
  if(isalive(self)) {
    zm_quest::function_9f49b2a045ece8ae(self.health * 100 / self.maxhealth, 1, #"mantis_mq", #"hash_62f0c8070b60a671");
  }
}

function private function_8d79e0a2550fc82() {
  self endon(#"hash_e0a6ccc389394ed9", #"death");
  self.var_20147b315fb58d7d = utility::spawn_model("tag_origin", self.origin);
  thread utility::delete_on_death(self.var_20147b315fb58d7d);
  self linkTo(self.var_20147b315fb58d7d);
  self.var_20147b315fb58d7d moveTo(self.origin + (0, 0, 50), 1.5, 1.5);
  self.var_20147b315fb58d7d rotateTo((-30, 0, 0), 1.5, 1.5);
  self hide();

  if(self asmhasstate(self.asmname, "float_in_place_in")) {
    self function_695b8e1b655c2796("floatinplacetype", "floatinplace_base_1");

    while(true) {
      current_state = self asmgetcurrentstate(self.asmname);

      if(current_state != "float_in_place_intro" && current_state != "float_in_place_loop") {
        asm::function_7256f5ba459c840b("float_in_place_in");
      }

      wait 0.5;
    }
  }
}

function private function_24cdf85728043f90() {
  self endon(#"death");
  self notify(#"hash_e0a6ccc389394ed9");
  self show();
  utility::function_7c10ea82c1e305b8("simple_dissolve", "fade_in_long");
  function_7095ed115679f1b3();
  self.var_20147b315fb58d7d moveTo(self.origin - (0, 0, 50), 1.5, 1.5);
  self.var_20147b315fb58d7d rotateTo((0, 0, 0), 1.5, 1.5);
  wait 1.5;
  asm::asm_fireevent(self.asmname, "float_in_place_end");
  self unlink();
  self.var_20147b315fb58d7d delete();
  wait 3;
}