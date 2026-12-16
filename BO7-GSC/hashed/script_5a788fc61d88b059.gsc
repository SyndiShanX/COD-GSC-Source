/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a788fc61d88b059.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_cba8b6292920afd4;

function autoexec init() {
  utility::registersharedfunc(#"ai", #"hash_e8f19689cf2b203d", &function_162065915ad5ed1c);
}

function function_162065915ad5ed1c() {
  assert(self.aisettings.var_e6a1cc03c16cabd0, "<dev string:x24>");
  thread function_b9ef33fad1ba988b();
  thread function_e5cd1b5c59a0935();
}

function function_77c11d262a9fc9aa() {
  if(!isDefined(self._blackboard.var_607ff3a73d2aecee)) {
    self._blackboard.var_607ff3a73d2aecee = (0, 0, 0);
  }

  return self._blackboard.var_607ff3a73d2aecee;
}

function private function_b9ef33fad1ba988b() {
  self endon(#"death");

  if(!isDefined(self._blackboard.var_607ff3a73d2aecee)) {
    waitframe();
  }

  self._blackboard.var_607ff3a73d2aecee = (0, 0, 0);

  while(true) {
    while(true) {
      if(isalive(self) && isalive(self.enemy)) {
        currentenemy = self.enemy;
        currentenemy thread function_328c5490e01b83d8(self);
        break;
      }

      waitframe();
    }

    utility::waittill_any("movement_prediction_target_switched", "stop_current_movement_prediction");

    if(isalive(currentenemy)) {
      currentenemy notify(#"hash_19446d07d18141ca");
      currentenemy function_406ffdec3b3dd30();
      currentenemy = undefined;
    }

    self._blackboard.var_607ff3a73d2aecee = (0, 0, 0);
  }
}

function private function_e5cd1b5c59a0935() {
  self endon(#"death");
  var_33f60619bb621109 = undefined;

  while(true) {
    if(!isDefined(var_33f60619bb621109) && isalive(self.enemy)) {
      var_33f60619bb621109 = self.enemy;
    }

    if(isDefined(var_33f60619bb621109) && isDefined(self.enemy) && var_33f60619bb621109 != self.enemy) {
      self notify(#"movement_prediction_target_switched");
      var_33f60619bb621109 = undefined;
    }

    waitframe();
  }
}

function private function_328c5490e01b83d8(var_42b75ec99b9628cc) {
  var_42b75ec99b9628cc endon(#"death");
  self endon(#"hash_19446d07d18141ca");
  self endon(#"disconnect");

  var_bcaf26adfb0a0440 = getdvarint(@ "hash_f90ace673a710be7", 0);

  if(!isDefined(self.var_2d4b2e1e70bb7c83)) {
    self.var_2d4b2e1e70bb7c83 = [];
  }

  if(!isDefined(self.var_8501617338422679)) {
    self.var_8501617338422679 = 0;
  }

  if(!isDefined(var_42b75ec99b9628cc._blackboard.var_607ff3a73d2aecee)) {
    var_42b75ec99b9628cc._blackboard.var_607ff3a73d2aecee = (0, 0, 0);
  }

  var_2e57865ec4cd3da7 = getdvarfloat(@ "hash_8cbda764b27b7d68", var_42b75ec99b9628cc.var_2e57865ec4cd3da7);
  var_348f333165b2482a = getdvarint(@ "hash_436136cbcdf70d63", var_42b75ec99b9628cc.var_348f333165b2482a);
  var_dfe55fb5c801fc9 = getdvarfloat(@ "hash_6a2b619b4fc22119", var_42b75ec99b9628cc.var_dfe55fb5c801fc9);
  var_aee78bc2c79fdfe0 = getdvarfloat(@ "hash_fdc6c3a78dba3f6c", var_42b75ec99b9628cc.var_aee78bc2c79fdfe0);
  var_3348588bc463f01d = getdvarfloat(@ "hash_4eebe5275f3a634", var_42b75ec99b9628cc.var_3348588bc463f01d);

  while(isDefined(self)) {
    if(!self.var_c5841ca9d8c4dcf1) {
      self.var_8501617338422679 = 0;
      var_42b75ec99b9628cc._blackboard.var_607ff3a73d2aecee = (0, 0, 0);
      wait var_2e57865ec4cd3da7;
      continue;
    }

    if(self.var_8501617338422679 <= 0) {
      self.var_2d4b2e1e70bb7c83[0] = {
        #origin: self.origin, #time: gettime()
      };
      self.var_8501617338422679++;

      if(var_bcaf26adfb0a0440) {
        print3d(self.var_2d4b2e1e70bb7c83[0].origin + (0, 0, 100), "<dev string:x92>", (1, 1, 0), 1, 1, 500, 1);
        sphere(self.var_2d4b2e1e70bb7c83[0].origin, 5, (1, 1, 0), 0, 500);
      }

      wait var_2e57865ec4cd3da7;
      continue;
    }

    var_ced799aee2529c28 = self.var_2d4b2e1e70bb7c83[self.var_8501617338422679 - 1];
    var_d58adf4a5250f51d = gettime() - var_ced799aee2529c28.time;

    if(var_d58adf4a5250f51d > utility::function_4b74c15943231980(var_3348588bc463f01d)) {
      self.var_8501617338422679 = 0;
      var_42b75ec99b9628cc._blackboard.var_607ff3a73d2aecee = (0, 0, 0);
      wait var_2e57865ec4cd3da7;
      continue;
    }

    var_df3e78a8540bd81a = self.origin - var_ced799aee2529c28.origin;
    var_ca952a80723037b0 = length(var_df3e78a8540bd81a);

    if(var_ca952a80723037b0 < var_dfe55fb5c801fc9) {
      wait var_2e57865ec4cd3da7;
      continue;
    }

    if(var_ca952a80723037b0 > var_aee78bc2c79fdfe0) {
      self.var_8501617338422679 = 0;
      var_42b75ec99b9628cc._blackboard.var_607ff3a73d2aecee = (0, 0, 0);
      wait var_2e57865ec4cd3da7;
      continue;
    }

    var_443fce153012e436 = {
      #origin: self.origin, #time: gettime()
    };
    self.var_2d4b2e1e70bb7c83[self.var_8501617338422679] = var_443fce153012e436;
    self.var_8501617338422679++;

    if(var_bcaf26adfb0a0440) {
      sphere(var_443fce153012e436.origin, 5, (0, 0, 1), 0, 500);
    }

    if(self.var_8501617338422679 >= var_348f333165b2482a) {
      self.var_8501617338422679 = 0;
      var_42b75ec99b9628cc._blackboard.var_607ff3a73d2aecee = vectorNormalize(self.var_2d4b2e1e70bb7c83[var_348f333165b2482a - 1].origin - self.var_2d4b2e1e70bb7c83[0].origin);

      if(var_bcaf26adfb0a0440) {
        print3d(self.var_2d4b2e1e70bb7c83[var_348f333165b2482a - 1].origin + (0, 0, 100), "<dev string:x9f>", (0, 1, 0), 1, 1, 500, 1);
        utility::draw_arrow(self.var_2d4b2e1e70bb7c83[0].origin, self.var_2d4b2e1e70bb7c83[var_348f333165b2482a - 1].origin, (0, 1, 0), 1, 0, 500);
      }
    }

    wait var_2e57865ec4cd3da7;
    continue;
  }
}

function private function_406ffdec3b3dd30() {
  self.var_2d4b2e1e70bb7c83 = undefined;
  self.var_8501617338422679 = undefined;
}