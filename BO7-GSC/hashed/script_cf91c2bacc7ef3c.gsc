/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cf91c2bacc7ef3c.gsc
*********************************************/

#using script_26449e17ccb5e71b;
#using script_489951dd86bc3532;
#using script_52b2d6abd048104c;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_100e17f72c5427ee;

function private autoexec __init__system__() {
  system::register(#"hash_231e88f807d4bbdd", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"hash_6d8f2cfbc061b9f1", #"hash_8cebbcca8d2f6a77", &function_2a2d49f694d4eedb);
}

function function_2a2d49f694d4eedb() {
  arena = level.ztron.var_9b6f9b0f3846ad94;
  var_1021813c6d1e0a5a = utility::getStruct(arena.name + "_statue_center", "targetname");

  if(!isDefined(var_1021813c6d1e0a5a)) {
    return;
  }

  var_b875bd4ca30dad5f = utility::spawn_model("tag_origin", var_1021813c6d1e0a5a.origin);
  var_b875bd4ca30dad5f.var_1021813c6d1e0a5a = var_1021813c6d1e0a5a;
  var_b875bd4ca30dad5f.var_8988d5b4a762bdb3 = utility::getStruct(arena.name + "_ball_spawn", "targetname");
  var_b875bd4ca30dad5f.var_e93547e913acbf8b = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(arena.name + "_depress_trigger", #targetname);

  foreach(var_ea2e9f4969c7245c in var_b875bd4ca30dad5f.var_e93547e913acbf8b) {
    var_ea2e9f4969c7245c.scriptable = spawnscriptable("ztron_rune_statue_fx", var_ea2e9f4969c7245c.origin, var_ea2e9f4969c7245c.angles);
  }

  var_b875bd4ca30dad5f.var_2f389114ecdf856b = 0;
  var_b875bd4ca30dad5f.ACTIVATING = 0;
  var_b875bd4ca30dad5f.ztron = spawnStruct();
  var_b875bd4ca30dad5f thread function_9adf8d8e2f95de02();
  level.ztron.var_b875bd4ca30dad5f = var_b875bd4ca30dad5f;
}

function private function_9adf8d8e2f95de02() {
  self notify(#"hash_abd7953de263b806");
  self endon(#"hash_abd7953de263b806");
  self endon(#"death");
  self endon(#"hash_fa7da3b9dec7e4de");

  foreach(trigger in self.var_e93547e913acbf8b) {
    trigger thread function_f1a85c5eb4aa0fac();
  }

  thread function_97d4158cfd4196db();

  while(true) {
    if(function_ebccc90a4feb5c71()) {
      activateRuneStatue();
    }

    waitframe();
  }
}

function private function_ebccc90a4feb5c71() {
  if(self.ACTIVATING) {
    return 0;
  }

  if(self.var_2f389114ecdf856b > gettime()) {
    return 0;
  }

  var_9aaad4a8a993f126 = 1;
  index = 0;

  foreach(trigger in self.var_e93547e913acbf8b) {
    index++;

    if(!trigger.triggered) {
      var_9aaad4a8a993f126 = 0;
      break;
    }
  }

  return var_9aaad4a8a993f126;
}

function private activateRuneStatue() {
  self.ACTIVATING = 1;
  namespace_9b1aa3bb57fcf203::debugmsg("activateRuneStatue");
  thread function_d9dcc70b159d26d7();
  wait 0.2;
  direction = self.var_8988d5b4a762bdb3.origin - self.var_1021813c6d1e0a5a.origin;
  params = spawnStruct();
  params.duration = 30;
  params.num = 10;
  params.force = 400;
  params.radius = length(direction);
  params.maxradius = params.radius + 100;
  params.angle = vectortoyaw(vectorNormalize(direction));
  params.var_9195747405f6efd4 = 1;
  params.var_4eb68ebd215ed4a4 = 45;
  params.expandtime = 2.5;
  params.endnote = "rune_statue_tesla_ball_end";
  params.zoffset = 0;
  thread namespace_3b4a83e58739c229::function_5255819465a67973(self, params);
  self waittill(#"rune_statue_tesla_ball_end");
  self.var_2f389114ecdf856b = gettime() + getdvarint(@ "hash_66d060b8b0f26a10", 300) * 1000;
  self.ACTIVATING = 0;
}

function private function_d9dcc70b159d26d7() {
  self endon(#"death");
  playFXOnTag(utility::getfx("ztron_hazard_rune_statue_activate"), self, "tag_origin");
  wait 2;
  stopFXOnTag(utility::getfx("ztron_hazard_rune_statue_activate"), self, "tag_origin");
}

function private function_97d4158cfd4196db() {
  self notify(#"hash_df9520ff49d3e369");
  self endon(#"hash_df9520ff49d3e369");
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(0);
  self waittill(#"destroy_hazard");

  foreach(var_ea2e9f4969c7245c in self.var_e93547e913acbf8b) {
    var_ea2e9f4969c7245c notify(#"hash_3c2aa8e0e7731147");
  }

  level.ztron.var_b875bd4ca30dad5f = undefined;
  wait 0.5;
  self notify(#"hash_fa7da3b9dec7e4de");
  waitframe();

  foreach(var_ea2e9f4969c7245c in self.var_e93547e913acbf8b) {
    if(isDefined(var_ea2e9f4969c7245c.scriptable)) {
      var_ea2e9f4969c7245c.scriptable freescriptable();
      var_ea2e9f4969c7245c.scriptable = undefined;
    }
  }

  self delete();
}

function private function_f1a85c5eb4aa0fac() {
  self notify(#"hash_11ecf1afa3a77e3c");
  self endon(#"hash_11ecf1afa3a77e3c");
  self endon(#"hash_3c2aa8e0e7731147");
  self endon(#"death");
  self.triggered = 0;
  self.scriptable setscriptablepartstate("base", "no_power");

  while(true) {
    nowtime = gettime();
    triggered = 0;

    foreach(player in level.players) {
      if(player istouching(self)) {
        triggered = 1;
        break;
      }
    }

    if(triggered) {
      if(!self.triggered) {
        self.scriptable setscriptablepartstate("base", "activate");
      }

      self.triggered = 1;
      self.triggeredtime = nowtime;
    } else if(self.triggered) {
      if(nowtime - self.triggeredtime > getdvarfloat(@ "hash_eff82304144bab04", 0.5) * 1000) {
        self.scriptable setscriptablepartstate("base", "cooldown");
        self.triggered = 0;
      }
    }

    wait 0.1;
  }
}