/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_33fa4c207bbcdc40.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_2b51dca51198db31;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using script_75cfaf905999d816;
#using scripts\common\ai\aitypes\zombie_callisto\zombie_callisto_zombeehive.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\mp_agent_damage;

#namespace namespace_670e19bcbd034d70;

function function_480aceb42c1bc321() {
  function_6f95b591bfbaca5e();

  level callback::add("on_healingaura_healed", &function_12dce3dab813d5d4);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_291175cbb5dc9a90);
}

function function_12dce3dab813d5d4(params) {
  self notify(#"hash_b7e758806a231641");
}

function function_3b04f622940869d() {
  self.var_72b85e4f49363b8 = 0;
  self.var_49d756f6c3af84e9 = [];
  self function_786bb6aa1b76c7ee("zombeesattack_cooldown", int(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.zombeescooldown * 1000));
  self function_786bb6aa1b76c7ee("zombeesattack_maxrange", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.zombeesattackrange);
  self function_786bb6aa1b76c7ee("zombeesattack_canattack", 1);
  self.var_1e5a69b47d416c23 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3826bbd4a54bd97 / 100;
  self.var_b9d5600c52d29c40 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f3ada42a68c2ee05;

  for(var_4d54160378fa19cf = 0; var_4d54160378fa19cf < 2; var_4d54160378fa19cf++) {
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf] = spawn("script_model", self.origin);
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf] setModel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.zombeesmodel);
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf] notsolid();
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf] hide();
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf] setnonstick(1);
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf].var_d62ad5bfd64ba592 = "tag_origin";
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf].owner = self;
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf].isactive = 0;
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf].var_f3305eecde5dfcf0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.zombeesdps * (self.var_fe048a2106d8ef00[#"zombees_damage"] ?? 1);
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf].duration = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.zombeesduration;
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf].var_30d41208260198b1 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_324a6bb5b0f47b7 * self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_324a6bb5b0f47b7;
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf].var_c936911e110ff6fd = 1 - self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a23f0eff98de4957;
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf].var_fbee4018bf39e009 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b298d914e9f0fa23;
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf] callback::add("homing_ball_hit_character", &function_a7bd2bbb9886d587);
    namespace_62d6417c8f47a982::function_825925e0a97eedb7(self.var_49d756f6c3af84e9[var_4d54160378fa19cf]);
    namespace_62d6417c8f47a982::function_358b2f64cc5d878d(self.var_49d756f6c3af84e9[var_4d54160378fa19cf]);
    namespace_62d6417c8f47a982::function_9d6fcfde1a685656(self.var_49d756f6c3af84e9[var_4d54160378fa19cf], self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9fdc37618598890, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.zombeesacceleration, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_85d5240d7f598fae, 2000);
    namespace_62d6417c8f47a982::function_192e744d83b3f2aa(self.var_49d756f6c3af84e9[var_4d54160378fa19cf], self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1eb562771f65c6db);
    namespace_62d6417c8f47a982::function_f209b09df560f7db(self.var_49d756f6c3af84e9[var_4d54160378fa19cf], 1);
  }

  thread function_c8bb8f44573f3a58();
}

function ZombieCallistoShouldSpawnBees(taskid, params) {
  return self.var_72b85e4f49363b8 < 2;
}

function function_f6c84cfcf2964ef0() {
  for(var_4d54160378fa19cf = 0; var_4d54160378fa19cf < 2; var_4d54160378fa19cf++) {
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf] function_34f385a6d43f64bb();
  }
}

function private function_291175cbb5dc9a90(params) {
  if(!isDefined(self.var_49d756f6c3af84e9)) {
    return;
  }

  function_f6c84cfcf2964ef0();

  for(var_4d54160378fa19cf = 0; var_4d54160378fa19cf < 2; var_4d54160378fa19cf++) {
    self.var_49d756f6c3af84e9[var_4d54160378fa19cf] delete();
  }
}

function private function_c8bb8f44573f3a58() {
  self endon(#"death");

  while(true) {
    self waittill(#"spawn_bees");
    thread function_9309d1e852c8479d();
  }
}

function private function_a7bd2bbb9886d587(params) {
  var_90ec0886f9ccf215 = params.var_14e87d44408dd566;

  if(!isDefined(var_90ec0886f9ccf215) || !self.isactive || var_90ec0886f9ccf215.team == self.team || var_90ec0886f9ccf215.ignoreme) {
    return;
  }

  if(self.origin[2] < var_90ec0886f9ccf215.origin[2]) {
    self.origin = (self.origin[0], self.origin[1], var_90ec0886f9ccf215.origin[2]);
    return;
  }

  if(self.var_57baddd81c53e5b3 != var_90ec0886f9ccf215) {
    self.var_57baddd81c53e5b3 = var_90ec0886f9ccf215;
    thread function_99c65f3cf30ba11b(var_90ec0886f9ccf215);
  }

  if(getdvarint(@ "hash_a93343106ef80aff", 0) > 0) {
    sphere(self.origin, 5, (1, 0, 0), 0, 20);
  }

  if(self && var_90ec0886f9ccf215) {
    namespace_62d6417c8f47a982::function_b625b72e05da5660(self, var_90ec0886f9ccf215);
    namespace_62d6417c8f47a982::function_cf9c0c9c03fe5550(self, 1);
  }

  thread function_479ad603decb16a3();
}

function private function_479ad603decb16a3() {
  self notify(#"hash_39eb668a3afe8a77");
  self endon(#"hash_39eb668a3afe8a77");
  self endon(#"death");
  self endon(#"hash_2457c7e5bd220f1f");
  wait 1;

  if(!isDefined(self)) {
    return;
  }

  self.var_57baddd81c53e5b3 = undefined;
  namespace_62d6417c8f47a982::function_cf9c0c9c03fe5550(self, 0);

  if(getdvarint(@ "hash_a93343106ef80aff", 0) > 0) {
    iprintln("<dev string:x24>");
  }

  self notify(#"hash_e68ef0aad4fd8800");
}

function private function_99c65f3cf30ba11b(var_90ec0886f9ccf215) {
  self notify(#"hash_63060636430315af");
  self endon(#"hash_63060636430315af");
  self endon(#"death");
  self endon(#"hash_2457c7e5bd220f1f");
  self endon(#"hash_e68ef0aad4fd8800");

  if(!isDefined(self.var_c9df1069932f57d)) {
    self.var_c9df1069932f57d = 0;
  }

  while(self.var_57baddd81c53e5b3) {
    if(isDefined(self.var_f3305eecde5dfcf0) && isDefined(var_90ec0886f9ccf215)) {
      if(gettime() > self.var_c9df1069932f57d) {
        if(getdvarint(@ "hash_a93343106ef80aff", 0) > 0) {
          iprintln("<dev string:x48>");
        }

        var_90ec0886f9ccf215 dodamage(self.var_f3305eecde5dfcf0, self.origin, self.owner, self, "MOD_PROJECTILE", "<explicitweaponnone>");
        self.var_c9df1069932f57d = gettime() + 1000;

        if(isPlayer(var_90ec0886f9ccf215)) {
          var_90ec0886f9ccf215 playsoundtoplayer(#"hash_cd2a97ee53f603ef", var_90ec0886f9ccf215);
          level callback::callback("vo_callisto_zombeee_attack", {
            #var_d5448911a0c81f60: var_90ec0886f9ccf215
          });

          if(var_90ec0886f9ccf215 getscriptablehaspart("zombees_vfx")) {
            var_90ec0886f9ccf215 utility::function_32b24db3127bff40("zombees_vfx", "on");
          }
        }
      }

      waittime = max(self.var_c9df1069932f57d - gettime(), 0);
      wait utility::function_6f5d2e1f1ff70482(waittime);
      continue;
    }

    return;
  }
}

function function_9309d1e852c8479d() {
  self endon(#"death");

  if(self.var_72b85e4f49363b8 != 2) {
    ball = undefined;

    for(i = 0; i < 2; i++) {
      if(!self.var_49d756f6c3af84e9[i].isactive) {
        ball = self.var_49d756f6c3af84e9[i];
      }
    }

    if(!isDefined(ball)) {
      return;
    }

    var_5578d21b0bde890b = namespace_1b5e7367b79b210d::function_c1e4372f46de0584();

    if(!var_5578d21b0bde890b) {
      return;
    }

    spawn_pos = self gettagorigin(var_5578d21b0bde890b);
    self.var_72b85e4f49363b8++;
    part_name = var_5578d21b0bde890b + "_spawn_vfx";

    if(self getscriptablehaspart(part_name)) {
      utility::function_32b24db3127bff40(var_5578d21b0bde890b, "on");
    }

    if(status_effects::function_98e705c3c729bbbc("charm")) {
      ball utility::function_32b24db3127bff40("base", "swarm_on_brainrot");
    } else {
      ball utility::function_32b24db3127bff40("base", "swarm_on");
    }

    ball dontinterpolate();
    ball.origin = spawn_pos;
    velocity = function_8aaed5e9294fe7ef(spawn_pos);
    ball namespace_62d6417c8f47a982::function_e47e242b17d4abc3(velocity, 3, 0);
    target_ent = self.enemy;

    if(isDefined(target_ent)) {
      namespace_62d6417c8f47a982::function_b625b72e05da5660(ball, target_ent);
    }

    ball setCanDamage(1);
    ball solid();
    ball show();
    ball function_b398682b38f521f5(1);
    ball.var_2b5852f808241817 = int(min(self.maxhealth * self.var_1e5a69b47d416c23, self.var_b9d5600c52d29c40));
    ball.maxhealth = 1000000000;
    ball.health = ball.maxhealth;
    ball.team = self.team;
    ball.isactive = 1;
    ball.var_ac56b3ded19dd645 = gettime();
    ball thread function_18d5bd176f761513();
    ball thread function_be8454f0f96512e7();
    ball thread function_7fa2c847b7ed7fd3(target_ent);
    damage_utility::function_f03cc5d85cc9cc1d(ball, ball.team);
  }
}

function private function_18d5bd176f761513() {
  self endon(#"death");
  self endon(#"hash_2457c7e5bd220f1f");

  while(true) {
    if(distancesquared(self.origin, self.owner.origin) > self.var_30d41208260198b1) {
      function_34f385a6d43f64bb(1);
      break;
    }

    if(gettime() - self.var_ac56b3ded19dd645 > self.duration * 1000) {
      function_34f385a6d43f64bb(1);
      break;
    }

    wait 1;
  }
}

function private function_be8454f0f96512e7() {
  self endon(#"death");
  self endon(#"hash_2457c7e5bd220f1f");

  while(true) {
    waitframe();
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);
    self.health = 1000000000;

    if(attacker.team == self.team) {
      continue;
    }

    if(!isDefined(self.var_2b5852f808241817)) {
      return;
    }

    if(inflictor && inflictor vehicle::is_vehicle() && meansofdeath == "MOD_CRUSH") {
      return;
    }

    if(!isDefined(objweapon)) {
      objweapon = level.weaponnone;
    }

    element = zombie_damage::get_element(objweapon, attacker, meansofdeath);
    dmgstruct = zombie_damage::function_a587aa40426102e2(inflictor, attacker, damage, idflags, meansofdeath, objweapon, point, direction_vec, undefined, undefined, undefined, undefined, objweapon);
    dmgstruct.idamage = zombie_damage::function_881dfa87252ee0ea(dmgstruct);
    damage = zombie_damage::function_cef159ba09a96f98(dmgstruct);
    thread namespace_62d6417c8f47a982::function_8660a257418ee3ea(self.var_c936911e110ff6fd, self.var_fbee4018bf39e009);
    utility::function_32b24db3127bff40("impact", "bees_hit");

    if(element == "fire") {
      damage = int(damage * 1.5);
    }

    self.var_2b5852f808241817 -= damage;
    var_c57ed7c52106c0f3 = 0;

    if(self.var_2b5852f808241817 <= 0) {
      var_c57ed7c52106c0f3 = 1;
    }

    if(isPlayer(attacker)) {
      attacker namespace_9d8e359c3b1041e5::updatehitmarker_sharedfunc("standard", var_c57ed7c52106c0f3);

      if(mp_agent_damage::function_e7d118eb7b017fa4()) {
        namespace_9d8e359c3b1041e5::displaydamagenumber_sharedfunc(attacker, self, "none", meansofdeath, objweapon, int(damage), self.origin, 0, element, 0, 0);
      }
    }

    if(var_c57ed7c52106c0f3) {
      function_34f385a6d43f64bb();
    }
  }
}

function private function_7fa2c847b7ed7fd3(target) {
  self endon(#"death");
  self endon(#"hash_2457c7e5bd220f1f");

  if(isDefined(target)) {
    target waittill(#"hash_b7e758806a231641");
    function_34f385a6d43f64bb();
  }
}

function private function_34f385a6d43f64bb(var_35fb3104d4d6ca0e) {
  if(self.isactive) {
    state = var_35fb3104d4d6ca0e ? "swarm_disperse" : "swarm_destroyed";
    utility::function_32b24db3127bff40("base", state);
    damage_utility::function_b84e11c8ca9801fe(self, self.team);
    namespace_62d6417c8f47a982::function_6299c776502742fa(self);
    self setCanDamage(0);
    self notsolid();
    self.var_2b5852f808241817 = 0;
    self.var_57baddd81c53e5b3 = undefined;
    thread function_b86672926114ec4f();
    self notify(#"hash_2457c7e5bd220f1f");
  }
}

function private function_b86672926114ec4f() {
  self.owner endon(#"death");
  wait 2;

  if(self) {
    self.isactive = 0;

    if(isDefined(self.owner.var_72b85e4f49363b8)) {
      self.owner.var_72b85e4f49363b8--;
    }

    self hide();
  }
}

function private function_8aaed5e9294fe7ef(spawn_pos) {
  var_1b067d6bdd1926b5 = vectorNormalize(spawn_pos - self getcentroid());
  var_b475796b918a8a8d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9fdc37618598890;
  return var_1b067d6bdd1926b5 * var_b475796b918a8a8d;
}

function function_6f95b591bfbaca5e() {
  devgui::function_9082edeb5db93280("<dev string:x62>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7c>", "<dev string:x87>", &function_5566d160d317d867);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9b>", "<dev string:xa6>", &function_c5cc4d1b5b8e850e);
  devgui::function_77df7fe7dd273e10();
}

function private function_5566d160d317d867() {
  var_708b855859e4538b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xb4>");

  if(isDefined(var_708b855859e4538b) && var_708b855859e4538b ZombieCallistoShouldSpawnBees(undefined, undefined)) {
    var_708b855859e4538b function_786bb6aa1b76c7ee("<dev string:xc4>", 1);
  }
}

function private function_c5cc4d1b5b8e850e() {
  devgui::function_3f8a26ec96988e80("<dev string:xd5>", @ "hash_a93343106ef80aff");
}

# /