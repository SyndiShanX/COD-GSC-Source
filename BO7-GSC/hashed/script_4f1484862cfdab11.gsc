/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4f1484862cfdab11.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_5fdf68c7957b0d13;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_fd53173c8f5a3224;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"dive_bomber", &init);
}

function init() {
  utility::registersharedfunc(#"dive_bomber", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"dive_bomber", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_27099ed4560ba1b1, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_20b4daef548ff57d, "<dev string:x65>");
  assert(var_337abaf6a67108d0.var_f7f75f94feaba240, "<dev string:xa5>");
  assert(var_337abaf6a67108d0.var_21ff8bde4c122a79, "<dev string:xe5>");
  assert(var_337abaf6a67108d0.var_aea7911dbfca186b, "<dev string:x129>");
  assert(var_337abaf6a67108d0.var_65b10b09875e38d6, "<dev string:x172>");
  assert(var_337abaf6a67108d0.var_d3415d72554ff70c, "<dev string:x1b5>");
  assert(var_337abaf6a67108d0.var_b27f0c4931c5a102, "<dev string:x1f7>");
  assert(var_337abaf6a67108d0.var_44093edf44048868, "<dev string:x23a>");
  assert(var_337abaf6a67108d0.var_9511c23aa2332c4f, "<dev string:x279>");
  assert(var_337abaf6a67108d0.var_6bbb8a5adbde7d90, "<dev string:x2bb>");
  assert(var_337abaf6a67108d0.var_5f85833f2f10f14a, "<dev string:x305>");
  assert(var_337abaf6a67108d0.var_237dd0d062ac903b, "<dev string:x346>");
  assert(var_337abaf6a67108d0.var_45ca4472681d9be5, "<dev string:x38d>");
  assert(var_337abaf6a67108d0.var_2c1a90bda6a6ae0d, "<dev string:x3db>");
  self.var_59d95ba89a817f5a = {
    #bundle: var_337abaf6a67108d0
  };
  thread function_dc037865a2dabf5b(var_337abaf6a67108d0);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_c857c1615695b822");
  self.var_59d95ba89a817f5a = undefined;
}

function private function_dc037865a2dabf5b(bundle) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_c857c1615695b822");

  while(true) {
    self waittill(#"skydive_deployparachute");
    childthread function_8868fe82b217fb0f(bundle);
    self waittill(#"skydive_touch");
    childthread function_a5bb3ea53a0d1ab(bundle);
    waitframe();
  }
}

function private function_8868fe82b217fb0f(bundle) {
  self endon(#"skydive_touch");
  var_40a096a7043988a6 = 0;

  while(true) {
    if(self iswingsuitdeployed()) {
      forward = anglesToForward(self getplayerangles());
      var_8012d1a8668c3524 = vectordot(forward, (0, 0, -1));
      var_71119cbddd3d9a03 = var_8012d1a8668c3524 > bundle.var_2c1a90bda6a6ae0d;

      if(!var_40a096a7043988a6 && var_71119cbddd3d9a03) {
        self setscriptablepartstate(bundle.var_6bbb8a5adbde7d90, bundle.var_237dd0d062ac903b);

        if(bundle.var_45ca4472681d9be5) {
          pbgpostfxbundlestart(self, bundle.var_45ca4472681d9be5);
        }

        var_40a096a7043988a6 = 1;
      } else if(var_40a096a7043988a6 && !var_71119cbddd3d9a03) {
        function_6e22597d4ee276c(bundle);
        var_40a096a7043988a6 = 0;
      }
    } else if(var_40a096a7043988a6) {
      function_6e22597d4ee276c(bundle);
      var_40a096a7043988a6 = 0;
    }

    wait 0.1;
  }
}

function private function_a5bb3ea53a0d1ab(bundle) {
  if(function_ec3c90adf3f52bfc() > bundle.var_2c1a90bda6a6ae0d) {
    thread function_4d5b907516fd4178(bundle);
    var_e3aa705aa59671ab = {
      #playersstunduration: bundle.var_aea7911dbfca186b, #aistunduration: bundle.var_21ff8bde4c122a79, #var_3a79d2bad66cb960: bundle.var_f7f75f94feaba240, #var_595de568155e6bbf: bundle.var_f7f75f94feaba240, #var_2574d45002fd6e91: bundle.var_20b4daef548ff57d, #var_151ed9464ec398ca: bundle.var_20b4daef548ff57d, #var_e5ce0701eab1c69c: bundle.var_20b4daef548ff57d, #stunenemies: bundle.var_27099ed4560ba1b1, #source: #"dive_bomber"};
    thread namespace_1737a6b20b5b89c4::function_adaba416dfc16839(var_e3aa705aa59671ab);

    if(bundle.var_65b10b09875e38d6) {
      childthread function_182a75ebef6556ec(bundle);
      childthread function_7a325eec7d7e2d17(bundle);
    }

    return;
  }

  function_6e22597d4ee276c(bundle);
}

function private function_ec3c90adf3f52bfc() {
  forward_vector = anglesToForward(self getplayerangles());
  eye_pos = self getEye();
  var_416318f04da8f742 = eye_pos - (0, 0, 100);
  var_c66fd07051d28ca7 = trace::ray_trace(eye_pos, var_416318f04da8f742, self);
  return vectordot(forward_vector, var_c66fd07051d28ca7["normal"] * -1);
}

function private function_4d5b907516fd4178(bundle) {
  self endon(#"death_or_disconnect");

  if(bundle.var_6bbb8a5adbde7d90) {
    self setscriptablepartstate(bundle.var_6bbb8a5adbde7d90, bundle.var_5f85833f2f10f14a, 0);
    waitframe();
    function_6e22597d4ee276c(bundle);
  }
}

function private function_6e22597d4ee276c(bundle) {
  self setscriptablepartstate(bundle.var_6bbb8a5adbde7d90, #"off", 0);

  if(bundle.var_45ca4472681d9be5) {
    pbgpostfxbundleend(self, bundle.var_45ca4472681d9be5);
  }
}

function private function_182a75ebef6556ec(bundle) {
  potential_targets = utility::function_f754506ecfae9afb(self.origin, bundle.var_20b4daef548ff57d, undefined, bundle.var_f7f75f94feaba240);

  foreach(ent in potential_targets) {
    if(!isalive(ent) || ent.team == self.team || ent._blackboard.invehicle) {
      continue;
    }

    if(ent.type == "zombie") {
      ent dodamage(bundle.var_d3415d72554ff70c, ent.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
      continue;
    }

    if(ent.type == "human") {
      ent dodamage(bundle.var_b27f0c4931c5a102, ent.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
      continue;
    }

    if(isPlayer(ent)) {
      ent dodamage(bundle.var_9511c23aa2332c4f, ent.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
    }
  }
}

function private function_7a325eec7d7e2d17(bundle) {
  var_790d7b6f2ff395 = utility::callsharedfunc(#"gamemode", #"hash_c263cfe56b50336d", self.origin, bundle.var_20b4daef548ff57d);
  assert(var_790d7b6f2ff395, "<dev string:x427>");

  foreach(target in var_790d7b6f2ff395) {
    if(isent(target)) {
      target dodamage(bundle.var_44093edf44048868, target.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
      continue;
    }

    if(target.classname == "scriptable") {
      target scriptabledodamage(bundle.var_44093edf44048868, self, self, undefined, undefined, undefined, "<explicitweaponnone>");
    }
  }
}