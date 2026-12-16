/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4cc8a0ecc1f50901.gsc
**********************************************/

#using script_1243911b5893214a;
#using script_14f857806c1ea0cc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_22800c62e91a8956;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\status_effects\effect_wound.gsc;
#using script_6a71daf1a601e6f5;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_e0806d607cc39181;

function function_c0467b6eefab8cac() {
  function_5846cffc47a3c2b1();
}

function function_c8c5c952257a1c27() {
  if(!self || !isalive(self)) {
    return;
  }

  var_5da7245bb3f09cd = self.var_4864b6d03c1561ae || self.var_134f3cd53162e193;
  self.var_134f3cd53162e193 = 0;
  self.var_4864b6d03c1561ae = 0;

  if(var_5da7245bb3f09cd) {
    if(namespace_cf4ab51195a21b92::function_9dddd89ce61e2f9e()) {
      thread namespace_cf4ab51195a21b92::function_3d02256c7ca08940();
      return;
    }

    thread function_8cc125a75f0018de();
    return;
  }

  if(asm::asm_getcurrentstatename(self.asmname) == "melee") {
    asm::asm_fireevent(self.asmname, "finish");
    thread function_8cc125a75f0018de();
    return;
  }

  if(!utility::ent_flag("in_melee")) {
    return;
  }

  thread namespace_cf4ab51195a21b92::function_3d02256c7ca08940();
  self notify(#"bmeleeended");
}

function private function_8cc125a75f0018de() {
  self endon(#"death");
  self endon(#"bmeleestarted");
  self endon(#"bmeleeended");
  wait 0.05;
  self notify(#"bmeleeended");
}

function function_6546aa1a41debe5d(target) {
  self._blackboard.meleerequestedtarget = target;
  self.var_134f3cd53162e193 = 1;
  self.var_4864b6d03c1561ae = 1;
  self notify(#"bmeleestarted");
}

function function_95d16a705b79a8f2() {
  zombie_melee::function_81d434ad7966b6f4();
  namespace_8cc45f6ac3dbf4a3::function_d5c5dea62200a953(&function_817da043deac86e5, &function_780e0f4dc5685cf1);
  self.var_134f3cd53162e193 = 0;
  self.var_4864b6d03c1561ae = 0;
  self.var_d4a397a6f6cddafa = &function_d4a397a6f6cddafa;
  thread function_5db0b76b4fe4a1e2();
  thread namespace_cf4ab51195a21b92::function_c3b15f481cd323a2();
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_ecc1ca5bc80bcda1 = settings.var_cd16a488c414a101 ?? 135;
  self.var_6389ca76ac956d7a = settings.var_c139debce075dbad ?? 75;
  self.var_1881f6727150f0e = settings.var_60043d6e8b16952e ?? 250;
  self.var_475c5b4df366ea5a = settings.var_c05b6a018b82e353 ?? 300;
  self.var_a305521e7e004435 = settings.var_3576040cebf866fa ?? 50;
  self.var_a3283c1e7e265b8b = settings.var_3599ee0cec20b150 ?? 300;
  self.var_3f0810cdb0e34ad0 = settings.var_f467bfe79eb665dd ?? 70;
  self.var_de85947f362f2b53 = settings.var_742d79861442ab7 ?? -50;
  self.var_284aa7d2bb148cc9 = settings.var_fdeab613d8893ae5 ?? -100;
  self.var_c38d944ff7238246 = settings.var_4c628a5b8161049e ?? 30;
  self.var_2fd79266eae38cff = settings.var_43094cab58c0a23b ?? 60;
  self.var_7969488c0020134a = settings.var_89fc49451f25576c ?? 60;
  self.var_e327b93e85af24d4 = settings.var_b74c87e61949d496 ?? 80;
  self.var_546839a856fbe33 = settings.var_b2ceac0c54f2356b ?? 75;
  self.var_9e1d198f65ea9898 = settings.var_50d45afa65520ccc ?? 120;
  self.var_cd34501b9b0e03c0 = settings.var_13748cc3997d74f5 ?? 40;
  self.var_c075c17e61e89d11 = settings.var_c29e36510439b129 ?? 900;
  self.var_d6d95acdbe6c1fa = getdvarfloat(@ "hash_56a6bc97f539fbe8", settings.var_419ec1b90d51564d ?? 700);
  self.var_eab9066091746d47 = settings.var_885d55d2e6024e69 ?? 30;
  self.var_e373481056539b44 = settings.var_121a301578817757 ?? 1;
  self.var_4f2833046281a2d9 = settings.var_e09c7ff9b43e0c43 ?? 1;
  self.var_49e395d9f821d573 = settings.var_39152975e3f19b53 ?? 1.1;
  self.var_ae22e5523001949d = settings.var_dd436ba3b9143d01 ?? 1;
  self.var_ac0b797946a08d27 = settings.wounddamage ?? 10;
  self.var_4b131dc2eec798c5 = settings.var_9ba66c4bd3c676b1 ?? 1;
  self.var_25bf1f97a9ca8876 = settings.woundduration ?? 5;
  self.var_28dd3af3b67f0919 = settings.var_5164dd88e96d2b7d ?? 20;
  self.var_1bfbf56165b3d3f3 = settings.var_665d6700a6efc4c1 ?? 2;
  self.var_19d23b587480f619 = settings.var_35c67171e96fa06d ?? 5;
  self.var_a8c9214fee6d48ce = settings.woundgraceperiod ?? 5;
  self.var_e7e36bca52b6602f = settings.var_6be3c5a4cf98c430 ?? undefined;
  self.var_38605a6a51a0e7c5 = settings.var_45f762aebce39b2d;
  self.var_4ff645172da59d13 = settings.var_e8ef78e96202f178 ?? 75;
  self.var_ee4c1a018b366df1 = settings.var_7b22009bf6322c54 ?? 80;
  self.var_b93b02e9436e7e05 = settings.var_30b281608e07b391 ?? 40;
  self.var_30335b93e26d53ed = 0;
  self.var_210b5649338b900b = [];
}

function private function_ad0588cc03859a52() {
  return namespace_cd8bbe65e9117660::function_4a4306933ef021b1() >= 1;
}

function private function_817da043deac86e5() {
  return self.var_134f3cd53162e193;
}

function private function_780e0f4dc5685cf1() {
  self.var_134f3cd53162e193 = 0;

  if(zombie_stun::is_stunned()) {
    thread utility::delay_notify(0.05, "bmeleeended", "death");
    return;
  }

  namespace_cf4ab51195a21b92::function_2ebcc6123b939f5();
}

function function_3961147a8f0eb045(taskid, params) {
  assert(isalive(self) && isai(self));

  if(!isalive(self) || !isai(self)) {
    return anim.failure;
  }

  if(zombie_stun::is_stunned()) {
    return anim.failure;
  }

  if(asm::asm_getcurrentstatename(self.asmname) == "melee") {
    return anim.running;
  }

  if(namespace_cf4ab51195a21b92::function_9dddd89ce61e2f9e()) {
    return anim.running;
  }

  if(!getdvarint(@ "hash_771be64f7ec51756", self.var_e373481056539b44)) {
    return anim.failure;
  }

  if(!isDefined(self.enemy)) {
    return anim.failure;
  }

  targets = self function_f017e352a29a57a1(self.origin, 2000, 1);

  foreach(target in targets) {
    if(function_57e187248ca7b774(target)) {
      return anim.success;
    }
  }

  return anim.failure;
}

function function_649a2398227bfc1(target) {
  target_pos = target.origin;
  var_10af5caef4131d38 = getdvarfloat(@ "hash_57c7451780d7edc", self.var_1881f6727150f0e);

  if(function_ad0588cc03859a52()) {
    var_10af5caef4131d38 *= 1.2;
  }

  var_df9adb69b75ff5f3 = target getvelocity();
  var_65d1ff2692ab8da9 = vectordot2(vectornormalize2(self.origin - target_pos), var_df9adb69b75ff5f3, 0);

  if(var_65d1ff2692ab8da9 > 0) {
    var_1b14aff980318e73 = getdvarfloat(@ "hash_2d5982e14fc4fca0", self.var_475c5b4df366ea5a);
    var_10af5caef4131d38 += clamp(math::remap(var_65d1ff2692ab8da9, getdvarfloat(@ "hash_d5e673aa7331c14f", self.var_a305521e7e004435), getdvarfloat(@ "hash_d5c361aa730b5201", self.var_a3283c1e7e265b8b), 0, var_1b14aff980318e73), 0, var_1b14aff980318e73);
  } else if(var_65d1ff2692ab8da9 < 0) {
    var_49909667ac573dfd = getdvarfloat(@ "hash_74283e9ada4b7cd2", self.var_3f0810cdb0e34ad0);
    var_10af5caef4131d38 -= clamp(math::remap(var_65d1ff2692ab8da9, getdvarfloat(@ "hash_9b18c96207b0ba45", self.var_de85947f362f2b53), getdvarfloat(@ "hash_ee245f51f6a08777", self.var_284aa7d2bb148cc9), 0, var_49909667ac573dfd), 0, var_49909667ac573dfd);
  }

  return var_10af5caef4131d38;
}

function private function_57e187248ca7b774(target) {
  if(zombie_stun::is_stunned()) {
    return false;
  }

  if(self getaiblackboarddynamic("in_turning") == 1) {
    return true;
  }

  if(self getaiblackboarddynamic("in_exit") == 1) {
    return true;
  }

  target_pos = target.origin;
  var_e3f120a17ad1ce1f = utility::getyawtospot(target_pos);

  if(function_c5eda8323189175a()) {
    print3d(target_pos + (0, 0, 130), "<dev string:x24>" + var_e3f120a17ad1ce1f, (1, 0.2, 0));
  }

  var_ecc1ca5bc80bcda1 = getdvarfloat(@ "hash_bc18d6b2ea79b91f", self.var_ecc1ca5bc80bcda1);

  if(abs(var_e3f120a17ad1ce1f) > getdvarfloat(@ "hash_469e1b1047edec50", self.var_6389ca76ac956d7a) && var_e3f120a17ad1ce1f > var_ecc1ca5bc80bcda1 * -1 && var_e3f120a17ad1ce1f < var_ecc1ca5bc80bcda1) {
    return false;
  }

  dist = distance(target_pos, self.origin);

  if(function_c5eda8323189175a()) {
    print3d(target_pos + (0, 0, 100), "<dev string:x38>" + dist, (1, 0.2, 0));
  }

  var_df9adb69b75ff5f3 = target getvelocity();
  var_65d1ff2692ab8da9 = vectordot2(vectornormalize2(self.origin - target_pos), var_df9adb69b75ff5f3, 0);
  var_10af5caef4131d38 = function_649a2398227bfc1(target);

  if(function_c5eda8323189175a()) {
    print3d(target_pos + (0, 0, 200), "<dev string:x4d>" + var_65d1ff2692ab8da9 + "<dev string:x60>" + var_10af5caef4131d38);
  }

  if(dist < var_10af5caef4131d38) {
    if(function_c5eda8323189175a()) {
      print3d(target_pos, "<dev string:x79>" + var_e3f120a17ad1ce1f);
    }

    self._blackboard.meleerequestedtarget = target;
    namespace_b76e7e4c1d057ec1::function_cede8b4d4a5ae444(self._blackboard.meleerequestedtarget);
    self notify(#"bmeleestarted");
    return true;
  }

  return false;
}

function function_d4a397a6f6cddafa(msg, var_efc8748fdbf5d5f8) {
  thread function_a33d2fc313459239();
}

function private function_a33d2fc313459239() {
  self endon(#"bmeleeended");
  self endon(#"death");
  self endon(#"hit_end");
  thread utility::thread_on_notify("hit_end", &function_f192ef1700f83793, self, self, ["bmeleeended"], self);
  var_d353ba6baac2d084 = function_ad0588cc03859a52();

  if(var_d353ba6baac2d084) {
    namespace_cd8bbe65e9117660::function_9ca1d6c21ef9f3ac();
  }

  if(namespace_cf4ab51195a21b92::function_9dddd89ce61e2f9e()) {
    utility::function_7c10ea82c1e305b8("tail_swipe", var_d353ba6baac2d084 ? "empowered" : "base");

    if(var_d353ba6baac2d084 && !self.var_30335b93e26d53ed) {
      self.var_30335b93e26d53ed = 1;
      thread function_1eb6908af93d30df();
    }

    self.var_518db9fe31f5bf3d = undefined;

    while(true) {
      function_49ece4a9a77aca11(self);
      waitframe();
    }
  }

  thread utility::thread_on_notify("hit_end", &function_941200dbe1fd1445, self, self, ["bmeleeended"], self, 1.7);

  if(self.is_moving_melee) {
    var_ed6147e45fbfa983 = var_d353ba6baac2d084 ? "moving_empowered" : "base_moving";
  } else {
    var_ed6147e45fbfa983 = var_d353ba6baac2d084 ? "static_empowered" : "base_static";
  }

  utility::function_7c10ea82c1e305b8("claw_attack", var_ed6147e45fbfa983);

  while(true) {
    function_941200dbe1fd1445(self);
    waitframe();
  }
}

function private function_941200dbe1fd1445(var_e6691189e2b9db57, var_798bd3305621b922 = 1) {
  assert(isDefined(self.melee_range) && isDefined(self.var_6c41e8e873b7594e));
  var_6c41e8e873b7594e = self.var_6c41e8e873b7594e;

  if(self._blackboard.var_606bf8ea1f70975d > 0) {
    var_6c41e8e873b7594e *= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_40372f826703a5e;
  }

  var_d353ba6baac2d084 = function_ad0588cc03859a52();

  if(var_d353ba6baac2d084) {
    var_6c41e8e873b7594e *= var_e6691189e2b9db57.var_4f2833046281a2d9;
  }

  var_c57f35c41a9ab7ee = self.is_moving_melee ? "j_wrist_ri" : "j_wrist_le";
  var_b72e0dcdd6ad7910 = var_e6691189e2b9db57 gettagorigin(var_c57f35c41a9ab7ee, 0, 0, 0);

  if(var_b72e0dcdd6ad7910) {
    var_e6691189e2b9db57 function_6510106c4d7b2934(var_b72e0dcdd6ad7910, var_e6691189e2b9db57.melee_range * var_798bd3305621b922);
  }

  var_840926d75db91652 = function_305f5a4d542ab84b(self, var_b72e0dcdd6ad7910, var_c57f35c41a9ab7ee, var_798bd3305621b922);

  foreach(var_90ec0886f9ccf215 in var_840926d75db91652) {
    if(var_90ec0886f9ccf215 utility::ent_flag("weyward_meleed")) {
      continue;
    }

    var_90ec0886f9ccf215 utility::ent_flag_set("weyward_meleed");
    var_90ec0886f9ccf215 thread utility::ent_flag_clear_delayed("weyward_meleed", 1.6);
    self.var_e93cc47a6f947ce5 = gettime();

    if(isPlayer(var_90ec0886f9ccf215)) {
      var_90ec0886f9ccf215 dodamage(var_6c41e8e873b7594e, self.origin, self, self, "MOD_MELEE");
      var_90ec0886f9ccf215 function_64f1800c957cf63c();
      function_aff9e3318887c1fb(self, var_90ec0886f9ccf215);
      var_e6691189e2b9db57 utility::ent_flag_set("weyward_melee_hit_successful");

      if(var_e6691189e2b9db57.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.melee_shock) {
        var_90ec0886f9ccf215 namespace_9d8e359c3b1041e5::shellshocksharedfunc(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.melee_shock, #"damage", 1);
      }

      if(var_d353ba6baac2d084 && isalive(var_90ec0886f9ccf215)) {
        var_fdcf0e4f05822d02 = var_90ec0886f9ccf215 zombie_perks::has_perk("specialty_quickrevive");
        var_25bf1f97a9ca8876 = var_fdcf0e4f05822d02 ? var_e6691189e2b9db57.var_19d23b587480f619 : var_e6691189e2b9db57.var_25bf1f97a9ca8876;
        var_8957328ce60a91b = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ae98793dbab43ddd;

        if(var_8957328ce60a91b && level.players.size > 1) {
          var_25bf1f97a9ca8876 += var_25bf1f97a9ca8876 * (level.players.size - 1) * var_8957328ce60a91b;
        }

        var_90ec0886f9ccf215 namespace_7cd53dfa8f0a2c1b::wound(var_25bf1f97a9ca8876, var_e6691189e2b9db57.var_28dd3af3b67f0919, var_e6691189e2b9db57.var_1bfbf56165b3d3f3, var_e6691189e2b9db57.var_a8c9214fee6d48ce, var_e6691189e2b9db57.var_ac0b797946a08d27, var_e6691189e2b9db57.var_4b131dc2eec798c5, var_e6691189e2b9db57, var_e6691189e2b9db57, var_e6691189e2b9db57.var_e7e36bca52b6602f);
      }

      continue;
    }

    if(isai(var_90ec0886f9ccf215)) {
      if(var_90ec0886f9ccf215.var_a61c638a37189973 != self) {
        if(var_90ec0886f9ccf215.team === self.team && var_90ec0886f9ccf215.aicategory === "normal") {
          var_90ec0886f9ccf215 zombie_knockdown::function_6fc167d4a3590991(var_b72e0dcdd6ad7910, getdvarfloat(@ "hash_3956540bbdb02031", 500), getdvarfloat(@ "hash_9a0aaa061030244f", 45));
          var_e6691189e2b9db57 utility::ent_flag_set("weyward_melee_hit_successful");
          continue;
        }

        var_90ec0886f9ccf215 dodamage(var_6c41e8e873b7594e * self.var_42ddbc8ee376c279, self.origin, self, self, "MOD_MELEE");
      }
    }
  }

  if(var_e6691189e2b9db57 utility::ent_flag("weyward_melee_hit_successful")) {
    var_e6691189e2b9db57 utility::function_7c10ea82c1e305b8("bite", "hit");
  }
}

function private function_305f5a4d542ab84b(var_e6691189e2b9db57, var_b72e0dcdd6ad7910, var_c57f35c41a9ab7ee, var_798bd3305621b922 = 1) {
  targets = [];
  var_7161e83b4ac30913 = (0, 0, 1);
  var_a0ee35aab06636e2 = var_e6691189e2b9db57 gettagangles(var_c57f35c41a9ab7ee);
  var_58b190a69c45f13c = var_a0ee35aab06636e2[0] + getdvarfloat(@ "hash_4f18306d75d23208", var_e6691189e2b9db57.var_c38d944ff7238246);
  target = var_e6691189e2b9db57._blackboard.meleerequestedtarget;

  if(isDefined(target)) {
    var_d63fcac076d0742a = vectortoangles(target.origin - var_b72e0dcdd6ad7910)[0];
    var_58b190a69c45f13c = math::function_27800ff2fd4867c6(var_58b190a69c45f13c, var_d63fcac076d0742a, getdvarfloat(@ "hash_dcf92e1f353d121", var_e6691189e2b9db57.var_2fd79266eae38cff));
  }

  var_cd336a7908493ee2 = (var_58b190a69c45f13c, (var_e6691189e2b9db57.var_575d70818faf2548 ?? 0) * -1 + var_e6691189e2b9db57.angles[1], var_a0ee35aab06636e2[2]);
  var_1a19a628fb40b523 = anglesToForward(var_cd336a7908493ee2);
  var_1d4601ed154a2d08 = 0;

  if(abs(var_e6691189e2b9db57.var_575d70818faf2548 ?? 0) > getdvarfloat(@ "hash_8c360cb06cb08b8e", var_e6691189e2b9db57.var_e327b93e85af24d4)) {
    var_1d4601ed154a2d08 = getdvarfloat(@ "hash_8c360cb06cb08b8e", var_e6691189e2b9db57.var_e327b93e85af24d4);
  }

  var_619ba3ed87436aba = var_e6691189e2b9db57.melee_range * (var_798bd3305621b922 + var_1d4601ed154a2d08);

  if(var_e6691189e2b9db57 function_ad0588cc03859a52()) {
    var_619ba3ed87436aba *= var_e6691189e2b9db57.var_ae22e5523001949d;
  }

  var_244e33c25ff537e5 = 45;
  potential_targets = getplayersandaiarrayinradius(var_b72e0dcdd6ad7910, var_619ba3ed87436aba);

  foreach(target in potential_targets) {
    if(target == var_e6691189e2b9db57) {
      continue;
    }

    if(isPlayer(target) && target.team == var_e6691189e2b9db57.team) {
      continue;
    }

    if(isPlayer(target) && target issprintsliding()) {
      if(length(target getvelocity()) > 100) {
        continue;
      }

      var_a90b28b5a21329f = 10;

      if(!math::pointvscone(target getcentroid(), var_b72e0dcdd6ad7910, var_1a19a628fb40b523, var_7161e83b4ac30913, var_619ba3ed87436aba, 0, var_a90b28b5a21329f) && !math::pointvscone(target getcentroid() - target getboundshalfsize(), var_b72e0dcdd6ad7910, var_1a19a628fb40b523, var_7161e83b4ac30913, var_619ba3ed87436aba, 0, var_a90b28b5a21329f)) {
        continue;
      }

      var_244e33c25ff537e5 = var_a90b28b5a21329f;
    } else if(!math::pointvscone(target getcentroid(), var_b72e0dcdd6ad7910, var_1a19a628fb40b523, var_7161e83b4ac30913, var_619ba3ed87436aba, 0, var_244e33c25ff537e5) && !math::pointvscone(target getcentroid() + target getboundshalfsize(), var_b72e0dcdd6ad7910, var_1a19a628fb40b523, var_7161e83b4ac30913, var_619ba3ed87436aba, 0, var_244e33c25ff537e5) && !math::pointvscone(target getcentroid() - target getboundshalfsize(), var_b72e0dcdd6ad7910, var_1a19a628fb40b523, var_7161e83b4ac30913, var_619ba3ed87436aba, 0, var_244e33c25ff537e5)) {
      var_c23d3d397bf1b5aa = getdvarfloat(@ "hash_95471f8b67dca65f", distance(var_e6691189e2b9db57.origin, var_b72e0dcdd6ad7910));
      var_50744463b87d00c9 = target getcentroid() - var_e6691189e2b9db57.origin;

      if(vectordot2(var_1a19a628fb40b523, var_50744463b87d00c9) <= 0.2 || !math::segmentvssphere(var_e6691189e2b9db57.origin, var_b72e0dcdd6ad7910, target getcentroid(), var_c23d3d397bf1b5aa)) {
        continue;
      }
    }

    targets[targets.size] = target;

    if(function_c5eda8323189175a()) {
      line(target getcentroid(), var_b72e0dcdd6ad7910, (1, 0, 0));
    }
  }

  if(function_c5eda8323189175a()) {
    utility::draw_cone(var_b72e0dcdd6ad7910, var_1a19a628fb40b523, var_619ba3ed87436aba, var_244e33c25ff537e5);
    line(var_b72e0dcdd6ad7910, var_b72e0dcdd6ad7910 + var_7161e83b4ac30913 * 10);
    line(var_b72e0dcdd6ad7910, var_b72e0dcdd6ad7910 + var_1a19a628fb40b523 * 10, (0.6, 0.7, 0.7));
  }

  return targets;
}

function private function_49ece4a9a77aca11(var_e6691189e2b9db57, var_e8bf4f11723edd0f = 1) {
  var_b677f4c488cb6144 = getdvarfloat(@ "hash_cb4705ea1efc11b5", var_e6691189e2b9db57.var_546839a856fbe33);

  if(self._blackboard.var_606bf8ea1f70975d > 0) {
    var_b677f4c488cb6144 *= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_40372f826703a5e;
  }

  if(function_ad0588cc03859a52()) {
    var_b677f4c488cb6144 += 30;
  }

  var_c550b2fa4b7788d4 = function_b13923f98d48596d(var_e6691189e2b9db57);
  var_1b52b1511cd43807 = var_e6691189e2b9db57 gettagorigin("j_tail_01", 1);
  var_ec16d43906214202 = var_e6691189e2b9db57 gettagorigin("j_tail_11", 1);

  if(var_1b52b1511cd43807 && var_ec16d43906214202) {
    var_2e8089463278873b = getdvarfloat(@ "hash_fe76add00fc1181a", var_e6691189e2b9db57.var_9e1d198f65ea9898) * var_e8bf4f11723edd0f;
    var_3fe40ef73950d17d = 2 * (distancesquared(var_1b52b1511cd43807, var_ec16d43906214202) + squared(var_2e8089463278873b));
    var_e6691189e2b9db57 function_6510106c4d7b2934(var_1b52b1511cd43807, var_3fe40ef73950d17d, 1);
  }

  var_840926d75db91652 = function_fb1061a097e74ed5(self, var_e8bf4f11723edd0f);

  foreach(var_90ec0886f9ccf215 in var_840926d75db91652) {
    if(var_90ec0886f9ccf215 utility::ent_flag("weyward_meleed")) {
      continue;
    }

    var_90ec0886f9ccf215 utility::ent_flag_set("weyward_meleed");
    self.var_210b5649338b900b[self.var_210b5649338b900b.size] = var_90ec0886f9ccf215;
    self.var_e93cc47a6f947ce5 = gettime();

    if(isPlayer(var_90ec0886f9ccf215)) {
      var_90ec0886f9ccf215 dodamage(var_b677f4c488cb6144, self.origin, self, self, "MOD_MELEE");
      var_90ec0886f9ccf215 function_64f1800c957cf63c();
      function_1747377a5337bf9b(self, var_90ec0886f9ccf215);
      var_e6691189e2b9db57 utility::ent_flag_set("weyward_melee_hit_successful");

      if(var_e6691189e2b9db57.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.melee_shock) {
        var_90ec0886f9ccf215 namespace_9d8e359c3b1041e5::shellshocksharedfunc(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.melee_shock, #"damage", 1);
      }

      continue;
    }

    if(isai(var_90ec0886f9ccf215)) {
      if(var_90ec0886f9ccf215.var_a61c638a37189973 != self) {
        if(var_90ec0886f9ccf215.team === self.team && var_90ec0886f9ccf215.aicategory === "normal") {
          var_43e82044249fbc82 = var_e6691189e2b9db57.origin;

          if(var_c550b2fa4b7788d4) {
            var_43e82044249fbc82 = var_90ec0886f9ccf215.origin - var_c550b2fa4b7788d4 * 100;
          }

          var_90ec0886f9ccf215 zombie_knockdown::function_6fc167d4a3590991(var_43e82044249fbc82, getdvarfloat(@ "hash_7c9f91b7849ccad6", 600), getdvarfloat(@ "hash_841bb975bac8137c", 45));
          var_e6691189e2b9db57 utility::ent_flag_set("weyward_melee_hit_successful");
          continue;
        }

        var_90ec0886f9ccf215 dodamage(var_b677f4c488cb6144 * self.var_42ddbc8ee376c279, self.origin, self, self, "MOD_MELEE");
      }
    }
  }

  if(var_e6691189e2b9db57 utility::ent_flag("weyward_melee_hit_successful")) {
    var_e6691189e2b9db57 utility::function_7c10ea82c1e305b8("bite", "hit");
  }
}

function function_6510106c4d7b2934(position, var_2022541f3b37a1, var_9eb4e6b084f63fbe) {
  if(!var_9eb4e6b084f63fbe) {
    radius_squared = squared(var_2022541f3b37a1);
  } else {
    radius_squared = var_2022541f3b37a1;
  }

  foreach(player in level.players) {
    if(!player.placedsentries || !player.placedsentries["remote_turret"]) {
      continue;
    }

    foreach(turret in player.placedsentries["remote_turret"]) {
      if(turret && turret utility::ent_flag("remote_sentry_deployed") && distance2dsquared(position, turret.origin) <= radius_squared) {
        turret notify(#"kill_turret", 1, 1, 0);
      }
    }
  }
}

function private function_b13923f98d48596d(var_e6691189e2b9db57) {
  var_125261386671a142 = var_e6691189e2b9db57 gettagorigin("j_tail_11", 1);

  if(!var_125261386671a142) {
    return;
  }

  var_f83847a2851db1e1 = var_e6691189e2b9db57.var_518db9fe31f5bf3d;
  var_e6691189e2b9db57.var_518db9fe31f5bf3d = var_125261386671a142;

  if(!var_f83847a2851db1e1) {
    return;
  }

  swing = (var_125261386671a142[0] - var_f83847a2851db1e1[0], var_125261386671a142[1] - var_f83847a2851db1e1[1], 0);
  min_dist = getdvarfloat(@ "hash_eb16145454b7d6e7", 1);

  if(lengthsquared(swing) < min_dist * min_dist) {
    return;
  }

  return vectorNormalize(swing);
}

function private function_fb1061a097e74ed5(var_e6691189e2b9db57, var_e8bf4f11723edd0f = 1) {
  targets = [];
  var_1b52b1511cd43807 = var_e6691189e2b9db57 gettagorigin("j_tail_01", 1);
  var_ec16d43906214202 = var_e6691189e2b9db57 gettagorigin("j_tail_11", 1);

  if(!var_1b52b1511cd43807 || !var_ec16d43906214202) {
    return;
  }

  var_e7bb47f6ee2883c7 = getdvarfloat(@ "hash_fe76add00fc1181a", var_e6691189e2b9db57.var_9e1d198f65ea9898) * var_e8bf4f11723edd0f;
  var_d7327690c55160e5 = getdvarfloat(@ "hash_e5d412f6ebe4a6b7", var_e6691189e2b9db57.var_b93b02e9436e7e05);
  midpoint = (var_1b52b1511cd43807 + var_ec16d43906214202) * 0.5;
  var_e7b13538058488e9 = distance(var_1b52b1511cd43807, var_ec16d43906214202) * 0.5 + var_e7bb47f6ee2883c7;
  potential_targets = getplayersandaiarrayinradius(midpoint, var_e7b13538058488e9);

  foreach(target in potential_targets) {
    if(target == var_e6691189e2b9db57) {
      continue;
    }

    if(isPlayer(target) && target.team == var_e6691189e2b9db57.team) {
      continue;
    }

    var_68459296bb01f3f4 = target getcentroid();

    if(!math::segmentvssphere(var_1b52b1511cd43807, var_ec16d43906214202, var_68459296bb01f3f4, var_e7bb47f6ee2883c7)) {
      continue;
    }

    if(isPlayer(target) && !target isonground()) {
      var_cfeafca73684d28b = math::function_2e0e9b10b9c74d9e(var_68459296bb01f3f4, var_1b52b1511cd43807, var_ec16d43906214202);

      if(var_68459296bb01f3f4[2] - var_cfeafca73684d28b[2] > var_d7327690c55160e5) {
        continue;
      }
    }

    targets[targets.size] = target;

    if(function_c5eda8323189175a()) {
      line(target getcentroid(), midpoint, (0.8, 0, 1));
    }
  }

  if(function_c5eda8323189175a()) {
    line(var_1b52b1511cd43807, var_ec16d43906214202, (1, 0, 0));
    sphere(var_1b52b1511cd43807, var_e7bb47f6ee2883c7, (0.8, 0, 1));
    sphere(var_ec16d43906214202, var_e7bb47f6ee2883c7, (0.8, 0, 1));
    sphere(midpoint, 10, (1, 0, 0));
  }

  return targets;
}

function private function_1747377a5337bf9b(var_e6691189e2b9db57, player, var_d4f238d3ca4f5d59) {
  if(player.inlaststand) {
    return;
  }

  var_c51215b779b5fe59 = vectornormalize2(player.origin - var_e6691189e2b9db57.origin);
  var_5353cc84fc825d3 = anglestoright(vectortoangles(var_c51215b779b5fe59));
  var_f33f8b9259fbb7e9 = rotatepointaroundvector(var_5353cc84fc825d3, var_c51215b779b5fe59, getdvarfloat(@ "hash_72a857f57a8974ba", var_e6691189e2b9db57.var_cd34501b9b0e03c0));
  var_90d75692ccc4c065 = getdvarfloat(@ "hash_e7b71a6b2f684663", var_e6691189e2b9db57.var_c075c17e61e89d11);

  if(var_d4f238d3ca4f5d59) {
    var_90d75692ccc4c065 += getdvarfloat(@ "hash_e7fbb9bfa493a6e7", 80);
  }

  player knockback(var_f33f8b9259fbb7e9, var_90d75692ccc4c065, 1);
}

function private function_f192ef1700f83793(var_e6691189e2b9db57) {
  var_e6691189e2b9db57 endon(#"death");
  waitframe();

  if(!var_e6691189e2b9db57 utility::ent_flag("weyward_melee_hit_successful")) {
    var_e6691189e2b9db57 utility::function_7c10ea82c1e305b8("bite", "miss");
  }

  var_e6691189e2b9db57 utility::ent_flag_clear("weyward_melee_hit_successful");
  var_e6691189e2b9db57 utility::function_7c10ea82c1e305b8("tail_swipe", "off");
  var_e6691189e2b9db57 utility::function_7c10ea82c1e305b8("claw_attack", "off");
  var_e6691189e2b9db57._blackboard.meleerequestedtarget = undefined;
}

function private function_aff9e3318887c1fb(var_e6691189e2b9db57, player) {
  if(player.inlaststand) {
    return;
  }

  var_c8cf90daee0f67a3 = getdvarfloat(@ "hash_e5441eb0731f1b40", var_e6691189e2b9db57.var_d6d95acdbe6c1fa);

  if(var_e6691189e2b9db57 function_ad0588cc03859a52()) {
    var_c8cf90daee0f67a3 *= var_e6691189e2b9db57.var_49e395d9f821d573;
  }

  var_c51215b779b5fe59 = vectornormalize2(player.origin - var_e6691189e2b9db57.origin);
  var_5353cc84fc825d3 = anglestoright(vectortoangles(var_c51215b779b5fe59));
  var_f33f8b9259fbb7e9 = rotatepointaroundvector(var_5353cc84fc825d3, var_c51215b779b5fe59, getdvarfloat(@ "hash_de6bd7589f2936c9", var_e6691189e2b9db57.var_eab9066091746d47));
  player knockback(var_f33f8b9259fbb7e9, var_c8cf90daee0f67a3, 1);
}

function private function_1eb6908af93d30df() {
  self endon(#"death");
  self waittill(#"tail_swipe_aoe");
  var_2b2ba1400207c27d = -1 * anglesToForward(self.angles);

  if(self.var_38605a6a51a0e7c5) {
    self.tail_swipe_aoe = spawnscriptable(self.var_38605a6a51a0e7c5, self.origin, vectortoangles(var_2b2ba1400207c27d));
    self.tail_swipe_aoe utility::function_7c10ea82c1e305b8("tail_swipe_aoe", "on");
  }

  duration = getdvarfloat(@ "hash_d5339b831f7487ea", 0.95);
  step = getdvarfloat(@ "hash_56a521d65e4b9e38", 0.05);
  start_radius = getdvarfloat(@ "hash_145e7fe8201c29d7", 64);
  end_radius = getdvarfloat(@ "hash_ea88f08a8aef08ac", 780);
  var_f70d88660a88f685 = getdvarfloat(@ "hash_b665c919c5da5b1b", 0.9);
  var_d7327690c55160e5 = getdvarfloat(@ "hash_4349181546ca5a23", self.var_ee4c1a018b366df1);
  damage = self.var_4ff645172da59d13 ?? 75;
  var_91fb80672a95f52e = [];

  thread function_5b331f90ac39aea(start_radius, end_radius, duration, var_f70d88660a88f685, var_2b2ba1400207c27d);

  start_time = gettime();
  elapsed = 0;

  while(elapsed < duration) {
    frac = elapsed / duration;
    radius = start_radius + (end_radius - start_radius) * frac;
    potential_targets = getplayersandaiarrayinradius(self.origin, radius);

    foreach(target in potential_targets) {
      if(target == self || target.team == self.team || target.inlaststand) {
        continue;
      }

      if(isPlayer(target) && target utility::ent_flag("weyward_meleed")) {
        continue;
      }

      var_ee2d73d6133b6b5c = 0;

      foreach(var_1c23c3b4b3af5469 in var_91fb80672a95f52e) {
        if(var_1c23c3b4b3af5469 == target) {
          var_ee2d73d6133b6b5c = 1;
          break;
        }
      }

      if(var_ee2d73d6133b6b5c) {
        continue;
      }

      var_ea40e0af76de736d = vectornormalize2(target.origin - self.origin);

      if(vectordot(var_2b2ba1400207c27d, var_ea40e0af76de736d) < var_f70d88660a88f685) {
        continue;
      }

      if(isPlayer(target) && !target isonground()) {
        if(target getcentroid()[2] - self.origin[2] > var_d7327690c55160e5) {
          continue;
        }
      }

      if(isPlayer(target)) {
        target dodamage(damage, self.origin, self, self, "MOD_MELEE");
        function_1747377a5337bf9b(self, target, 1);
      } else if(isai(target)) {
        if(target.var_a61c638a37189973 != self) {
          if(target.team === self.team && target.aicategory === "normal") {
            target zombie_knockdown::function_6fc167d4a3590991(self.origin, getdvarfloat(@ "hash_7c9f91b7849ccad6", 600), getdvarfloat(@ "hash_841bb975bac8137c", 45));
          } else {
            target dodamage(damage * self.var_42ddbc8ee376c279, self.origin, self, self, "MOD_MELEE");
          }
        }
      }

      var_91fb80672a95f52e[var_91fb80672a95f52e.size] = target;
    }

    elapsed += step;
    var_43e761d61faaebf6 = start_time + elapsed * 1000;

    while(gettime() < var_43e761d61faaebf6) {
      waitframe();
    }
  }

  if(self.tail_swipe_aoe) {
    self.tail_swipe_aoe utility::function_7c10ea82c1e305b8("tail_swipe_aoe", "off");
    self.tail_swipe_aoe freescriptable();
    self.tail_swipe_aoe = undefined;
  }

  function_d47b9a3406e94069();
  self.var_30335b93e26d53ed = 0;
}

function private function_d47b9a3406e94069() {
  foreach(var_90ec0886f9ccf215 in self.var_210b5649338b900b) {
    if(isalive(var_90ec0886f9ccf215)) {
      var_90ec0886f9ccf215 utility::ent_flag_clear("weyward_meleed");
    }
  }

  self.var_210b5649338b900b = [];
}

function private function_5b331f90ac39aea(start_radius, end_radius, duration, var_f70d88660a88f685, var_2b2ba1400207c27d) {
  self endon(#"death");
  var_6943cbc5f590ad94 = anglestoright(vectortoangles(var_2b2ba1400207c27d));
  var_3449f82e90e2c7ba = sqrt(max(0, 1 - squared(var_f70d88660a88f685)));
  var_7bbcde2461161961 = vectornormalize2(var_2b2ba1400207c27d * var_f70d88660a88f685 + var_6943cbc5f590ad94 * var_3449f82e90e2c7ba);
  var_d49bd25a76c2e30c = vectornormalize2(var_2b2ba1400207c27d * var_f70d88660a88f685 - var_6943cbc5f590ad94 * var_3449f82e90e2c7ba);
  start_time = gettime();

  while(true) {
    elapsed = (gettime() - start_time) / 1000;

    if(elapsed >= duration) {
      return;
    }

    if(function_c5eda8323189175a()) {
      frac = elapsed / duration;
      radius = start_radius + (end_radius - start_radius) * frac;
      utility::draw_circle(self.origin, radius, (1, 1, 1), 1, 0, 1);
      line(self.origin, self.origin + var_7bbcde2461161961 * radius, (1, 0, 0), 1, 0, 1);
      line(self.origin, self.origin + var_d49bd25a76c2e30c * radius, (1, 0, 0), 1, 0, 1);
    }

    waitframe();
  }
}

function private function_5db0b76b4fe4a1e2() {
  self endon(#"death");

  while(true) {
    self waittill(#"bmeleestarted");
    thread function_a821a39f8bc80803();
    self waittill(#"bmeleeended");
    thread function_14b9286c8076b896();
  }
}

function private function_a821a39f8bc80803() {
  self endon(#"death");
  self endon(#"bmeleeended");
  utility::ent_flag_set("in_melee");
}

function private function_14b9286c8076b896() {
  utility::function_7c10ea82c1e305b8("tail_swipe", "off");

  if(!self.var_30335b93e26d53ed) {
    function_d47b9a3406e94069();
  }

  utility::ent_flag_clear("in_melee");
  self.var_4864b6d03c1561ae = 0;
}

function private function_5846cffc47a3c2b1() {
  devgui::function_9082edeb5db93280("<dev string:x91>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb0>", "<dev string:xbc>", &function_b4d2dc911aebf2aa);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd0>", "<dev string:xe4>", &function_5ccfec523b3edfc9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x100>", "<dev string:x10c>", &function_cca44afc3587dc91);
  devgui::function_77df7fe7dd273e10();
}

function private function_b4d2dc911aebf2aa(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x127>");

  if(isDefined(var_e6691189e2b9db57)) {
    var_e6691189e2b9db57._blackboard.meleerequestedtarget = level.players[0];
    var_e6691189e2b9db57 notify(#"bmeleestarted");
  }
}

function private function_5ccfec523b3edfc9(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x127>");

  if(isDefined(var_e6691189e2b9db57)) {
    var_e6691189e2b9db57 function_6546aa1a41debe5d(level.players[0]);
  }
}

function private function_cca44afc3587dc91(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x136>", @ "hash_c826608ec9ff38f0");
}

function private function_c5eda8323189175a() {
  return getdvarint(@ "hash_c826608ec9ff38f0", 0) > 0;
}

# /