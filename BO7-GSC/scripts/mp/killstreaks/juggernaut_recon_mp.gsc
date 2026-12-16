/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\juggernaut_recon_mp.gsc
**********************************************************/

#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\juggernaut;
#using scripts\mp\utility\killstreak;
#using scripts\mp\weapons;

#namespace juggernaut_recon_mp;

function autoexec main() {
  utility::registersharedfunc("juggernaut_recon", #"init", &init);
}

function init() {
  utility::registersharedfunc(#"juggernaut_recon", #"initconfig", &function_fe7bf4c56a0b8f53);
  utility::registersharedfunc(#"juggernaut_recon", #"leveldata", &juggernaut_recon_leveldata);
  utility::registersharedfunc(#"juggernaut_recon", #"registeractionset", &function_4f6c28289cf85768);
  utility::registersharedfunc(#"juggernaut_recon", #"dropcratefromscriptedheli", &function_3daa4d55fdb3addb);
  utility::registersharedfunc(#"juggernaut_recon", #"makejuggernaut", &function_d41855cecb9243be);
  utility::registersharedfunc(#"juggernaut_recon", #"watchpickup", &juggernaut_recon_watchpickup);
  utility::registersharedfunc(#"juggernaut_recon", #"hash_f3c35fe786d539d1", &function_31632b31c8202cf7);
  utility::registersharedfunc(#"juggernaut_recon", #"updatemovespeedscale", &juggernaut_recon_updatemovespeedscale);
  utility::registersharedfunc(#"juggernaut_recon", #"allowactionset", &function_ae79923966ee58ba);
  utility::registersharedfunc(#"juggernaut_recon", #"decrementfauxvehiclecount", &juggernaut_recon_decrementfauxvehiclecount);
  utility::registersharedfunc(#"juggernaut_recon", #"incrementfauxvehiclecount", &juggernaut_recon_incrementfauxvehiclecount);
  utility::registersharedfunc(#"juggernaut_recon", #"hash_fd6ae1315c480eef", &function_c778bd3581a66edd);
  utility::registersharedfunc(#"juggernaut_recon", #"hash_c79430724242344c", &juggernaut::jugg_canreload);
  utility::registersharedfunc(#"juggernaut_recon", #"canuseweaponpickups", &juggernaut::jugg_canuseweaponpickups);
}

function function_4f6c28289cf85768() {
  val::group_register("fakeJugg", ["slide", "prone"]);
}

function function_3daa4d55fdb3addb(owner, team, cratetype, position, angles, destination, data, streakinfo) {
  return airdrop::dropcratefromscriptedheli(owner, team, cratetype, position, angles, destination, data, streakinfo);
}

function function_d41855cecb9243be(config, streakinfo) {
  bundle = level.streakglobals.streakbundles["juggernaut_recon"];
  return juggernaut::jugg_makejuggernaut(config, streakinfo, bundle);
}

function function_fe7bf4c56a0b8f53() {
  return juggernaut::jugg_createconfig();
}

function juggernaut_recon_leveldata(ref) {
  return airdrop::getleveldata(ref);
}

function juggernaut_recon_watchpickup(droppingplayer) {
  thread weapons::watchpickup(droppingplayer);
}

function function_31632b31c8202cf7() {
  bundle = level.streakglobals.streakbundles["juggernaut_recon"];
  return bundle.var_7a0015ae5ac7e94a;
}

function juggernaut_recon_updatemovespeedscale() {
  weapons::updatemovespeedscale();
}

function function_ae79923966ee58ba(name, allow) {
  val::group_set(name, allow);
}

function juggernaut_recon_decrementfauxvehiclecount() {
  killstreak::decrementfauxvehiclecount();
}

function juggernaut_recon_incrementfauxvehiclecount() {
  killstreak::incrementfauxvehiclecount();
}

function function_c778bd3581a66edd(streakinfo) {
  if(getdvarint(@ "hash_e33f3513a88f530c", 0)) {
    return true;
  }

  if(killstreak::currentactivevehiclecount() >= killstreak::maxvehiclesallowed() || level.fauxvehiclecount + 1 >= killstreak::maxvehiclesallowed()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/too_many_vehicles");
    }

    return false;
  }

  return true;
}