/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66e2848255f003a2.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_239a365a92ee4476;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_32d93a194074fa6a;
#using script_35ee5e2cef30eea2;
#using script_45e6947be98e16e3;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using script_b5c3028255f05a7;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\armor;

#namespace namespace_f6dd8a5a9a4ae85e;

function private autoexec __init__system__() {
  system::register(#"hash_f1e30c37fc11d10a", #"br_ftue", undefined, &post_main);
}

function post_main() {
  if(getdvarint(@ "hash_f2fe1c66207a3882", 0)) {
    namespace_44e8cefed76aa88e::function_feeeaf4be5bd0641(&function_69d58ce278635296);
    utility::registersharedfunc(#"ftue", #"hash_8003d8d4e79536cc", &function_fff9742a58fd8853);
  }
}

function function_69d58ce278635296() {
  ftue_tip::function_d454ba9425f5164c(39, "matchTacmap");
  ftue_tip::function_d454ba9425f5164c(35, "matchMove", &function_5f40afcfabcc811a, &function_632d75591835138b);
  ftue_tip::function_d454ba9425f5164c(40, "matchBuyStation", &function_383989164d6947be);
  ftue_tip::function_d454ba9425f5164c(41, "matchContracts", &function_8e7dd81fb1dfcb9);
  ftue_tip::function_d454ba9425f5164c(42, "matchVehicle", &function_29a3189e8cd7ccfe);
  ftue_tip::function_d454ba9425f5164c(43, "matchLoadoutDrops", &function_7defb44feb548fc0);
  ftue_tip::function_d454ba9425f5164c(44, "matchClosingCircle", &function_bbaacccd47ff41ad);
  ftue_tip::function_d454ba9425f5164c(45, "matchKillEnemy", &function_b9acaaee6946028a);
  ftue_tip::function_d454ba9425f5164c(46, "prematchArmorPlate", &function_7d58f3b0eaa9de07);
  ftue_tip::function_d454ba9425f5164c(50, "matchGulag", &function_94e6a4e0446116f6);
  ftue_tip::function_d454ba9425f5164c(51, "matchReviving", &function_f16e4bdf3fb607b5);
  ftue_tip::function_d454ba9425f5164c(52, "matchBuyBack", &function_e2e2349ab9d3cb01);
  ftue_tip::function_d454ba9425f5164c(53, "matchStaticBuyStation");
  ftue_tip::function_d454ba9425f5164c(54, "matchStaticLoadoutDrop");

  if(getdvarint(@ "hash_9ca05ad5a307aace", 0) == 1) {
    ftue_tip::function_d454ba9425f5164c(47, "TacMapBuyStation", undefined, &function_7f93fd816329d931);
    ftue_tip::function_d454ba9425f5164c(48, "TacMapContract", undefined, &function_9b2491591964413);
    ftue_tip::function_d454ba9425f5164c(49, "TacMapLoadoutDrop", undefined, &function_24b68ec2d75c94ca);
  }
}

function function_fff9742a58fd8853() {
  return false;
}

function function_5f40afcfabcc811a(params) {
  return self isonground();
}

function function_632d75591835138b(tipid, notificationid) {
  self setftuetipid(level.ftuetips_table[#"prematchshoot"].id);
  waitframe();
  self setftuetipid(level.ftuetips_table[#"prematchmove"].id);
  waitframe();
  self notify(#"hash_326f272aeeb9057");
}

function function_383989164d6947be(params) {
  return namespace_727c07157c884ff5::function_ab3300532cd9a40f(1500);
}

function function_8e7dd81fb1dfcb9(params) {
  tablet = namespace_5c4d20478f7c27fb::function_68f2ccbc07be54d(1000);
  return isDefined(tablet);
}

function function_29a3189e8cd7ccfe(params) {
  vehicle = vehicle::function_2ecc2cc1999058a2(3500);
  return vehicle;
}

function function_7defb44feb548fc0(params) {
  var_83a852dd48d458ec = ftue_loadout::function_70e44dcf20375ded();

  if(!var_83a852dd48d458ec) {
    return false;
  }

  var_e33007e788481556 = sortbydistancecullbyradius(var_83a852dd48d458ec, self.origin, 3500);
  return var_e33007e788481556.size > 0;
}

function function_bbaacccd47ff41ad(params) {
  return level.br_circle.circleindex >= 1;
}

function function_b9acaaee6946028a(params) {
  return level.br_circle.circleindex >= 2;
}

function function_7d58f3b0eaa9de07(params) {
  return armor::function_22290101992e4874() > 0;
}

function function_94e6a4e0446116f6(params) {
  return br_public::isplayeringulag();
}

function function_f16e4bdf3fb607b5(params) {
  if(self.team) {
    foreach(player in teams::getteamdata(self.team, "players")) {
      if(player != self && player.inlaststand) {
        return true;
      }
    }
  }

  return false;
}

function function_e2e2349ab9d3cb01(params) {
  if(self.team) {
    foreach(player in teams::getteamdata(self.team, "players")) {
      if(player != self) {
        if(!player::isreallyalive(player) && !player ftue_player::function_9d071da696dadadd()) {
          return true;
        }
      }
    }
  }

  return false;
}

function function_20e8ed5be7df8b43() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  level endon(#"endgame");

  for(var_fbcf925a4a966dfd = 0; !var_fbcf925a4a966dfd; var_fbcf925a4a966dfd = 1) {
    self waittill(#"luinotifyserver", channel, class);

    if(channel == "buy_menu_option_selected" || channel == "buy_menu_open") {}
  }

  ftue_tip::function_c9cca7ed21647155(#"buy_station");
  waitframe();
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  waitframe();
  self notify(#"hash_326f272aeeb9057");
}

function function_7f93fd816329d931(tipid, notificationid) {
  thread function_20e8ed5be7df8b43();
  waitframe();
  self notify(#"hash_326f272aeeb9057");
}

function function_4de35be9d4e84087() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  var_6c7bdefb3a465f71 = 0;

  while(!var_6c7bdefb3a465f71) {
    var_6c7bdefb3a465f71 = self.activities.var_8c40c952c3b561f4.size > 0;
    waitframe();
  }

  ftue_tip::function_c9cca7ed21647155(#"contract");
  waitframe();
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  waitframe();
  self notify(#"hash_326f272aeeb9057");
}

function function_9b2491591964413(tipid, notificationid) {
  thread function_4de35be9d4e84087();
  waitframe();
  self notify(#"hash_326f272aeeb9057");
}

function function_2b3c4208cb4eaf22() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  var_d531b5112faf946b = 0;

  while(!var_d531b5112faf946b) {
    self waittill(#"luinotifyserver", channel, class);

    if(channel == "open_loadout_bag") {
      var_d531b5112faf946b = 1;
    }

    waitframe();
  }

  ftue_tip::function_c9cca7ed21647155(#"loadout_equip");
  waitframe();
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  waitframe();
  self notify(#"hash_326f272aeeb9057");
}

function function_24b68ec2d75c94ca(tipid, notificationid) {
  thread function_2b3c4208cb4eaf22();
  waitframe();
  self notify(#"hash_326f272aeeb9057");
}