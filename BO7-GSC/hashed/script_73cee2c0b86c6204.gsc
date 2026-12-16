/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73cee2c0b86c6204.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_380ce71bf263d28b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_4f9ce8d249a99f4a;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_8849960825a32a32;

function private autoexec __init__system__() {
  system::register(#"hash_2c0e8f115cbb05cd", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"killbox", #"hash_8cebbcca8d2f6a77", &function_2d51dc666cebde27);
}

function function_2d51dc666cebde27() {
  level.ztron.var_374a93870b654657 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("killbox");

  foreach(trap in traps) {
    function_c7756360860ab12d(trap);
  }
}

function function_c7756360860ab12d(trap, page = 0) {
  if(!trap.initialized) {
    assert(isDefined(trap.script_parameters), "<dev string:x24>");
    args = strtok(trap.script_parameters, ";");
    assert(args.size >= 4, "<dev string:x46>");
    trap.type = args[0];
    trap.length = int(args[1]);
    trap.width = int(args[2]);
    trap.height = int(args[3]);
    trap.teleport = 1;

    if(args.size > 4) {
      trap.teleport = int(args[4]);
    }

    trap.damage = 50;
    trap.tickrate = 1;
    trap.var_ea744db4b002b1e4 = 0;

    if(args.size > 5) {
      trap.damage = int(args[5]);
    }

    if(args.size > 6) {
      trap.tickrate = int(args[6]);
    }

    if(args.size > 7) {
      trap.var_ea744db4b002b1e4 = int(args[7]);
    }

    trap.initialized = 1;
  }

  if(page) {
    level.ztron.var_374a93870b654657[level.ztron.var_374a93870b654657.size] = trap;
    return;
  }

  function_c5044f1eb51e8c52(trap);
}

function function_c5044f1eb51e8c52(trap, var_d8cb42de70d3ce43 = 0, modelname) {
  if(isDefined(modelname)) {
    var_a9b34a673af485b0 = utility::spawn_model(modelname, trap.origin, trap.angles);

    if(isDefined(var_a9b34a673af485b0)) {
      var_a9b34a673af485b0.targetname = "hazard";
      var_a9b34a673af485b0.var_2195964c8e7ab55e = "killbox";
    }

    trap.script_model = var_a9b34a673af485b0;
  }

  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  trap thread function_462ce48069da165f();
  return trap;
}

function private function_462ce48069da165f() {
  self notify(#"hash_8ee990b4b573c4ab");
  self endon(#"hash_8ee990b4b573c4ab");
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  thread function_d1ba6c9514a77801();
  wait randomfloatrange(0.1, 3);

  while(true) {
    if(self.var_ea744db4b002b1e4) {
      self.trigger = spawn("trigger_radius", self.origin, 0, self.length, self.height);
      self.trigger.owner = self;
    } else {
      self.trigger = spawn("trigger_box", self.origin, 0, (self.length, self.width, self.height), (self.length, self.width, self.height) + (1, 1, 1));
      self.trigger.owner = self;
    }

    if(!isDefined(self.trigger)) {
      wait 0.2;
      continue;
    }

    level thread function_baa28cbf09701b35(self.trigger);

    self.trigger thread function_2938bb5b2afce33(self);
    wait 1;

    if(isDefined(self.trigger)) {
      self.trigger triggerenable();

      while(isDefined(self.trigger)) {
        wait 0.25;
      }
    }
  }
}

function private function_2938bb5b2afce33(trap) {
  self notify(#"hash_84fc2f49a887f7d2");
  self endon(#"hash_84fc2f49a887f7d2");
  level endon(#"ztron_game_is_over");
  self endon(#"death", #"destroy_hazard", #"hash_5dc5b7f198cd1bec");
  tickrate = (trap.tickrate ?? 1) * 1000;

  while(true) {
    self waittill(#"trigger", guy);

    if(!isDefined(guy)) {
      continue;
    }

    if(guy.var_3729e99427f12e73 || guy.ztron.boss || player::isinlaststand(guy)) {
      continue;
    }

    if(!isalive(guy)) {
      continue;
    }

    if(!isDefined(guy.var_853f69efe60b3a4b)) {
      guy.var_853f69efe60b3a4b = 0;
    }

    time = gettime();

    if(guy.var_853f69efe60b3a4b > gettime()) {
      continue;
    }

    guy.var_853f69efe60b3a4b = time + tickrate;

    if(isPlayer(guy)) {
      guy dodamage((trap.damage ?? guy.health) + 100, guy.origin, self);
      guy playRumbleOnEntity("damage_light");
    } else {
      guy thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(0.1, undefined, undefined, 0);
    }

    level notify(#"hash_46fa6c5088941b95", guy);

    if(isPlayer(guy) && trap.arena && trap.teleport && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1 && isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
      currentarena = level.ztron.arenas[level.ztron.currentarena];
      spot = currentarena namespace_e8cf454f51a4286b::function_8c2aa5e7037af31c(guy.origin);
      guy setOrigin(spot.origin);
    }
  }
}

function private function_d1ba6c9514a77801() {
  self notify(#"hash_4795f949515077c5");
  self endon(#"hash_4795f949515077c5");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard", var_519fe186b9fcc5ca);

  if(self.var_d8cb42de70d3ce43 && var_519fe186b9fcc5ca) {
    arrayremove(level.ztron.var_374a93870b654657, self);
    namespace_9b1aa3bb57fcf203::debugmsg("Deleting killbox trap permenently at:" + self.origin);
  }

  waitframe();

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.script_model)) {
    self.script_model delete();
  }
}

function private function_b8b4b831e529185b() {
  self notify(#"hash_19031461f275ae1f");
  self endon(#"hash_19031461f275ae1f");
  level endon(#"ztron_game_is_over");

  while(true) {
    wait 0.5;

    foreach(trap in level.ztron.var_374a93870b654657) {
      time = gettime();

      if(time < trap.var_941a66dc0dd02b70) {
        continue;
      }

      trap.var_941a66dc0dd02b70 = time + 2000 + randomint(600);

      if(!trap.active) {
        activate = 0;

        if(isDefined(trap.var_d397df760bd4d677)) {
          distsq = distancesquared(trap.origin, trap.var_d397df760bd4d677.origin);

          if(distsq < squared(3200)) {
            activate = 1;
          }
        }

        if(!activate) {
          trap.var_d397df760bd4d677 = namespace_52aba2f352ef9408::function_5daccb5b5c655ae5(trap.origin, 3200);

          if(isDefined(trap.var_d397df760bd4d677)) {
            activate = 1;
          } else {
            trap.var_d397df760bd4d677 = namespace_52aba2f352ef9408::function_5659cc5e67df6dfe(trap.origin, 1200);

            if(isDefined(trap.var_d397df760bd4d677)) {
              activate = 1;
            }
          }
        }

        if(activate) {
          function_c5044f1eb51e8c52(trap, 1);
          trap.var_941a66dc0dd02b70 += 5000;
          namespace_9b1aa3bb57fcf203::debugmsg("Paging IN killbox trap at:" + trap.origin);
        }

        continue;
      }

      trap.var_d397df760bd4d677 = namespace_52aba2f352ef9408::function_3b544615f0db8722(trap.origin, 3600);
      var_519fe186b9fcc5ca = 0;

      if(!isDefined(trap.var_d397df760bd4d677)) {
        trap notify(#"destroy_hazard", var_519fe186b9fcc5ca);
        namespace_9b1aa3bb57fcf203::debugmsg("Paging out killbox trap at:" + trap.origin);
      }
    }
  }
}

function private function_baa28cbf09701b35(trigger) {
  level endon(#"ztron_game_is_over");

  while(isDefined(trigger)) {
    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      drawtrigger(trigger, (1, 0, 0), 0, 0, 0, (1, 0, 0));
    }

    waitframe();
  }
}

# /