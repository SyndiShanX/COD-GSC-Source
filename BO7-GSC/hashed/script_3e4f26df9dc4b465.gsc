/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e4f26df9dc4b465.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_4fa22bc28608e9bd;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_6825c954c0756ce0;

function function_63f5a985c0b6a5bb() {
  function_bb600c5a1f42bd87();
}

function function_2e8054c3da5c4603() {
  if(self getaiblackboarddynamic("can_summon_zombies")) {
    self.var_c306aeed7b3d509f = 0;
    self.var_a24bc8ccbb8cfe25 = 0;
    self.var_8addb07108c6327b = 0;
    self.var_9361df999d755b2a = 0;
    self.var_78b7f11564f2c12b = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3a3e1fe2a96a0b55;
    self.var_f25007147e19f640 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_465cb861342050ee;
    self.var_48425c01c743116 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_71821e764018b6d5 * 1000;
    self.var_b515e2cd975f8465 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d9acd43b2234339a;
    self.var_cb717f4cdfadb860 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4371e21436f3b288;
    self.var_a099349bf07c96cb = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_100b91767024be00;
    self.var_ea046820dce63610 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.enableheadicon;
    self.var_28da8c0ac0af5f52 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.headiconmaxdistance;
    thread function_42b45ccf7082f833();
    self.var_1499f13dda031383 = [];
    self.var_1499f13dda031383[0] = spawnStruct();
    self.var_1499f13dda031383[0].name = level.var_c9fa5883a2c15ba5;
    self.var_1499f13dda031383[0].count = self.var_78b7f11564f2c12b;
    self.var_1499f13dda031383[0].var_10f0b78c5a3ab69d = 0;
    self.var_1499f13dda031383[0].var_3eab3f0f898543f1 = 0;
    var_897f7e46c75fc79c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.overridespawnaitypearray;
    var_ef042502ec9d162d = 0;

    if(var_897f7e46c75fc79c.size > 0) {
      foreach(index, struct in var_897f7e46c75fc79c) {
        self.var_1499f13dda031383[index] = spawnStruct();
        self.var_1499f13dda031383[index].name = struct.overridespawnaitype && struct.overridespawnaitype != "" ? struct.overridespawnaitype : function_b3988325430ce242("zombie_base");
        self.var_1499f13dda031383[index].count = struct.var_8027b08468f0abba;
        self.var_1499f13dda031383[index].var_10f0b78c5a3ab69d = struct.var_10f0b78c5a3ab69d;
        self.var_1499f13dda031383[index].maxcount = struct.var_4e1a9e88fe00c270;
        var_ef042502ec9d162d += struct.var_8027b08468f0abba;
      }

      assert(var_ef042502ec9d162d <= self.var_78b7f11564f2c12b, "<dev string:x24>");
    }

    assert(self.var_1499f13dda031383.size > 0, "<dev string:x85>");
  }
}

function can_summon_zombies(var_6c8cc65363a0b920) {
  if(getdvarint(@ "hash_6489e49220d549c2", 0) > 0) {
    return false;
  }

  if(self.var_66f3cbed3259b86f) {
    return false;
  }

  if(!utility::ent_flag("ai_init_complete")) {
    return false;
  }

  if(self.var_cb717f4cdfadb860) {
    if(self.var_8addb07108c6327b > 0) {
      return false;
    }
  }

  if(self.var_c306aeed7b3d509f > gettime()) {
    return false;
  }

  if(!isDefined(var_6c8cc65363a0b920)) {
    var_6c8cc65363a0b920 = self.var_78b7f11564f2c12b;
  }

  if(namespace_9d8e359c3b1041e5::getfreeaicount_sharedfunc() < var_6c8cc65363a0b920) {
    return false;
  }

  var_23b51ee73fa11909 = getdvarint(@ "hash_34e7b88612b97d52", -1);

  if(var_23b51ee73fa11909 > -1) {
    var_6c8cc65363a0b920 = int(min(var_6c8cc65363a0b920, var_23b51ee73fa11909));
    self.var_f25007147e19f640 = var_23b51ee73fa11909;
  }

  if(self.var_a24bc8ccbb8cfe25 + var_6c8cc65363a0b920 > self.var_f25007147e19f640) {
    return false;
  }

  if(namespace_d4e7a14ee55bd048::function_87343acd4de8793d() < var_6c8cc65363a0b920) {
    return false;
  }

  return true;
}

function function_42b45ccf7082f833() {
  self endon(#"death");

  while(true) {
    self waittill(#"summon_loop_start");

    if(self.var_b515e2cd975f8465) {
      self.var_a9e9679c0535fe1b = 1;

      if(isDefined(level.var_23e78374f5295e4) && isDefined(level.players)) {
        foreach(player in level.players) {
          player[[level.var_23e78374f5295e4]](1);
        }
      }
    }

    thread function_c1f1ebd722c22f6b();
  }
}

function function_f030cf06d682165d() {
  self endon(#"death");
  var_23b51ee73fa11909 = getdvarint(@ "hash_34e7b88612b97d52", -1);
  num_to_spawn = var_23b51ee73fa11909 > -1 ? var_23b51ee73fa11909 : self.var_78b7f11564f2c12b;
  spawn_points = ai::function_7bcb54b16c07d1ec(num_to_spawn, self.origin, 75, 150, 80, 1, 0, 360, 0);
  self.var_50ae6e9a753c4d59 = [];

  for(var_d97c1d887461ab3b = 0; var_d97c1d887461ab3b < spawn_points.size; var_d97c1d887461ab3b++) {
    spawn_point = utility::drop_to_ground(spawn_points[var_d97c1d887461ab3b], 32, -100);

    if(isDefined(spawn_point)) {
      self.var_50ae6e9a753c4d59[self.var_50ae6e9a753c4d59.size] = spawn_point;
    }
  }
}

function function_279242d5165b1fad(params) {
  Disciple = self.commander;

  if(isalive(Disciple)) {
    Disciple.var_8addb07108c6327b--;

    if(Disciple.var_8addb07108c6327b == 0 && Disciple.var_cb717f4cdfadb860) {
      Disciple.var_c306aeed7b3d509f = gettime() + Disciple.var_48425c01c743116;
      Disciple namespace_d4e7a14ee55bd048::function_cd1baf9ffcd917cc(Disciple.var_86fae3f99538b683);
      Disciple.var_9361df999d755b2a = 0;
      Disciple.var_a9e9679c0535fe1b = 0;

      if(isDefined(level.var_23e78374f5295e4) && isDefined(level.players)) {
        foreach(player in level.players) {
          player[[level.var_23e78374f5295e4]](0);
        }
      }
    }
  }
}

function function_829267885277d39f(aitype) {
  spawn_point = utility::array_get_first_item(self.var_50ae6e9a753c4d59);
  spawn_angles = vectortoangles(self.origin - spawn_point);
  var_98fb882c060e473b = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, spawn_point, spawn_angles, self.team);

  if(isDefined(var_98fb882c060e473b)) {
    var_98fb882c060e473b thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn_end", undefined, undefined, "spawn_animating");
    var_98fb882c060e473b callback::add("on_ai_killed", &function_279242d5165b1fad);
    params = spawnStruct();
    params.zombie = var_98fb882c060e473b;
    var_98fb882c060e473b callback::callback("on_disciple_summon_spawned", params);

    if(self.var_a099349bf07c96cb) {
      var_98fb882c060e473b.var_33d9fb83f023e633 = 1;
    }

    if(self.var_ea046820dce63610) {
      var_98fb882c060e473b.headicon = createheadicon(var_98fb882c060e473b);
      setheadiconimage(var_98fb882c060e473b.headicon, "jup_hud_enemy_archetype_elite_white");
      setheadicondrawinmap(var_98fb882c060e473b.headicon, 1);
      setheadiconzoffset(var_98fb882c060e473b.headicon, 20);
      function_65dd049ece71414(var_98fb882c060e473b.headicon, "icon_medium");
      setheadiconmaxdistance(var_98fb882c060e473b.headicon, self.var_28da8c0ac0af5f52);
    }

    namespace_d4e7a14ee55bd048::function_bed09be6d0f32085(var_98fb882c060e473b);
    self.var_a24bc8ccbb8cfe25++;
    self.var_8addb07108c6327b++;
    self.var_50ae6e9a753c4d59 = arrayremove(self.var_50ae6e9a753c4d59, spawn_point);

    if(self._blackboard.var_ea5eb773cb969ee1) {
      var_98fb882c060e473b zombie_utils::function_c2cee1190760989c(self);
      var_98fb882c060e473b.forceannihilate = 1;
    }

    var_98fb882c060e473b.var_5d3022108c155ed4 = #"hash_76b6069e721f145b";
    return true;
  }

  return false;
}

function function_c1f1ebd722c22f6b() {
  level endon(#"game_ended");
  self endon(#"death");
  thread function_f030cf06d682165d();
  utility::function_32b24db3127bff40("summon", "summon_on");

  while(true) {
    waitframe();

    if(isarray(self.var_50ae6e9a753c4d59)) {
      break;
    }
  }

  foreach(struct in self.var_1499f13dda031383) {
    aitype = struct.name;
    count = struct.count;
    i = 0;

    while(i < count) {
      waitframe();

      if(self.var_50ae6e9a753c4d59.size == 0) {
        break;
      }

      if(namespace_9d8e359c3b1041e5::getfreeaicount_sharedfunc() == 0) {
        break;
      }

      if(!self getaiblackboarddynamic("in_summon")) {
        break;
      }

      if(function_829267885277d39f(aitype)) {
        i++;
        wait 2;
      }
    }

    if(self.var_cb717f4cdfadb860) {
      if(struct.var_10f0b78c5a3ab69d && struct.count < struct.maxcount) {
        struct.count++;
        self.var_78b7f11564f2c12b++;
        self.var_b71bb0b5b2399e34++;
      }
    }
  }

  if(self.var_cb717f4cdfadb860) {
    self.var_9361df999d755b2a = 1;
  }

  utility::function_32b24db3127bff40("summon", "summon_off");
  self function_786bb6aa1b76c7ee("in_summon", 0);
  self.var_c306aeed7b3d509f = gettime() + self.var_48425c01c743116;
}

function private function_bb600c5a1f42bd87() {
  devgui::function_9082edeb5db93280("<dev string:xaf>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc9>", "<dev string:xd6>", &function_3753ea73f5ba02d9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe3>", "<dev string:xf0>", &function_75c039c9d1a44478);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfd>", "<dev string:x113>", &function_c031970186ab0ff2);
  devgui::function_77df7fe7dd273e10();
}

function private function_3753ea73f5ba02d9() {
  Disciple = ai::function_7497ee33e6422649(level.players[0].origin, undefined, undefined, "<dev string:x12a>");

  if(isDefined(Disciple)) {
    Disciple function_786bb6aa1b76c7ee("<dev string:x13a>", 1);
  }
}

function private function_75c039c9d1a44478() {
  devgui::function_3f8a26ec96988e80("<dev string:x144>", @ "hash_30a05f00a62a2579");
}

function private function_c031970186ab0ff2() {
  devgui::function_3f8a26ec96988e80("<dev string:x15a>", @ "hash_6489e49220d549c2");
}

function private function_acbe91c8d079f80d(text, pos) {
  if(getdvarint(@ "hash_30a05f00a62a2579", 0)) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x171>" + text, (1, 0, 0));
  }
}

# /