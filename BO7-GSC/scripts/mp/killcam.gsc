/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killcam.gsc
**************************************/

#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4ca4a30b15eb95bb;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_607ef68f7eca6183;
#using script_629fd7d4479d556d;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using script_7fbd05e331c8c231;
#using script_9b5f893c39bde3a;
#using script_cab104f5bd3bf3d;
#using scripts\common\callbacks;
#using scripts\common\game_utility;
#using scripts\common\math;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\execution;
#using scripts\mp\final_killcam;
#using scripts\mp\gamelogic;
#using scripts\mp\playerlogic;
#using scripts\mp\potg;
#using scripts\mp\spectating;
#using scripts\mp\supers;
#using scripts\mp\weaponrank;

#namespace killcam;

function init() {
  level.killcam = getmatchrulesdata("commonOption", "showKillcam");
  level.killcammiscitems = [];
  scriptbundle = getscriptbundle(level.projectbundle.misckillcam);

  for(row = 0; true; row++) {
    id = scriptbundle.items[row].id;

    if(!isDefined(id) || id == "") {
      break;
    }

    id = int(id);
    weapon = scriptbundle.items[row].weapon;

    if(!isDefined(weapon) || weapon == "") {
      assertmsg("<dev string:x24>" + id + "<dev string:x3e>");
      break;
    }

    assert(!isDefined(level.killcammiscitems[weapon]), "<dev string:x54>" + weapon + "<dev string:x68>");
    level.killcammiscitems[weapon] = id;
  }

  if(getcodegate(#"hash_17448692c34a2cd2")) {
    namespace_ebe8e779e2f749fd::init();
  }
}

function setkillcamentity(killcamentity) {
  self.killcament = killcamentity;
}

function getkillcamentity(attacker, einflictor, objweapon, meansofdeath) {
  if(!(isDefined(attacker) && isDefined(einflictor) && isDefined(objweapon)) || attacker == einflictor && !isagent(attacker)) {
    return;
  }

  if(usesattackeraskillcamentity(attacker, einflictor, objweapon, meansofdeath)) {
    return;
  }

  if(usesvehiclekillcamentityrelay(attacker, einflictor, objweapon, meansofdeath)) {
    return einflictor.killcament;
  }

  switch (objweapon.basename) {
    case #"hash_1d6b88bde28b109a":
    case #"hash_1ed1da8a2c218aa7":
    case #"hash_2b2cfdf125b4764d":
    case #"hash_2cdebdb0a44e94e6":
    case #"hash_44ac662b86af3e18":
    case #"hash_4e86f50e99575707":
    case #"hash_55b3daf553a1271e":
    case #"hash_5e3fa526a48eaaa5":
    case #"hash_8c12df11df01f306":
    case #"hash_ad2fa1c82f49345d":
    case #"hash_badacfdae124cc01":
    case #"hash_d9cbc629e947d1b7":
    case #"hash_eec4a41906598dfc":
    case #"hash_f085b57dce639767":
    case #"hash_f89fb49cf58b70a5":
      return (einflictor.killcament ?? einflictor);
    case #"hash_7273a0f3a411b112":
    case #"hash_91a48ebfd2d03a40":
    case #"hash_996849dc6e47c18f":
    case #"hash_aae52fc2913829d0":
    case #"hash_c124ad09158500e9":
    case #"hash_db653a4972b3c13b":
    case #"hash_e4dc94c459367249":
      if(isnoneweaponinflictor(einflictor) || isenvironmentalinflictor(einflictor)) {
        return einflictor.killcament;
      }

      break;
  }

  if(utility::isdestructibleweapon(objweapon.basename) || weapon::isbombsiteweapon(objweapon.basename)) {
    if(isDefined(einflictor.killcament) && !attacker killstreak::attackerinremotekillstreak()) {
      return einflictor.killcament;
    } else {
      return;
    }
  }

  if(isbrgamemode() && getdvarint(@ "hash_19f870e5ffafa391", 1)) {
    if(function_7fc919a1c9f67107(attacker, einflictor, objweapon, meansofdeath)) {
      return;
    }
  }

  return einflictor.killcament ?? einflictor;
}

function usesattackeraskillcamentity(attacker, inflictor, objweapon, meansofdeath) {
  switch (objweapon.basename) {
    case #"hash_104394c101679f9e":
    case #"hash_1a9da8a4fac9fde4":
    case #"hash_1e6ad4ef0904a0f1":
    case #"hash_1eb643f396ea8577":
    case #"hash_1ee2bbd1bc80ea9a":
    case #"hash_20305144649233ed":
    case #"hash_284c201e9a29be96":
    case #"hash_3188799009d92bfe":
    case #"hash_45ceddfcaeac7e1f":
    case #"hash_4620e3fcaeed2ee7":
    case #"hash_4f9064f9a7a4b7d1":
    case #"hash_507c24a8f53354fe":
    case #"hash_62a9688b69906271":
    case #"hash_708fb6e22f87a3a4":
    case #"hash_762483ae7dc25761":
    case #"hash_80d39fa6a58bf503":
    case #"hash_83d55c8dbb9f72ba":
    case #"hash_85ea99fcbe4116a4":
    case #"hash_8d7aa4b158a0e9a9":
    case #"hash_96c95d40bbc6020d":
    case #"hash_9a70af630b5b1849":
    case #"hash_9b89ea95df7dfadb":
    case #"hash_a49fac234083ff01":
    case #"hash_a622e958420b92a0":
    case #"hash_b1091bccb52690e0":
    case #"hash_b8c7008e1d8543df":
    case #"hash_b8cade6c5881b1bf":
    case #"hash_bb463b7f255eafce":
    case #"hash_c5c19fe9ae40cd0c":
    case #"hash_c8c513d28ea4c65a":
    case #"hash_d30bcd7e470500f3":
    case #"hash_d4532f8e0fa86548":
    case #"hash_d78eda24c2fd8252":
    case #"hash_e1e4906cafc3af9d":
    case #"hash_fb16cb1874aef0ed":
    case #"hash_fd9c279f85990dad":
    case #"hash_fe08358bc8f9a34a":
      return true;
  }

  return false;
}

function function_7fc919a1c9f67107(attacker, einflictor, objweapon, meansofdeath) {
  if(!isPlayer(attacker)) {
    return false;
  }

  if(!isDefined(meansofdeath) && meansofdeath != "MOD_CRUSH") {
    return false;
  }

  if(!isDefined(einflictor.killcament) && isDefined(einflictor.classname) && isDefined(einflictor.owner)) {
    if(einflictor.classname == "script_brushmodel") {
      return true;
    }
  }

  return false;
}

function usesvehiclekillcamentityrelay(attacker, inflictor, objweapon, meansofdeath) {
  if(!isDefined(inflictor)) {
    return 0;
  }

  if(!inflictor vehicle::is_vehicle()) {
    return 0;
  }

  switch (meansofdeath) {
    case #"hash_3c20f39c73a1422b":
    case #"hash_571e46e17a3cf2e3":
    case #"hash_66cb246f3e55fbe2":
    case #"hash_c22b13f81bed11f0":
      return 1;
    default:
      return 0;
  }
}

function prekillcamnotify(attacker) {
  if(isDefined(attacker) && !isagent(attacker)) {
    streamassets = [];

    if(isDefined(self.class) && isDefined(self.classstruct)) {
      playerassets = playerlogic::getplayerassets(self.classstruct);
      streamassets[streamassets.size] = playerassets;
    }

    if(isDefined(attacker.class) && isDefined(attacker.classstruct)) {
      attackerassets = attacker playerlogic::getplayerassets(attacker.classstruct);
      streamassets[streamassets.size] = attackerassets;
    }

    if(streamassets.size > 0) {
      playerlogic::loadplayerassets(streamassets, 1);
    }

    if(isDefined(attacker.damagetrigger) && attacker.damagetrigger.code_classname == "trigger_hurt") {
      if(isDefined(attacker.team)) {
        team = attacker.team;
      } else {
        team = "neutral";
      }

      attacker makeentitysentient(team);

      if(!isDefined(level.var_5092ad40df5693fd) || [[level.var_5092ad40df5693fd]]()) {
        self predictstreamposuntilcleared(attacker getEye());
      }

      return;
    }

    if(!isDefined(level.var_5092ad40df5693fd) || [[level.var_5092ad40df5693fd]]()) {
      attackerpos = attacker.origin;

      if(isalive(attacker)) {
        attackerpos = attacker getEye();
      }

      self predictstreamposuntilcleared(attackerpos);
    }

    if(isPlayer(attacker)) {
      self loadcustomizationplayerview(attacker);
    }
  }
}

function makekillcamdata(einflictor, inflictoragentinfo, attackernum, killcamentityindex, killcamentitystarttime, killcamlookatentityindex, killcamentstickstolookatent, objweapon, offsettime, maxtime, attacker, victim, smeansofdeath, attackerloadoutperks, skippable, doslowmo, var_c9f36c9b6da231a2) {
  killcamstruct = spawnStruct();
  killcamstruct.einflictor = einflictor;
  killcamstruct.inflictoragentinfo = inflictoragentinfo;
  killcamstruct.attackernum = attackernum;
  killcamstruct.killcamentityindex = killcamentityindex;
  killcamstruct.killcamentitystarttime = killcamentitystarttime;
  killcamstruct.killcamlookatentityindex = killcamlookatentityindex;
  killcamstruct.killcamentstickstolookatent = killcamentstickstolookatent;
  killcamstruct.objweapon = objweapon;
  killcamstruct.offsettime = offsettime;
  killcamstruct.maxtime = maxtime;
  killcamstruct.attacker = attacker;
  killcamstruct.victim = victim;
  killcamstruct.smeansofdeath = smeansofdeath;
  killcamstruct.attackerloadoutperks = attackerloadoutperks;
  killcamstruct.skippable = skippable;
  killcamstruct.doslowmo = doslowmo;
  killcamstruct.var_c9f36c9b6da231a2 = var_c9f36c9b6da231a2;

  if(isDefined(attacker.health) && attacker.maxhealth > 0) {
    killcamstruct.attackerhealthratio = int(clamp(attacker.health / attacker.maxhealth * 127, 0, 127));
  } else {
    killcamstruct.attackerhealthratio = 127;
  }

  if(isDefined(attacker)) {
    killcamstruct.streampos = attacker.origin;
    killcamstruct.attackerlastspawntime = attacker.lastspawntime;
  } else if(isDefined(victim)) {
    killcamstruct.streampos = victim.origin;
  }

  if(smeansofdeath == "MOD_EXECUTION") {
    killcamstruct.executionref = execution::execution_getrefbyplayer(attacker);
  }

  return killcamstruct;
}

function dokillcamfromstruct(killcamstruct, predelay, var_802f80bd23922f6b, isfinalkillcam, var_612317b05b573f6b) {
  killcam(killcamstruct.einflictor, killcamstruct.inflictoragentinfo, killcamstruct.attackernum, killcamstruct.killcamentityindex, killcamstruct.killcamentitystarttime, killcamstruct.killcamlookatentityindex, killcamstruct.killcamentstickstolookatent, killcamstruct.objweapon, predelay, killcamstruct.offsettime, killcamstruct.attackerlastspawntime, var_802f80bd23922f6b, killcamstruct.maxtime, killcamstruct.attacker, killcamstruct.victim, killcamstruct.smeansofdeath, killcamstruct.attackerloadoutperks, killcamstruct.skippable, killcamstruct.doslowmo, killcamstruct.attackerhealthratio, isfinalkillcam, killcamstruct.var_c9f36c9b6da231a2, var_612317b05b573f6b);
}

function calckillcamtimes(einflictor, inflictoragentinfo, attacker, attackernum, victim, maxtime, predelay, objweapon, var_802f80bd23922f6b, delayedtime, smeansofdeath, attackerlastspawntime, killcamentitystarttime) {
  if(getDvar(@ "scr_killcam_time", "") == "") {
    weaponrootname = getweaponrootstring(objweapon);
    var_685fdc1e78dd117a = namespace_2be4972bbff8c613::function_739f75dbc29564c4(objweapon.basename);

    if(level.showingfinalkillcam) {
      if(smeansofdeath == "MOD_EXECUTION" || smeansofdeath == "MOD_MELEE_TAKEDOWN") {
        camtime = 4;
      } else if(game_utility::getgametype() == "arena" || game_utility::getgametype() == "rogue") {
        if(attacker.recentkillcount > 1) {
          camtime = 4 + level.maxkillcamdelay - delayedtime;
        } else {
          camtime = 1.5 + level.maxkillcamdelay - delayedtime;
        }
      } else {
        camtime = 4 + level.maxkillcamdelay - delayedtime;
      }
    } else if(isDefined(var_685fdc1e78dd117a)) {
      camtime = [[var_685fdc1e78dd117a]](einflictor, attacker, victim);
    } else if(objweapon.basename == "artillery_mp") {
      camtime = 2.25;
    } else if(objweapon.basename == "hover_jet_proj_mp") {
      camtime = 3;
    } else if(namespace_2be4972bbff8c613::function_ba84a9360f330de9(objweapon)) {
      camtime = 1.5;
    } else if(objweapon.basename == "toma_proj_mp" || objweapon.basename == "toma_proj_t10_mp") {
      camtime = 2.5;
    } else if(objweapon.basename == "cruise_proj_mp") {
      camtime = 3;
    } else if(objweapon.basename == "javelin_mp") {
      camtime = 8;
    } else if(issubstr(objweapon.basename, "remotemissile_")) {
      camtime = 5;
    } else if(einflictor.sentrytype == "multiturret") {
      camtime = 2;
    } else if(objweapon.basename == "hellstorm_cluster_bomb_proj_mp" || objweapon.basename == "skewer_proj_mp") {
      camtime = min((gettime() - killcamentitystarttime) / 1000 - 2, 5);
    } else if(!var_802f80bd23922f6b || var_802f80bd23922f6b > 5) {
      camtime = 5;
    } else if(weaponrootname == "frag_grenade" || objweapon.basename == "frag_grenade_short_mp" || objweapon.basename == "semtex_mp" || objweapon.basename == "semtexproj_mp" || objweapon.basename == "mortar_shell__mp" || objweapon.basename == "cluster_grenade_mp" || objweapon.basename == "sticky_grenade_mp") {
      camtime = 4.25;
    } else if(objweapon.basename == "loitering_munition_proj_mp") {
      camtime = 3;
    } else if(objweapon.basename == "dna_nuke_mp") {
      camtime = 3;
    } else {
      camtime = 2.5;
    }
  } else {
    camtime = getdvarfloat(@ "scr_killcam_time");
  }

  if(camtime > maxtime) {
    camtime = maxtime;
  }

  var_88520675ebe63ade = einflictor.var_8b68b6fb97e62852 ?? attacker.var_8b68b6fb97e62852;

  if(camtime > var_88520675ebe63ade) {
    camtime = var_88520675ebe63ade;
  }

  if(camtime < level.framedurationseconds) {
    camtime = level.framedurationseconds;
  }

  if(game_utility::getgametype() == "arena" || game_utility::getgametype() == "rogue") {
    postdelay = 1;

    if(smeansofdeath == "MOD_EXECUTION" || smeansofdeath == "MOD_MELEE_TAKEDOWN") {
      postdelay = 3;
    }
  } else if(objweapon.basename == "rcxd") {
    var_13ba754b80174bad = level.streakglobals.streakbundles["rcxd"];
    postdelay = var_13ba754b80174bad.explosioncamduration ?? 0;
  } else if(getDvar(@ "scr_killcam_posttime", "") == "") {
    postdelay = 2;
  } else {
    postdelay = getdvarfloat(@ "scr_killcam_posttime");

    if(postdelay < level.framedurationseconds) {
      postdelay = level.framedurationseconds;
    }
  }

  if(attackernum < 0 || !isDefined(attacker)) {
    return;
  }

  if(!isDefined(attacker) || isagent(attacker) || isagent(einflictor)) {
    attackernum = victim getentitynumber();
  }

  killcamtimes = namespace_2be4972bbff8c613::trimkillcamtime(inflictoragentinfo, attacker, camtime, postdelay, predelay, maxtime, attackerlastspawntime);

  if(!isDefined(killcamtimes)) {
    return;
  }

  assert(isDefined(killcamtimes.camtime));
  assert(isDefined(killcamtimes.postdelay));
  assert(isDefined(killcamtimes.killcamlength));
  assert(isDefined(killcamtimes.killcamoffset));
  return killcamtimes;
}

function function_915d4a211548b897(maxduration) {
  self.var_8b68b6fb97e62852 = maxduration;
}

function setkilledbyuiomnvar(killedbyplayer) {
  self setclientomnvar(o "ui_killcam_killedby_id", killedbyplayer getentitynumber());
}

function function_50cdb30e6c954395(attacker) {
  if(isDefined(attacker.equipment["primary"])) {
    self setclientomnvar(o "hash_38f8aecfeef73ba6", attacker.equipment["primary"]);
  } else {
    self setclientomnvar(o "hash_38f8aecfeef73ba6", "none");
  }

  if(isDefined(attacker.equipment["secondary"])) {
    self setclientomnvar(o "hash_5a8f94725a5375f0", attacker.equipment["secondary"]);
    return;
  }

  self setclientomnvar(o "hash_5a8f94725a5375f0", "none");
}

function function_53819d908304673c(attacker) {
  var_e1020abe367f943c = attacker perkpackage::perkpackage_getfirstfieldupgrade();

  if(var_e1020abe367f943c) {
    self setclientomnvar(o "hash_3c903a66a6aeed2f", var_e1020abe367f943c);
  }

  var_e1020dbe367f9ad5 = attacker perkpackage::perkpackage_getsecondfieldupgrade();

  if(var_e1020dbe367f9ad5) {
    self setclientomnvar(o "hash_3c903766a6aee4ec", var_e1020dbe367f9ad5);
  }

  var_86996e2e310ad5dc = attacker function_d9033e72a0c972ab();
  self setclientomnvar(o "hash_36995bfcd566e7ca", var_86996e2e310ad5dc);
}

function setupkillcamui(attacker, victim, objweapon, killcamtimes, var_802f80bd23922f6b, attackerloadoutperks) {
  if(namespace_e4660467b9c59405::isgameparticipant(attacker)) {
    if(isPlayer(attacker)) {
      setkilledbyuiomnvar(attacker);
      self setclientomnvar(o "hash_ceda0e3f6cb341a6", victim getentitynumber());
      self loadcustomizationplayerview(attacker);
      hud_editor::function_8618046cf533c449(attacker);
    }

    function_50cdb30e6c954395(attacker);
    function_53819d908304673c(attacker);

    if(weapon::iskillstreakweapon(objweapon.basename) && !weapon::function_ea0f95c57e71d5b4(objweapon.basename)) {
      namespace_2be4972bbff8c613::setkillcamkillstreaktypeomnvars(objweapon);
    } else if(level.allowperks && isDefined(attackerloadoutperks)) {
      extraperksarray = attacker.pers["loadoutExtraPerks"];

      if(isDefined(attacker.perks[level.var_d846c03ec30479ec])) {
        attackerloadoutperks = ["specialty_specialist"];
      }

      perks::setomnvarsforperklist("ui_killcam_killedby_perk", attackerloadoutperks, extraperksarray);
    }
  }

  forcerespawn = getmatchrulesdata("commonOption", "forceRespawn");

  if(var_802f80bd23922f6b && !level.gameended || isDefined(self) && !level.gameended || forcerespawn == 0 && !level.gameended) {
    self setclientomnvar(o "hash_7335c2adcc7b3ee5", "skip");
  } else if(!level.gameended) {
    self setclientomnvar(o "hash_7335c2adcc7b3ee5", "respawn");
  } else {
    self setclientomnvar(o "hash_7335c2adcc7b3ee5", "none");
  }

  namespace_2be4972bbff8c613::setkillcamuitimer(killcamtimes.killcamlength);
}

function queueforkillcam() {
  level.numplayerswaitingtoenterkillcam++;
  var_8609db8eeaf6c223 = 1;

  if(level.showingfinalkillcam && isbrgamemode()) {
    var_8609db8eeaf6c223 = 5;
  }

  delayedtime = level.framedurationseconds * int(floor((level.numplayerswaitingtoenterkillcam - 1) / var_8609db8eeaf6c223));
  level.maxkillcamdelay = delayedtime;

  if(delayedtime > 0) {
    println("<dev string:x7a>" + level.numplayerswaitingtoenterkillcam);
    wait delayedtime;
  }

  waitframe();
  level.numplayerswaitingtoenterkillcam--;
  return delayedtime;
}

function function_7c7e772e516e1c91() {
  if(isPlayer(self)) {
    isskipped = 0;
    var_82feadfa7fc87286 = math::round_float(self.killcamlength, 1, 1);
    var_e699dd467a3731b0 = math::round_float(self.killcamwatchtime, 1, 1);

    if(var_e699dd467a3731b0 < var_82feadfa7fc87286) {
      isskipped = 1;
    }

    self dlog_recordplayerevent("dlog_event_match_killcam", ["time_spent", self.killcamwatchtime, "is_skipped", isskipped]);
  }
}

function killcam(einflictor, inflictoragentinfo, attackernum, killcamentityindex, killcamentitystarttime, killcamlookatentityindex, killcamentstickstolookatent, objweapon, predelay, offsettime, attackerlastspawntime, var_802f80bd23922f6b, maxtime, attacker, victim, smeansofdeath, attackerloadoutperks, skippable, doslowmo, attackerhealthratio, isfinalkillcam, var_c9f36c9b6da231a2, var_612317b05b573f6b) {
  self endon(#"disconnect");
  self endon(#"spawned");
  self endon(#"hash_7e8d32f0c3b05274");
  self.var_193ef53f6ce54cf2 = 1;
  self.var_77bfa3a09cf89200 = 0;

  if(!level.var_52ec0ab267f26a6e) {
    level endon(#"game_ended");
  }

  utility::callsharedfunc(#"super_evg", #"hash_314641d812217c9", attacker);
  player::printspawnmessage("killcam::killcam() START");
  resetplayeromnvarsonkillcam();

  if(attackernum < 0 || !isDefined(attacker)) {
    self notify(#"killcam_canceled");

    if(isfinalkillcam) {
      self setclientomnvar(o "post_game_state", 1);
    }

    if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
      logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "killcam - !IsDefined deathTime ");
    }

    self.var_77bfa3a09cf89200 = 1;
    return;
  }

  delayedtime = queueforkillcam();
  killcamtimes = calckillcamtimes(einflictor, inflictoragentinfo, attacker, attackernum, victim, maxtime, predelay, objweapon, var_802f80bd23922f6b, delayedtime, smeansofdeath, attackerlastspawntime, killcamentitystarttime);

  if(!(isDefined(killcamtimes) && isDefined(killcamtimes.killcamoffset) && isDefined(victim)) || level.var_a5ecc4fd7d64db7b) {
    self notify(#"killcam_canceled");

    if(isfinalkillcam) {
      self setclientomnvar(o "post_game_state", 1);
    }

    if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
      logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "killcam - killcamTimes, killcamTimes.killcamoffset, victim");
    }

    self.var_77bfa3a09cf89200 = 1;
    return;
  }

  if(killcamtimes.camtime < 0.1) {
    if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
      logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "killcam - killcamTimes.camtime < MIN_KILLCAM_TIME_TO_PLAY");
    }

    self.var_77bfa3a09cf89200 = 1;
    return;
  }

  if(isfinalkillcam) {
    self setclientomnvar(o "post_game_state", 3);
    self setclientomnvar(o "ui_killcam_victim_or_attacker", 1);

    if(self iscodcaster()) {
      self setclientomnvar(o "ui_killcam_killedby_health_ratio", attackerhealthratio);
    }

    self playlocalsound("final_killcam_in");

    if(isDefined(level.gamemodebundle.var_ea62e097837e641)) {
      self setsoundsubmix(level.gamemodebundle.var_ea62e097837e641);
    } else {
      self setclienttriggeraudiozonepartial("killcam", "mix");
    }
  }

  setupkillcamui(attacker, victim, objweapon, killcamtimes, var_802f80bd23922f6b, attackerloadoutperks);

  if(isPlayer(attacker)) {
    self loadcustomizationplayerview(attacker);
  }

  if(isDefined(level.var_4c05236cc4daf4b1) && isDefined(einflictor.racecar)) {
    self playlocalsound(level.var_4c05236cc4daf4b1);
  }

  function_c76b2cee06b5ccec();
  namespace_2be4972bbff8c613::beginarchiveplayback(attackernum, killcamtimes.killcamoffset, killcamtimes.killcamlength, offsettime);
  var_cb565c2fef9ebb22 = namespace_2be4972bbff8c613::setkillcamerastyle(einflictor, inflictoragentinfo, attackernum, victim, killcamentityindex, killcamtimes, objweapon);

  if(!var_cb565c2fef9ebb22) {
    thread namespace_2be4972bbff8c613::setkillcamentity(killcamentityindex, killcamtimes.killcamoffset, killcamentitystarttime, killcamlookatentityindex, killcamentstickstolookatent, var_c9f36c9b6da231a2);
  }

  if(!level.var_52ec0ab267f26a6e) {
    thread endedkillcamcleanup(isfinalkillcam);
  }

  waitframe();

  if(!isDefined(self)) {
    self.var_77bfa3a09cf89200 = 1;
    return;
  }

  namespace_2be4972bbff8c613::checkkillcamtruncation(killcamtimes.killcamoffset);
  killcamtimes.camtime = self.archivetime - level.framedurationseconds - predelay;
  killcamtimes.killcamlength = killcamtimes.camtime + killcamtimes.postdelay;
  self.killcamlength = killcamtimes.killcamlength;

  if(killcamtimes.camtime <= 0) {
    println("<dev string:xa9>");
    killcamcleanup(1, undefined, isfinalkillcam);

    if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
      logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "killcam - killcamTimes.camtime <= 0");
    }

    self.var_77bfa3a09cf89200 = 1;
    return;
  }

  self.killcam = 1;

  if(level.gametypebundle.var_49ce0ad53035f21d) {
    function_b4f62e3fd89ab149(victim, attacker, objweapon);
  }

  if(level.projectbundle.var_495d0715d1913107) {
    var_612317b05b573f6b = var_612317b05b573f6b ?? (isfinalkillcam ? self : victim);
    function_aad7f77ecd7c12ef(var_612317b05b573f6b, attacker, objweapon);
  }

  thread spawnedkillcamcleanup(isfinalkillcam);

  if(doslowmo) {
    thread namespace_2be4972bbff8c613::dokillcamslowmo(killcamtimes.camtime, isfinalkillcam);
  }

  if(!isDefined(skippable) || skippable) {
    thread waitskipkillcambutton(var_802f80bd23922f6b);

    if(isDefined(self.setspawnpoint) && utility::callsharedfunc(#"hash_ddfd165eca1acbee", #"hash_34e67067fbad9026")) {
      thread function_323adf1d2a49a4d5();
    }

    thread waitskipkillcamkbmortouch();
  }

  if(getdvarint(@ "hash_6a04bab2b440c5eb", 0)) {
    thread killstreaks::function_7205e0336ce572f3();
  }

  if(isfinalkillcam) {
    thread final_killcam::finalkillcamplaybackbegin();
  }

  thread namespace_2be4972bbff8c613::endkillcamifnothingtoshow();

  if(!isbot(self)) {
    thread resetstreamerposhint();
  }

  self.killcamwatchtime = gettime();
  namespace_2be4972bbff8c613::waittillkillcamover();
  self.killcamwatchtime = (gettime() - self.killcamwatchtime) / 1000;

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["timeWatchingKillcams"])) {
      self.leaderboarddata["timeWatchingKillcams"] = self.leaderboarddata["timeWatchingKillcams"] + self.killcamwatchtime;
    }

    if(isDefined(level.leaderboardfunc["timeWatchingKillcams"])) {
      [[level.leaderboardfunc["timeWatchingKillcams"]]](self, self.killcamwatchtime);
    }

    assert(isint(self.killcamwatchtime) || isfloat(self.killcamwatchtime), "<dev string:xfa>");

    if(isDefined(self.pers["timeWatchingKillcams"])) {
      self.pers["timeWatchingKillcams"] = self.pers["timeWatchingKillcams"] + self.killcamwatchtime;
    }
  }

  if(level.usespawnselection && level.gamemodebundle.var_d64395ce43bd0786) {
    game_utility::fadetoblackforplayer(self, 1, 0);
  }

  killcamcleanup(1, undefined, isfinalkillcam);
  function_7c7e772e516e1c91();
  player::printspawnmessage("killcam::killcam() COMPLETE");
}

function function_c76b2cee06b5ccec() {
  waitframe();
  self setsoundsubmix(level.gamemodebundle.var_dcb1c4fe8b1c245c ?? "iw9_mp_core_killcam_mix");
}

function resetstreamerposhint() {
  self endon(#"disconnect");
  utility::waittill_any_timeout(0.15, "killcam_canceled", "spawned");

  if(!isDefined(level.var_5092ad40df5693fd) || [[level.var_5092ad40df5693fd]]()) {
    self clearpredictedstreampos();
  }

  if(level.showingfinalkillcam) {
    gamelogic_mp::predictandclearintermissionstreaming();
  }
}

function function_ba9ea462f1caede2(killedbyplayer) {
  perksarray = [];

  if(isDefined(killedbyplayer.perks)) {
    foreach(key, index in killedbyplayer.perks) {
      if(!level.perkbundles[key].hideinkillcam) {
        perksarray[perksarray.size] = key;
      }
    }
  } else if(isDefined(killedbyplayer.pers)) {
    foreach(perkarr in ["loadoutStandardPerks", "loadoutExtraPerks"]) {
      if(isDefined(killedbyplayer.pers[perkarr])) {
        foreach(perk in killedbyplayer.pers[perkarr]) {
          if(perk != "" && perk != "none" && perk != "specialty_null" && !arraycontains(perksarray, perk) && !level.perkbundles[perk].hideinkillcam) {
            perksarray[perksarray.size] = perk;
          }
        }
      }
    }
  }

  extraperksarray = killedbyplayer.pers["loadoutExtraPerks"];

  if(isDefined(killedbyplayer.perks[level.var_d846c03ec30479ec])) {
    perksarray = ["specialty_specialist"];
  }

  perks::setomnvarsforperklist("ui_killcam_killedby_perk", perksarray, extraperksarray);
}

function function_9d9ce324fbb14cae(spectateplayer, objweapon, smeansofdeath) {
  equipmenttype = weapon::getequipmenttype(objweapon);

  if(smeansofdeath == "MOD_EXECUTION") {
    setkillcamexecutiontypeomnvars(execution::execution_getrefbyplayer(spectateplayer));
    return;
  }

  if(!isDefined(objweapon)) {
    namespace_2be4972bbff8c613::setkillcamkilledbyitemomnvars(-1, -1);
    return;
  }

  if(weapon::iskillstreakweapon(objweapon.basename) && !weapon::function_ea0f95c57e71d5b4(objweapon.basename)) {
    namespace_2be4972bbff8c613::setkillcamkillstreaktypeomnvars(objweapon);
    return;
  }

  if(isDefined(supers_mp::getsuperrefforsuperweapon(objweapon))) {
    setkillcamsupertypeomnvars(objweapon);
    return;
  }

  if(equipmenttype == "lethal" || equipmenttype == "tactical") {
    setkillcamequipmenttypeomnvars(objweapon);
    return;
  }

  if(isDefined(level.killcammiscitems[objweapon.basename])) {
    setkillcammisctypeomnvars(level.killcammiscitems[objweapon.basename]);
    return;
  }

  rootweaponname = weapon::getweaponrootname(objweapon.basename);
  var_19938a13c1bf5a0a = weapon::function_16ff7d597f441100();
  var_46dec494ffe4f795 = -1;

  if(isDefined(var_19938a13c1bf5a0a) && arraycontains(var_19938a13c1bf5a0a, rootweaponname)) {
    var_46dec494ffe4f795 = function_f02c63b99c9614c9(var_19938a13c1bf5a0a, rootweaponname) + 1;
  }

  if(!isDefined(var_46dec494ffe4f795) || var_46dec494ffe4f795 < 0) {
    namespace_2be4972bbff8c613::setkillcamkilledbyitemomnvars(-1, -1);
    return;
  }

  self setclientomnvar(o "hash_31567b1cae9f40dd", objweapon.variantid ?? -1);
  namespace_2be4972bbff8c613::setkillcamkilledbyitemomnvars(0, var_46dec494ffe4f795);
  namespace_2be4972bbff8c613::function_9740a1c0ad1f3945(rootweaponname, objweapon);
}

function setuppotgui(spectateplayer, durationsec, objweapon, smeansofdeath) {
  setkilledbyuiomnvar(spectateplayer);
  function_50cdb30e6c954395(spectateplayer);
  function_53819d908304673c(spectateplayer);
  hud_editor::function_8618046cf533c449(spectateplayer);
  function_ba9ea462f1caede2(spectateplayer);
  function_9d9ce324fbb14cae(spectateplayer, objweapon, smeansofdeath);
  function_439f86166bc0777f(spectateplayer, objweapon);
  namespace_2be4972bbff8c613::setkillcamuitimer(durationsec);
}

function function_4ee45dfd828c326a(var_5df854f1f75793cf) {
  self endon(#"disconnect");
  bundle = level.gametypebundle;

  if(!bundle.var_dbfef9e875cfe5cd || getdvarint(@ "hash_e7de718c66439cdc") == 0) {
    return;
  }

  timescale = bundle.var_6c5b6ac487dc538d;
  var_307eeeaa27455b9b = bundle.var_96d710fa131d8707;
  var_99314d52f73a4a5 = bundle.var_698177567b17f779 + var_307eeeaa27455b9b;
  var_9d68dfe2c0d0a70c = bundle.var_e07ff5865f3db440;

  if(var_5df854f1f75793cf) {
    self setclientomnvar(o "hash_a1d92e6fdd652295", 1);
  } else {
    self setclientomnvar(o "hash_a1d92e6fdd652295", 0);
  }

  self playlocalsound("uin_potg_sequence_enter");
  wait bundle.var_1ab82ab5f11c9d35;
  setslowmotion(1, timescale, var_307eeeaa27455b9b);
  wait var_99314d52f73a4a5;
  setslowmotion(timescale, 1, var_9d68dfe2c0d0a70c);
  wait var_9d68dfe2c0d0a70c;

  if(var_5df854f1f75793cf) {
    self setclientomnvar(o "hash_a1d92e6fdd652295", 0);
    return;
  }

  self setclientomnvar(o "hash_a1d92e6fdd652295", 1);
}

function potg_killcam(spectateentity, psoffsettime, starttimems, endtimems, var_436b3e70a30366ae, killcamentindex, var_b20557e718d46daf, killcamlookatentityindex, killcamentstickstolookatent, objweapon, killtimes, smeansofdeath, var_5df854f1f75793cf) {
  self endon(#"disconnect");
  prekillcamnotify(spectateentity);
  resetplayeromnvarsonkillcam();
  function_aad7f77ecd7c12ef(self, spectateentity, objweapon);
  var_a7446692f5fc38c2 = spectateentity getentitynumber();

  if(isPlayer(spectateentity)) {
    self loadcustomizationplayerview(spectateentity);
  }

  archivestarttimems = getpotgstarttime();
  var_74f7df8e07c18fdd = starttimems < archivestarttimems ? archivestarttimems : starttimems;
  var_926e42885f6c191e = getpotgduration();
  archiveendtimems = archivestarttimems + var_926e42885f6c191e;
  var_ba3b32fb2c49af54 = endtimems > archiveendtimems ? archiveendtimems : endtimems;
  logstring("^5[POTG] archiveStartTimeMS: " + archivestarttimems);
  logstring("^5[POTG] startTimeMS: " + starttimems);
  logstring("^5[POTG] archiveEndTimeMS: " + archiveendtimems);
  logstring("^5[POTG] endTimeMS: " + endtimems);
  logstring("^5[POTG] POTG duration: " + var_926e42885f6c191e);
  potg::function_b81e83c33eb842b0(starttimems, endtimems, var_74f7df8e07c18fdd, var_ba3b32fb2c49af54);
  curtimems = gettime();
  var_f2d46d25cefa163d = (curtimems - var_74f7df8e07c18fdd) / 1000;
  var_58d84236519ae1ea = (curtimems - var_ba3b32fb2c49af54) / 1000;
  durationsec = (var_ba3b32fb2c49af54 - var_74f7df8e07c18fdd) / 1000;
  setuppotgui(spectateentity, durationsec, objweapon, smeansofdeath);
  self.archiveusepotg = 1;
  namespace_2be4972bbff8c613::beginarchiveplayback(var_a7446692f5fc38c2, var_f2d46d25cefa163d, durationsec, psoffsettime);
  waitframe();

  if(!isDefined(self)) {
    return;
  }

  namespace_2be4972bbff8c613::checkkillcamtruncation(var_f2d46d25cefa163d);
  self.killcamlength = self.archivetime - var_58d84236519ae1ea;
  self.killcam = 1;
  thread function_4ee45dfd828c326a(var_5df854f1f75793cf);
  self notify(#"begin_killcam");
  thread game_utility_mp::setuipostgamefade(0);

  if(level.gametypebundle.var_c6dba97e65cd67ce) {
    level thread game_utility::fadetoblackforplayer(self, 0, 0.25);
  }

  if(level.gametypebundle.var_fb22f25b78f78dbc && function_4042d2fbe6237835(#"hash_d34e6c10fc9b9b7b")) {
    level.gametypebundle.var_fb22f25b78f78dbc = 0;
  }

  if(level.gametypebundle.var_fb22f25b78f78dbc) {
    thread function_c6e71031ac2dbfc6(killtimes, var_74f7df8e07c18fdd);
  } else {
    thread function_59db08795e48429c(var_436b3e70a30366ae, var_74f7df8e07c18fdd);
  }

  thread function_a159020a08702913(var_74f7df8e07c18fdd, killcamentindex, var_b20557e718d46daf, killcamlookatentityindex, killcamentstickstolookatent);
  namespace_2be4972bbff8c613::waittillkillcamover();
  potgkillcamcleanup();
}

function function_59db08795e48429c(var_436b3e70a30366ae, var_40d317b9f76c4fbc) {
  self endon(#"disconnect");
  bundle = level.gametypebundle;
  timescale = bundle.var_56a50532f16538ec ?? getdvarfloat(@ "hash_d952d2e72a0e732c");
  var_99314d52f73a4a5 = bundle.var_28be330fd112e79b ?? getdvarfloat(@ "hash_fabdb68e639538db");
  var_9c7aca1b018dde20 = bundle.var_f0931e376cffbeba ?? getdvarfloat(@ "hash_c569e9f2a667d24f");

  if(!isDefined(var_99314d52f73a4a5) || var_99314d52f73a4a5 <= 0) {
    return;
  }

  var_2333ef99d1390b63 = (var_436b3e70a30366ae - var_40d317b9f76c4fbc) / 1000;

  if(var_2333ef99d1390b63 - var_9c7aca1b018dde20 > 0) {
    wait var_2333ef99d1390b63 - var_9c7aca1b018dde20;
  }

  callback::callback(#"hash_2b0737f47cfada7e");
  self function_c598d80eef0b4166("uin_potg_slowmo_enter");
  setslowmotion(1, timescale, var_9c7aca1b018dde20);
  wait var_99314d52f73a4a5;
  self function_c598d80eef0b4166("uin_potg_slowmo_exit");
  setslowmotion(timescale, 1, var_9c7aca1b018dde20);
}

function function_a159020a08702913(var_40d317b9f76c4fbc, entindex, var_b20557e718d46daf, killcamlookatentityindex, killcamentstickstolookatent) {
  if(!isDefined(entindex)) {
    return;
  }

  var_2418f5c44ff881f3 = (var_b20557e718d46daf - var_40d317b9f76c4fbc) / 1000;

  if(var_2418f5c44ff881f3 > 0) {
    wait var_2418f5c44ff881f3;

    if(!isDefined(self)) {
      return;
    }
  }

  self.killcamentity = entindex;

  if(isDefined(killcamlookatentityindex)) {
    self.killcamentitylookat = killcamlookatentityindex;
  }

  if(isDefined(killcamentstickstolookatent)) {
    self setkillcamentstickstolookatent(killcamentstickstolookatent);
  }
}

function function_ee110d2f6a737516(killtimes, var_40d317b9f76c4fbc) {
  bundle = level.gametypebundle;
  timescale = bundle.var_2e5e027c4c38b88f ?? 0.25;
  var_99314d52f73a4a5 = bundle.var_c687467038208a3a ?? 0.25;
  var_9c7aca1b018dde20 = bundle.var_eb6c23600a97d58f ?? 0.25;
  var_17029c51a9845357 = bundle.var_ea6364589d4cd440 ?? 0.25;
  var_83a16af32fbafe3c = bundle.var_4b62384c760bb6ac ?? 3;
  var_81c76188d8e19e92 = bundle.var_e497c6fd2c261674 ?? 1.5;
  var_face63935f7c13d4 = bundle.var_56a50532f16538ec ?? getdvarfloat(@ "hash_d952d2e72a0e732c");
  var_d6a6e841d6ccb434 = bundle.var_28be330fd112e79b ?? getdvarfloat(@ "hash_fabdb68e639538db");
  var_3c1b7f91779d539d = bundle.var_f0931e376cffbeba ?? getdvarfloat(@ "hash_c569e9f2a667d24f");
  index = 0;
  timeline = [];
  var_fac9135c7d27504c = undefined;

  while(index < killtimes.size) {
    var_7f443318de42990e = index == killtimes.size - 1;
    var_a2f138fa115c8e06 = killtimes[index];
    var_87e873e63debf265 = (var_a2f138fa115c8e06 - var_40d317b9f76c4fbc) / 1000;

    if(!var_7f443318de42990e) {
      var_7fe10a0eddbf98be = killtimes[index + 1];
      var_fac9135c7d27504c = (var_7fe10a0eddbf98be - var_a2f138fa115c8e06) / 1000;
    }

    var_9a6f01d1a096a220 = undefined;

    if(index != 0) {
      var_9a6f01d1a096a220 = timeline[timeline.size - 1];
    }

    entertimescale = var_7f443318de42990e ? var_face63935f7c13d4 : timescale;
    exittimescale = !var_7f443318de42990e && var_fac9135c7d27504c > var_83a16af32fbafe3c ? var_81c76188d8e19e92 : 1;
    lerpduration = var_7f443318de42990e ? var_3c1b7f91779d539d : var_9c7aca1b018dde20;
    var_a7cf0db07f6c1573 = var_17029c51a9845357 + lerpduration;
    shouldexit = !var_7f443318de42990e && var_fac9135c7d27504c > var_a7cf0db07f6c1573;
    var_6b17a8c228524df4 = 0;
    var_eefe9321877f0f5e = 0;

    if(index == 0) {
      var_6b17a8c228524df4 = 1;
    } else if(var_9a6f01d1a096a220.enter) {
      if(shouldexit) {
        var_eefe9321877f0f5e = 1;
      }
    } else if(var_9a6f01d1a096a220.exit) {
      var_6b17a8c228524df4 = 1;
    }

    if(var_6b17a8c228524df4) {
      event = spawnStruct();
      event.enter = 1;
      event.eventtime = var_87e873e63debf265 - var_17029c51a9845357;
      event.timescale = entertimescale;
      event.lerpduration = lerpduration;
      timeline[timeline.size] = event;

      if(shouldexit) {
        var_eefe9321877f0f5e = 1;
      }
    }

    if(var_eefe9321877f0f5e) {
      eventtime = var_6b17a8c228524df4 ? var_87e873e63debf265 + var_99314d52f73a4a5 : var_87e873e63debf265;
      event = spawnStruct();
      event.exit = 1;
      event.eventtime = eventtime;
      event.timescale = exittimescale;
      event.lerpduration = lerpduration;
      timeline[timeline.size] = event;
    }

    index++;
  }

  if(timeline.size > 0) {
    var_9a6f01d1a096a220 = timeline[timeline.size - 1];
    event = spawnStruct();
    event.exit = 1;
    event.eventtime = var_9a6f01d1a096a220.eventtime + var_d6a6e841d6ccb434;
    event.timescale = 1;
    event.lerpduration = var_3c1b7f91779d539d;
    timeline[timeline.size] = event;
  }

  return timeline;
}

function function_c6e71031ac2dbfc6(killtimes, var_40d317b9f76c4fbc) {
  timeline = function_ee110d2f6a737516(killtimes, var_40d317b9f76c4fbc);
  output = [];
  starttime = undefined;

  foreach(event in timeline) {
    if(!isDefined(starttime)) {
      starttime = event.eventtime;
    }

    line = "[" + event.eventtime - starttime + "]" + (event.enter ? " E-" : "") + (event.exit ? " X-" : "") + "T= " + event.timescale;
    output[output.size] = line;
    logprint(line);
  }

  level thread function_8f20ef8445230bdc(output);

  currenttimescale = 1;
  index = 0;
  lasteventtime = 0;

  while(index < timeline.size) {
    event = timeline[index];
    var_fde73ff5b4f1ae2b = event.eventtime - lasteventtime;
    lasteventtime = event.eventtime;

    if(var_fde73ff5b4f1ae2b > 0) {
      wait var_fde73ff5b4f1ae2b;
    }

    setslowmotion(currenttimescale, event.timescale, event.lerpduration);
    currenttimescale = event.timescale;
    index++;
  }
}

function function_5d0d2d13110b9d60(killtimes, var_40d317b9f76c4fbc) {
  timescale = 0.33;
  var_99314d52f73a4a5 = 0.75;
  var_9c7aca1b018dde20 = 0.5;
  var_17029c51a9845357 = 0.75;
  bundle = level.gametypebundle;
  var_face63935f7c13d4 = bundle.var_56a50532f16538ec ?? getdvarfloat(@ "hash_d952d2e72a0e732c");
  var_d6a6e841d6ccb434 = bundle.var_28be330fd112e79b ?? getdvarfloat(@ "hash_fabdb68e639538db");
  var_3c1b7f91779d539d = bundle.var_f0931e376cffbeba ?? getdvarfloat(@ "hash_c569e9f2a667d24f");
  currenttimescale = 1;
  fasttimescale = 2;

  for(index = 0; index < killtimes.size; index++) {
    var_7f443318de42990e = index == killtimes.size - 1;
    var_1365c76d0506406 = var_7f443318de42990e ? var_face63935f7c13d4 : timescale;
    duration = var_7f443318de42990e ? var_d6a6e841d6ccb434 : var_99314d52f73a4a5;
    lerpduration = var_7f443318de42990e ? var_3c1b7f91779d539d : var_9c7aca1b018dde20;
    finaltimescale = var_7f443318de42990e ? 1 : fasttimescale;
    var_939916a593321947 = var_7f443318de42990e ? 1 : var_17029c51a9845357;
    var_a2f138fa115c8e06 = killtimes[index];
    var_26724dc16ab5f25a = var_40d317b9f76c4fbc;

    if(index > 0) {
      var_26724dc16ab5f25a = killtimes[index - 1];
    }

    var_87e873e63debf265 = (var_a2f138fa115c8e06 - var_26724dc16ab5f25a) / 1000;
    var_8c34ec865c83fade = 1;

    if(!var_7f443318de42990e) {
      var_7fe10a0eddbf98be = killtimes[index + 1];
      var_fac9135c7d27504c = (var_7fe10a0eddbf98be - var_a2f138fa115c8e06) / 1000;
      finaltimescale = var_fac9135c7d27504c > 3 ? fasttimescale : 1;
      var_8c34ec865c83fade = var_fac9135c7d27504c > duration + var_939916a593321947 + lerpduration;
    }

    level thread function_8f20ef8445230bdc("<dev string:x120>" + index + 1 + "<dev string:x127>" + var_87e873e63debf265 + "<dev string:x142>" + currenttimescale + "<dev string:x15d>" + var_8c34ec865c83fade + "<dev string:x178>" + var_7f443318de42990e);

    if(var_87e873e63debf265 - var_939916a593321947 > 0) {
      wait var_87e873e63debf265 - var_939916a593321947;
    }

    self playlocalsound("uin_potg_slowmo_enter");
    setslowmotion(currenttimescale, var_1365c76d0506406, lerpduration);
    currenttimescale = var_1365c76d0506406;

    level thread function_8f20ef8445230bdc("<dev string:x120>" + index + 1 + "<dev string:x193>" + "<dev string:x142>" + currenttimescale + "<dev string:x15d>" + var_8c34ec865c83fade + "<dev string:x178>" + var_7f443318de42990e);

    if(var_8c34ec865c83fade) {
      level thread function_8f20ef8445230bdc("<dev string:x120>" + index + 1 + "<dev string:x1a1>" + duration + "<dev string:x142>" + currenttimescale + "<dev string:x15d>" + var_8c34ec865c83fade + "<dev string:x178>" + var_7f443318de42990e);

      wait duration;
      self playlocalsound("uin_potg_slowmo_exit");
      setslowmotion(currenttimescale, finaltimescale, lerpduration);
      currenttimescale = finaltimescale;

      level thread function_8f20ef8445230bdc("<dev string:x120>" + index + 1 + "<dev string:x1bc>" + lerpduration + "<dev string:x142>" + currenttimescale + "<dev string:x15d>" + var_8c34ec865c83fade + "<dev string:x178>" + var_7f443318de42990e);

      wait lerpduration;
    }
  }
}

function function_8f20ef8445230bdc(output) {
  self notify(#"hash_a6312d3712c5df9f");
  self endon(#"hash_a6312d3712c5df9f");

  if(!isarray(output)) {
    output = [output];
  }

  starty = 750;
  stepy = 30;

  while(true) {
    foreach(index, line in output) {
      printtoscreen2d(500, starty + stepy * index, line, (1, 1, 1), 3, 1);
    }

    waitframe();
  }
}

function potgkillcamcleanup() {
  self.killcam = undefined;
  spectating::setspectatepermissions();
  player::updatesessionstate("dead");
  player::clearkillcamstate();
  self notify(#"killcam_ended");
}

function setkillcamnormalweaponomnvars(objweapon, smeansofdeath, einflictor, executionref, attacker) {
  if(smeansofdeath == "MOD_EXECUTION") {
    setkillcamexecutiontypeomnvars(executionref);
    return;
  }

  if(!isDefined(objweapon) || objweapon.basename == "none") {
    namespace_2be4972bbff8c613::clearkillcamattachmentomnvars();
    return;
  }

  if(isDefined(einflictor.glgrenadeparent)) {
    equipmenttype = undefined;
    objweapon = einflictor.glgrenadeparent;
    einflictor = undefined;
  } else {
    equipmenttype = weapon::getequipmenttype(objweapon);
  }

  if(isDefined(supers_mp::getsuperrefforsuperweapon(objweapon))) {
    setkillcamsupertypeomnvars(objweapon);
    return;
  }

  if(equipmenttype == "lethal" || equipmenttype == "tactical") {
    setkillcamequipmenttypeomnvars(objweapon);
    return;
  }

  if(level.gamemodebundle.var_b8686b90947d6097 && (equipmenttype == "tertiary" || equipmenttype == "equipment_other")) {
    setkillcamequipmenttypeomnvars(objweapon);
    return;
  }

  if(isDefined(level.killcammiscitems[objweapon.basename])) {
    setkillcammisctypeomnvars(level.killcammiscitems[objweapon.basename]);
    return;
  }

  setkillcamweapontypeomnvars(objweapon, einflictor, attacker);
}

function private function_c2abdab2929339aa(value) {
  player = getentbynum(value);

  if(!isPlayer(player)) {
    return;
  }

  player notify(#"kc_respawn");
}

function waitskipkillcambutton(var_802f80bd23922f6b) {
  self endon(#"disconnect");
  self endon(#"killcam_ended");

  if(!isai(self)) {
    self notifyonplayercommand("kc_respawn", "+usereload");
    self notifyonplayercommand("kc_respawn", "+activate");
    ui::lui_registercallback("kc_respawn_lui", &function_c2abdab2929339aa);
    self waittill(#"kc_respawn");

    if(isDefined(level.var_4c05236cc4daf4b1)) {
      thread namespace_2be4972bbff8c613::function_520f48ae7cc39a2d();
    }

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["skippedKillcams"])) {
        self.leaderboarddata["skippedKillcams"] = self.leaderboarddata["skippedKillcams"] + 1;
      }

      if(isDefined(level.leaderboardfunc["skippedKillcams"])) {
        [[level.leaderboardfunc["skippedKillcams"]]](self, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:xfa>");

      if(isDefined(self.pers["skippedKillcams"])) {
        self.pers["skippedKillcams"] = self.pers["skippedKillcams"] + 1;
      }
    }

    player::printspawnmessage("killcam::waitSkipKillcamButton() Killcam SKIPPED");
    self notify(#"abort_killcam");

    if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
      logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "waitSkipKillcamButton - abort_killcam");
    }
  }
}

function waitskipkillcamkbmortouch() {
  self endon(#"disconnect");
  self endon(#"killcam_ended");
  self endon(#"abort_killcam");

  if(self usingtouch()) {
    while(!self jumpbuttonPressed()) {
      waitframe();
    }
  } else {
    while(self usinggamepad() || !self jumpbuttonPressed()) {
      waitframe();
    }
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["skippedKillcams"])) {
      self.leaderboarddata["skippedKillcams"] = self.leaderboarddata["skippedKillcams"] + 1;
    }

    if(isDefined(level.leaderboardfunc["skippedKillcams"])) {
      [[level.leaderboardfunc["skippedKillcams"]]](self, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:xfa>");

    if(isDefined(self.pers["skippedKillcams"])) {
      self.pers["skippedKillcams"] = self.pers["skippedKillcams"] + 1;
    }
  }

  player::printspawnmessage("killcam::waitSkipKillcamKBMOrTouch() Killcam SKIPPED");
  self notify(#"abort_killcam");

  if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
    logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "waitSkipKillcamKBMOrTouch - abort_killcam");
  }
}

function function_323adf1d2a49a4d5() {
  self endon(#"disconnect");
  self endon(#"killcam_ended");

  if(!isai(self)) {
    self notifyonplayercommand("kc_respawn_no_tac_insert", "+movedown");
    self notifyonplayercommand("kc_respawn_no_tac_insert", "+stance");
    self waittill(#"kc_respawn_no_tac_insert");
    self.var_9d8a3645acc6a4d9 = 1;

    if(isDefined(level.var_4c05236cc4daf4b1)) {
      thread namespace_2be4972bbff8c613::function_520f48ae7cc39a2d();
    }

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["skippedKillcams"])) {
        self.leaderboarddata["skippedKillcams"] = self.leaderboarddata["skippedKillcams"] + 1;
      }

      if(isDefined(level.leaderboardfunc["skippedKillcams"])) {
        [[level.leaderboardfunc["skippedKillcams"]]](self, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:xfa>");

      if(isDefined(self.pers["skippedKillcams"])) {
        self.pers["skippedKillcams"] = self.pers["skippedKillcams"] + 1;
      }
    }

    player::printspawnmessage("killcam::waitSkipKillcamButton() Killcam SKIPPED");
    self notify(#"abort_killcam");

    if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
      logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "waitSkipTacInsertButton - abort_killcam");
    }
  }
}

function spawnedkillcamcleanup(isfinalkillcam) {
  self endon(#"disconnect");
  self endon(#"killcam_ended");
  self waittill(#"spawned");
  killcamcleanup(0, undefined, isfinalkillcam);
}

function endedkillcamcleanup(isfinalkillcam) {
  self endon(#"disconnect");
  self endon(#"killcam_ended");
  level waittill(#"game_ended");
  killcamcleanup(1, 1, isfinalkillcam);
}

function killcamcleanup(updatesession, gameended, isfinalkillcam) {
  namespace_2be4972bbff8c613::clearkillcamomnvars();
  self.killcam = undefined;
  namespace_2be4972bbff8c613::setcinematiccamerastyle("unknown", -1, -1);
  spectating::setspectatepermissions(gameended);
  player::clearkillcamstate();

  if(updatesession && !gameended) {
    player::updatesessionstate("dead");
  }

  self notify(#"killcam_ended");

  if(level.doingkillcamslowmo) {
    setslowmotion(0.25, 1, 1);
    level.doingkillcamslowmo = undefined;
  }

  self clearsoundsubmix(level.gamemodebundle.var_dcb1c4fe8b1c245c ?? "iw9_mp_core_killcam_mix");

  if(isDefined(level.gamemodebundle.var_ea62e097837e641)) {
    self clearsoundsubmix(level.gamemodebundle.var_ea62e097837e641);
  } else {
    self clearsoundsubmix("iw9_mp_killcam");
  }

  if(isfinalkillcam) {
    self setclientomnvar(o "post_game_state", 1);
  }
}

function setkillcamweapontypeomnvars(objweapon, einflictor, attacker) {
  objweapon = attacker weapon_utility::function_8097c50c526bd683(objweapon);
  objweapon = weapon::mapweapon(objweapon, einflictor);
  rootweaponname = weapon::function_170e300815e9c1a2(objweapon);
  var_19938a13c1bf5a0a = weapon::function_16ff7d597f441100();
  var_46dec494ffe4f795 = -1;

  if(isDefined(var_19938a13c1bf5a0a) && arraycontains(var_19938a13c1bf5a0a, rootweaponname)) {
    var_46dec494ffe4f795 = function_f02c63b99c9614c9(var_19938a13c1bf5a0a, rootweaponname) + 1;
  }

  self setclientomnvar(o "ui_weapon_pickup", 0);

  if(!isDefined(var_46dec494ffe4f795) || var_46dec494ffe4f795 < 0) {
    namespace_2be4972bbff8c613::setkillcamkilledbyitemomnvars(-1, -1);
    return;
  }

  if(isDefined(objweapon.variantid)) {
    self setclientomnvar(o "hash_31567b1cae9f40dd", objweapon.variantid);
  } else {
    self setclientomnvar(o "hash_31567b1cae9f40dd", -1);
  }

  namespace_2be4972bbff8c613::setkillcamkilledbyitemomnvars(0, var_46dec494ffe4f795);
  namespace_2be4972bbff8c613::function_9740a1c0ad1f3945(rootweaponname, objweapon);
}

function setkillcamsupertypeomnvars(objweapon) {
  ref = supers_mp::getsuperrefforsuperweapon(objweapon);
  id = supers_mp::getsuperid(ref);
  namespace_2be4972bbff8c613::setkillcamkilledbyitemomnvars(2, id);
  namespace_2be4972bbff8c613::clearlootweaponomnvars();
  namespace_2be4972bbff8c613::clearkillcamattachmentomnvars();
}

function setkillcamequipmenttypeomnvars(objweapon) {
  equipmentref = equipment_mp::getequipmentreffromweapon(objweapon);
  equipmentinfo = equipment_mp::getequipmenttableinfo(equipmentref);

  if(isDefined(equipmentinfo)) {
    namespace_2be4972bbff8c613::setkillcamkilledbyitemomnvars(3, equipmentinfo.id);
  }

  namespace_2be4972bbff8c613::clearlootweaponomnvars();
  namespace_2be4972bbff8c613::clearkillcamattachmentomnvars();
}

function setkillcamexecutiontypeomnvars(ref) {
  if(!isDefined(ref)) {
    id = 0;
  } else {
    id = execution::execution_getidbyref(ref);
  }

  namespace_2be4972bbff8c613::setkillcamkilledbyitemomnvars(4, id);
  namespace_2be4972bbff8c613::clearlootweaponomnvars();
  namespace_2be4972bbff8c613::clearkillcamattachmentomnvars();
}

function setkillcammisctypeomnvars(id) {
  namespace_2be4972bbff8c613::setkillcamkilledbyitemomnvars(5, id);
  namespace_2be4972bbff8c613::clearlootweaponomnvars();
  namespace_2be4972bbff8c613::clearkillcamattachmentomnvars();
}

function isnoneweaponinflictor(einflictor) {
  isnoneweapon = 0;

  if(isDefined(einflictor) && isDefined(einflictor.targetname)) {
    switch (einflictor.targetname) {
      case #"hash_2b6c3cfd33ba8b3":
      case #"hash_2b6c4cfd33baa46":
      case #"hash_2b6c5cfd33babd9":
      case #"hash_2b6c6cfd33bad6c":
      case #"hash_2b6c7cfd33baeff":
      case #"hash_2b6c8cfd33bb092":
      case #"hash_3fd866e3da61a87":
      case #"hash_cf0ef5bef19a311b":
        isnoneweapon = 1;
        break;
    }
  }

  return isnoneweapon;
}

function isenvironmentalinflictor(einflictor) {
  var_7d7042bb15db74e9 = 0;

  if(isDefined(einflictor.killcament) && isDefined(einflictor.classname)) {
    switch (einflictor.classname) {
      case #"hash_3872eb7d97592cac":
      case #"hash_6318af6067faf262":
      case #"hash_8040aa10d9cac1e8":
        var_7d7042bb15db74e9 = 1;
        break;
    }
  }

  return var_7d7042bb15db74e9;
}

function resetplayeromnvarsonkillcam() {
  vehicle_omnvar::clear_all(self);
}

function function_98bc702d573f2159(time) {
  if(!level.killcam) {
    return;
  }

  starttime = time - 1000;
  endtime = time + 10000;

  while(gettime() < starttime) {
    waitframe();
  }

  level.var_a5ecc4fd7d64db7b = 1;
  var_1a77e398e642757f = level.skipfinalkillcam;
  level.skipfinalkillcam = 1;

  foreach(player in level.players) {
    player notify(#"abort_killcam");
  }

  while(gettime() < endtime) {
    waitframe();
  }

  level.var_a5ecc4fd7d64db7b = 0;
  level.skipfinalkillcam = var_1a77e398e642757f;
}

function private function_aad7f77ecd7c12ef(victim, attacker, objweapon) {
  if(isDefined(attacker) && objweapon != level.weaponnone && weaponrank::weaponshouldgetxp(objweapon)) {
    weaponrootname = weapon::getweaponrootname(objweapon);
    weaponrank = attacker weaponrank::getplayerweaponrank(weaponrootname);
    var_52b957f061170f2b = attacker weaponrank::function_537a18f0105123c2(weaponrootname);
    victim setclientomnvar(o "hash_c43475c07ef2b134", weaponrank);
    victim setclientomnvar(o "hash_f1057e76ee4bd469", var_52b957f061170f2b ?? 0);
    return;
  }

  victim setclientomnvar(o "hash_c43475c07ef2b134", -1);
  victim setclientomnvar(o "hash_f1057e76ee4bd469", 0);
}

function private function_2822e9647710e121(victim, attacker, loadoutitemtype, loadoutitemindex) {
  if(!(isDefined(loadoutitemtype) && isDefined(loadoutitemindex))) {
    victim setclientomnvar(o "hash_f09c47d0bea23be2", -1);
    victim setclientomnvar(o "hash_d3ecbcd9b60a1ec1", 0);
    return;
  }

  if(loadoutitemtype == 0) {
    masteryprogress = attacker class::function_f1f2a5135fbe83f(loadoutitemindex);
    isdiamond = attacker class::function_a9a5ba5a2745dd58(loadoutitemindex);
    victim setclientomnvar(o "hash_f09c47d0bea23be2", masteryprogress);
    victim setclientomnvar(o "hash_d3ecbcd9b60a1ec1", isdiamond);
    return;
  }

  if(loadoutitemtype == 1) {
    masteryprogress = attacker class::function_7ea65ab64d45951b(loadoutitemindex);
    isdiamond = attacker class::function_4fe1d5b1ce437c8c(loadoutitemindex);
    victim setclientomnvar(o "hash_f09c47d0bea23be2", masteryprogress);
    victim setclientomnvar(o "hash_d3ecbcd9b60a1ec1", isdiamond);
    return;
  }

  if(loadoutitemtype == 2) {
    masteryprogress = attacker class::function_1e986bb80d3f2f3(loadoutitemindex);
    isdiamond = attacker class::function_2e6bde4694e5bc14(loadoutitemindex);
    victim setclientomnvar(o "hash_f09c47d0bea23be2", masteryprogress);
    victim setclientomnvar(o "hash_d3ecbcd9b60a1ec1", isdiamond);
    return;
  }

  if(loadoutitemtype == 3) {
    masteryprogress = attacker class::function_f792e49976e43075(loadoutitemindex);
    isdiamond = attacker class::function_b906cc74d1c29a7e(loadoutitemindex);
    victim setclientomnvar(o "hash_f09c47d0bea23be2", masteryprogress);
    victim setclientomnvar(o "hash_d3ecbcd9b60a1ec1", isdiamond);
    return;
  }

  victim setclientomnvar(o "hash_f09c47d0bea23be2", -1);
  victim setclientomnvar(o "hash_d3ecbcd9b60a1ec1", 0);
}

function private function_b4f62e3fd89ab149(victim, attacker, objweapon) {
  if(isDefined(attacker)) {
    loadoutitemtype = undefined;
    loadoutitemindex = undefined;
    classtype = class::loadout_getclasstype(attacker.class);

    if(classtype == "custom") {
      if(objweapon.basename === attacker.primaryweaponobj.basename) {
        loadoutitemtype = 0;
        loadoutitemindex = 0;
      } else if(objweapon.basename === attacker.secondaryweaponobj.basename) {
        loadoutitemtype = 0;
        loadoutitemindex = 1;
      } else if(objweapon.basename === attacker.var_cc1262e66dbb1c79.basename) {
        loadoutitemtype = 0;
        loadoutitemindex = 2;
      } else if(objweapon.basename === attacker.offhandinventory[0].basename) {
        loadoutitemtype = 1;
        loadoutitemindex = 0;
      } else if(objweapon.basename === attacker.offhandinventory[1].basename) {
        loadoutitemtype = 1;
        loadoutitemindex = 1;
      } else if(objweapon.basename === level.superglobals.staticsuperdata[attacker.loadoutfieldupgrade1].weapon) {
        loadoutitemtype = 2;
        loadoutitemindex = 0;
      } else if(objweapon.basename === level.superglobals.staticsuperdata[attacker.loadoutfieldupgrade2].weapon) {
        loadoutitemtype = 2;
        loadoutitemindex = 1;
      }

      killstreakname = killstreak::getkillstreaknamefromweapon(objweapon);

      if(isDefined(killstreakname)) {
        if(killstreakname === attacker.streakdata.streaks[1].streakname) {
          loadoutitemtype = 3;
          loadoutitemindex = 0;
        } else if(killstreakname === attacker.streakdata.streaks[2].streakname) {
          loadoutitemtype = 3;
          loadoutitemindex = 1;
        } else if(killstreakname === attacker.streakdata.streaks[3].streakname) {
          loadoutitemtype = 3;
          loadoutitemindex = 2;
        }
      }

      function_2822e9647710e121(victim, attacker, loadoutitemtype, loadoutitemindex);
    }
  }
}

function private function_439f86166bc0777f(attacker, objweapon) {
  if(level.gametypebundle.var_49ce0ad53035f21d) {
    function_b4f62e3fd89ab149(self, attacker, objweapon);
  }
}