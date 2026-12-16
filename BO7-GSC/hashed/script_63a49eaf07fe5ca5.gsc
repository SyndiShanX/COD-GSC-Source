/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_63a49eaf07fe5ca5.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_2f0a7ae76863c350;

function private autoexec __init__system__() {
  system::register(#"hash_5fefd9ca7b8224af", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"sprinkler", #"use", &Use);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_sprinkler_land_OS", "evt_ztron_pickup_sprinkler_land");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_sprinkler_takeoff_OS", "evt_ztron_pickup_sprinkler_takeoff");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_sprinkler_active_lp", "evt_ztron_pickup_sprinkler_active_lp", 1);
}

function private Use(params) {
  player = params.player;
  origin = player.origin;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  level thread function_b74e366bb1ce2886(player, origin, itemdata.duration);
}

function private function_f0e9541f05df3a68(player) {
  self endon(#"death");
  self endon(#"sprinkler_done");
  player endon(#"disconnect");
  top = self.origin + (0, 0, 32);

  while(true) {
    self rotateTo(self.angles + (0, 15, 0), 0.2);
    wait 0.2;
    forward = anglesToForward(self.angles + (0, 0, 500));
    velocity = forward * (150 + randomintrange(-50, 50));
    BOOST = sin(self.angles[1]);

    if(BOOST < 0) {
      BOOST *= -1;
    }

    up = mapfloat(0, 1, 300, 900, BOOST);
    velocity += (0, 0, up);
    grenade = player launchgrenade("sat_ztron_sprinkler_grenade", top, velocity);
    grenade.team = player.team;
    grenade.owner = player;
    player playRumbleOnEntity("damage_light");
  }
}

function function_b74e366bb1ce2886(player, origin, timeout) {
  var_9b56b6442516007b = origin + (0, 0, 800);
  var_f0eb831efd1c37f4 = utility::spawn_model("tag_origin", var_9b56b6442516007b);
  var_c7e692f44e298558 = spawnscriptable("ztron_sprinkler", var_9b56b6442516007b);
  var_c7e692f44e298558 scriptablesetparententity(var_f0eb831efd1c37f4);

  if(!isDefined(var_f0eb831efd1c37f4) || !isDefined(var_c7e692f44e298558)) {
    return;
  }

  target = getgroundposition(player.origin, 1);

  if(isDefined(player.ztron.vehicle)) {
    target = getgroundposition(player.origin + (0, 0, 100), 64);
  }

  mark = target + (0, 0, 12);
  var_f0eb831efd1c37f4 moveTo(mark, 0.5);
  var_f0eb831efd1c37f4 utility::waittill_any_timeout(1, "movedone");

  if(isDefined(player)) {
    player playRumbleOnEntity("damage_heavy");
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_sprinkler_land_OS", var_9b56b6442516007b);
  var_c7e692f44e298558 setscriptablepartstate("sprinkler", "land");
  physicsexplosionsphere(mark, 200, 128, 50);
  playrumbleonposition("grenade_rumble", mark);
  wait 1;

  if(isDefined(player)) {
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_sprinkler_active_lp", undefined, var_f0eb831efd1c37f4);
    var_c7e692f44e298558 setscriptablepartstate("sprinkler", "active");
    var_f0eb831efd1c37f4 thread function_f0e9541f05df3a68(player);
    timeout = player namespace_5dacfe5e65973b06::function_10777122eee28fa8(timeout);
    player utility::waittill_any_timeout(timeout, "disconnect", "ztron_exit_taken", "ztron_teleporter_taken");
    namespace_c6844df2197438db::function_7f6675ec960961b3(var_f0eb831efd1c37f4);
  }

  var_f0eb831efd1c37f4 notify(#"sprinkler_done");
  var_c7e692f44e298558 setscriptablepartstate("sprinkler", "inactive");
  wait 2;
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_sprinkler_takeoff_OS", var_9b56b6442516007b);
  var_c7e692f44e298558 setscriptablepartstate("sprinkler", "takeoff");
  var_f0eb831efd1c37f4 moveTo(var_9b56b6442516007b, 0.5);
  var_f0eb831efd1c37f4 utility::waittill_any_timeout(1, "movedone");
  var_f0eb831efd1c37f4 delete();
  var_c7e692f44e298558 freescriptable();
}