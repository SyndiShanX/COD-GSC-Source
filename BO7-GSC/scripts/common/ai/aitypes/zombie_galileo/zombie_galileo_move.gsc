/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_move.gsc
****************************************************************************/

#using scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_audio.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_e47379e1ff874e96;

function function_d0eff41dd77b3b53() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
}

function function_829b97c27861c06b() {
  self.var_c5f6992b5d40a78b = 0;
  self.var_d13e57c7020728a4 = getanimspeedthreshold(self, "run");
  self.var_a2bfaf6f714e382e = getanimspeedthreshold(self, "run_fast");
  self.var_ce703f62d02cf998 = 0;
  self function_6e8526b0ec373745(0.01);

  thread function_c2e1dfbc38e5ab76();
}

function private on_move_speed_changed(params) {
  function_47e5471e1c7bfde5();
}

function function_47e5471e1c7bfde5() {
  if(self._blackboard.movetype == "run") {
    var_d13e57c7020728a4 = self.var_d13e57c7020728a4 ?? getanimspeedthreshold(self, "run");
    var_a2bfaf6f714e382e = self.var_a2bfaf6f714e382e ?? getanimspeedthreshold(self, "run_fast");
    var_ce703f62d02cf998 = self.var_ce703f62d02cf998 ?? 0;

    if(isdvardefined(@ "hash_5821ef02f1466039")) {
      var_ce703f62d02cf998 = getdvarfloat(@ "hash_5821ef02f1466039");
    }

    run_speed = lerp(var_d13e57c7020728a4, var_a2bfaf6f714e382e, var_ce703f62d02cf998, 1);
    self aisetdesiredspeed(run_speed);
    self aisettargetspeed(run_speed);
  }
}

function function_fd99272b36c06f23(taskid, params) {
  if(getdvarfloat(@ "hash_34d4da870a58855f", 0) > 0) {
    return anim.success;
  }

  if(self getaiblackboarddynamic("in_turning") == 1) {
    return anim.success;
  }

  if(self getaiblackboarddynamic("in_exit") == 1) {
    return anim.success;
  }

  if(self getaiblackboarddynamic("pause_patrol")) {
    return anim.success;
  }

  if(self.var_f536fc5bbc0843c4) {
    goal_pos = self.var_f536fc5bbc0843c4.origin;

    if(!function_d2f1531271073998(goal_pos)) {
      zombie_utils::function_578a4940ca2d03d0(goal_pos);
      return anim.running;
    }
  }

  function_5c5c88218e115c1();
  return anim.running;
}

function function_1f7b1a6a8d9e7c89(taskid) {
  self.var_532281f137d49f48 = 1;
  utility::function_7c10ea82c1e305b8("scan_vfx", "patrol");
  namespace_dc7a7cf054decf5b::function_a1facf180db60d06("dx_zm_agal_aiga_gali_agptrl");
  self notify(#"hash_cb236691c270877e");

  if(!self.var_14dd45c5700cf4b3) {
    return anim.failure;
  }

  self.var_f536fc5bbc0843c4 = self.var_14dd45c5700cf4b3;

  if(!self isposreachable(self.var_f536fc5bbc0843c4.origin)) {
    function_5c5c88218e115c1();
  }

  if(!self.var_f536fc5bbc0843c4) {
    return anim.failure;
  }

  thread function_4b4772b42a1bcad5();

  return anim.success;
}

function function_f07d1cd91dbc35f8(taskid) {
  self.var_532281f137d49f48 = 0;
  self notify(#"hash_34fce13e7f63226b");
  self.var_f536fc5bbc0843c4 = undefined;
  return anim.success;
}

function private function_d2f1531271073998(goal_pos) {
  dist_sq = distancesquared(goal_pos, self.origin);

  if(dist_sq > 2500) {
    return false;
  }

  return true;
}

function private function_5c5c88218e115c1() {
  var_9ee3264244f4875e = function_ecc995e816e9340c();

  if(!isvector(var_9ee3264244f4875e.origin) || !self isposreachable(var_9ee3264244f4875e.origin)) {
    function_66d52ce9089bde17();
    var_9ee3264244f4875e = function_ecc995e816e9340c();

    if(!isvector(var_9ee3264244f4875e.origin) || !self isposreachable(var_9ee3264244f4875e.origin)) {
      function_66d52ce9089bde17();
      var_9ee3264244f4875e = utility::callsharedfunc(#"zombie_galileo", #"hash_3e9d23e9e22b6d6d");

      if(!isvector(var_9ee3264244f4875e.origin) || !self isposreachable(var_9ee3264244f4875e.origin)) {
        return;
      }
    }
  }

  self.var_14dd45c5700cf4b3 = var_9ee3264244f4875e;
  self.var_f536fc5bbc0843c4 = self.var_14dd45c5700cf4b3;
}

function private function_ecc995e816e9340c() {
  if(self.var_c5f6992b5d40a78b) {
    return self.var_14dd45c5700cf4b3.prev;
  }

  return self.var_14dd45c5700cf4b3.next;
}

function function_66d52ce9089bde17() {
  self.var_c5f6992b5d40a78b = !self.var_c5f6992b5d40a78b;
}

function private function_c2e1dfbc38e5ab76() {
  self notify(#"hash_ee0a628b845f3202");
  self endon(#"hash_ee0a628b845f3202");
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_adfbed3031259b7f", 0)) {
      for(var_5a6abddbc60299d2 = level.var_bed4316dd7b5674c; var_5a6abddbc60299d2.next && !var_5a6abddbc60299d2.next.var_22393bb0b1ab40c0; var_5a6abddbc60299d2 = var_5a6abddbc60299d2.next) {
        sphere(var_5a6abddbc60299d2.origin, 10, (0, 1, 0));
      }

      sphere(var_5a6abddbc60299d2.origin, 10, (0, 1, 0));

      if(isDefined(self.var_f536fc5bbc0843c4.origin)) {
        sphere(self.var_f536fc5bbc0843c4.origin, 10, (1, 1, 0));
      }
    }

    waitframe();
  }
}

function private function_4b4772b42a1bcad5() {
  self notify(#"hash_73cd52e85be7aa43");
  self endon(#"hash_73cd52e85be7aa43");
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_ae68d581d272ead5", 0) && self.var_532281f137d49f48) {
      var_d9318d5180092788 = self gettagorigin("<dev string:x24>");
      var_1a19a628fb40b523 = anglesToForward(self gettagangles("<dev string:x24>"));
      var_619ba3ed87436aba = 900;
      var_244e33c25ff537e5 = 45;
      utility::draw_cone(var_d9318d5180092788, var_1a19a628fb40b523, var_619ba3ed87436aba, var_244e33c25ff537e5, (1, 1, 0));
    }

    waitframe();
  }
}

# /