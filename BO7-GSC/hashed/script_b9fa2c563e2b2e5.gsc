/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b9fa2c563e2b2e5.gsc
*********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4f9ce8d249a99f4a;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace namespace_41b4175cf8944fb;

function private autoexec __init__system__() {
  system::register(#"hash_93b49a4454504018", undefined, &function_ed52a8ec6cf195d8, undefined);
}

function function_ed52a8ec6cf195d8() {
  level thread function_b0902416e99b2aaf();
}

function function_b0902416e99b2aaf() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_dae9777bc22ff8fe", &function_cf1f3a863c07a9e7, &function_b8a3b0d03d0e7f22);
}

function function_cf1f3a863c07a9e7() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level callback::add(#"player_spawned", &function_7614e173462e94b);
  level callback::add("energy_mine_ball_spawned", &function_dbf83e382e07d4db);

  if(level.var_926e98bf69477553["super_toxic_growth"]) {
    level.var_13067a485f31e10d = level.var_926e98bf69477553["super_toxic_growth"].var_ea637cbf53813f21;
    level.var_926e98bf69477553["super_toxic_growth"].var_ea637cbf53813f21 = 60;
  }

  foreach(player in level.players) {
    player thread function_7614e173462e94b();
  }

  level.var_cdca5e730e05bc39 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function private function_7614e173462e94b(params) {
  self notify(#"hash_8d149549cb0a22e0");
  self endon(#"hash_8d149549cb0a22e0");
  self endon(#"disconnect");
  level endon(#"hash_ab3f1f51b15781de");

  while(true) {
    var_c0c4324d255baab3 = supers_mp::getcurrentsuper();
    var_857afd4c6e880e88 = supers_mp::issuperready();
    var_cc92601a4645e247 = supers_mp::getsuperpointsneeded();
    var_1bb81fd0858d75e1 = getdvarint(@ "hash_fdb7725b39c391e1", 20);
    var_3a56159a96aa1dfb = var_cc92601a4645e247 / var_1bb81fd0858d75e1;

    if(isalive(self) && !player::isinlaststand(self) && !var_857afd4c6e880e88) {
      superpointsmod = level.var_8a3e2af27738ffdc[var_c0c4324d255baab3.staticdata.ref] ?? level.superpointsmod;
      var_6510b7df9c4e1e6 = ceil(var_3a56159a96aa1dfb / superpointsmod);
      supers_mp::givesuperpoints(var_6510b7df9c4e1e6, undefined, 1);
    }

    wait 1;
  }
}

function function_b8a3b0d03d0e7f22() {
  level callback::remove(#"player_spawned", &function_7614e173462e94b);
  level notify(#"hash_ab3f1f51b15781de");
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 0;
  level callback::remove("energy_mine_ball_spawned", &function_dbf83e382e07d4db);

  if(level.var_926e98bf69477553["super_toxic_growth"]) {
    level.var_926e98bf69477553["super_toxic_growth"].var_ea637cbf53813f21 = level.var_13067a485f31e10d;
  }

  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_d3bf5c32e7a64eb1) {
    if(isalive(zombie)) {
      zombie namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x63>");
}

function private function_eb037271d5fb2c78(dmg_struct) {
  idamage = dmg_struct.idamage;
  player = dmg_struct.eattacker;
  player function_aad22aaf576cc06a();
  var_9908bb4c86f01f8f = player.var_568623dc77af5450 || player.var_532710ae5158b6ee || player.var_57436ea3d87868a1.size > 0 || player.var_6cf1e7b5b0da21cb.size > 0 || player.var_fdcbfd6a003e7629;

  if(!player utility::ent_flag("field_upgrade_in_use") && !var_9908bb4c86f01f8f && !player supers_mp::issuperinuse() && !player function_81c9ea95369ab7a(dmg_struct.sweapon)) {
    idamage *= 0;
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  } else {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  }

  return idamage;
}

function private function_81c9ea95369ab7a(sweapon) {
  if(sweapon.var_1616e6fbba9a722d == % "energy_mine") {
    return true;
  }

  if(sweapon.var_1616e6fbba9a722d == % "toxic_growth") {
    return true;
  }

  if(sweapon.var_1616e6fbba9a722d == % "mary_paris") {
    return true;
  }

  if(sweapon.var_1616e6fbba9a722d == % "tesla_storm") {
    return true;
  }

  if(isDefined(self.var_f63c536af17c9d97) && self.var_f63c536af17c9d97 + 5000 > gettime()) {
    return true;
  }

  if(weapon::issuperweapon(sweapon)) {
    return true;
  }

  var_897afd39d0a1399c = self.super.weaponobj;
  var_28ad4d962dc90b43 = self.tacticalsuper.weaponobj;

  if(var_897afd39d0a1399c == sweapon || var_28ad4d962dc90b43 == sweapon) {
    return true;
  }

  return false;
}

function private on_zombie_ai_spawned(params) {
  namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
}

function private function_dbf83e382e07d4db(params) {
  params.var_6fdd2f80be44e1bf endon(#"death");
  wait 45;

  if(params.var_6fdd2f80be44e1bf) {
    params.var_6fdd2f80be44e1bf.var_ab7ed321b7eab6e3 = 1;
  }
}

function private function_aad22aaf576cc06a() {
  if(self.var_6cf1e7b5b0da21cb.size > 0) {
    foreach(key, toxic_growth in self.var_6cf1e7b5b0da21cb) {
      if(!toxic_growth.var_dcee11752ff222a4) {
        self.var_6cf1e7b5b0da21cb[key] = undefined;

        if(isint(key)) {
          function_cdc669dbc8ea2101(self.var_6cf1e7b5b0da21cb);
        }
      }
    }
  }
}