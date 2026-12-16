/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5ef1ce2770f4ebb5.gsc
**********************************************/

#using scripts\common\throttle;
#using scripts\common\utility;

#namespace waypoint;

function function_82e30c4150fe2cf4(waypoint, var_52adf1975ccd29ff, var_a48e2baba70253e9, z_offset, var_1bdaa4a84f4f1e6, var_605d65e3d6cf1cb6, var_9210115993b29b41) {
  var_aa23cefad18cb0ef = spawnStruct();
  var_aa23cefad18cb0ef.waypoint = waypoint;
  var_aa23cefad18cb0ef.origin = waypoint.origin;
  var_aa23cefad18cb0ef.var_a48e2baba70253e9 = var_a48e2baba70253e9;
  var_aa23cefad18cb0ef.z_offset = z_offset;
  var_aa23cefad18cb0ef.var_68f6ba82f82341ed = 1;
  var_aa23cefad18cb0ef.var_9210115993b29b41 = var_9210115993b29b41;

  if(!isDefined(self.var_5fb453b72b75ca1b)) {
    self.var_5fb453b72b75ca1b = [];
  }

  self.var_5fb453b72b75ca1b = arraycombineunique(self.var_5fb453b72b75ca1b, [var_aa23cefad18cb0ef]);
  thread function_6469df8e8afec634(var_aa23cefad18cb0ef, var_52adf1975ccd29ff, var_1bdaa4a84f4f1e6, var_605d65e3d6cf1cb6);
  return var_aa23cefad18cb0ef;
}

function function_856d47f59799e471(var_aa23cefad18cb0ef) {
  if(self && isarray(self.var_5fb453b72b75ca1b)) {
    self.var_5fb453b72b75ca1b = arrayremove(self.var_5fb453b72b75ca1b, var_aa23cefad18cb0ef);
  }

  var_aa23cefad18cb0ef notify(#"hash_5a5522484fb8382a");
}

function function_9d574fd4df1af10f() {
  assert(isPlayer(self));
  return self.var_5fb453b72b75ca1b;
}

function private function_6469df8e8afec634(var_aa23cefad18cb0ef, var_52adf1975ccd29ff, var_1bdaa4a84f4f1e6, var_605d65e3d6cf1cb6) {
  self endon(#"disconnect");

  if(var_aa23cefad18cb0ef.var_9210115993b29b41) {
    self endon(#"death");
  }

  var_aa23cefad18cb0ef endon(#"hash_5a5522484fb8382a");

  if(isDefined(var_52adf1975ccd29ff)) {
    self[[var_52adf1975ccd29ff]](var_aa23cefad18cb0ef);
  }

  if(!isDefined(level.var_9c80fb9ef4b2ed2d)) {
    level.var_9c80fb9ef4b2ed2d = throttle::throttle_initialize("waypoint_monitor_update", 1, level.framedurationseconds, 4);
  }

  var_878163f0cddc0d19 = var_aa23cefad18cb0ef.waypoint.origin;
  var_3301a72a962cd296 = 0;
  var_9735e4b72ec142a5 = 0;
  var_75b292effb7d344e = squared(500);
  var_7ae605d773736268 = var_aa23cefad18cb0ef.waypoint.radius ? squared(var_aa23cefad18cb0ef.waypoint.radius) : 0;
  var_fb30f75664eaed34 = [];

  if(!var_aa23cefad18cb0ef.var_a48e2baba70253e9) {
    for(var_9af85792aa0000fc = utility::getStructArray(var_aa23cefad18cb0ef.waypoint.targetname + "_breadcrumb_start", "targetname"); var_9af85792aa0000fc.size > 0; var_9af85792aa0000fc = var_5d1563e8ce915496) {
      var_878163f0cddc0d19 = undefined;
      var_fb30f75664eaed34[var_fb30f75664eaed34.size] = var_9af85792aa0000fc;
      var_5d1563e8ce915496 = [];

      foreach(breadcrumb in var_9af85792aa0000fc) {
        if(isstring(breadcrumb.target)) {
          var_5d1563e8ce915496 = arraycombineunique(var_5d1563e8ce915496, utility::getStructArray(breadcrumb.target, "targetname"));
        }
      }
    }

    if(var_fb30f75664eaed34.size > 0) {
      var_fb30f75664eaed34[var_fb30f75664eaed34.size] = [var_aa23cefad18cb0ef.waypoint];
    }
  }

  while(true) {
    var_b4c4db83ea039dd3 = undefined;

    if(var_fb30f75664eaed34.size > 0) {
      var_cfeeeddcfd595bf9 = function_43436a5c7c2ea564(var_fb30f75664eaed34, var_605d65e3d6cf1cb6);

      if(var_878163f0cddc0d19 != var_cfeeeddcfd595bf9.origin) {
        var_68f6ba82f82341ed = var_cfeeeddcfd595bf9.origin == var_aa23cefad18cb0ef.waypoint.origin;

        if(!var_68f6ba82f82341ed) {
          var_aa23cefad18cb0ef.var_3e509260f3e3f2a4 = int(var_cfeeeddcfd595bf9.var_f9e656b1894a327c ?? 0);
        }

        var_aa23cefad18cb0ef function_bedd81572117d043(self, var_cfeeeddcfd595bf9.origin, !var_68f6ba82f82341ed, var_68f6ba82f82341ed, var_52adf1975ccd29ff);
        var_fb30f75664eaed34 = var_fb30f75664eaed34 function_aec28f440877dc57(var_cfeeeddcfd595bf9);
        var_878163f0cddc0d19 = var_cfeeeddcfd595bf9.origin;
      }

      var_b4c4db83ea039dd3 = function_47c86977a18df38b(utility::array_combine_multiple(var_fb30f75664eaed34), self.origin);

      if(distancesquared(var_b4c4db83ea039dd3.origin, self.origin) < squared(var_b4c4db83ea039dd3.radius)) {
        var_fb30f75664eaed34 = var_fb30f75664eaed34 function_aec28f440877dc57(var_b4c4db83ea039dd3, 1);
      }
    } else if(var_aa23cefad18cb0ef.var_a48e2baba70253e9 && gettime() >= var_9735e4b72ec142a5) {
      throttle::throttle_wait_in_queue(level.var_9c80fb9ef4b2ed2d, self);
      var_aa003fe1bdc99f77 = self function_5cc101312fa3d590(getclosestpointonnavmesh(self.origin), var_aa23cefad18cb0ef.waypoint.origin, "waypoint", undefined, 128);

      if(isvector(var_aa003fe1bdc99f77) && distancesquared(var_878163f0cddc0d19, var_aa003fe1bdc99f77) > 1024) {
        if(var_878163f0cddc0d19 != var_aa003fe1bdc99f77) {
          var_878163f0cddc0d19 = var_aa003fe1bdc99f77;
          var_aa23cefad18cb0ef function_bedd81572117d043(self, var_878163f0cddc0d19, 1, undefined, var_52adf1975ccd29ff);
        }

        var_3301a72a962cd296 = 1;
      } else if(!isvector(var_aa003fe1bdc99f77) && var_3301a72a962cd296) {
        if(var_878163f0cddc0d19 != var_aa23cefad18cb0ef.waypoint.origin) {
          var_878163f0cddc0d19 = var_aa23cefad18cb0ef.waypoint.origin;
          var_aa23cefad18cb0ef function_bedd81572117d043(self, var_878163f0cddc0d19, undefined, 1, var_52adf1975ccd29ff);
        }

        var_3301a72a962cd296 = 0;
      }

      var_9735e4b72ec142a5 = gettime() + 0.25;
    }

    dist_squared = distancesquared(var_aa23cefad18cb0ef.waypoint.origin, self.origin);

    if(dist_squared <= var_7ae605d773736268) {
      var_aa23cefad18cb0ef notify(#"hash_9b500578b9c9deb8");

      if(isstring(var_1bdaa4a84f4f1e6)) {
        level notify(var_1bdaa4a84f4f1e6, var_aa23cefad18cb0ef.waypoint, self);
      }
    } else if(var_b4c4db83ea039dd3) {
      if(distancesquared(var_b4c4db83ea039dd3.origin, self.origin) >= var_75b292effb7d344e) {
        wait 1;
      }
    } else if(dist_squared - var_7ae605d773736268 >= var_75b292effb7d344e) {
      wait_time = 1;

      if(var_aa23cefad18cb0ef.var_a48e2baba70253e9) {
        wait_time = max(level.framedurationseconds, var_9735e4b72ec142a5 - gettime());
      }

      wait wait_time - level.framedurationseconds;
    }

    waitframe();
  }
}

function private function_bedd81572117d043(player, position, var_f3b59f9269a0cfae, var_68f6ba82f82341ed, var_52adf1975ccd29ff) {
  if(var_52adf1975ccd29ff) {
    self.origin = position;
    self.var_f3b59f9269a0cfae = var_f3b59f9269a0cfae;
    self.var_68f6ba82f82341ed = var_68f6ba82f82341ed;
    player[[var_52adf1975ccd29ff]](self);
  }
}

function private function_43436a5c7c2ea564(var_fb30f75664eaed34, var_605d65e3d6cf1cb6) {
  var_b4c4db83ea039dd3 = function_47c86977a18df38b(utility::array_combine_multiple(var_fb30f75664eaed34), self.origin);

  foreach(var_a26ff57cc172c8e5 in var_fb30f75664eaed34) {
    foreach(breadcrumb in var_a26ff57cc172c8e5) {
      if(int(breadcrumb.var_a599ed8791c4f860 ?? 0) || var_605d65e3d6cf1cb6) {
        return function_47c86977a18df38b(var_a26ff57cc172c8e5, self.origin);
      }

      if(breadcrumb == var_b4c4db83ea039dd3) {
        return var_b4c4db83ea039dd3;
      }
    }
  }

  return var_b4c4db83ea039dd3;
}

function private function_aec28f440877dc57(breadcrumb, var_cc824048d651d86e) {
  index = undefined;

  for(i = 0; i < self.size; i++) {
    if(arraycontains(self[i], breadcrumb)) {
      index = i;
      break;
    }
  }

  return utility::array_slice(self, index + (var_cc824048d651d86e ? 1 : 0));
}