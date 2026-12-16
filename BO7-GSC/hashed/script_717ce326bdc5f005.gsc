/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_717ce326bdc5f005.gsc
**********************************************/

#using script_353e34c229ca1589;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\playerstats_interface;

#namespace personal_bests;

function private autoexec __init__system__() {
  system::register(#"hash_ee455e8286cd4d42", undefined, &init, undefined);
}

function private function_b3bbbcdc1984dae9(loglevel, var_99a4b0a80bc2ae2) {
  if(loglevel <= getdvarint(@ "hash_eda32f8657027c92")) {
    levelstr = "";

    switch (loglevel) {
      case 0:
        levelstr = "ERROR";
        break;
      case 1:
        levelstr = "WARN";
        break;
      case 2:
        levelstr = "INFO";
        break;
      case 3:
        levelstr = "DEBUG";
        break;
    }

    logstring("[WARZONE_PB]" + "::" + levelstr + " " + var_99a4b0a80bc2ae2);
  }
}

function private init() {
  var_a0ff802a2cd08912 = level.gametypebundle.var_81b432680626c32d ?? 0;

  if(!var_a0ff802a2cd08912) {
    function_b3bbbcdc1984dae9(2, "system init skipped. gametypeBundle not supported.");
    return;
  }

  if(game_utility_mp::privatematch()) {
    function_b3bbbcdc1984dae9(2, "system init skipped. Private match.");
    return;
  }

  utility::registersharedfunc(#"player", #"hash_20c82231856fcf19", &function_6e823c9b29e40b0a);
  callback::add(#"player_connect", &onconnect);
  context = level.gametypebundle.var_3edfdd0dc9fd611f ?? #"br";
  function_b3bbbcdc1984dae9(2, "system init completed with context: " + context);
}

function private function_6e823c9b29e40b0a() {
  if(game_utility_mp::onlinestatsenabled() && !isbot(self)) {
    function_b3bbbcdc1984dae9(3, "updatePersonalBests for:" + self.name);
    context = level.gametypebundle.var_3edfdd0dc9fd611f;

    if(!context) {
      function_b3bbbcdc1984dae9(1, "updatePersonalBests skipped: no personalBestContext on gameTypeBundle");
      return;
    }

    function_51c6c423a856e1cf(context);

    foreach(statkey in [#"damage", #"kills", #"edr"]) {
      function_ed59b326e709a690(statkey, context);
      function_273f3cb094a07764(statkey, context);
    }

    function_d88b6e3938f0c7d0(context);
  }
}

function private function_ed59b326e709a690(statkey, context) {
  switch (statkey) {
    case #"damage":
      var_20683d5fdd7f7566 = #"hash_f602ff0b6d4d45e9";
      break;
    case #"kills":
      var_20683d5fdd7f7566 = #"hash_e96b327054ce5d01";
      break;
    case #"edr":
      var_20683d5fdd7f7566 = #"hash_cdafb284575157a1";
      break;
    default:
      return;
  }

  var_75b2fafbaa142fb1 = function_70947a926f92940e(statkey);

  if(playerstats_interface::getplayerstat(#"lifetimetracker", context, var_20683d5fdd7f7566)) {
    var_a1d2b2888a9ad22f = function_4a2da2920ccacd2b(statkey, context);

    if(var_75b2fafbaa142fb1 > var_a1d2b2888a9ad22f) {
      playerstats_interface::setplayerstat(1, #"lifetimetracker", context, var_20683d5fdd7f7566);
      playerstats_interface::setplayerstat(var_75b2fafbaa142fb1, #"lifetimetracker", context, statkey);
    }

    return;
  }

  playerstats_interface::setplayerstat(1, #"lifetimetracker", context, var_20683d5fdd7f7566);
  playerstats_interface::setplayerstat(var_75b2fafbaa142fb1, #"lifetimetracker", context, statkey);
}

function private function_4a2da2920ccacd2b(statkey, context) {
  return playerstats_interface::getplayerstat(#"lifetimetracker", context, statkey);
}

function private function_75101d4133fd457e(currenttimestamp) {
  debugoffset = getdvarint(@ "hash_17436925c11f3a85", 0);
  var_7938f1d982080906 = 259200;
  var_1bbd2f6f60347dd9 = debugoffset + currenttimestamp + var_7938f1d982080906 - 32400;
  var_a483abaf8d61c440 = int(var_1bbd2f6f60347dd9 / 604800);
  return var_a483abaf8d61c440 * 604800 - var_7938f1d982080906 + 32400;
}

function private function_51c6c423a856e1cf(context) {
  var_3e64b7472522e743 = int(playerstats_interface::getplayerstat(#"weeklytracker", context, #"hash_444cad9f92543015"));
  var_6baba5eb2d591285 = function_75101d4133fd457e(getsystemtime());

  if(var_3e64b7472522e743 != var_6baba5eb2d591285) {
    function_b3bbbcdc1984dae9(3, "Resetting weekly tracking for: " + self.name);

    foreach(statkey in [#"damage", #"kills", #"edr"]) {
      for(i = 0; i < 7; i++) {
        playerstats_interface::setplayerstat(0, #"weeklytracker", context, statkey, i, #"valid");
        playerstats_interface::setplayerstat(0, #"weeklytracker", context, statkey, i, #"value");
      }

      function_452cc7c942985f68(statkey, context);
    }

    playerstats_interface::setplayerstat(var_6baba5eb2d591285, #"weeklytracker", context, #"hash_444cad9f92543015");
  }
}

function private function_273f3cb094a07764(statkey, context) {
  currenttimestamp = getsystemtime();
  debugoffset = getdvarint(@ "hash_17436925c11f3a85", 0);
  var_19bd34f941b2bff0 = currenttimestamp + debugoffset;
  var_6baba5eb2d591285 = function_75101d4133fd457e(currenttimestamp);
  slotindex = int((var_19bd34f941b2bff0 - var_6baba5eb2d591285) / 86400);
  var_75b2fafbaa142fb1 = function_70947a926f92940e(statkey);

  if(playerstats_interface::getplayerstat(#"weeklytracker", context, statkey, slotindex, #"valid")) {
    var_f68efc99c015383b = playerstats_interface::getplayerstat(#"weeklytracker", context, statkey, slotindex, #"value");

    if(var_75b2fafbaa142fb1 > var_f68efc99c015383b) {
      playerstats_interface::setplayerstat(var_75b2fafbaa142fb1, #"weeklytracker", context, statkey, slotindex, #"value");
      playerstats_interface::setplayerstat(1, #"weeklytracker", context, statkey, slotindex, #"valid");
    }
  } else {
    playerstats_interface::setplayerstat(var_75b2fafbaa142fb1, #"weeklytracker", context, statkey, slotindex, #"value");
    playerstats_interface::setplayerstat(1, #"weeklytracker", context, statkey, slotindex, #"valid");
  }

  function_452cc7c942985f68(statkey, context);
}

function private function_452cc7c942985f68(statkey, context) {
  switch (statkey) {
    case #"damage":
      var_1ea69452447a74ca = #"hash_5c29980c6789d32d";
      break;
    case #"kills":
      var_1ea69452447a74ca = #"hash_72803a6f22db4a5d";
      break;
    case #"edr":
      var_1ea69452447a74ca = #"hash_8e3239f84d3f1b1d";
      break;
    default:
      return;
  }

  var_4b31de89fd96d96b = 0;

  for(i = 0; i < 7; i++) {
    var_4b31de89fd96d96b = playerstats_interface::getplayerstat(#"weeklytracker", context, statkey, i, #"valid");

    if(var_4b31de89fd96d96b) {
      break;
    }
  }

  playerstats_interface::setplayerstat(var_4b31de89fd96d96b, #"weeklytracker", context, var_1ea69452447a74ca);
}

function private function_70947a926f92940e(statkey) {
  switch (statkey) {
    case #"damage":
      return (self.pers["damage"] ?? 0);
    case #"kills":
      return (self.pers["kills"] ?? 0);
    case #"edr":
      numkills = self.pers["kills"] ?? 0;
      var_44cc70589cb3d082 = self.pers["assists"] ?? 0;
      var_65cea3b280b591f8 = numkills + var_44cc70589cb3d082;
      var_2d1415c8a412b11 = (self.pers["deaths"] ?? 0) + (!isalive(self) ? 1 : 0);
      var_2d1415c8a412b11 = var_2d1415c8a412b11 > 0 ? var_2d1415c8a412b11 : 1;
      return (float(var_65cea3b280b591f8) / float(var_2d1415c8a412b11));
    default:
      return 0;
  }
}

function private onconnect(params, var_7af93bef0c5a0b68) {
  if(isbot(self)) {
    return;
  }

  function_d88b6e3938f0c7d0(level.gametypebundle.var_3edfdd0dc9fd611f ?? #"");
}

function private function_d88b6e3938f0c7d0(context) {
  function_b3bbbcdc1984dae9(3, "Current stats held by " + self.name + " in: [" + context + "] context");
  timescale = "lifetime";
  var_5cd951723c37068b = playerstats_interface::getplayerstat(#"lifetimetracker", context, #"hash_f602ff0b6d4d45e9");
  damage = playerstats_interface::getplayerstat(#"lifetimetracker", context, #"damage");
  var_8a04ea846f191ac3 = playerstats_interface::getplayerstat(#"lifetimetracker", context, #"hash_e96b327054ce5d01");
  kills = playerstats_interface::getplayerstat(#"lifetimetracker", context, #"kills");
  var_a3f86c1762005a77 = playerstats_interface::getplayerstat(#"lifetimetracker", context, #"hash_cdafb284575157a1");
  edr = playerstats_interface::getplayerstat(#"lifetimetracker", context, #"edr");
  function_b3bbbcdc1984dae9(3, timescale + " {hasLifetimeDamage: " + var_5cd951723c37068b + " damage: " + damage + "}, {hasLifetimeKills: " + var_8a04ea846f191ac3 + " kills: " + kills + "}, {hasLifetimeEDR: " + var_a3f86c1762005a77 + " edr: " + edr + "}");
  timescale = "weekly";
  var_d3724c2caf44af72 = playerstats_interface::getplayerstat(#"weeklytracker", context, #"hash_444cad9f92543015");
  var_5cd951723c37068b = playerstats_interface::getplayerstat(#"weeklytracker", context, #"hash_5c29980c6789d32d");
  var_8a04ea846f191ac3 = playerstats_interface::getplayerstat(#"weeklytracker", context, #"hash_72803a6f22db4a5d");
  var_a3f86c1762005a77 = playerstats_interface::getplayerstat(#"weeklytracker", context, #"hash_8e3239f84d3f1b1d");
  function_b3bbbcdc1984dae9(3, timescale + " {weekStartTimestamp: " + var_d3724c2caf44af72 + " hasWeeklyDamage: " + var_5cd951723c37068b + "}, {hasWeeklyKills: " + var_8a04ea846f191ac3 + "}, {hasWeeklyEDR: " + var_a3f86c1762005a77 + "}");
  var_518b9870a4a37f73 = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"];

  for(i = 0; i < var_518b9870a4a37f73.size; i++) {
    timescale = var_518b9870a4a37f73[i];
    var_5cd951723c37068b = playerstats_interface::getplayerstat(#"weeklytracker", context, #"damage", i, #"valid");
    damage = playerstats_interface::getplayerstat(#"weeklytracker", context, #"damage", i, #"value");
    var_8a04ea846f191ac3 = playerstats_interface::getplayerstat(#"weeklytracker", context, #"kills", i, #"valid");
    kills = playerstats_interface::getplayerstat(#"weeklytracker", context, #"kills", i, #"value");
    var_a3f86c1762005a77 = playerstats_interface::getplayerstat(#"weeklytracker", context, #"edr", i, #"valid");
    edr = playerstats_interface::getplayerstat(#"weeklytracker", context, #"edr", i, #"value");
    function_b3bbbcdc1984dae9(3, timescale + " {valid: " + var_5cd951723c37068b + " damage: " + damage + "}, {valid: " + var_8a04ea846f191ac3 + " kills: " + kills + "}, {valid: " + var_a3f86c1762005a77 + " edr: " + edr + "}");
  }
}