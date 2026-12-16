/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4752051716e28258.gsc
**********************************************/

#using script_1847cd33f2e06647;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_27f04264fa1bb0cd;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a1597a4eb2463645;

function private autoexec __init__system__() {
  system::register(#"hash_c87eef636c6bb618", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"sawblade", #"use", &function_f0ddd581fde8d734);
  namespace_c6844df2197438db::function_4ac735395b173fe("sawblade_on_lp", "evt_ztron_pickup_sawblade_active_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("sawblade_launch_OS", "evt_ztron_pickup_sawblade_lose_blade");
}

function function_cfa2b891bf9e311c(owner, duration) {
  return int(owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration, 1));
}

function function_f0ddd581fde8d734(params) {
  player = params.player;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  function_721df7eaf25a912e(player, itemdata.duration);
}

function function_e9c72efb25768863() {
  return self.lifetime ?? 0;
}

function function_1b8fb201ec59e85e(origin, angle) {
  Blade = utility::spawn_model("sat_zm_ztron_props_sawblade", origin, angle);
  Blade notsolid();
  Blade enablelinkTo();
  return Blade;
}

function function_721df7eaf25a912e(player, duration, var_f75a378d34a18294 = 0, var_4f41655560136ded = 0) {
  var_ce8eab90ea01b232 = namespace_52aba2f352ef9408::function_86d9bcab81b0ff0d("sawblade_done");
  radius = 70;

  if(player.ztron.var_2588c7465d7536b2 & 32768) {
    radius = int(radius * 2);
  }

  var_9e20c27c258bc58a = [];
  angle = (0, 180, 180);
  Blade = function_1b8fb201ec59e85e(player.origin + (radius, 0, 32), angle);

  if(isDefined(Blade)) {
    var_9e20c27c258bc58a[var_9e20c27c258bc58a.size] = Blade;
  }

  if(!var_4f41655560136ded) {
    duration = function_cfa2b891bf9e311c(player, duration);
  }

  Blade.lifetime = duration;

  if(var_f75a378d34a18294) {
    save = spawnStruct();
    save.ref = "ztron_store_sawblade_5min";
    save.entity = Blade;
    save.var_c93abd0f18db7640 = &function_e9c72efb25768863;
    player thread namespace_4b0a1786c7f90781::function_70c11aca4f83fcda(save);
  }

  if(player.ztron.var_2588c7465d7536b2 & 32768) {
    angle = (180, 180, 0);
    var_f442e53bfd8cb802 = function_1b8fb201ec59e85e(player.origin + (radius * -1, 0, 32), angle);

    if(isDefined(var_f442e53bfd8cb802)) {
      var_9e20c27c258bc58a[var_9e20c27c258bc58a.size] = var_f442e53bfd8cb802;
    }
  }

  foreach(Blade in var_9e20c27c258bc58a) {
    trigger = spawn("trigger_box", Blade.origin, 0, (24, 10, 24), (24, 10, 24));

    if(isDefined(trigger)) {
      trigger enablelinkTo();
      trigger linkTo(Blade);
      Blade.trigger = trigger;
      trigger thread function_bb93c96db27a64a2(player, var_ce8eab90ea01b232);

      Blade thread function_48a9fe78bdd85c17(trigger, player, var_ce8eab90ea01b232);

      continue;
    }

    var_9e20c27c258bc58a = arrayremove(var_9e20c27c258bc58a, Blade);
    Blade delete();
  }

  if(var_9e20c27c258bc58a.size == 0) {
    return false;
  }

  var_7c4d5294acdb33b4 = namespace_bf36a39c10a995db::function_8b0c01e93664327d(player, "tag_origin", var_9e20c27c258bc58a, 360);
  var_7c4d5294acdb33b4.var_522a9e7493ebbef8 = var_9e20c27c258bc58a.size;

  foreach(Blade in var_9e20c27c258bc58a) {
    player thread function_456dd2340d0acf25(Blade, var_f75a378d34a18294, var_ce8eab90ea01b232, var_7c4d5294acdb33b4);
  }

  player thread function_5f27aa19e6958bde(var_9e20c27c258bc58a, duration, var_ce8eab90ea01b232);
  player thread function_18bb16c0552b0bf3(var_ce8eab90ea01b232, var_f75a378d34a18294);
  return true;
}

function private function_18bb16c0552b0bf3(var_ce8eab90ea01b232, var_f75a378d34a18294 = 0) {
  level endon(#"ztron_game_is_over");
  self endon(var_ce8eab90ea01b232);
  self waittill(#"enter_vehicle");

  if(isDefined(self) && !var_f75a378d34a18294) {
    self notify(var_ce8eab90ea01b232);
  }
}

function private function_bb93c96db27a64a2(player, var_ce8eab90ea01b232) {
  level endon(#"ztron_game_is_over");
  player endon(var_ce8eab90ea01b232);
  player endon(#"disconnect");
  self endon(#"death");

  while(isDefined(self)) {
    self waittill(#"trigger", ent);

    if(ent.var_280397aa85f15ab4 || ent.ztron.boss) {
      continue;
    }

    if(isai(ent) && ent.unittype == "zombie") {
      time = gettime();

      if(ent.var_4b2404973226fcf4 > time) {
        continue;
      }

      if(!ent.nogib) {
        ent zombie_knockdown::function_6fc167d4a3590991(self.origin);
        ent namespace_b76ff2659823e89d::function_6903092d09bd9aa8();
      }

      if(randomint(100) < 30) {
        ent thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(randomfloatrange(5, 10), player, "MOD_UNKNOWN");
        ent dodamage(ent.maxhealth >> 1, ent.origin, player, self, "MOD_UNKNOWN");
      } else {
        ent dodamage(ent.health, ent.origin, player, self, "MOD_UNKNOWN");
      }

      ent.var_4b2404973226fcf4 = time + 1000;
    }
  }
}

function private function_5f27aa19e6958bde(var_9e20c27c258bc58a, time, var_ce8eab90ea01b232) {
  self endon(var_ce8eab90ea01b232);
  self endon(#"disconnect");

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  while(time > 0) {
    wait 1;
    time--;

    foreach(Blade in var_9e20c27c258bc58a) {
      if(Blade.lifetime) {
        Blade.lifetime--;
      }
    }
  }

  self notify(var_ce8eab90ea01b232);
}

function private function_456dd2340d0acf25(Blade, var_f75a378d34a18294 = 0, var_ce8eab90ea01b232, var_7c4d5294acdb33b4) {
  if(var_f75a378d34a18294) {
    utility::waittill_any(var_ce8eab90ea01b232, "disconnect", "kill_shield", "death", "clear_active_item");
  } else {
    utility::waittill_any(var_ce8eab90ea01b232, "kill_shield", "disconnect", "clone_shutdown", "death");
  }

  self notify(var_ce8eab90ea01b232);
  namespace_c6844df2197438db::function_7f6675ec960961b3(Blade);
  waitframe();

  if(isDefined(Blade.trigger)) {
    Blade.trigger delete();
  }

  if(isDefined(Blade)) {
    namespace_bf36a39c10a995db::function_21c3b4ab8aa7468d([Blade]);
    var_7c4d5294acdb33b4.var_522a9e7493ebbef8--;

    if(var_7c4d5294acdb33b4.var_522a9e7493ebbef8 <= 0) {
      namespace_bf36a39c10a995db::function_39d7023e3666b11e(var_7c4d5294acdb33b4);
    }

    Blade solid();
    vel = (0, 0, 20);

    if(isDefined(self)) {
      targetpos = (self.origin[0], self.origin[1], Blade.origin[2]);
      vel = Blade.origin - targetpos;
    }

    Blade physicslaunchserver(Blade.origin, vel * 10);
    wait 5;
    Blade delete();
  }
}

function private function_48a9fe78bdd85c17(trigger, player, var_ce8eab90ea01b232) {
  level endon(#"ztron_game_is_over");
  player endon(var_ce8eab90ea01b232);
  setdvarifuninitialized(@ "hash_35c4a63ca4964a23", 0);

  while(isDefined(trigger)) {
    if(getdvarint(@ "hash_35c4a63ca4964a23")) {
      drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));
    }

    waitframe();
  }
}

# /