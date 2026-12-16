/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68a08229119d57b1.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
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

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"dive_bomber"][rarity];
  init_data(var_337abaf6a67108d0);
  thread function_dc037865a2dabf5b();
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_c857c1615695b822");
  self.var_df573dae7bf3365b = undefined;
}

function private init_data(var_337abaf6a67108d0) {
  data = {
    #var_4808d56e64e6c36c: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2c1a90bda6a6ae0d, "diveBomberDiveAlignmentThreshold is not defined in skill_dive_bomber bundle"), #var_9d31d9621ccf32d1: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_45ca4472681d9be5, "diveBomberCorrectAngleFullscreenFX is not defined in skill_dive_bomber bundle"), #var_41b92e5c08e8cd47: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_237dd0d062ac903b, "diveBomberCorrectAngleState is not defined in skill_dive_bomber bundle"), #var_2d32abcee276989e: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_5f85833f2f10f14a, "diveBomberImpactState is not defined in skill_dive_bomber bundle"), #var_eacbf2fc79e9e24d: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_6bbb8a5adbde7d90, "diveBomberPlayerScriptablePart is not defined in skill_dive_bomber bundle"), #var_234c25b58673e9b6: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_9511c23aa2332c4f, "diveBomberPlayerDamage is not defined in skill_dive_bomber bundle"), #var_980de4d295124ce7: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_44093edf44048868, "diveBomberKfeDamage is not defined in skill_dive_bomber bundle"), #var_bbc233d318bfc401: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_b27f0c4931c5a102, "diveBomberSoldierDamage is not defined in skill_dive_bomber bundle"), #var_8c8053897439f1e9: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_d3415d72554ff70c, "diveBomberZombieDamage is not defined in skill_dive_bomber bundle"), #var_c12bce70f62a2cbd: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_65b10b09875e38d6, "diveBomberDamageEnemies is not defined in skill_dive_bomber bundle"), #playersstunduration: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_aea7911dbfca186b, "diveBomberPlayersStunDuration is not defined in skill_dive_bomber bundle"), #aistunduration: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_21ff8bde4c122a79, "diveBomberAIStunDuration is not defined in skill_dive_bomber bundle"), #var_acfd9a0fab9c3f45: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f7f75f94feaba240, "diveBomberStunHeight is not defined in skill_dive_bomber bundle"), #var_e5ce0701eab1c69c: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_20b4daef548ff57d, "diveBomberStunRadius is not defined in skill_dive_bomber bundle"), #stunenemies: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_27099ed4560ba1b1, "diveBomberStunEnemies is not defined in skill_dive_bomber bundle"), #source: #"dive_bomber"};
  self.var_df573dae7bf3365b = data;
  self.var_df573dae7bf3365b.var_151ed9464ec398ca = data.var_e5ce0701eab1c69c;
  self.var_df573dae7bf3365b.var_2574d45002fd6e91 = data.var_e5ce0701eab1c69c;
  self.var_df573dae7bf3365b.var_595de568155e6bbf = data.var_acfd9a0fab9c3f45;
  self.var_df573dae7bf3365b.var_3a79d2bad66cb960 = data.var_acfd9a0fab9c3f45;
}

function private function_dc037865a2dabf5b() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_c857c1615695b822");

  while(true) {
    self waittill(#"skydive_deployparachute");
    childthread function_8868fe82b217fb0f();
    self waittill(#"skydive_touch");
    childthread function_a5bb3ea53a0d1ab();
    waitframe();
  }
}

function private function_8868fe82b217fb0f() {
  self endon(#"skydive_touch");
  var_40a096a7043988a6 = 0;

  while(true) {
    if(self iswingsuitdeployed()) {
      forward = anglesToForward(self getplayerangles());
      var_8012d1a8668c3524 = vectordot(forward, (0, 0, -1));
      var_71119cbddd3d9a03 = var_8012d1a8668c3524 > self.var_df573dae7bf3365b.var_4808d56e64e6c36c;

      if(!var_40a096a7043988a6 && var_71119cbddd3d9a03) {
        self setscriptablepartstate(self.var_df573dae7bf3365b.var_eacbf2fc79e9e24d, self.var_df573dae7bf3365b.var_41b92e5c08e8cd47);

        if(self.var_df573dae7bf3365b.var_9d31d9621ccf32d1) {
          pbgpostfxbundlestart(self, self.var_df573dae7bf3365b.var_9d31d9621ccf32d1);
        }

        var_40a096a7043988a6 = 1;
      } else if(var_40a096a7043988a6 && !var_71119cbddd3d9a03) {
        function_6e22597d4ee276c();
        var_40a096a7043988a6 = 0;
      }
    } else if(var_40a096a7043988a6) {
      function_6e22597d4ee276c();
      var_40a096a7043988a6 = 0;
    }

    wait 0.1;
  }
}

function private function_a5bb3ea53a0d1ab() {
  if(function_ec3c90adf3f52bfc() > self.var_df573dae7bf3365b.var_4808d56e64e6c36c) {
    thread function_4d5b907516fd4178();
    thread namespace_1737a6b20b5b89c4::function_adaba416dfc16839(self.var_df573dae7bf3365b);

    if(self.var_df573dae7bf3365b.var_c12bce70f62a2cbd) {
      childthread function_182a75ebef6556ec(self.var_df573dae7bf3365b);
      childthread function_7a325eec7d7e2d17(self.var_df573dae7bf3365b);
    }

    return;
  }

  function_6e22597d4ee276c();
}

function private function_ec3c90adf3f52bfc() {
  forward_vector = anglesToForward(self getplayerangles());
  eye_pos = self getEye();
  var_416318f04da8f742 = eye_pos - (0, 0, 100);
  var_c66fd07051d28ca7 = trace::ray_trace(eye_pos, var_416318f04da8f742, self);
  return vectordot(forward_vector, var_c66fd07051d28ca7["normal"] * -1);
}

function private function_4d5b907516fd4178() {
  self endon(#"death_or_disconnect");

  if(self.var_df573dae7bf3365b.var_eacbf2fc79e9e24d) {
    self setscriptablepartstate(self.var_df573dae7bf3365b.var_eacbf2fc79e9e24d, self.var_df573dae7bf3365b.var_2d32abcee276989e, 0);
    waitframe();
    function_6e22597d4ee276c();
  }
}

function private function_6e22597d4ee276c() {
  self setscriptablepartstate(self.var_df573dae7bf3365b.var_eacbf2fc79e9e24d, #"off", 0);

  if(self.var_df573dae7bf3365b.var_9d31d9621ccf32d1) {
    pbgpostfxbundleend(self, self.var_df573dae7bf3365b.var_9d31d9621ccf32d1);
  }
}

function private function_182a75ebef6556ec(data) {
  potential_targets = utility::function_f754506ecfae9afb(self.origin, data.var_e5ce0701eab1c69c, undefined, data.var_acfd9a0fab9c3f45);

  foreach(ent in potential_targets) {
    if(!isalive(ent) || ent.team == self.team || ent._blackboard.invehicle) {
      continue;
    }

    if(ent.type == "zombie") {
      ent dodamage(data.var_8c8053897439f1e9, ent.origin, self, self, undefined, "<explicitweaponnone>");
      continue;
    }

    if(ent.type == "human") {
      ent dodamage(data.var_bbc233d318bfc401, ent.origin, self, self, undefined, "<explicitweaponnone>");
      continue;
    }

    if(isPlayer(ent)) {
      ent dodamage(data.var_234c25b58673e9b6, ent.origin, self, self, undefined, "<explicitweaponnone>");
    }
  }
}

function private function_7a325eec7d7e2d17(data) {
  var_790d7b6f2ff395 = utility::callsharedfunc(#"gamemode", #"hash_c263cfe56b50336d", self.origin, data.var_e5ce0701eab1c69c);
  assert(var_790d7b6f2ff395, "<dev string:x24>");

  foreach(target in var_790d7b6f2ff395) {
    if(isent(target)) {
      target dodamage(data.var_980de4d295124ce7, target.origin, self, self, undefined, "<explicitweaponnone>");
      continue;
    }

    if(target.classname == "scriptable") {
      target scriptabledodamage(data.var_980de4d295124ce7, self, self, undefined, undefined, undefined, "<explicitweaponnone>");
    }
  }
}