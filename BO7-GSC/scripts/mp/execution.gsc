/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\execution.gsc
**************************************/

#using script_1ade2fa7cae9593d;
#using script_49e4a4c208f44b76;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\operator;

#namespace execution;

function function_bd166e6835c721ac() {
  if(!isDefined(self)) {
    return false;
  }

  if(isbot(self) && getdvarint(@ "hash_eb038ca43332e718", 0) == 0) {
    return false;
  }

  if(game_utility::function_6131f69cfe56ed90() && getdvarint(@ "hash_e170c3b7844c2efa", 0) == 0) {
    return false;
  }

  if(istestclient(self)) {
    return false;
  }

  return true;
}

function _giveexecution(ref, isfirstperson) {
  if(!function_bd166e6835c721ac()) {
    return;
  }

  if(getdvarint(@ "scr_loadout_validate_banned_items", 0) && loot::function_72263d7f509cd8cd(ref)) {
    ref = operator::function_db4f41253b282a4f(self.operatorcustomization.operatorref);
  }

  if(function_4b1ae19a1c251bb8()) {
    var_63f1729d301557ab = tolower(getDvar(@ "hash_88ba4ca6e5ff9d5a", ""));

    if(isDefined(level.execution.table[var_63f1729d301557ab])) {
      ref = var_63f1729d301557ab;
    }
  }

  _clearexecution(istrue(isfirstperson));
  propweapon = execution_getpropweaponbyref(ref);

  if(ref == "execution_062" && self.operatorcustomization.operatorref == "inarius_western") {
    propweapon = level.execution.table[ref].propweapon2;
  }

  execution = execution_getexecutionbyref(ref);
  assert(isDefined(execution), "<dev string:x24>" + ref);

  if(!isDefined(execution)) {
    return;
  }

  if(isDefined(propweapon)) {
    self giveweapon(propweapon);
    self giveexecution(execution, propweapon, istrue(isfirstperson));
  } else {
    self giveexecution(execution, undefined, istrue(isfirstperson));
  }

  if(function_fc73d92eb94859e4(ref)) {
    function_548c36db0493a04b();
  }

  self.executionref = ref;
  thread execution_monitor();
}

function function_dd3185c009bb4693(ref) {
  if(!getcodegate(#"hash_b3234e430cca2430")) {
    return;
  }

  if(!function_bd166e6835c721ac()) {
    return;
  }

  execution = execution_getexecutionbyref(ref);

  if(!isDefined(execution)) {
    return;
  }

  self clearexecution(0, 1);
  propweapon = execution_getpropweaponbyref(ref);

  if(isDefined(propweapon)) {
    self giveweapon(propweapon);
    self giveexecution(execution, propweapon, 0, 1);
    return;
  }

  self giveexecution(execution, undefined, 0, 1);
}

function _clearexecution(isfirstperson) {
  if(isDefined(self.executionref)) {
    self clearexecution(istrue(isfirstperson));
    propweapon = execution_getpropweaponbyref(self.executionref);

    if(self.executionref == "execution_062" && self.operatorcustomization.operatorref == "inarius_western") {
      propweapon = "iw9_execution_spear_wings";
    }

    if(isDefined(propweapon) && self hasweapon(propweapon)) {
      self takeweapon(propweapon);
    }

    self.executionref = undefined;
  }
}

function hasexecution() {
  return isDefined(self.executionref);
}

function execution_monitor() {
  self notify(#"hash_62ede58842ce865b");
  self endon(#"hash_62ede58842ce865b");

  if(!self.executionref) {
    assertmsg("<dev string:x41>");
  }

  while(true) {
    self waittill(#"execution_begin", victiment);

    if(isDefined(victiment) && (isPlayer(victiment) || isagent(victiment))) {
      victiment notify(#"execution_begin_victim");
    }

    if(!self.executionref) {
      assertmsg("<dev string:xa1>");
      continue;
    }

    var_b99fe4cce1a18e33 = self function_eac092bc49b2be4d();

    if(utility::issharedfuncdefined(#"execution", hashcat(#"hash_4d1bbe3897b62769", self.executionref))) {
      thread[[utility::getsharedfunc(#"execution", hashcat(#"hash_4d1bbe3897b62769", self.executionref))]](self, victiment, var_b99fe4cce1a18e33);
    }

    if(!var_b99fe4cce1a18e33 && isDefined(self.suit)) {
      thread function_6e5a4f416887179c(victiment);
      aliasstring = "mus_" + self.suit + "_" + self.executionref;

      if(soundexists(aliasstring)) {
        self playlocalsound(aliasstring);
        victiment playlocalsound(aliasstring);
      }
    }

    if(isDefined(victiment)) {
      if(victiment.basearchetype == "zombie_base") {
        victiment setentitysoundcontext("gender", "zombie");
      }
    }

    wait 2;
  }
}

function function_6e5a4f416887179c(victiment) {
  self endon(#"death_or_disconnect");
  self endon(#"execution_stopped");
  victiment endon(#"disconnect");
  var_c12e9b965d44673c = victiment getstance();

  switch (self.executionref) {
    case #"hash_272e44a6335fe57":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 1.2;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce04", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 1.2;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce04", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 1.6;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce06", self);
            break;
          } else {
            wait 2;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce05", self);
            break;
          }
        default:
          break;
      }

      break;
    case #"hash_982264d83dbf6f8d":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 1.2;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce04", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 1.2;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce04", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 1.6;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce06", self);
            break;
          } else {
            wait 2;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce05", self);
            break;
          }
        default:
          break;
      }

      break;
    case #"hash_a12a71571e6da63":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 2.9;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce12", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 2.9;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce12", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 1.5;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce11", self);
            break;
          } else {
            wait 1.6;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce10", self);
            break;
          }
        default:
          break;
      }

      break;
    case #"hash_84b68933c178cd09":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 2.9;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce12", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 2.9;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce12", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 1.5;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce11", self);
            break;
          } else {
            wait 1.6;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce10", self);
            break;
          }
        default:
          break;
      }

      break;
    case #"hash_108f7f3680e4cb4a":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 2.3;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce03", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 2.3;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce03", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 0.2;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce02", self);
            break;
          } else {
            wait 2.5;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce01", self);
            break;
          }
        default:
          break;
      }

      break;
    case #"hash_35045a42d684bc52":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 2.3;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce03", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 2.3;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce03", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 0.2;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce02", self);
            break;
          } else {
            wait 2.5;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce01", self);
            break;
          }
        default:
          break;
      }

      break;
    case #"hash_279ef6d5b4d7862a":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 1.7;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce15", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 1.7;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce15", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 1;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce14", self);
            break;
          } else {
            wait 1.5;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce13", self);
            break;
          }
        default:
          break;
      }

      break;
    case #"hash_17f631e350a58072":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 1.7;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce15", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 1.7;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce15", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 1;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce14", self);
            break;
          } else {
            wait 1.5;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce13", self);
            break;
          }
        default:
          break;
      }

      break;
    case #"hash_8d44865c9e264f78":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 2.9;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce07", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 2.9;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce07", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 1.3;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce09", self);
            break;
          } else {
            wait 2.8;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce08", self);
            break;
          }
        default:
          break;
      }

      break;
    case #"hash_f4ad44ebf245e754":
      switch (var_c12e9b965d44673c) {
        case #"hash_c6775c88e38f7803":
          wait 2.9;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce07", self);
          break;
        case #"hash_3fed0cbd303639eb":
          wait 2.9;
          self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce07", self);
          break;
        case #"hash_d91940431ed7c605":
          if(victiment.inlaststand) {
            wait 1.3;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce09", self);
            break;
          } else {
            wait 2.8;
            self playsoundtoplayer("dx_mp_mpce_cste_ctrd_ce08", self);
            break;
          }
        default:
          break;
      }

      break;
    default:
      break;
  }
}

function validate(executionref) {
  return isDefined(execution_getexecutionbyref(executionref));
}

function execution_init() {
  assert(!isDefined(level.execution), "<dev string:xfe>");
  level.execution = spawnStruct();
  level.enableexecutionattackfunc = &enableexecutionattackwrapper;
  level.disableexecutionattackfunc = &disableexecutionattackwrapper;
  level.enableexecutionvictimfunc = &enableexecutionvictimwrapper;
  level.disableexecutionvictimfunc = &disableexecutionvictimwrapper;
  level.var_b25384e76c9c75c8 = &function_c868132e8ec37368;
  level.var_a12d26bb8ce6fde1 = &function_9988583b72e33c15;
  execution_loadtable();

  if(utility::issharedfuncdefined(#"execution", #"init")) {
    [[utility::getsharedfunc(#"execution", #"init")]]();
  }

  utility::registersharedfunc(#"execution", #"validate", &validate);
  function_8c58105ebe991e34();
}

function enableexecutionattackwrapper() {
  self enableexecutionattack();
}

function disableexecutionattackwrapper() {
  self disableexecutionattack();
}

function enableexecutionvictimwrapper() {
  self enableexecutionvictim();
}

function disableexecutionvictimwrapper() {
  self disableexecutionvictim();
}

function execution_loadtable() {
  level.execution.table = [];

  var_3b1e38a36a1711fc = [];

  foreach(executionref in operator::function_17165c3055f66282()) {
    struct = spawnStruct();
    struct.ref = executionref;
    id = operator::function_dc3356e535601e05(executionref);
    assert(isDefined(id), "<dev string:x128>" + executionref + "<dev string:x13e>");
    struct.id = int(id);
    execution = operator::function_843ab3d2e4282f00(executionref);
    assert(execution, "<dev string:x128>" + executionref + "<dev string:x14b>");

    if(execution != "none") {
      struct.execution = execution;
    }

    propweapon = operator::function_4bd4a8df3ca7ae0c(executionref);
    assert(propweapon, "<dev string:x128>" + executionref + "<dev string:x15f>");

    if(propweapon != "none") {
      struct.propweapon = makeweapon(propweapon);

      if(execution == "execution_062") {
        struct.propweapon2 = "iw9_execution_spear_wings";
      }

      if(isnullweapon(struct.propweapon)) {
        var_3b1e38a36a1711fc[executionref] = propweapon;

        continue;
      }
    }

    level.execution.table[executionref] = struct;
  }

  if(var_3b1e38a36a1711fc.size) {
    foreach(ref, prop in var_3b1e38a36a1711fc) {
      println("<dev string:x128>" + ref + "<dev string:x175>" + prop + "<dev string:x198>");
    }

    assert(0, "<dev string:x1de>");
  }
}

function execution_getexecutionbyref(ref) {
  assert(isDefined(level.execution), "<dev string:x23f>");
  struct = level.execution.table[ref];

  if(isDefined(struct)) {
    return struct.execution;
  }
}

function execution_getpropweaponbyref(ref) {
  assert(isDefined(level.execution), "<dev string:x279>");
  struct = level.execution.table[ref];

  if(isDefined(struct)) {
    return struct.propweapon;
  }
}

function execution_getrefbyplayer(player) {
  return player.executionref;
}

function execution_getidbyref(ref) {
  execution = execution_getexecutionbyref(ref);
  var_8ed336677c578da8 = function_43b5ed5a14a56573(#"execution", execution);
  return var_8ed336677c578da8 ?? 0;
}

function function_fc73d92eb94859e4(ref) {
  assert(isDefined(level.execution), "<dev string:x2b4>");
  struct = level.execution.table[ref];
  return istrue(struct.petenabled);
}

function function_548c36db0493a04b() {
  val::set("pet_execution", "hide_operator_backpack", 1);
}

function function_883b362fffe1de4f(params) {
  val::set("ladderExecution", "execution_attack", 0);
  val::set("ladderExecution", "execution_victim", 0);
}

function function_b003bfce85514f07(params) {
  val::reset_all("ladderExecution");
}

function playerspawned(params) {
  val::reset_all("ladderExecution");

  if(self.var_fcf137529bcd2d49) {
    function_b3f47f15e5b37586();
  }
}

function function_74d200e78e2d431f(params) {
  if(!utility::isusingremote()) {
    self enablephysicaldepthoffieldscripting();
    self setphysicaldepthoffield(2.5, 60, 20, 20);
    self.var_fcf137529bcd2d49 = 1;
  }
}

function private function_b3f47f15e5b37586() {
  self disablephysicaldepthoffieldscripting();
}

function function_e164d947deb2d497(params) {
  if(!utility::isusingremote()) {
    if(self.var_fcf137529bcd2d49) {
      function_b3f47f15e5b37586();
    }
  }
}

function is_in_takedown() {
  return self isinexecutionvictim() || self isinexecutionattack();
}

function private function_8c58105ebe991e34() {
  if(isDefined(level.gametypebundle.var_2d57af29966e276d)) {
    assert(validate(level.gametypebundle.var_2d57af29966e276d), "<dev string:x2e7>");
  }
}