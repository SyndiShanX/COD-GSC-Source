/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_51003dec974513a9.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_193e3e231841082f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_deathworm;

function function_f75ab22ab2a61630(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("mobile_spawner_death_normal_vfx", settings.var_c6874a522bc99c69);
    utility::add_fx("mobile_spawner_death_special_vfx", settings.var_8eda22e2b70e9311);
    utility::add_fx("mobile_spawner_death_elite_vfx", settings.var_f34800e4d9a2c971);
  }
}

function function_7f8c6a309d2a1324() {
  self.var_b1792e4db6897eca = [];

  for(var_d7fe15226201800e = 0; var_d7fe15226201800e < 6; var_d7fe15226201800e++) {
    self.var_b1792e4db6897eca[var_d7fe15226201800e] = spawn("script_model", self.origin);
    self.var_b1792e4db6897eca[var_d7fe15226201800e] setModel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_654a00a5b3e35605);
    thread utility::delete_on_death(self.var_b1792e4db6897eca[var_d7fe15226201800e]);
  }

  self.var_4d8f8bd689f67dde = ["zombie_mangler", "zombie_mimic", "zombie_disciple"];
  self.var_46e12309bc6bfd1e = ["zombie_abom_mega"];
  self.var_87f2acda8758bab9 = 0;
  thread function_fad94698825c4258();

  function_7f447d278de62731();
}

function private function_fad94698825c4258() {
  self endon(#"death");

  while(true) {
    self waittill(#"mobile_spawner_start");
    function_cc1cb04ab4c8bc0e();
  }
}

function private function_cc1cb04ab4c8bc0e() {
  thread utility::thread_on_notify("spawn_mobile_spawner", &function_3df221d275404e5, self, self, "mobile_spawner_end");
  thread utility::thread_on_notify("open_mouth", &function_91642cd65f642cb4, self);
  var_d62666ee610a2c20 = 0;

  if(isDefined(self.enemy)) {
    var_d62666ee610a2c20 = utility::getyawtospot(self.enemy.origin);

    if(abs(var_d62666ee610a2c20) < getdvarfloat(@ "hash_c178ebcd849021e1", 90)) {
      self.turnrate = getdvarfloat(@ "hash_d726648e2004014e", 0.1);
    } else {
      self.turnrate = 0.01;
    }
  }

  function_d51e7354ee1f947b("<dev string:x24>" + var_d62666ee610a2c20);
}

function private function_3df221d275404e5() {
  function_f4a77d5d66639ff4();
  var_f06c3d8143b76949 = self gettagorigin("j_head");
  var_4912869f02b165bf = [[self.var_24610c747736231e]]();
  var_121423597bb042b0 = self.health < self.maxhealth * 0.5;
  var_c3ae967b6d2f7da0 = 1 && (var_121423597bb042b0 && var_4912869f02b165bf >= 4 || var_4912869f02b165bf >= 7);
  var_27d541da3012d121 = 2;

  if(var_4912869f02b165bf <= 9) {
    var_27d541da3012d121 = 1;
  }

  if(var_c3ae967b6d2f7da0 && isDefined(self.var_306139fe49d856d0)) {
    var_7b241d3bc3b6c497 = 0;

    foreach(ai in self.var_306139fe49d856d0) {
      if(isalive(ai) && ai.aicategory == "elite") {
        var_7b241d3bc3b6c497++;
      }
    }

    if(var_7b241d3bc3b6c497 >= 2) {
      var_c3ae967b6d2f7da0 = 0;
    }
  }

  var_9376f6f4a0d59812 = var_121423597bb042b0 || var_4912869f02b165bf >= 4 ? 3 : 4;
  var_55b4820aa585b4f0 = var_121423597bb042b0 || var_4912869f02b165bf >= 4 ? 6 : var_9376f6f4a0d59812 + 1;
  var_5ae6100744cc5db0 = randomintrange(var_9376f6f4a0d59812, var_55b4820aa585b4f0 + 1);

  for(var_d7fe15226201800e = 0; var_d7fe15226201800e < var_5ae6100744cc5db0; var_d7fe15226201800e++) {
    self.var_b1792e4db6897eca[var_d7fe15226201800e] dontinterpolate();
    self.var_b1792e4db6897eca[var_d7fe15226201800e].origin = var_f06c3d8143b76949;
    self.var_b1792e4db6897eca[var_d7fe15226201800e] utility::function_32b24db3127bff40("mobile_spawner", "mobile_spawner_on");
    is_elite = 0;

    if(var_c3ae967b6d2f7da0) {
      is_elite = var_d7fe15226201800e == 0;

      if(!is_elite && var_4912869f02b165bf >= 14) {
        is_elite = var_d7fe15226201800e == 1;
      }
    }

    thread function_fa1bd05370fb34b4(self.var_b1792e4db6897eca[var_d7fe15226201800e], is_elite);
  }

  utility::function_32b24db3127bff40("mouth_fire", "mouth_fire_on");

  function_d51e7354ee1f947b("<dev string:x45>", var_f06c3d8143b76949);
}

function private function_fa1bd05370fb34b4(mobile_spawner, is_elite) {
  self endon(#"death");
  mobile_spawner endon(#"death");
  forward_vec = anglesToForward(self.angles);
  var_f8bfacf8f5077b48 = getdvarfloat(@ "hash_1db1f153f575c73a", 90);
  var_ae2a3a25b259d063 = getdvarfloat(@ "hash_7f2b507d55b34c01", 60);
  var_6742ddc637543391 = getdvarfloat(@ "hash_df2d63ee68c8172b", 3);
  gravity = getdvarfloat(@ "bg_lowgravity", 400);
  var_4afaff7eba049a9b = forward_vec * var_f8bfacf8f5077b48 + (0, 0, -1) * var_ae2a3a25b259d063;
  var_4afaff7eba049a9b += randomint(20) * utility::array_random([-1, 1]) * (0, 0, 1);
  var_4afaff7eba049a9b += randomint(40) * utility::array_random([-1, 1]) * anglestoright(self.angles);
  prev_origin = mobile_spawner.origin;
  var_bd5fb3cf9f202071 = 0;

  while(!var_bd5fb3cf9f202071) {
    var_4afaff7eba049a9b += ((0, 0, -1) * gravity / 8 - forward_vec * var_6742ddc637543391) * level.framedurationseconds;
    mobile_spawner.origin += var_4afaff7eba049a9b;
    end_pos = physicstrace(prev_origin, mobile_spawner.origin);
    var_bd5fb3cf9f202071 = end_pos != mobile_spawner.origin;

    if(function_8fcd15e965cff96b()) {
      line(prev_origin, mobile_spawner.origin, (1, 0, 0), 1);
    }

    prev_origin = mobile_spawner.origin;
    waitframe();
  }

  mobile_spawner utility::function_32b24db3127bff40("mobile_spawner", "mobile_spawner_impact");
  ai_subclass = utility::array_random(is_elite ? self.var_46e12309bc6bfd1e : self.var_4d8f8bd689f67dde);
  aitypes = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc(ai_subclass);
  var_86378c265bd6b3c6 = undefined;

  foreach(aitype in aitypes) {
    strlen = aitype.size;

    if(!isDefined(var_86378c265bd6b3c6) || var_86378c265bd6b3c6.size > strlen) {
      var_86378c265bd6b3c6 = aitype;
    }
  }

  var_53d1e26e735f3bc4 = var_86378c265bd6b3c6;
  var_3c4786d449e26143 = utility::function_5918594658d3ffba(mobile_spawner.origin, 200, -200);

  if(isDefined(var_3c4786d449e26143)) {
    angles = (0, 0, 0);

    if(isDefined(self.enemy)) {
      angles = (0, vectortoyaw(self.enemy.origin - var_3c4786d449e26143), 0);
    }

    var_c9febfb6240ba1aa = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_53d1e26e735f3bc4, var_3c4786d449e26143, angles, self.team);

    if(isDefined(var_c9febfb6240ba1aa)) {
      var_c9febfb6240ba1aa.var_f39d8960915f9a15 = self;
      self.var_87f2acda8758bab9++;

      if(!isDefined(self.var_306139fe49d856d0)) {
        self.var_306139fe49d856d0 = [];
      }

      self.var_306139fe49d856d0[self.var_306139fe49d856d0.size] = var_c9febfb6240ba1aa;
      var_c9febfb6240ba1aa utility::function_32b24db3127bff40("deathworm_mobile_spawner", "on");
      var_c9febfb6240ba1aa val::set("mobile_spawner", "ammomod_immune", 1);
      var_c9febfb6240ba1aa.var_f39d8960915f9a15 = self;
      var_c9febfb6240ba1aa thread function_80d8adf28796a777();
      params = spawnStruct();
      params.ai = var_c9febfb6240ba1aa;
      callback::callback("spawned_from_deathworm", params);

      if(level.var_aee978b8c8705c84) {
        var_c9febfb6240ba1aa.var_978a34c74824fdb8 = ai_spawn_director::spawn_request("ai_encounter:" + self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4979adf75892bfb2, mobile_spawner.origin, 10000, 1, 1);
      }

      if(isDefined(var_c9febfb6240ba1aa.var_978a34c74824fdb8)) {
        function_c505198907e0d306(var_c9febfb6240ba1aa.var_978a34c74824fdb8, var_c9febfb6240ba1aa);
        ai_spawn_director::function_53289c032f506bb1(var_c9febfb6240ba1aa.var_978a34c74824fdb8, &function_a08fe501e4386cb7, var_c9febfb6240ba1aa);
        ai_spawn_director::function_71b3c575c1426546(var_c9febfb6240ba1aa.var_978a34c74824fdb8, &function_451d29fe04cd4bf5, var_c9febfb6240ba1aa);
        var_c9febfb6240ba1aa thread function_528b709e4d34a0ba(var_c9febfb6240ba1aa.var_978a34c74824fdb8);
      }
    }
  }

  targets = getplayersandaiarrayinradius(mobile_spawner.origin, 128);

  foreach(target in targets) {
    if(target.team != self.team) {
      var_cb5e9e6ad0ec3bf5 = distance2d(mobile_spawner.origin, target.origin);
      var_8bd444d2097f426c = max((128 - var_cb5e9e6ad0ec3bf5) / 128, 0);
      var_a997ebaf1889b83d = math::remap(var_8bd444d2097f426c, 0, 1, 100, 300);
      target dodamage(var_a997ebaf1889b83d, mobile_spawner.origin, self, self, "MOD_UNKNOWN");

      function_d51e7354ee1f947b("<dev string:x65>" + var_a997ebaf1889b83d, target.origin + (0, 0, 70));
    }
  }
}

function private function_80d8adf28796a777() {
  self endon(#"death");

  while(true) {
    if(!isalive(self.var_f39d8960915f9a15) || distance2dsquared(self.var_f39d8960915f9a15.origin, self.origin) > squared(2000)) {
      if(!isDefined(self.enemy)) {
        self kill();
      }
    }

    wait 10;
  }
}

function private function_528b709e4d34a0ba(var_78221c8638a0d321) {
  var_f39d8960915f9a15 = self.var_f39d8960915f9a15;
  aicategory = self.aicategory;
  self waittill(#"death");
  function_b43716082f77e5e5(var_78221c8638a0d321);
  ai_spawn_director::function_c0dbeea93ba5e2fe(var_78221c8638a0d321);

  if(isDefined(var_f39d8960915f9a15) && isDefined(var_f39d8960915f9a15.var_87f2acda8758bab9)) {
    var_f39d8960915f9a15.var_87f2acda8758bab9--;
  }

  if(aicategory == "special") {
    playFX(utility::getfx("mobile_spawner_death_special_vfx"), self getcentroid() + (0, 0, 30));
  } else if(aicategory == "elite") {
    playFX(utility::getfx("mobile_spawner_death_elite_vfx"), self getcentroid() + (0, 0, 30));
  }

  explosion_radius = 500;
  nearby_ai = getaiarrayinradius(self.origin, explosion_radius);

  foreach(ai in nearby_ai) {
    if(ai utility::ent_flag("spawned_by_mobile_spawner")) {
      ai kill(ai.origin);
      wait randomfloatrange(0, 0.2);
    }
  }
}

function private function_a08fe501e4386cb7(requestid, userdata) {
  var_c9febfb6240ba1aa = userdata;

  if(!isalive(var_c9febfb6240ba1aa)) {}

  return false;
}

function private function_451d29fe04cd4bf5(requestid, userdata, agent, ai_data) {
  agent utility::function_32b24db3127bff40("mobile_spawner", "mobile_spawner_on");
  agent utility::ent_flag_set("spawned_by_mobile_spawner");
  agent.nocorpse = 1;

  if(isDefined(userdata.var_f39d8960915f9a15)) {
    params = spawnStruct();
    params.ai = agent;
    userdata.var_f39d8960915f9a15 callback::callback("spawned_from_deathworm", params);
  }

  agent waittill(#"death");
  playFX(utility::getfx("mobile_spawner_death_normal_vfx"), agent getcentroid() + (0, 0, 30));
}

function private function_91642cd65f642cb4() {
  self endon(#"death");
  utility::function_7c10ea82c1e305b8("mouth", "mobile_spawner");
  utility::waittill_multiple("close_mouth", "mobile_spawner_end");
  utility::function_7c10ea82c1e305b8("mouth", "off");
  cooldown = getdvarint(@ "worm_mobile_spawner_cooldown", 90000);
  var_4912869f02b165bf = [[self.var_24610c747736231e]]();

  if(var_4912869f02b165bf >= 4) {
    cooldown = int(60000);
  } else if(var_4912869f02b165bf >= 7) {
    cooldown = int(30000);
  }

  ai::function_b60d6069848011a2("mobile_spawner_cooldown", cooldown);
}

function function_7f447d278de62731() {
  devgui::function_9082edeb5db93280("<dev string:x6f>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8b>", "<dev string:xa0>", &function_c51aee3e45076ffb);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb5>", "<dev string:xca>", &function_680c7f026a53aaf2);
  devgui::function_77df7fe7dd273e10();
}

function private function_c51aee3e45076ffb() {
  var_79481b4b9f445f8f = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xdf>");

  if(!isDefined(var_79481b4b9f445f8f)) {
    return;
  }

  var_79481b4b9f445f8f function_786bb6aa1b76c7ee("<dev string:xf0>", 1);
}

function private function_8fcd15e965cff96b() {
  return getdvarint(@ "hash_4407d608d4a28905", 0) > 0;
}

function private function_680c7f026a53aaf2() {
  devgui::function_3f8a26ec96988e80("<dev string:x102>", @ "hash_4407d608d4a28905");
}

function private function_d51e7354ee1f947b(text, pos) {
  if(function_8fcd15e965cff96b()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x121>" + text, (1, 0, 0));
  }
}

# /