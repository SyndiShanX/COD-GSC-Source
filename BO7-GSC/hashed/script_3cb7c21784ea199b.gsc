/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3cb7c21784ea199b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\callbacks;
#using scripts\common\targetmarkergroups;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\teams;

#namespace skewer_mp;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("skewer"), &init);
}

function init() {
  if(utility::issharedfuncdefined(#"killstreak", #"registerkillstreak")) {
    [[utility::getsharedfunc(#"killstreak", #"registerkillstreak")]]("skewer", &function_bacf785139c465ab);
  }

  bundle = level.streakglobals.streakbundles["skewer"];

  if(bundle.var_570e727ef768ff08) {
    level._effect["skewer_impact_ground"] = loadfxasset(bundle.var_570e727ef768ff08);
  }

  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("skewer", bundle.projectileweapon, #"oneshot");

  while(!level.var_efe904b9522300b6) {
    waitframe();
  }

  if(level.gamemodebundle.var_ac98e7cc4b10cb11) {
    foreach(proasset in bundle.var_8f21800662496353) {
      var_2cb9ad743e61650 = proasset.proasset;
      var_f98a4db51cc79815 = level.streakglobals.var_91bdb7de5b47da10[var_2cb9ad743e61650];

      if(var_f98a4db51cc79815.projectileweapon && var_f98a4db51cc79815.projectileweapon != bundle.projectileweapon) {
        namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("skewer", var_f98a4db51cc79815.projectileweapon, #"oneshot");
      }
    }
  }
}

function function_5fcfe53d3e28536a(streakinfo) {
  return true;
}

function function_bacf785139c465ab(streakinfo) {
  self endon(#"death");
  streakinfo.var_5c576910469d4fde = &function_5c576910469d4fde;

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  streakinfo.streakduration = streakinfo.bundle.var_cdaed197fb91720e;

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  bundle = streakinfo.bundle;
  gestureweaponobj = makeweapon(bundle.deployweaponname);
  animationresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, gestureweaponobj);

  if(!animationresult) {
    return false;
  }

  var_7478b2ef0fec03b1 = bundle.usedsplashref;

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]](var_7478b2ef0fec03b1, self);
  }

  var_65934120c2efeb81 = undefined;

  if(utility::issharedfuncdefined(#"sound", #"playkillstreakdeploydialog")) {
    self[[utility::getsharedfunc(#"sound", #"playkillstreakdeploydialog")]](streakinfo.streakname);
    var_65934120c2efeb81 = 2;
  }

  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, "skewer" + "_use", #"use", 1, var_65934120c2efeb81);
  level thread skewer_deploy(streakinfo, self);
  return true;
}

function function_4a5e33db8e197e8a(streakinfo) {
  bundle = streakinfo.bundle;
  var_29a6e8264a251d9d = bundle.var_cdaed197fb91720e ?? 10;
  var_50f590aa78549af = 0;
  var_7a9573bab3f7049b = undefined;
  var_fc7e954a739b4a10 = utility::array_randomize(teams::getenemyplayers(self.team, 1));

  if(bundle.var_a236d4bd9c620d78) {
    while(var_50f590aa78549af < var_29a6e8264a251d9d) {
      foreach(var_9bb5e3a3e2eaee44 in var_fc7e954a739b4a10) {
        if(!function_382bc7179e3227df(self, var_9bb5e3a3e2eaee44, bundle)) {
          continue;
        }

        var_7a9573bab3f7049b = var_9bb5e3a3e2eaee44;

        if(var_9bb5e3a3e2eaee44.isonobjective || var_9bb5e3a3e2eaee44 == level.flagcarrier || var_9bb5e3a3e2eaee44.ishvt || var_9bb5e3a3e2eaee44.isbombcarrier || var_9bb5e3a3e2eaee44.var_b87cafbca06df20f) {
          streakinfo.var_f0b7b31392e82fa8 = var_9bb5e3a3e2eaee44;
          return var_9bb5e3a3e2eaee44;
        }

        if(var_9bb5e3a3e2eaee44 == self.lastkilledby) {
          streakinfo.var_efd6634019b55dfd = var_9bb5e3a3e2eaee44;
          var_ea7309514763eeab = var_9bb5e3a3e2eaee44;
        }
      }

      if(var_ea7309514763eeab) {
        return var_ea7309514763eeab;
      }

      if(var_7a9573bab3f7049b) {
        return var_7a9573bab3f7049b;
      }

      var_50f590aa78549af += 1;
      wait 1;
    }

    return;
  }

  while(var_50f590aa78549af < var_29a6e8264a251d9d) {
    foreach(var_9bb5e3a3e2eaee44 in var_fc7e954a739b4a10) {
      if(function_382bc7179e3227df(self, var_9bb5e3a3e2eaee44, bundle)) {
        return var_9bb5e3a3e2eaee44;
      }
    }

    var_50f590aa78549af += 1;
    wait 1;
  }
}

function skewer_deploy(streakinfo, owner) {
  if(getdvarint(@ "hash_a034221ffbba419b", 0)) {
    owner function_7f1e887694bf2e0b(streakinfo, owner);
    return;
  }

  bundle = streakinfo.bundle;
  targetplayer = owner function_4a5e33db8e197e8a(streakinfo);

  if(!targetplayer) {
    if(owner && utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      owner[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"hash_6c2f8a1485a50005");
    }

    return 1;
  }

  owner thread killstreak_utility::playkillstreaktacomdialog(streakinfo, undefined, #"arrive", 1);

  if(bundle.var_40e2d8b4f408edf) {
    owner.var_f06eba471e409bda = targetmarkergroups::targetmarkergroup_on(%"overlaytargetmarkerenemy", owner, [], owner);
  }

  if(isDefined(owner.var_f06eba471e409bda)) {
    targetmarkergroups::targetmarkergroup_markentity(targetplayer, owner.var_f06eba471e409bda);
  }

  spawnlocation = targetplayer.origin + (0, 0, bundle.var_6392536ea0a03275 ?? 10000);
  thread function_1023fed46168a152(targetplayer, streakinfo, owner);
  thread function_a327a7847d525042(targetplayer, streakinfo);
  wait bundle.skeweractivationdelay ?? 2;
  function_505ddadd5b410a25(streakinfo, owner, spawnlocation, targetplayer);
  return 1;
}

function function_1023fed46168a152(targetplayer, streakinfo, owner) {
  bundle = streakinfo.bundle;
  delay = bundle.var_dc649673655853b ?? 2;

  if(delay) {
    wait delay;
  }

  if(targetplayer && owner) {
    var_b6b22c299ee97b5b = bundle.var_b6b22c299ee97b5b ?? "ui_icon_waypoint_finish";
    function_39602c2fe2efb342(targetplayer, var_b6b22c299ee97b5b, owner);
    function_a09d93d7a1405c85(targetplayer, var_b6b22c299ee97b5b, targetplayer);
    targetplayer killstreak_utility::function_3e94cbbe710e9a77("skewer");
  }
}

function function_382bc7179e3227df(owner, var_9bb5e3a3e2eaee44, bundle) {
  if(isDefined(var_9bb5e3a3e2eaee44.perks["specialty_blindeye"])) {
    return false;
  }

  if(bundle.var_7a7ef411cfb9c931 && var_9bb5e3a3e2eaee44.isjuggernaut) {
    return false;
  }

  if(bundle.var_1a151397be6fc89b && var_9bb5e3a3e2eaee44 ismeatshieldvictim()) {
    return false;
  }

  collisioncontents = physics_createcontents(["physicscontents_missileclip"]);
  hitents = physics_raycast(var_9bb5e3a3e2eaee44 utility::function_f02ebab438642e16(), var_9bb5e3a3e2eaee44.origin + anglestoup(var_9bb5e3a3e2eaee44.angles) * 1000, collisioncontents, var_9bb5e3a3e2eaee44, 0, "physicsquery_all");

  if(hitents.size > 0) {
    return false;
  }

  var_db8abe2f381f4aa3 = bundle.var_d99c9496d8505e9c ?? 3000;

  if(isDefined(var_9bb5e3a3e2eaee44.lastspawntime) && gettime() - var_9bb5e3a3e2eaee44.lastspawntime <= var_db8abe2f381f4aa3) {
    return false;
  }

  return true;
}

function function_505ddadd5b410a25(streakinfo, owner, spawnlocation, targetplayer) {
  if(isDefined(streakinfo.var_3c18721e40f0f0ad)) {
    targetposition = streakinfo.var_3c18721e40f0f0ad;
  } else if(targetplayer.origin) {
    targetentity = targetplayer;
    targetposition = targetplayer.origin;
    streakinfo.var_abef7d9ea14f9845 = 1;
  } else {
    assertmsg("<dev string:x24>");
    targetposition = getgroundposition(spawnlocation);
  }

  bundle = streakinfo.bundle;
  missile = namespace_9d8e359c3b1041e5::magicbulletsharedfunc(makeweapon(bundle.projectileweapon), spawnlocation, targetposition, owner);
  missile setentityowner(owner);
  missile setotherent(owner);
  missile.weapon_name = bundle.projectileweapon;
  missile.team = owner.team;
  missile.streakinfo = streakinfo;
  missile.streakref = bundle.killstreakref;

  if(isDefined(targetentity)) {
    missile missile_settargetEnt(targetentity);
  } else {
    missile missile_settargetpos(targetposition);
  }

  missile.targetplayer = targetplayer;
  missile.killcament = spawn("script_model", spawnlocation + anglesToForward(missile.angles) * bundle.var_d7fabe1b86eb19ab * -1 - anglestoright(missile.angles) * bundle.var_a7ccfd88ec244f09 - anglestoup(missile.angles) * bundle.var_a7ccfd88ec244f09);
  missile.killcament setModel("tag_origin");
  missile.killcament linkTo(missile, "tag_origin");
  thread function_fbbc7f80abcb4794(streakinfo, owner, targetplayer, missile, missile.killcament);
  thread function_1b12bea1b9820ce5(streakinfo, owner, targetplayer, missile, missile.killcament);
  thread function_9df638db9c61c380(missile, targetposition, bundle);

  if(bundle.var_44c284ddb0368e40 > 0 && isDefined(bundle.var_283f9e49006a0ec)) {
    thread function_8647a98ab97173fd(missile, targetposition, bundle);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    missile[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", owner);
  }

  if(streakinfo.var_abef7d9ea14f9845) {
    targetplayer waittill(#"death_or_disconnect");
    waitframe();

    if(!isDefined(missile)) {
      return;
    }

    if(streakinfo.var_3c18721e40f0f0ad) {
      missile missile_settargetpos(streakinfo.var_3c18721e40f0f0ad);
    }
  }
}

function function_a327a7847d525042(targetplayer, streakinfo) {
  if(!targetplayer) {
    return;
  }

  lastknownposition = targetplayer.origin;
  targetplayer waittill(#"death_or_disconnect");
  streakinfo.var_3c18721e40f0f0ad = targetplayer.origin ?? lastknownposition;

  if(isDefined(targetplayer)) {
    targetplayer killstreak_utility::function_b3c5f355ab785704("skewer");
  }
}

function function_ff69f89e47652e2a() {
  bundle = level.streakglobals.streakbundles["skewer"];
  fxent = spawn("script_model", self.origin);

  if(level._effect["skewer_impact_ground"]) {
    playFX(utility::getfx("skewer_impact_ground"), self.origin, (0, 0, 1));
  }

  var_c4216b8b8991251a = bundle.var_fcee5f888003d447 ?? "ui_icon_death_spawn";
  function_a09d93d7a1405c85(self, var_c4216b8b8991251a, fxent);
}

function function_ed7d27467dbd1660(missile, pos) {
  missileorigin = missile ? missile.origin : pos;

  if(abs(self.origin[2] - missileorigin[2]) > 60 || distance2dsquared(self.origin, missileorigin) > squared(24)) {
    return false;
  }

  ignorelist = missile ? [self, missile] : [self];

  if(!trace::ray_trace_passed(self getcentroid(), missileorigin, ignorelist, trace::create_shotclip_contents())) {
    return false;
  }

  return true;
}

function function_38df2c5720e9f5a0(streakinfo, owner, targetplayer, killcament) {
  if(killcament) {
    killcament delete();
  }

  if(isDefined(owner.var_f06eba471e409bda)) {
    targetmarkergroups::targetmarkergroup_unmarkentity(targetplayer, owner.var_f06eba471e409bda);
    targetmarkergroups::targetmarkergroup_off(owner.var_f06eba471e409bda);
    owner.var_f06eba471e409bda = undefined;
  }

  if(targetplayer) {
    targetplayer killstreak_utility::function_b3c5f355ab785704("skewer");
  }

  owner killstreak_utility::recordkillstreakendstats(streakinfo);
  owner function_4d70988417449205();
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });
}

function function_fbbc7f80abcb4794(streakinfo, owner, targetplayer, missile, killcament) {
  missile endon(#"missile_impact");
  missile waittill(#"missile_water_impact", vel, pos, normal);
  missile notify(#"missile_impact", undefined, pos);
}

function function_1b12bea1b9820ce5(streakinfo, owner, targetplayer, missile, killcament) {
  missile.var_bc286fce9fff9062 = 1;
  missile waittill(#"missile_impact", hitent, pos);

  if(targetplayer && hitent == targetplayer) {
    targetplayer function_ff69f89e47652e2a();

    if(owner) {
      owner thread points::doscoreevent(#"any_skewer_kill");
    }
  } else if(targetplayer && targetplayer function_ed7d27467dbd1660(missile, pos)) {
    targetplayer dodamage(1000, missile ? missile.origin : pos, owner, missile, "MOD_IMPACT", missile.weapon_object);
    targetplayer function_ff69f89e47652e2a();

    if(owner) {
      owner thread points::doscoreevent(#"any_skewer_kill");
    }
  } else if(owner) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"showerrormessage"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      owner[[var_32dbca3143d9c4a5]](%"hash_490ec7150908ab77");
    }
  }

  missile thread function_526d5c57e71b1a26(streakinfo, targetplayer.origin ?? pos);
  function_38df2c5720e9f5a0(streakinfo, owner, targetplayer, killcament);
}

function function_526d5c57e71b1a26(streakinfo, pos) {
  if(!getdvarint(@ "hash_affc5497f3873b34", 0)) {
    var_ed85b2716cdc238f = spawn("script_model", pos + (0, 0, 1) * 25);
    var_ed85b2716cdc238f setModel(streakinfo.bundle.var_cd691e6ee9786ee7);
    var_ed85b2716cdc238f.angles = (90, 0, 0);
    var_ed85b2716cdc238f notsolid();
    var_ed85b2716cdc238f setscriptablepartstate(#"hash_e152ca55a91b2e8b", #"hit");
    var_ed85b2716cdc238f setscriptablepartstate(#"destroy", #"on");
    wait 3;

    if(var_ed85b2716cdc238f) {
      var_ed85b2716cdc238f delete();
    }
  }
}

function function_9df638db9c61c380(missile, targetposition, bundle) {
  while(missile && missile.origin[2] - targetposition[2] > bundle.var_5a658d3d1ddf9e5f) {
    waitframe();
  }

  if(missile) {
    missile setscriptablepartstate(#"blades", #"open", 0);
  }
}

function function_8647a98ab97173fd(missile, targetposition, bundle) {
  while(missile && missile.targetplayer && missile.origin[2] - targetposition[2] > bundle.var_44c284ddb0368e40) {
    waitframe();
  }

  if(missile && missile.targetplayer) {
    missile.targetplayer playsoundtoplayer(bundle.var_283f9e49006a0ec, missile.targetplayer);
  }
}

function private function_5c576910469d4fde(params) {
  streakinfo = params.streakinfo;
  victim = params.victim;

  if(streakinfo.var_f0b7b31392e82fa8 == victim) {
    return streakinfo.bundle.var_16c951219879493f;
  }

  if(streakinfo.var_efd6634019b55dfd == victim) {
    return streakinfo.bundle.var_99eeb0d87d52d7ba;
  }
}

function function_39602c2fe2efb342(targetplayer, var_6ef241af87df13ae, owner) {
  objectid = objidpoolmanager::requestobjectiveid(1);
  objidpoolmanager::objective_add_objective(objectid, "invisible", targetplayer.origin, var_6ef241af87df13ae, "icon_small");
  objidpoolmanager::function_e4d6a71507372662(objectid, 0);
  objidpoolmanager::objective_playermask_addshowplayer(objectid, owner);
  objective_setbackground(objectid, 0);
  objective_setplayintro(objectid, 0);
  objective_state(objectid, "active");
  objective_disableping(objectid, 1);
  objective_setownerteam(objectid, targetplayer.team);

  if(isDefined(owner.var_4fd8e1c83e3ff4a6)) {
    assertmsg("<dev string:x73>");
    owner function_4d70988417449205();
  }

  owner.var_4fd8e1c83e3ff4a6 = objectid;
}

function function_4d70988417449205() {
  if(isDefined(self.var_4fd8e1c83e3ff4a6)) {
    objidpoolmanager::returnobjectiveid(self.var_4fd8e1c83e3ff4a6);

    if(self) {
      self.var_4fd8e1c83e3ff4a6 = undefined;
    }
  }
}

function function_a09d93d7a1405c85(targetplayer, var_6ef241af87df13ae, targetent) {
  if(isDefined(targetplayer.var_4fd8e1c83e3ff4a6)) {
    objective_icon(targetplayer.var_4fd8e1c83e3ff4a6, var_6ef241af87df13ae);
    objective_onentity(targetplayer.var_4fd8e1c83e3ff4a6, targetent);
  }
}

function function_7f1e887694bf2e0b(streakinfo, owner) {
  bundle = streakinfo.bundle;
  owner waittill(#"weapon_fired");
  lookatpos = player_utility::getplayerlookatpos(owner);
  destination = getclosestpointonnavmesh(lookatpos);
  spawnlocation = destination + (0, 0, bundle.var_6392536ea0a03275 ?? 10000);
  streakinfo.var_3c18721e40f0f0ad = destination;
  wait bundle.skeweractivationdelay ?? 2;
  function_505ddadd5b410a25(streakinfo, owner, spawnlocation, undefined);
}

# /