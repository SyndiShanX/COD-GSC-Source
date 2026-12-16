/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79edb4ed1f52fb62.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using script_4fb7a9021a570c8a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_75753577a55139f3;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_e32f30a543f3334;

function function_3baac86e7fec1b47() {
  level thread function_15d18bb3efa53d30();
}

function function_89c8505bec379c2c() {
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");
  self.var_459c6df661602ddb = getdvarfloat(@ "hash_b2b36a867139c56c", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c0b2a45ae38d58f2);
  self.var_ea968bae159ea1c0 = getdvarfloat(@ "hash_c1431381946e9bc7", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_236c9e012742ff5);
  function_475ea39f2ec29a34(getdvarfloat(@ "hash_531cdfda35f36069", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_53bc6a3258a04b99));
  function_4447f30d8dc39f07(3);
  self.var_e9a5d31752cfc1b0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e9a5d31752cfc1b0;
  self.var_d07837715994c833 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_d07837715994c833;
  self.var_ec6a77694f724d49 = [];
  self function_786bb6aa1b76c7ee("necrotic_projectile_single_shot", 0);
  thread function_aac3640314955f0c();
}

function function_dc9b7d42ce443aac(minrange, maxrange) {
  assert(minrange <= maxrange, "<dev string:x97>");

  if(isDefined(minrange)) {
    self.var_459c6df661602ddb = minrange;
  }

  if(isDefined(maxrange)) {
    self.var_ea968bae159ea1c0 = maxrange;
  }
}

function function_475ea39f2ec29a34(velocity) {
  assert(isDefined(velocity), "<dev string:xe9>");

  if(velocity) {
    self.var_53bc6a3258a04b99 = velocity;
  }
}

function function_2b5399eb48fff418() {
  return self.var_53bc6a3258a04b99;
}

function function_4447f30d8dc39f07(var_8a1a44bfa7f6042b) {
  assert(var_8a1a44bfa7f6042b <= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_7e9f5ea82c6f8dba, "<dev string:x12a>");
  self.var_8272d46ee98222d5 = var_8a1a44bfa7f6042b;
}

function function_e633291064c1db36(cooldownseconds) {
  self.var_d07837715994c833 = cooldownseconds;
}

function function_d43db4f022d36e9c(percent) {
  self.var_e9a5d31752cfc1b0 = percent;
}

function function_95d3b9d0dd153b31() {
  self notify(#"hash_989656d7c033290e");
  self notify(#"necrotic_projectile_end");

  foreach(player in level.players) {
    if(isalive(player)) {
      player.var_78e2a20b23c8c44b = undefined;
    }
  }

  self.var_ec6a77694f724d49 = function_5713d46873b29625(self.var_ec6a77694f724d49 ?? []);

  foreach(projectile in self.var_ec6a77694f724d49) {
    if(projectile.marker) {
      projectile.marker freescriptable();
    }

    projectile delete();
  }

  self.var_ec6a77694f724d49 = [];
  self.var_58b19f9c88d4dce1 = function_5713d46873b29625(self.var_58b19f9c88d4dce1 ?? []);

  foreach(emitter in self.var_58b19f9c88d4dce1) {
    emitter freescriptable();
  }

  self.var_58b19f9c88d4dce1 = [];
}

function private function_aac3640314955f0c() {
  self notify(#"hash_429049ff04f06768");
  self endon(#"hash_429049ff04f06768");
  self endon(#"death");

  while(true) {
    self waittill(#"hash_24f5ea93fa5d2833", var_1c67f52186639b57, var_38d3fed1d57defb0, var_8f889e6a7112f0ed, var_ada03b08d5d04aa4);
    var_a088290e60a28452 = var_1c67f52186639b57 ? 0.6 : 0.2;
    namespace_c88bf786cf91c1f0::function_63056c67b91ac873(var_a088290e60a28452);
    var_87039c038b880a07 = !var_8f889e6a7112f0ed && randomfloat(100) <= self.var_e9a5d31752cfc1b0;

    if(!var_38d3fed1d57defb0) {
      thread function_bb9aa6e1b845412();
      self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 1);

      if(!var_87039c038b880a07) {
        thread function_176d8d67a63e7ece();
        self function_786bb6aa1b76c7ee("necrotic_projectile_single_shot", 1);

        if(!var_8f889e6a7112f0ed) {
          waitmsg = utility::waittill_any_in_array_or_timeout(["armor_break_start", "hibernation_start", "idle_loop_end"], 2);

          if(waitmsg == "idle_loop_end" || var_8f889e6a7112f0ed) {
            asm::function_7256f5ba459c840b("necrotic_projectile_in");
            thread function_4a84e62b18073b10(var_87039c038b880a07, var_1c67f52186639b57, var_38d3fed1d57defb0, var_ada03b08d5d04aa4);
          }
        } else {
          asm::function_7256f5ba459c840b("necrotic_projectile_in");
          thread function_4a84e62b18073b10(var_87039c038b880a07, var_1c67f52186639b57, var_38d3fed1d57defb0, var_ada03b08d5d04aa4);
        }
      } else {
        waitmsg = utility::waittill_any_in_array_or_timeout(["armor_break_start", "hibernation_start", "idle_loop_end"], 2);

        if(waitmsg == "idle_loop_end") {
          asm::function_7256f5ba459c840b("necrotic_projectile_in");
          thread function_4a84e62b18073b10(var_87039c038b880a07, var_1c67f52186639b57, var_38d3fed1d57defb0, var_ada03b08d5d04aa4);
        }
      }

      self function_786bb6aa1b76c7ee("in_idle_waiting_for_action", 0);
      continue;
    }

    thread function_4a84e62b18073b10(0, var_1c67f52186639b57, var_38d3fed1d57defb0, var_ada03b08d5d04aa4);
  }
}

function private function_176d8d67a63e7ece() {
  self endon(#"death");
  utility::waittill_notify_or_timeout("no_armor_break_during_projectile_start", 1);
  self.var_7daf7e8bd9f744b4 = 1;
  utility::waittill_notify_or_timeout("no_armor_break_during_projectile_end", 2);
  self.var_7daf7e8bd9f744b4 = undefined;
}

function private function_4a84e62b18073b10(var_87039c038b880a07, var_1c67f52186639b57, var_38d3fed1d57defb0, var_ada03b08d5d04aa4) {
  self notify(#"hash_efbbb78d3d6401b6");
  self endon(#"hash_efbbb78d3d6401b6");
  self endon(#"death");

  var_f0b7c40fa749b39c = anglesToForward(self.angles);

  if(!var_38d3fed1d57defb0) {
    self waittill(#"hash_75af80cc0c3ca325");
  }

  if(var_87039c038b880a07) {
    var_b3f7f30111155b73 = 0;

    for(i = 0; i < self.var_8272d46ee98222d5; i++) {
      var_3e342c6508e03260 = isent(self.var_b14209598a0140ab) && !isalive(self.var_b14209598a0140ab) || self.var_b14209598a0140ab.inlaststand || self.var_b14209598a0140ab.notarget || self.var_b14209598a0140ab.var_1136ead1ffb2b240;

      if(!var_b3f7f30111155b73 && var_3e342c6508e03260) {
        newtarget = {
          #origin: self.var_b14209598a0140ab.origin
        };
        namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816(newtarget);
        var_b3f7f30111155b73 = 1;
      }

      function_f3b26a38f5cd3a75(self.var_b14209598a0140ab, 0, 0, var_ada03b08d5d04aa4);
      wait getdvarfloat(@ "hash_14c9d2575dde3b90", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_bc6036047bc1f011);
    }
  } else {
    var_3e342c6508e03260 = isent(self.var_b14209598a0140ab) && !isalive(self.var_b14209598a0140ab) || self.var_b14209598a0140ab.inlaststand || self.var_b14209598a0140ab.notarget || self.var_b14209598a0140ab.var_1136ead1ffb2b240;

    if(var_3e342c6508e03260) {
      newtarget = {
        #origin: self.var_b14209598a0140ab.origin
      };
      namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816(newtarget);
    }

    function_f3b26a38f5cd3a75(self.var_b14209598a0140ab, var_1c67f52186639b57, 0, var_ada03b08d5d04aa4);
  }

  if(!var_38d3fed1d57defb0) {
    asm::asm_fireevent(self.asmname, "necrotic_projectile_end");
    self waittill(#"necrotic_projectile_end");

    if(self getaiblackboarddynamic("necrotic_projectile_single_shot")) {
      self function_786bb6aa1b76c7ee("necrotic_projectile_single_shot", 0);
    }

    self function_af99635258e79543(0);
    self function_a8fe8d86843b9cee(0);
    self.var_72b48c6ef48112e2 = gettime();

    if(self.var_f9e48b7ff2c39654.size && self.var_f9e48b7ff2c39654.size + 1 > 6) {
      self.var_f9e48b7ff2c39654[self.var_f9e48b7ff2c39654.size - 1] = undefined;
    }

    self.var_f9e48b7ff2c39654 = arraycombine([var_87039c038b880a07 ? "necrotic_projectile_multi_shot" : "necrotic_projectile_single_shot"], self.var_f9e48b7ff2c39654);

    self orientmode("<dev string:x187>", vectortoyaw(var_f0b7c40fa749b39c));
    self.var_b14209598a0140ab = undefined;
  }
}

function private function_bb9aa6e1b845412() {
  self endon(#"death");
  self endon(#"necrotic_projectile_end");
  self function_af99635258e79543(0);
  self function_a8fe8d86843b9cee(0);

  while(true) {
    tagorigin = self gettagorigin("tag_mouth_fx", 1);
    targetpos = namespace_c88bf786cf91c1f0::function_380a323f0e968785();

    if(!targetpos) {
      waitframe();
      continue;
    }

    vectotarget = targetpos - tagorigin;
    yawtotarget = vectortoyaw(vectotarget);
    yawdiff = angleclamp180(yawtotarget - self.angles[1]);
    yawdiff = clamp(yawdiff, -45, 45);
    self function_af99635258e79543(yawdiff);
    var_8c45315ae5a7c408 = vectortopitch(vectotarget);
    var_40103a9cd5fe0b1b = angleclamp180(var_8c45315ae5a7c408 - self.angles[0]);
    var_40103a9cd5fe0b1b = clamp(var_40103a9cd5fe0b1b, -45, 1);
    self function_a8fe8d86843b9cee(var_40103a9cd5fe0b1b);
    waitframe();
  }
}

function function_f3b26a38f5cd3a75(targetent, var_1c67f52186639b57, var_f774cba3b8c08c8a, var_ada03b08d5d04aa4) {
  var_8f84000640ce74d7 = self gettagorigin("tag_mouth_fx", 1);

  if(!isDefined(var_8f84000640ce74d7)) {
    var_79e79e46e07c7067 = 200;
    var_ddece6f075557639 = 100;
    var_8f84000640ce74d7 = self.origin + anglestoup(self.angles) * var_79e79e46e07c7067 + anglesToForward(self.angles) * var_ddece6f075557639;
  }

  if(!self.var_17c11a8d91b45d && (var_1c67f52186639b57 || var_f774cba3b8c08c8a)) {
    var_7902db0bd4d1d119 = var_1c67f52186639b57 ? "summon_agni_zombies" : "move";

    if(var_1c67f52186639b57 && !self.var_17c11a8d91b45d) {
      entryindex = self aigetanimweight("summon_agni_zombies", 0) > 0 ? 0 : 1;
      var_e6644201dd56c7ff = getdvarfloat(@ "hash_2aa9d6da85a3d7d3", 0.0125);
    } else {
      entryindex = 2;
      var_e6644201dd56c7ff = getdvarfloat(@ "hash_2aa9d6da85a3d7d3", 0.021);
    }

    var_14a1a349b35fe523 = animsetgetanimfromindex(self.animsetname, var_7902db0bd4d1d119, entryindex);
    var_9ac59c5e7752ef33 = self aigetanimtime(var_7902db0bd4d1d119, entryindex);
    var_b9536d8247f6a0c3 = getmovedelta(var_14a1a349b35fe523, var_9ac59c5e7752ef33, clamp(var_9ac59c5e7752ef33 + var_e6644201dd56c7ff, 0, 1));
    var_b9536d8247f6a0c3 = rotatevector(var_b9536d8247f6a0c3, self.angles);
    var_8f84000640ce74d7 += var_b9536d8247f6a0c3;
  }

  thread function_b22607949d133a30();

  if(self.var_b14209598a0140ab && self.var_b14209598a0140ab == targetent) {
    endpoint = namespace_c88bf786cf91c1f0::function_380a323f0e968785();
  }

  if(!endpoint) {
    endpoint = targetent.origin;
  }

  vectotarget = endpoint - var_8f84000640ce74d7;
  var_62329eb5f87353f2 = spawn("script_model", var_8f84000640ce74d7);
  var_62329eb5f87353f2 setModel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_235742e83afce00f);
  var_62329eb5f87353f2.startingpos = var_8f84000640ce74d7;
  var_62329eb5f87353f2.owner = self;
  var_62329eb5f87353f2.var_9a3e0c816cb23739 = vectorNormalize(vectotarget);
  var_62329eb5f87353f2.angles = vectortoangles(vectotarget);
  var_62329eb5f87353f2.var_842f2b76dccb8851 = 0;

  if(var_1c67f52186639b57) {
    var_62329eb5f87353f2.velocity = getdvarfloat(@ "hash_4037a983566a7276", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3135c4427c387407);
  } else {
    var_62329eb5f87353f2.velocity = getdvarfloat(@ "hash_531cdfda35f36069", self.var_53bc6a3258a04b99);
  }

  var_62329eb5f87353f2.moveintervaltime = getdvarfloat(@ "hash_a242bb73a637bb13", 0.1);
  var_62329eb5f87353f2.maxrange = getdvarfloat(@ "hash_6633e9c23fd5d52e", 15000);
  var_62329eb5f87353f2.var_1c67f52186639b57 = var_1c67f52186639b57;
  var_62329eb5f87353f2.var_1f0763e64ee2683d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1f0763e64ee2683d ?? 22;
  startpoint = var_8f84000640ce74d7;

  if(var_62329eb5f87353f2.velocity > 0) {
    var_62329eb5f87353f2.var_33a7d2de66f3c7ef = length(vectotarget) / var_62329eb5f87353f2.velocity;
  } else {
    var_62329eb5f87353f2.var_33a7d2de66f3c7ef = 15;
  }

  if(self.velocity) {
    midpoint = self.velocity * var_62329eb5f87353f2.var_33a7d2de66f3c7ef / 3 + startpoint;

    if(midpoint[2] < startpoint[2]) {
      midpoint = (midpoint[0], midpoint[1], startpoint[2]);
    }
  } else {
    midpoint = (startpoint + endpoint) / 2;
  }

  if(var_ada03b08d5d04aa4) {
    var_b314961aec1f068 = var_62329eb5f87353f2.var_9a3e0c816cb23739 * var_62329eb5f87353f2.maxrange + var_62329eb5f87353f2.startingpos;
    ignoreents = [var_62329eb5f87353f2, var_62329eb5f87353f2.owner];
    trace = trace::ray_trace(var_8f84000640ce74d7, var_b314961aec1f068, ignoreents, trace::create_default_contents(1), 1, 0, 1);

    if(trace["hittype"] == "hittype_world" && trace["surfacetype"] != "surftype_water") {
      var_4c83982fac6ebf48 = spawnscriptable(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4c83982fac6ebf48, trace["position"], (0, 0, 1));
      var_4c83982fac6ebf48 thread function_910082083dcae25b(var_62329eb5f87353f2);
      var_62329eb5f87353f2.marker = var_4c83982fac6ebf48;
    }
  }

  self.var_ec6a77694f724d49[self.var_ec6a77694f724d49.size] = var_62329eb5f87353f2;
  var_62329eb5f87353f2 thread function_ad764dccc0ef49b0(startpoint, midpoint, endpoint, var_62329eb5f87353f2.var_33a7d2de66f3c7ef);
}

function private function_910082083dcae25b(var_62329eb5f87353f2) {
  var_62329eb5f87353f2 utility::waittill_any_in_array_or_timeout(["death", "necroticProjectileDetonated"], var_62329eb5f87353f2.var_33a7d2de66f3c7ef ?? 15);

  if(self) {
    self freescriptable();
  }
}

function private function_b22607949d133a30() {
  utility::function_32b24db3127bff40("necrotic_projectile", "spit");
  utility::waittill_notify_or_timeout("death", 0.1);
  utility::function_32b24db3127bff40("necrotic_projectile", "off");
}

function private function_ad764dccc0ef49b0(start, mid, end, var_33a7d2de66f3c7ef) {
  self endon(#"death");
  self.owner endon(#"death");
  var_62329eb5f87353f2 = self;
  var_efca959570021c0a = var_62329eb5f87353f2.owner.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_efca959570021c0a;
  var_62329eb5f87353f2.var_83a4b2775cbc72f7 = 0;

  if(getdvarint(@ "hash_d89deb1511a9fdb8", 0)) {
    sphere(start, 100, (0, 1, 0), 0, utility::function_329f35afae907694(var_33a7d2de66f3c7ef));
    sphere(mid, 100, (1, 1, 0), 0, utility::function_329f35afae907694(var_33a7d2de66f3c7ef));
    sphere(end, 100, (1, 0, 0), 0, utility::function_329f35afae907694(var_33a7d2de66f3c7ef));
  }

  contents = trace::create_default_contents();
  contents |= physics_createcontents(["physicscontents_ttlosclip"]);

  while(isDefined(var_62329eb5f87353f2)) {
    if(var_62329eb5f87353f2.shoulddetonate) {
      var_62329eb5f87353f2 thread function_edd1c629dd5c8d4e(0, var_62329eb5f87353f2.origin);
    } else {
      var_62329eb5f87353f2 function_1740181006e5757f(start, mid, end, var_33a7d2de66f3c7ef, var_efca959570021c0a, contents);
      var_62329eb5f87353f2.var_842f2b76dccb8851 += 1;
    }

    wait var_62329eb5f87353f2.moveintervaltime;
  }
}

function private function_1740181006e5757f(start, mid, end, var_33a7d2de66f3c7ef, var_efca959570021c0a, contents) {
  self endon(#"death");
  self.owner endon(#"death");
  var_62329eb5f87353f2 = self;
  var_50ae732bcc047b35 = var_62329eb5f87353f2.owner;
  newtime = var_62329eb5f87353f2.var_83a4b2775cbc72f7 + var_62329eb5f87353f2.moveintervaltime;

  if(var_62329eb5f87353f2.var_83a4b2775cbc72f7 > var_33a7d2de66f3c7ef) {
    var_62329eb5f87353f2.shoulddetonate = 1;
    return;
  }

  movetopoint = function_4d3beb6f8cc55169(start, mid, end, clamp(newtime / var_33a7d2de66f3c7ef, 0, 1));
  var_62329eb5f87353f2.var_4fa812a011d44d8a = movetopoint - var_62329eb5f87353f2.origin;
  var_fbb9735819b74bdc = !var_50ae732bcc047b35.var_17c11a8d91b45d ? contents : undefined;
  ignoreents = [var_62329eb5f87353f2, var_62329eb5f87353f2.owner];
  trace = trace::ray_trace(var_62329eb5f87353f2.origin, movetopoint, ignoreents, var_fbb9735819b74bdc, 1, 0, 1);

  if(trace["hittype"] == "hittype_world" && trace["surfacetype"] != "surftype_water" || trace["hittype"] == "hittype_entity" || trace["hittype"] == "hittype_scriptable") {
    impactpoint = trace["position"];
    delay = function_d220d72e3227958(var_62329eb5f87353f2.origin, impactpoint, length(var_62329eb5f87353f2.var_4fa812a011d44d8a), var_62329eb5f87353f2.moveintervaltime);

    if(trace["hittype"] == "hittype_entity") {
      hittarget = trace["entity"];
    } else if(trace["hittype"] == "hittype_scriptable" && trace["scriptable"].type == var_efca959570021c0a && trace["scriptable"].state == "active") {
      hittarget = trace["scriptable"];
      hittarget scriptabledodamage(0, self, self, impactpoint, self.var_9a3e0c816cb23739);
      var_62329eb5f87353f2.var_11a9e5b1bbc18fea = 1;
    }

    var_62329eb5f87353f2 thread function_edd1c629dd5c8d4e(delay, impactpoint, hittarget);
  }

  var_62329eb5f87353f2 moveTo(movetopoint, var_62329eb5f87353f2.moveintervaltime);
  var_62329eb5f87353f2.var_83a4b2775cbc72f7 = newtime;
}

function private function_4d3beb6f8cc55169(start, mid, end, t) {
  var_25812a1b6ad3af6a = 1 - t;
  x = var_25812a1b6ad3af6a * var_25812a1b6ad3af6a * start[0] + 2 * var_25812a1b6ad3af6a * t * mid[0] + t * t * end[0];
  y = var_25812a1b6ad3af6a * var_25812a1b6ad3af6a * start[1] + 2 * var_25812a1b6ad3af6a * t * mid[1] + t * t * end[1];
  z = var_25812a1b6ad3af6a * var_25812a1b6ad3af6a * start[2] + 2 * var_25812a1b6ad3af6a * t * mid[2] + t * t * end[2];
  return (x, y, z);
}

function private function_d220d72e3227958(currentpos, var_597c9a5c1924a3f4, movedist, timeinterval) {
  ratio = distancesquared(var_597c9a5c1924a3f4, currentpos) / squared(movedist);
  return ratio * timeinterval;
}

function private function_edd1c629dd5c8d4e(delay, impactpoint, hittarget) {
  self notify(#"hash_e36a542efc242699");
  self endon(#"hash_e36a542efc242699");
  self endon(#"death");
  self.owner endon(#"death");
  var_c51968f2442471f9 = 0.8;
  var_62329eb5f87353f2 = self;
  var_62329eb5f87353f2.isdetonating = 1;

  if(delay > 0) {
    wait delay;
  }

  var_50ae732bcc047b35 = var_62329eb5f87353f2.owner;

  if(var_50ae732bcc047b35) {
    var_aeedc6e43aaf55c3 = var_50ae732bcc047b35.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_aeedc6e43aaf55c3;
    var_459c6df661602ddb = var_50ae732bcc047b35.var_459c6df661602ddb;
    var_ea968bae159ea1c0 = var_50ae732bcc047b35.var_ea968bae159ea1c0;
    var_1f0763e64ee2683d = getdvarfloat(@ "hash_8436cb3e215de182", var_62329eb5f87353f2.var_1f0763e64ee2683d);

    if(var_62329eb5f87353f2) {
      var_495a29da29e85c25 = var_62329eb5f87353f2.var_4fa812a011d44d8a;

      if(function_4aad082baf252738(impactpoint, var_aeedc6e43aaf55c3) || var_50ae732bcc047b35.var_17c11a8d91b45d) {
        var_e7b44c29d4aa813f = 0;
      } else {
        var_e7b44c29d4aa813f = var_1f0763e64ee2683d;
      }

      explosiontype = !var_62329eb5f87353f2.var_1c67f52186639b57 ? "necrotic_projectile" : undefined;
      var_50ae732bcc047b35 namespace_11bfef4f5e98b9a1::function_55e7322e9409d6cc(hittarget, impactpoint, vectortoangles(var_495a29da29e85c25), var_aeedc6e43aaf55c3, "MOD_EXPLOSIVE", var_459c6df661602ddb, var_ea968bae159ea1c0, var_e7b44c29d4aa813f, undefined, explosiontype, var_62329eb5f87353f2.var_1c67f52186639b57, 1, var_c51968f2442471f9, 0, 2500, 0.32, 1, var_50ae732bcc047b35.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_af542b793aa178a9);

      if(var_62329eb5f87353f2.var_1c67f52186639b57 && !var_62329eb5f87353f2.var_11a9e5b1bbc18fea) {
        level thread function_f25ee8ab0dc6b4d7(var_50ae732bcc047b35, impactpoint, var_495a29da29e85c25);
      }

      var_62329eb5f87353f2 notify(#"necroticProjectileDetonated");

      if(isDefined(var_62329eb5f87353f2)) {
        if(var_62329eb5f87353f2.marker) {
          var_62329eb5f87353f2.marker freescriptable();
        }

        var_62329eb5f87353f2 delete();
      }
    }
  }
}

function private function_4aad082baf252738(pos, explosionradius) {
  foreach(TALISMAN in level.var_dd5901c8d0def54b.var_fc6581781f302d0e) {
    if(!explosionradius) {
      continue;
    }

    if(TALISMAN.state != "hidden" && distancesquared(pos, TALISMAN.scriptable.origin) <= squared(explosionradius + 240)) {
      return true;
    }
  }

  return false;
}

function private function_f25ee8ab0dc6b4d7(var_50ae732bcc047b35, impactpoint, var_6660a921c12c873c) {
  if(!var_50ae732bcc047b35.var_8ef0695e15c92a76 || var_50ae732bcc047b35.var_8ef0695e15c92a76 <= 0) {
    return;
  }

  numtospawn = var_50ae732bcc047b35.var_8ef0695e15c92a76 + (var_50ae732bcc047b35.var_c1583df14aa1c037 ?? 0);
  var_40829c0359f623b7 = vectortoyaw(var_6660a921c12c873c);
  spawnangles = [];

  if(numtospawn == 1) {
    spawnangles[0] = var_40829c0359f623b7;
  } else {
    var_30496eadb602f2f8 = 140 / (numtospawn - 1);

    for(i = 0; i < numtospawn; i++) {
      spawnangles[i] = angleclamp180(var_40829c0359f623b7 + -70 + i * var_30496eadb602f2f8);
    }
  }

  for(i = 0; i < numtospawn; i++) {
    var_8ce824d356552746 = (0, spawnangles[i], 0);
    aitypes = function_b3988325430ce242("zombie_base_armored_agni");

    if(!aitypes) {
      return;
    }

    var_bc0426d40460256d = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitypes, impactpoint, var_8ce824d356552746, var_50ae732bcc047b35.team);

    if(var_bc0426d40460256d) {
      var_bc0426d40460256d.var_104b92bfbd83cbbb = "diana_summon_zombies_spawn";
      var_bc0426d40460256d utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 0.5);
      roundnumber = zm_utility::get_round_number();
      var_bc0426d40460256d zombie_utils::function_b9f07a39b299f9d6(roundnumber);
      var_bc0426d40460256d.var_8d1ec8d2c55d4025 = 1;
      var_718db66838ae92fc = anglesToForward(var_8ce824d356552746);
      var_fa9e89c63419ed31 = vectorcross((0, 0, 1), var_718db66838ae92fc);
      var_be2c47da36e907c1 = rotatepointaroundvector(var_fa9e89c63419ed31, var_718db66838ae92fc, -1 * getdvarfloat(@ "hash_9cdc7830276fa38c", 75));
      var_bc0426d40460256d namespace_5ab1d264026f6371::function_24f16fda82b04529(var_be2c47da36e907c1, getdvarfloat(@ "hash_df95e9f9f0bff0da", 600), namespace_5ab1d264026f6371::function_7675d8c512712a21(1, getdvarfloat(@ "hash_1ca78a6ee61aada9", 8), 0, getdvarfloat(@ "hash_7969230501e41c22", 900), undefined, 500), "roll_forward");
      var_bc0426d40460256d namespace_5ab1d264026f6371::function_c47b4675a71d8167(&function_1e3ce87be6c0b4f5);
    }
  }
}

function private function_1e3ce87be6c0b4f5() {
  self.var_b6fba264632f0984 = "cannonball_failsafe";
  self.var_a13bed1ac47e1b2c = 1;
  self kill();
}

function function_5d5a0241d1d308e1(taskid, params) {
  return self.var_8f07f1045f74e12e && self.var_8f07f1045f74e12e.size > 0;
}

function function_9e247b8febfbdae0(taskid, params) {
  var_35177491c0c045d7 = gettime() - (self.var_72b48c6ef48112e2 ?? 0);
  var_68111c688f4f153b = clamp(math::remap(var_35177491c0c045d7, 0, utility::function_4b74c15943231980(self.var_d07837715994c833), 0, 1), 0, 1);
  return var_68111c688f4f153b;
}

function function_4b1479d8d62f435a(taskid, params) {
  var_5988a62b2e6252b6 = 0;

  foreach(var_2bdea747682d42f1 in self.var_f9e48b7ff2c39654) {
    if(var_2bdea747682d42f1 == "necrotic_projectile_multi_shot" || var_2bdea747682d42f1 == "necrotic_projectile_single_shot") {
      var_5988a62b2e6252b6++;
    }
  }

  var_9a48b1aac439ed1d = clamp(math::remap(var_5988a62b2e6252b6, 3, 0, 0, 1), 0, 1);
  return var_9a48b1aac439ed1d;
}

function function_15d18bb3efa53d30() {
  devgui::function_9082edeb5db93280("<dev string:x192>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a9>", "<dev string:x1cc>", &function_89af1c8dfb708135);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ef>", "<dev string:x211>", &function_6e30942c614a98ba);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x233>", "<dev string:x264>", &function_b762970fde805dc3);
  devgui::function_77df7fe7dd273e10();
}

function function_89af1c8dfb708135(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x293>");

  if(isDefined(var_50ae732bcc047b35)) {
    if(params && arraycontains(params, "<dev string:x2a0>")) {
      var_50ae732bcc047b35.var_7d37f9a166905785 = 1;
      params = arrayremove(params, "<dev string:x2ab>");
    }

    var_50ae732bcc047b35.var_b14209598a0140ab = level.players[0];
    var_50ae732bcc047b35 notify(#"hash_24f5ea93fa5d2833");
  }
}

function function_b762970fde805dc3(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x293>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35.var_b14209598a0140ab = level.players[0];
    var_50ae732bcc047b35 notify(#"hash_24f5ea93fa5d2833", 1);
  }
}

function function_6e30942c614a98ba(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x293>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35.var_b14209598a0140ab = level.players[0];
    var_50ae732bcc047b35 notify(#"hash_24f5ea93fa5d2833");
  }
}

# /