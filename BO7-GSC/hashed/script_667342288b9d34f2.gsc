/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_667342288b9d34f2.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_3b954f441c8b967c;

function function_a4223c013b08ac4a(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("disciple_injection_fx", settings.var_4ea687b5fb6dcc6b);
    utility::add_fx("disciple_injection_destroyed_fx", settings.var_5e8209667428f3c);
  }
}

function function_3a8c36860e641e85() {
  if(self getaiblackboarddynamic("can_inject_zombies")) {
    callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_bf731e5c7eae0684);
  }
}

function function_5873bb5a72900d81() {
  if(self getaiblackboarddynamic("can_inject_zombies")) {
    self.var_94491c9cc3c8f006 = [];
    self.var_e5e12423824e90f2 = [];
    self.var_d431ad169cda70a2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.injectionradius;
    self.var_483f00c8369de1a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d784ed8291c9f011 * 1000;
    self.var_4151d052dea500db = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e36f61b9923cdf4d * 0.01;
    thread function_4f6ee6ad102449bf();
    thread function_6bcd5c1b970a527a();
    thread function_227109d03e8678f7();
  }
}

function function_4f6ee6ad102449bf() {
  self endon(#"death");
  waitframe();
  playFXOnTag(utility::getfx("disciple_injection_fx"), self, "tag_origin");

  while(true) {
    if(getdvarint(@ "hash_69344bf02dda50a4", -1) > 0) {
      utility::draw_circle(self.origin + (0, 0, 30), self.var_d431ad169cda70a2, (125, 216, 255), 0.7, 1);
    }

    waitframe();
  }
}

function function_6bcd5c1b970a527a() {
  self notify(#"hash_ada4ca5412177c48");
  self endon(#"hash_ada4ca5412177c48");
  self endon(#"death");
  self waittill(#"hash_bbc17a460056247c");
  self.var_d431ad169cda70a2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_33aeea10a3c3dd40;
  stopFXOnTag(utility::getfx("disciple_injection_fx"), self, "tag_origin");
  playFXOnTag(utility::getfx("disciple_injection_destroyed_fx"), self, "tag_origin");
}

function function_227109d03e8678f7() {
  self notify(#"hash_8037a08e01c98235");
  self endon(#"hash_8037a08e01c98235");
  self endon(#"death");
  self endon(#"hash_a7a98aed5a6adf7");

  while(true) {
    if(!self.var_66f3cbed3259b86f) {
      var_c9483994756a8bc2 = getaiarrayinradius(self.origin, self.var_d431ad169cda70a2, self.team);
      var_c9483994756a8bc2 = function_a0a62ccd176e0a7(var_c9483994756a8bc2);

      foreach(target in var_c9483994756a8bc2) {
        function_a4092d55cce52512(target);
        target thread function_6a727dcb89be0995();
      }
    }

    waitframe();
  }
}

function function_a4092d55cce52512(target) {
  target namespace_659599414270bd0a::function_341313cbbc642e59(1);
  target.disciple_parent = self;
  target callback::add("on_zombie_ai_killed", &function_87d611813ccbbb48);
  target utility::function_32b24db3127bff40("injected", "injected_on");

  if(issubstr(target.subclass, "zombie_base")) {
    target utility::function_32b24db3127bff40("base", "base_injected_eyes");
  }

  if(issubstr(target.subclass, "zombie_vermin")) {
    target utility::function_32b24db3127bff40("eyes", "injected_on");
  }

  if(!arraycontains(self.var_94491c9cc3c8f006, target)) {
    self.var_94491c9cc3c8f006[self.var_94491c9cc3c8f006.size] = target;
  }

  target utility::ent_flag_set("disciple_injected");
}

function function_f36332de3f55dc5f() {
  self notify(#"uninjected");

  if(isarray(self.disciple_parent.var_94491c9cc3c8f006)) {
    self.disciple_parent.var_94491c9cc3c8f006 = arrayremove(self.disciple_parent.var_94491c9cc3c8f006, self);
  }

  if(isarray(self.disciple_parent.var_e5e12423824e90f2)) {
    self.disciple_parent.var_e5e12423824e90f2 = arrayremove(self.disciple_parent.var_e5e12423824e90f2, self);
  }

  self.disciple_parent = undefined;
  callback::remove("on_zombie_ai_killed", &function_87d611813ccbbb48);
  namespace_659599414270bd0a::function_a746a1dd617df204(0);
  utility::function_32b24db3127bff40("injected", "injected_off");

  if(issubstr(self.subclass, "zombie_base")) {
    utility::function_32b24db3127bff40("base", "base_off");
  }

  if(issubstr(self.subclass, "zombie_vermin")) {
    utility::function_32b24db3127bff40("eyes", "injected_off");
  }

  utility::ent_flag_clear("disciple_injected");
}

function function_6a727dcb89be0995() {
  self endon(#"death");
  self endon(#"uninjected");

  if(isalive(self.disciple_parent)) {
    self.disciple_parent endon(#"death");

    while(distancesquared(self.origin, self.disciple_parent.origin) < squared(self.disciple_parent.var_d431ad169cda70a2)) {
      wait 1;
    }

    var_86afef7038b54623 = gettime() + self.disciple_parent.var_483f00c8369de1a;

    while(gettime() < var_86afef7038b54623) {
      if(!utility::ent_flag("disciple_injected")) {
        return;
      }

      if(!isDefined(self.disciple_parent)) {
        break;
      }

      if(!isalive(self.disciple_parent)) {
        break;
      }

      if(distancesquared(self.origin, self.disciple_parent.origin) < squared(self.disciple_parent.var_d431ad169cda70a2)) {
        return;
      }

      waitframe();
    }
  }

  function_f36332de3f55dc5f();
}

function function_87d611813ccbbb48(params) {
  namespace_659599414270bd0a::function_341313cbbc642e59(1);
  namespace_659599414270bd0a::function_a746a1dd617df204(100);
  var_b3098453ac2fee44 = spawnStruct();
  var_b3098453ac2fee44.disciple_parent = self.disciple_parent;
  var_b3098453ac2fee44.var_b3e176999aae46d7 = &function_4068569709e4f66e;
  namespace_659599414270bd0a::function_2cc7b958a83d151b("disciple_parent", var_b3098453ac2fee44);

  if(isarray(self.disciple_parent.var_94491c9cc3c8f006)) {
    self.disciple_parent.var_94491c9cc3c8f006 = arrayremove(self.disciple_parent.var_94491c9cc3c8f006, self);
  }

  if(isarray(self.disciple_parent.var_e5e12423824e90f2)) {
    self.disciple_parent.var_e5e12423824e90f2 = arrayremove(self.disciple_parent.var_e5e12423824e90f2, self);
  }
}

function function_4068569709e4f66e(disciple_parent, var_9ad7cc5d07653ebc) {
  assert(isDefined(disciple_parent));

  if(isalive(disciple_parent)) {
    self.disciple_parent = disciple_parent;
    utility::function_32b24db3127bff40("injected", "injected_on");

    if(issubstr(self.subclass, "zombie_vermin")) {
      utility::function_32b24db3127bff40("eyes", "injected_on");
    }

    if(isarray(disciple_parent.var_94491c9cc3c8f006)) {
      arrayremove(disciple_parent.var_94491c9cc3c8f006, self);

      if(!arraycontains(disciple_parent.var_e5e12423824e90f2, self)) {
        disciple_parent.var_e5e12423824e90f2[disciple_parent.var_e5e12423824e90f2.size] = self;
      }
    }
  }
}

function function_bf731e5c7eae0684(params) {
  self waittill(#"hash_225e213844501190");
  function_996d90969edc4c0c();
  function_ab78ef0be5d2c258();
  utility::array_delete(self.var_94491c9cc3c8f006);
  utility::array_delete(self.var_e5e12423824e90f2);
}

function function_996d90969edc4c0c() {
  if(isarray(self.var_94491c9cc3c8f006)) {
    var_94491c9cc3c8f006 = utility::array_removedead_or_dying(self.var_94491c9cc3c8f006);

    foreach(zombie in var_94491c9cc3c8f006) {
      thread function_276b5f42c455678a(zombie, self.var_4151d052dea500db, self.origin);
    }
  }
}

function function_276b5f42c455678a(zombie, var_4151d052dea500db, damageorigin) {
  zombie endon(#"death");
  damage = zombie.maxhealth * var_4151d052dea500db;
  zombie dodamage(damage, damageorigin, self, self, "MOD_PROJECTILE_SPLASH", undefined);
  zombie zombie_knockdown::function_a113e6ee43535d37(damageorigin, damage);
  zombie function_f36332de3f55dc5f();
}

function function_ab78ef0be5d2c258() {
  if(isarray(self.var_e5e12423824e90f2)) {
    var_e5e12423824e90f2 = utility::array_removedead_or_dying(self.var_e5e12423824e90f2);

    foreach(zombie in var_e5e12423824e90f2) {
      zombie kill();
      waitframe();
    }
  }
}

function function_a0a62ccd176e0a7(target_array) {
  targets = [];

  foreach(candidate in target_array) {
    if(!isalive(candidate)) {
      continue;
    }

    if(candidate == self) {
      continue;
    }

    if(!candidate utility::ent_flag("zombie_asm_init_finished")) {
      continue;
    }

    if(candidate.var_66f3cbed3259b86f) {
      continue;
    }

    if(isDefined(candidate.disciple_parent)) {
      continue;
    }

    if(!issubstr(candidate.subclass, "zombie_base")) {
      continue;
    }

    targets[targets.size] = candidate;
  }

  return targets;
}

function function_2e8bd1df33064119() {
  self endon(#"death");
  self function_786bb6aa1b76c7ee("can_inject_zombies", 0);

  if(self.var_d431ad169cda70a2 == self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_33aeea10a3c3dd40) {
    stopFXOnTag(utility::getfx("disciple_injection_destroyed_fx"), self, "tag_origin");
  } else {
    stopFXOnTag(utility::getfx("disciple_injection_fx"), self, "tag_origin");
  }

  if(isarray(self.var_94491c9cc3c8f006)) {
    var_94491c9cc3c8f006 = utility::array_removedead_or_dying(self.var_94491c9cc3c8f006);

    foreach(zombie in var_94491c9cc3c8f006) {
      zombie thread function_f36332de3f55dc5f();
    }
  }

  self notify(#"hash_a7a98aed5a6adf7");
}

function function_ea90a13538922afa() {
  if(self.var_d431ad169cda70a2 == self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_33aeea10a3c3dd40) {
    playFXOnTag(utility::getfx("disciple_injection_destroyed_fx"), self, "tag_origin");
  } else {
    playFXOnTag(utility::getfx("disciple_injection_fx"), self, "tag_origin");
    thread function_6bcd5c1b970a527a();
  }

  self function_786bb6aa1b76c7ee("can_inject_zombies", 1);
  thread function_227109d03e8678f7();
}