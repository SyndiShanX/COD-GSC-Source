/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_639a25a0602c801d.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using scripts\mp\zm\zm_utility.gsc;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vortex;

#namespace namespace_7bb96b83b3187b08;

function private autoexec __init__system__() {
  system::register(#"hash_df18bdb986139a1d", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"vortex", #"use", &function_60ff96a7aa932259);
  level callback::add("on_zombie_ai_killed", &function_6ed4bb386145f46);
  namespace_c6844df2197438db::function_4ac735395b173fe("vortex_zombie_squish_OS", "evt_ai_zombie_annihilate");
}

function private function_60ff96a7aa932259(params) {
  level thread function_df8b490722cc08da(params);
}

function private function_df8b490722cc08da(params) {
  player = params.player;
  item = params.scriptable;
  var_f471fe400094f0fd = namespace_52aba2f352ef9408::function_3fe38741460a4a49(item.origin);
  origin = (item.origin[0], item.origin[1], var_f471fe400094f0fd[2] + 12);
  scriptable = spawnscriptable("ztron_vortex", origin);
  vortex = utility::spawn_model("tag_origin", origin);
  waitframe();
  scriptable scriptablesetparententity(vortex);
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  vortex.scriptable = scriptable;
  vortex.var_e4f88c083122541c = #"vortex";
  vortex.owner = player;
  vortex.duration = itemdata.duration;
  vortex.var_7c0595b719c7e641 = 60;
  vortex.var_81cef74a6e87aebd = 245;
  vortex.triggerheight = 60;
  vortex.var_de4b8cbeed29dc21 = 1;
  vortex.navmeshorigin = getclosestpointonnavmesh(origin);

  if(player.ztron.var_2588c7465d7536b2 & 65536) {
    vortex.var_81cef74a6e87aebd *= 2;
    vortex.var_de4b8cbeed29dc21 *= 2;
  }

  vortex.trigger = spawn("trigger_radius", vortex.origin, 0, vortex.var_7c0595b719c7e641, vortex.triggerheight);
  vortex thread function_76c839a20ef6a5ae();
  vortex thread function_c7ec739aaf7d3e16();
}

function private function_da7d8cf7876036b5(origin, numitems, offset = 256, scale = 1) {
  if(!isDefined(params)) {
    params = spawnStruct();
  }

  if(!isDefined(params.launchforce)) {
    params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 400);
  }

  params.scale = scale;
  itembundlename = level.ztron.var_3d47c37a446a0d92["ztron_gem_red"];

  while(numitems) {
    namespace_bf36a39c10a995db::function_af944a15bb37bdc9(itembundlename, origin, offset, undefined, params);
    numitems--;
  }
}

function function_6ed4bb386145f46(params) {
  einflictor = params.einflictor;

  if(einflictor.var_e4f88c083122541c === #"vortex") {
    function_da7d8cf7876036b5(self.origin + (0, 0, 100), 1, einflictor.var_7c0595b719c7e641, einflictor.var_de4b8cbeed29dc21);
    namespace_c6844df2197438db::function_877f67a87f79e14d("vortex_zombie_squish_OS", self.origin);
  }
}

function private function_76c839a20ef6a5ae() {
  self endon(#"death");
  self endon(#"hash_1b0fa71d3fe24cbb");
  self.var_57460fc0c9930f07 = [];

  if(!isDefined(self.owner)) {
    waittillframeend();
    self notify(#"hash_1b0fa71d3fe24cbb");
    return;
  }

  self.scriptable setscriptablepartstate("vortex", "activated");
  endtime = gettime() + self.owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(self.duration * 1000);
  var_8452b0144229a980 = {
    #mode: "blackhole", #height: self.triggerheight
  };

  thread debugdraw();

  while(endtime > gettime()) {
    var_48948734a1dc7e19 = getaiarrayinradius(self.origin, self.var_81cef74a6e87aebd, zm_utility::function_bd2c15d9f0354e97());
    self.var_57460fc0c9930f07 = function_46f9072493651dc9(self.var_57460fc0c9930f07);

    foreach(zombie in var_48948734a1dc7e19) {
      if(!isalive(zombie)) {
        continue;
      }

      test_origin = zombie getcentroid();
      var_2683cca1c608c446 = distancesquared(self.origin, test_origin);

      if(zombie.aicategory == "normal") {
        if(zombie istouching(self.trigger)) {
          zombie.forceannihilate = 1;
          zombie kill(self.origin, self.owner, self, "MOD_CRUSH");
          continue;
        }

        if(!arraycontains(self.var_57460fc0c9930f07, zombie)) {
          zombie vortex::function_34fd2b2cf9be7c91("blackhole", self.scriptable, self.navmeshorigin, self.var_7c0595b719c7e641, var_8452b0144229a980);
          self.var_57460fc0c9930f07[self.var_57460fc0c9930f07.size] = zombie;
        }
      }
    }

    wait 0.2;
  }

  waittillframeend();
  self notify(#"hash_1b0fa71d3fe24cbb");
}

function private function_c7ec739aaf7d3e16() {
  self notify(#"hash_edab41fdeba6761f");
  self endon(#"hash_edab41fdeba6761f");
  thread function_257afd9a028cc680();
  self waittill(#"hash_1b0fa71d3fe24cbb");
  self.scriptable setscriptablepartstate("vortex", "implode");
  self.var_57460fc0c9930f07 = function_46f9072493651dc9(self.var_57460fc0c9930f07);

  foreach(zombie in self.var_57460fc0c9930f07) {
    zombie vortex::function_e21a69b0888bd12a("blackhole", self.scriptable);
  }

  self.var_57460fc0c9930f07 = [];
  wait 7;
  self.scriptable setscriptablepartstate("vortex", "hidden");
  self.trigger delete();
  self.trigger = undefined;
  self.scriptable freescriptable();
  self.scriptable = undefined;
  self delete();
}

function private function_257afd9a028cc680() {
  self notify(#"hash_b959f58a0a53197d");
  self endon(#"hash_b959f58a0a53197d");
  self endon(#"hash_1b0fa71d3fe24cbb");
  level utility::waittill_any("round_over", "ztron_exit_taken", "ztron_teleporter_taken", "ztron_game_is_over");
  self notify(#"hash_1b0fa71d3fe24cbb");
}

function private debugdraw() {
  self endon(#"death");
  self endon(#"hash_1b0fa71d3fe24cbb");
  is_enabled = getdvarint(@ "hash_d17dab3bab3e75c5", 0);

  while(is_enabled) {
    drawtrigger(self.trigger, (1, 0, 0), 0, 0, 0, (1, 0, 0));
    thread namespace_9b1aa3bb57fcf203::drawcylinder(self.origin, self.var_81cef74a6e87aebd, self.triggerheight, level.framedurationseconds, (1, 1, 0));
    waitframe();
  }
}

# /