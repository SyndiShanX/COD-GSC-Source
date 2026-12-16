/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ae9da985541be6f.gsc
**********************************************/

#using script_552c5d5857c49ef4;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_e9b9b9f95177a5c7;

function private autoexec __init__system__() {
  system::register(#"hash_caf52745e5f74a3e", undefined, &function_11402ffd06bc85be, undefined);
}

function function_11402ffd06bc85be() {}

function function_9275e2f3d8ac4142(var_16bef8d5691ceb8, hint_data, var_e8aa2a0ad735c1c1, var_fb60a0abebdb7013) {
  if(getDvar(@ "hash_1d0bc0b2bba0332d", "") != "") {
    self.var_60fc97a6702fbdcb = getDvar(@ "hash_1d0bc0b2bba0332d");
  }

  s_bundle = getscriptbundle(level.gamemodebundle.var_5d18653129c81780);
  objicon = "ui_icon_zm_trials_icon_backer_blue_with_rewards_chest";

  if(isDefined(s_bundle.rewardobjectiveicon)) {
    objicon = s_bundle.rewardobjectiveicon;
  }

  self.caches = [];
  self.var_8572c15d1a1510fb = 0;

  if(!level callback::exists(#"player_spawned", &function_2f56f98f7a8bd801, self)) {
    level callback::add(#"player_spawned", &function_2f56f98f7a8bd801, self);
  }

  foreach(player in level.players) {
    if(isalive(player)) {
      payload = [#"teamselect", player getentitynumber()];
      cache = common_cache::spawncache(var_16bef8d5691ceb8, self.origin, self.angles, undefined, payload);
      cache.var_5a4d5180ea13e4ed = 1;
      common_cache::function_a136b84fc5c0dfab(cache, var_e8aa2a0ad735c1c1, 9, 1);
      level callback::add("chest_hide_icons", &chest_hide_icons, cache);
      level callback::add("chest_show_icons", &chest_show_icons, cache);
      self.caches[self.caches.size] = cache;
      cache enablescriptableplayeruse(player);

      foreach(otherplayer in level.players) {
        if(otherplayer != player) {
          cache disablescriptableplayeruse(otherplayer);
        }
      }

      self.var_8572c15d1a1510fb += 1;
      cache utility::function_7c10ea82c1e305b8("additional", "warp");
      cache utility::function_7c10ea82c1e305b8("objective", "show");

      if(!player callback::exists("lootcache_looted", &function_8fe3ce1bc5905baa)) {
        player callback::add("lootcache_looted", &function_8fe3ce1bc5905baa);
      }

      cache callback::add(#"on_cache_closed", &function_182a5bc598b48cdc, var_fb60a0abebdb7013);
      cache.chest = self;
    }
  }

  thread function_5df57981428911d6(var_fb60a0abebdb7013);
}

function function_8fe3ce1bc5905baa(sparams) {
  if(isPlayer(self) && isDefined(sparams.cacheinstance.origin) && !sparams.cacheinstance.openedbefore) {
    level thread utility::callsharedfunc(#"zombie", #"hash_26befc250486510c", sparams.cacheinstance.origin, sparams.cacheinstance.angles, self);
  }
}

function function_2f56f98f7a8bd801(params, chest) {
  if(isDefined(params) && isPlayer(self)) {
    foreach(cache in chest.caches) {
      cache utility::function_7c10ea82c1e305b8("objective", "hide");
      cache disablescriptableplayeruse(self);

      if(!cache.var_3b4e52ec832a5b42) {
        cache utility::function_7c10ea82c1e305b8("objective", "show_simple");
      }
    }
  }
}

function function_182a5bc598b48cdc(params, var_fb60a0abebdb7013) {
  if(params.isempty) {
    utility::function_7c10ea82c1e305b8("objective", "hide");
    self.var_3b4e52ec832a5b42 = 1;

    if(!isDefined(self.chest.openers)) {
      self.chest.openers = [];
    }

    self.chest.openers = arraycombineunique(self.chest.openers, [params.opener]);

    if(self.chest.openers.size >= self.chest.var_8572c15d1a1510fb) {
      level notify(var_fb60a0abebdb7013);
    }
  }
}

function function_5df57981428911d6(var_fb60a0abebdb7013) {
  self.openers = [];
  level utility::waittill_any(var_fb60a0abebdb7013, "task_deleted");
  level waittill(var_fb60a0abebdb7013);

  foreach(cache in self.caches) {
    foreach(player in level.players) {
      if(player common_cache::function_e3795ef6fb5d5a82()) {
        if(isDefined(self) && isDefined(cache) && isDefined(player)) {
          common_cache::closelootablecontainer(cache, player);
        }
      }

      player callback::remove("lootcache_looted", &function_8fe3ce1bc5905baa);
    }

    if(isDefined(cache)) {
      cache utility::function_7c10ea82c1e305b8("objective", "hide");
      cache utility::function_7c10ea82c1e305b8("additional", "warp_out");
    }
  }

  level callback::remove(#"player_spawned", &function_2f56f98f7a8bd801);
  wait 1;
  var_90db3ca596abe899 = namespace_5142a8ce69f42029::function_3627db2cb6b33dfe(self.script_location);

  foreach(col in var_90db3ca596abe899) {
    col notsolid();
    col connectpaths();
  }

  if(isDefined(self.var_57874961e9d1c09f)) {
    self.var_57874961e9d1c09f delete();
  }

  foreach(cache in self.caches) {
    if(isDefined(cache)) {
      cache notify(#"death");
      cache freescriptable();
    }
  }
}

function chest_hide_icons(params, cache) {
  if(isDefined(cache)) {
    cache utility::function_7c10ea82c1e305b8("objective", "hide");
  }
}

function chest_show_icons(params, cache) {
  if(isDefined(cache)) {
    if(!cache.var_3b4e52ec832a5b42) {
      cache utility::function_7c10ea82c1e305b8("objective", "show_simple");
    }
  }
}