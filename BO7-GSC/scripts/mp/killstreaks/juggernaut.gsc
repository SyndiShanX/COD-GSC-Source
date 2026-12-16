/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\juggernaut.gsc
*************************************************/

#using script_13865ca76df87ea;
#using scripts\mp\talking_gun.gsc;
#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\mp\mtx_weapon.gsc;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\gametypes\common;
#using scripts\mp\hostmigration;
#using scripts\mp\juggernaut;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\weapon_utility;
#using scripts\mp\weapons;

#namespace juggernaut;

function init() {
  if(utility::issharedfuncdefined(#"juggernaut", #"init")) {
    [[utility::getsharedfunc(#"juggernaut", #"init")]]();
  }

  val::group_register("fakeJugg", ["slide", "prone"]);
  initmarker();
  init_jugg_vo();

  setdevdvarifuninitialized(@ "hash_3f1bd355bf340abb", 0);
  setdevdvarifuninitialized(@ "hash_841d9a60f75a35c8", 0);

  if(!utility::callsharedfunc(#"game", #"hash_81832f796cc7fa73")) {
    killstreak_utility::registervisibilityomnvarforkillstreak("juggernaut", "mask_on", 1);
    killstreak_utility::registervisibilityomnvarforkillstreak("juggernaut", "mask_damage_low", 2);
    killstreak_utility::registervisibilityomnvarforkillstreak("juggernaut", "mask_damage_med", 3);
    killstreak_utility::registervisibilityomnvarforkillstreak("juggernaut", "mask_damage_high", 4);
    killstreak_utility::registervisibilityomnvarforkillstreak("juggernaut", "mask_damage_critical", 5);
  }
}

function function_3a0d31768240e0d5() {
  config = jugg_createconfig();
  config.infiniteammo = 1;
  config.infiniteammoupdaterate = 4;
  config.maxhealth = 3000;
  config.startinghealth = 3000;
  config.suit = "iw9_ks_juggernaut_mp";
  config.clothtype = "vestheavy";
  config.geartype = "milhvygr";
  config.execution = "execution_mp_juggernaut_01";
  config.classstruct.loadoutprimary = "iw9_minigunksjugg_mp";
  config.classstruct.loadoutsecondary = "iw9_pi_golf18_mp";
  config.activatefunc = undefined;
  config.removefunc = undefined;
  config.var_80e8ad8441f364d3 = undefined;
  config.var_bff0eea268da55cb = undefined;
  function_2ef6e7bd444b89ea(config);
  return config;
}

function function_99cc99fc5803c4d2(health) {
  config = function_3a0d31768240e0d5();
  config.maxhealth = health;
  config.startinghealth = health;
  function_2ef6e7bd444b89ea(config);
  return config;
}

function function_2ef6e7bd444b89ea(config, var_bff16c9a70e1120f = 0.9, var_cb5570c083f773f8 = 0.5, var_f08e0734de812465 = 0.1) {
  config.head_health = config.maxhealth * var_bff16c9a70e1120f;
  var_6f5b99cef23c2c17 = config.maxhealth * var_cb5570c083f773f8;
  config.torso_upper_health = var_6f5b99cef23c2c17;
  config.torso_lower_health = var_6f5b99cef23c2c17;
  var_5e0c6704034d56d4 = config.maxhealth * var_f08e0734de812465;
  config.right_upper_arm_health = var_5e0c6704034d56d4;
  config.right_lower_arm_health = var_5e0c6704034d56d4;
  config.left_upper_arm_health = var_5e0c6704034d56d4;
  config.left_lower_arm_health = var_5e0c6704034d56d4;
  config.right_leg_health = var_5e0c6704034d56d4;
  config.left_leg_health = var_5e0c6704034d56d4;
}

function private function_e377034412bdd442(bundle) {
  if(!isDefined(bundle.var_8f11b7cfe881498b)) {
    bundle.var_8f11b7cfe881498b = 1;
  }

  if(!isDefined(bundle.juggernautduration)) {
    bundle.juggernautduration = 0;
  }

  if(!isDefined(bundle.var_6ea5ce7bba7d892a)) {
    bundle.var_6ea5ce7bba7d892a = 0.9;
  }

  if(!isDefined(bundle.var_abbad9d1215d39cb)) {
    bundle.var_abbad9d1215d39cb = 0.5;
  }

  if(!isDefined(bundle.var_6644225d4ccbe6c0)) {
    bundle.var_6644225d4ccbe6c0 = 0.1;
  }

  if(!isDefined(bundle.var_4a75eef95d7d5308)) {
    bundle.var_4a75eef95d7d5308 = 0;
  }

  if(!isDefined(bundle.var_1f013925d3a3dbbb)) {
    bundle.var_1f013925d3a3dbbb = 4;
  }

  bundle.initialized = 1;
}

function function_7a7d89de25fa010c(bundle) {
  if(!bundle.initialized) {
    function_e377034412bdd442(bundle);
  }

  config = jugg_createconfig();
  assert(bundle.var_d87bc062f9998cf2, "<dev string:x24>");
  config.maxhealth = bundle.maxhealth;
  config.startinghealth = config.maxhealth;
  function_2ef6e7bd444b89ea(config, bundle.var_6ea5ce7bba7d892a, bundle.var_abbad9d1215d39cb, bundle.var_6644225d4ccbe6c0);
  config.movespeedscalar = bundle.var_7a0015ae5ac7e94a;
  config.classstruct.loadoutprimary = bundle.juggernautprimaryweapon ?? "none";
  config.classstruct.loadoutsecondary = bundle.juggernautsecondaryweapon ?? "none";
  function_7924c531a3aff66e(config.classstruct.loadoutprimary, bundle.var_660177c945339ed3, config, 1);
  function_7924c531a3aff66e(config.classstruct.loadoutsecondary, bundle.var_14778782cda46cab, config, 0);

  if(bundle.var_a918b42a05a7ffe2) {
    config.classstruct.loadoutequipmentprimary = bundle.var_a918b42a05a7ffe2;
    config.allows["equipment_primary"] = 0;
    config.var_4fabfc606c18a589 = bundle.var_19e0832b37ef1449 ?? 1;
  }

  if(bundle.var_762a9d4b4cb10c1) {
    config.classstruct.loadoutequipmentsecondary = bundle.var_762a9d4b4cb10c1;
    config.allows["equipment_secondary"] = 0;
    config.var_9a10c0470657316c = bundle.var_9404605bd21e6458 ?? 1;
  }

  config.infiniteammo = bundle.var_4a75eef95d7d5308;
  config.infiniteammoupdaterate = config.infiniteammo ? bundle.var_1f013925d3a3dbbb : undefined;
  config.execution = bundle.juggernautexecution;
  config.suit = bundle.juggernautsuit;
  config.clothtype = bundle.var_e61843a669cf5c7a;
  config.bodymodel = bundle.var_ced713933d49fd73;
  config.headmodel = bundle.juggernautheadmodel;
  config.viewmodel = bundle.juggernautviewmodel;

  if(!bundle.var_8f11b7cfe881498b || !config.perks) {
    config.perks = [];
  }

  foreach(juggernautperk in bundle.juggernautperks) {
    config.perks[juggernautperk.name] = 1;
  }

  return config;
}

function function_720e16a787ba326f(bundle, var_a510f827cec9fe35, blueprintindex) {
  config = structcopy(var_a510f827cec9fe35, 1);
  genericblueprintname = namespace_de7b719e85d98dcc::function_9800c005d17e1d42(bundle, blueprintindex);
  config.deployweapon = namespace_de7b719e85d98dcc::genericblueprint_makeweapon(genericblueprintname, #"deployweapon");
  primaryweaponname = namespace_de7b719e85d98dcc::genericblueprint_getweaponname(genericblueprintname, #"primaryweapon");
  var_150394dea7e8048c = namespace_de7b719e85d98dcc::function_6ebf762b1c13c233(genericblueprintname, #"primaryweapon");
  secondaryweaponname = namespace_de7b719e85d98dcc::genericblueprint_getweaponname(genericblueprintname, #"secondaryweapon");
  var_659b0011a16c0e1c = namespace_de7b719e85d98dcc::function_6ebf762b1c13c233(genericblueprintname, #"secondaryweapon");
  lethalequipmentname = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"string", #"lethalequipment");
  tacticalequipmentname = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"string", #"tacticalequipment");
  lethalequipmentblueprintindex = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"string", #"lethalequipmentblueprintindex");
  tacticalequipmentblueprintindex = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"string", #"tacticalequipmentblueprintindex");
  suitname = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"suit", #"suit");
  executionname = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"execution", #"execution");
  bodymodel = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"xmodel", #"bodymodel");
  headmodel = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"xmodel", #"headmodel");
  viewmodel = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"xmodel", #"viewmodel");
  cratemodel = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"xmodel", #"cratemodel");
  usearmorparts = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"string", #"usearmorparts");
  config.classstruct.loadoutprimary = "none";

  if(isDefined(primaryweaponname)) {
    config.classstruct.loadoutprimary = primaryweaponname;
  }

  config.classstruct.loadoutsecondary = "none";

  if(isDefined(secondaryweaponname)) {
    config.classstruct.loadoutsecondary = secondaryweaponname;
  }

  function_7924c531a3aff66e(config.classstruct.loadoutprimary, var_150394dea7e8048c, config, 1);
  function_7924c531a3aff66e(config.classstruct.loadoutsecondary, var_659b0011a16c0e1c, config, 0);
  config.classstruct.loadoutequipmentprimary = "none";

  if(isDefined(lethalequipmentname)) {
    config.classstruct.loadoutequipmentprimary = lethalequipmentname;
  }

  config.classstruct.loadoutequipmentsecondary = "none";

  if(isDefined(tacticalequipmentname)) {
    config.classstruct.loadoutequipmentsecondary = tacticalequipmentname;
  }

  config.classstruct.var_a1191d5606e653f0 = 0;

  if(isDefined(lethalequipmentblueprintindex)) {
    config.classstruct.var_a1191d5606e653f0 = int(lethalequipmentblueprintindex);
  }

  config.classstruct.var_9481e959139fe88 = 0;

  if(isDefined(tacticalequipmentblueprintindex)) {
    config.classstruct.var_9481e959139fe88 = int(tacticalequipmentblueprintindex);
  }

  config.execution = executionname;
  config.suit = suitname;
  config.bodymodel = bodymodel;
  config.headmodel = headmodel;
  config.viewmodel = viewmodel;
  config.cratemodel = cratemodel;
  config.usearmorparts = isDefined(usearmorparts) ? int(usearmorparts) > 0 : 1;
  return config;
}

function function_7924c531a3aff66e(weaponname, blueprintname, config, isprimary) {
  if(!isDefined(blueprintname) || weaponname == "none") {
    return;
  }

  blueprintbundle = function_18358df7912f6208(weaponname, blueprintname);

  if(!isDefined(blueprintbundle)) {
    return;
  }

  var_ad27c576a9fd9d52 = function_4d465a88a4c974d3(blueprintbundle.lootid);
  weaponrootname = weapon::getweaponrootname(weaponname);
  attachments = [];
  attachmentids = [];

  if(isprimary) {
    config.classstruct.loadoutprimaryvariantid = var_ad27c576a9fd9d52;
    config.classstruct.loadoutprimaryattachments = attachments;
    config.classstruct.loadoutprimaryattachmentids = attachmentids;
    return;
  }

  config.classstruct.loadoutsecondaryvariantid = var_ad27c576a9fd9d52;
  config.classstruct.loadoutsecondaryattachments = attachments;
  config.classstruct.loadoutsecondaryattachmentids = attachmentids;
}

function initmarker() {
  leveldata = airdrop::getleveldata("juggernaut");
  leveldata.capturecallback = &oncratecaptured;
  leveldata.destroycallback = &oncratedestroyed;
  leveldata.activatecallback = &oncrateactivated;
  leveldata.minimapicon = "ui_map_icon_jugg_drop";
  leveldata.headicon = "ui_map_icon_jugg_drop";
  leveldata.capturestring = &"killstreaks_hints/jugg_crate_pickup";

  if(!isbrgamemode()) {
    leveldata.basemodel = "military_carepackage_03_jugg_mp";
  }
}

function init_jugg_vo() {
  game["dialog"]["juggernaut" + "_use"] = "killstreak_remote_operator" + "_request_response";
}

function tryusejuggernaut(activateimmediate, var_babeddfae778862b, config) {
  streakinfo = killstreak_utility::createstreakinfo("juggernaut", self);
  streakinfo.var_babeddfae778862b = var_babeddfae778862b;
  streakinfo.config = config;
  tryusejuggernautfromstruct(streakinfo, activateimmediate);
}

function tryusejuggernautfromstruct(streakinfo, activateimmediate) {
  if(!streakinfo.config && level.var_4a236ad5127e311f) {
    streakinfo.config = [[level.var_4a236ad5127e311f]]();
  }

  if(!function_11863370c607058c(streakinfo)) {
    return false;
  }

  if(level.killstreaktriggeredfunc && !level[[level.killstreaktriggeredfunc]](streakinfo)) {
    return false;
  }

  activateimmediate |= getdvarint(@ "hash_3f1bd355bf340abb");

  if(activateimmediate) {
    thread activatejugg(streakinfo);
  } else {
    vehicle_tracking::reserve_vehicle();
    deployweaponobj = makeweapon("deploy_juggernaut_mp");

    if(level.var_d6dbcfd3322e6005) {
      streakinfo.var_21f1b0b4d8d3ea8f = level.var_d6dbcfd3322e6005;
    }

    deployresult = killstreakdeploy::streakdeploy_doweaponfireddeploy(streakinfo, deployweaponobj, "grenade_fire", undefined, undefined, &markerthrown);

    if(!deployresult) {
      vehicle_tracking::function_4f76f5b4541acef1();
      return false;
    }
  }

  if(level.killstreakbeginusefunc && !level[[level.killstreakbeginusefunc]](streakinfo)) {
    return false;
  }

  return true;
}

function markerthrown(streakinfo, weaponobj, projectile) {
  if(utility::issharedfuncdefined(#"vehicle", #"incrementfauxvehiclecount")) {
    [[utility::getsharedfunc(#"vehicle", #"incrementfauxvehiclecount")]]();
  }

  projectile.owner = self;

  if(utility::issharedfuncdefined(#"killstreak", #"logkillstreakevent")) {
    self[[utility::getsharedfunc(#"killstreak", #"logkillstreakevent")]](streakinfo.streakname, self.origin);
  }

  projectile thread watchmarkeractivate(streakinfo);
  streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  return "success";
}

function watchmarkeractivate(streakinfo) {
  level endon(#"game_ended");
  ownerangles = self.owner.angles;
  owner = self.owner;
  streakinfo.airdroptype = streakinfo.streakname;
  self waittill(#"explode", position);

  if(!owner) {
    utility::callsharedfunc(#"vehicle", #"decrementfauxvehiclecount");
    vehicle_tracking::function_4f76f5b4541acef1();
    return;
  }

  utility::callsharedfunc(#"vehicle", #"decrementfauxvehiclecount");
  owner thread airdrop::airdrop_playdeploydialog(streakinfo);

  if(!isbrgamemode()) {
    streakinfo.vehicleisreserved = 1;
    data = streakinfo;
    scenenode = airdrop::dropcratefromscriptedheli(owner, owner.team, "juggernaut", position, ownerangles, position, data, streakinfo);

    if(!scenenode) {
      owner utility::callsharedfunc(#"hud", #"showerrormessage", %"killstreaks/vehicle_refund_killstreak");
      owner utility::callsharedfunc(#"killstreak", #"awardkillstreakfromstruct", streakinfo.mpstreaksysteminfo, "other");
    }

    return;
  }

  vehicle_tracking::function_4f76f5b4541acef1();

  if(isbrgamemode()) {
    isfromgrenade = 1;
    owner thread airdrop::spawnjuggernautcrateatposition(position, isfromgrenade);
  }
}

function oncrateactivated(firstactivation) {
  if(firstactivation) {
    self setscriptablepartstate("smoke_cover", "active", 0);
  }
}

function oncratecaptured(player) {
  streakinfo = self.data;

  if(player.isjuggernaut) {
    if(utility::issharedfuncdefined(#"airdrop", #"awardkillstreak")) {
      self.streakinfo = streakinfo;
      player[[utility::getsharedfunc(#"airdrop", #"awardkillstreak")]](streakinfo.streakname, player, self);
    }

    if(utility::issharedfuncdefined(#"airdrop", #"showkillstreaksplash")) {
      player[[utility::getsharedfunc(#"airdrop", #"showkillstreaksplash")]](streakinfo.streakname, undefined, 1);
    }

    return;
  }

  if(!isDefined(streakinfo.config)) {
    streakinfo.config = function_3a0d31768240e0d5();
  }

  if(streakinfo.config.activatefunc) {
    player[[streakinfo.config.activatefunc]](streakinfo);
    return;
  }

  if(utility::issharedfuncdefined(#"juggernaut", #"activatejuggernaut")) {
    player[[utility::getsharedfunc(#"juggernaut", #"activatejuggernaut")]]();
    return;
  }

  player activatejugg(streakinfo);
}

function oncratedestroyed(immediate) {
  streakinfo = self.data;
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });
}

function activatejugg(streakinfo) {
  config = streakinfo.config ?? function_3a0d31768240e0d5();
  result = jugg_makejuggernaut(config, streakinfo);

  if(!result) {
    return 0;
  }

  talking_gun::talkinggun_event(self, #"become_juggernaut");
  mtx_weapon::function_554ad3c9ed9bc64();

  if(self isnightvisionon() && !self.gulag) {
    self nightvisionviewoff(1);
    self notify(#"night_vision_off");
  }

  battlechatter_mp::playkillstreakdeploydialog(streakinfo.streakname);

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    level thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_juggernaut", self);
  }

  createjuggobjective();
  operator::function_89e5e91ee0fb0836();

  if(!streakinfo.var_babeddfae778862b) {
    self setsoundsubmix("mp_juggernaut", 0.5);
  }

  thread watchforjuggernautgameend(streakinfo);
  thread watchforjuggernautend(streakinfo);
  thread watchforjuggernautdisconnect(streakinfo);

  if(getdvarint(@ "hash_452a3eb9af12510c", 1) && !isbrgamemode()) {
    thread dropminigunondeath();
  }
}

function dropminigunondeath() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"death");
  minigunref = "iw9_lm_dblmg_mp";
  minigunweapon = weapon_utility::function_d2c8356dc369d9ce(minigunref);
  self giveweapon(minigunweapon);
  droppedgun = self dropitem(minigunweapon);

  if(!isDefined(droppedgun)) {
    self takeallweapons();
    return;
  }

  droppedgun.objweapon = minigunweapon;
  droppedgun.targetname = "dropped_weapon";
  droppedgun thread weapons::watchpickup(self);
  waitframe();
  self takeallweapons();
}

function watchforjuggernautgameend(streakinfo) {
  self endon(#"disconnect");
  self endon(#"juggernaut_end");
  level waittill(#"game_ended");

  if(self && streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](streakinfo);
    }
  }
}

function watchforjuggernautend(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  juggcontext = self.juggcontext;
  self waittill(#"juggernaut_end");
  operator::setgendersoundcontext();
  self clearsoundsubmix("mp_juggernaut", 0.5);
  onjuggernautend(streakinfo, juggcontext);
}

function onjuggernautend(streakinfo, juggcontext) {
  if(!isbrgamemode()) {
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: streakinfo
    });
    streakinfo.expiredbydeath = 1;
    killstreak_utility::recordkillstreakendstats(streakinfo);
  }

  mtx_weapon::function_f890ffd15106d12d();
  cleanupjuggobjective(juggcontext);
}

function watchforjuggernautdisconnect(streakinfo) {
  self endon(#"juggernaut_end");
  level endon(#"game_ended");
  juggcontext = self.juggcontext;
  self waittill(#"disconnect");
  cleanupjuggobjective(juggcontext);
}

function createjuggobjective(var_88af6173785ba972) {
  if(isbrgamemode()) {
    if(!isDefined(var_88af6173785ba972)) {
      var_88af6173785ba972 = "playerObjective";
    }

    if(self.gulag) {
      thread function_9c38f1c6502444d6(var_88af6173785ba972);
    } else {
      self setscriptablepartstate(var_88af6173785ba972, "juggernaut", 0);
    }

    return;
  }

  requestfunc = undefined;

  if(utility::issharedfuncdefined(#"game", #"requestobjectiveid")) {
    requestfunc = utility::getsharedfunc(#"game", #"requestobjectiveid");
  }

  if(isDefined(requestfunc)) {
    objid = [[requestfunc]](99);
    self.juggcontext.juggobjid = objid;
    objidpoolmanager::objective_add_objective(objid, "active", self.origin, "hud_icon_minimap_killstreak_juggernaut");
    objidpoolmanager::objective_set_play_intro(objid, 0);
    objidpoolmanager::objective_set_play_outro(objid, 0);

    foreach(player in level.players) {
      if(!isDefined(player) || isbot(player) || player == self) {
        continue;
      }

      objidpoolmanager::objective_playermask_addshowplayer(objid, player);
    }

    objidpoolmanager::update_objective_onentity(objid, self);
    objidpoolmanager::update_objective_setbackground(objid, 1);

    if(level.teambased) {
      objidpoolmanager::update_objective_ownerteam(objid, self.team);
      return;
    }

    objidpoolmanager::update_objective_ownerclient(objid, self);
  }
}

function function_9c38f1c6502444d6(var_88af6173785ba972) {
  level endon(#"game_ended");
  self endon(#"juggernaut_end");
  self endon(#"death_or_disconnect");
  self endon(#"hash_aa4cab92b4f0ae71");
  self setscriptablepartstate(var_88af6173785ba972, "off", 0);
  self waittill(#"hash_88b506e95217aeab");
  self setscriptablepartstate(var_88af6173785ba972, "juggernaut", 0);
}

function cleanupjuggobjective(juggcontext, var_88af6173785ba972) {
  self notify(#"hash_aa4cab92b4f0ae71");

  if(isDefined(self) && isbrgamemode()) {
    if(!isDefined(var_88af6173785ba972)) {
      var_88af6173785ba972 = "playerObjective";
    }

    self setscriptablepartstate(var_88af6173785ba972, "off", 0);
    return;
  }

  if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
    [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](juggcontext.juggobjid);
  }
}

function watchjuggernautweaponenduse(juggernautweaponobject, prevweaponobject) {
  thread removejuggernautweapononaction("switched_from_minigun", prevweaponobject);
  thread removejuggernautweapononaction("minigun_ammo_depleted", prevweaponobject);
  thread removejuggernautweapononaction("death");
  thread removejuggernautweapononaction("scr_change_swim_state");
  thread watchjuggernautweaponswitch(juggernautweaponobject);
  thread function_98ad0ce857c3fcb9(juggernautweaponobject);
  thread watchjuggernautweaponammo(juggernautweaponobject);
}

function watchjuggernautweaponswitch(juggernautweaponobject) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"juggernaut_start");
  self endon(#"dropped_minigun");
  level endon(#"game_ended");
  self notifyonplayercommand("manual_switch_from_minigun", "+weapnext");
  self notifyonplayercommand("manual_switch_from_minigun", "+weapprev");

  while(true) {
    self waittill(#"manual_switch_from_minigun");

    if(self getcurrentweapon() != juggernautweaponobject) {
      continue;
    }

    var_45012c57cd99a5c8 = weapon::getgrenadeinpullback();

    if(var_45012c57cd99a5c8.basename != "none") {
      continue;
    }

    self notify(#"switched_from_minigun");
    break;
  }
}

function function_98ad0ce857c3fcb9(juggernautweaponobject) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"juggernaut_start");
  self endon(#"dropped_minigun");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"weapon_pickup", newweaponobj, droppedweaponobj);

    if(self getcurrentweapon() != juggernautweaponobject) {
      continue;
    }

    if(!isDefined(droppedweaponobj)) {
      continue;
    }

    self notify(#"switched_from_minigun");
    break;
  }
}

function watchjuggernautweaponammo(juggernautweaponobject) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"juggernaut_start");
  self endon(#"dropped_minigun");
  level endon(#"game_ended");

  while(true) {
    currentweaponclipammo = self getweaponammoclip(juggernautweaponobject);

    if(currentweaponclipammo <= 0) {
      self notify(#"minigun_ammo_depleted");
      break;
    }

    waitframe();
  }
}

function removejuggernautweapononaction(action, prevweaponobject) {
  self endon(#"disconnect");
  self endon(#"juggernaut_start");
  self endon(#"dropped_minigun");
  level endon(#"game_ended");
  self waittill(action);
  dropjuggernautweapon(action, prevweaponobject);
}

function dropjuggernautweapon(action, prevweaponobject) {
  self.pickedupcoreminigun = undefined;
  self.minigunprevweaponobject = undefined;
  self.playerstreakspeedscale = undefined;

  if(common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
    common::function_d85a92c557ea5a52("playerStreakSpeedScale");
    common::function_65276d8c156b2ec9(2);
  }

  weapons::updatemovespeedscale();
  val::group_set("fakeJugg", 1);

  if(!level.disablemount) {
    val::set("fakeJugg", "mount_top", 1);
    val::set("fakeJugg", "mount_side", 1);
  }

  minigunref = "iw9_lm_dblmg_mp";
  minigunweapon = weapon_utility::function_d2c8356dc369d9ce(minigunref);

  if(action == "switched_from_minigun" || action == "used_ammo_box" || action == "death") {
    if(self hasweapon(minigunweapon) && getdvarint(@ "hash_452a3eb9af12510c", 1)) {
      droppedgun = self dropitem(minigunweapon);
      droppedgun.objweapon = minigunweapon;
      droppedgun.targetname = "dropped_weapon";
      droppedgun thread weapons::watchpickup(self);
    }
  } else if(action == "minigun_ammo_depleted") {
    if(self hasweapon(minigunweapon)) {
      thread delaytakeminigun(0.5, minigunweapon);
    }
  } else if(action == "scr_change_swim_state") {
    if(self hasweapon(minigunweapon)) {
      oldammo = self getweaponammoclip(minigunweapon);
      self takeweapon(minigunweapon);
      thread function_fa4385fa5cb20ccc(action, minigunweapon, oldammo);
    }
  }

  if(isDefined(prevweaponobject)) {
    self.lastdroppableweaponobj = prevweaponobject;
    self switchtoweapon(prevweaponobject);
  }

  self notify(#"dropped_minigun");
}

function delaytakeminigun(delaytime, minigunweapon) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(delaytime);
  self takeweapon(minigunweapon);
}

function function_fa4385fa5cb20ccc(action, minigunweapon, oldammo) {
  self endon(#"death_or_disconnect");
  self waittill(action);

  while(true) {
    var_45012c57cd99a5c8 = weapon::getgrenadeinpullback();

    if(!self isswimming() && !(isDefined(self.carryobject) && self.carryobject.carryobjectasset == "hostage_rescue")) {
      self giveweapon(minigunweapon);
      self switchtoweaponimmediate(minigunweapon);
      self setweaponammoclip(minigunweapon, oldammo);
      previousweapon = self.lastdroppableweaponobj;

      if(!isDefined(previousweapon)) {
        [previousweapon] = inventory_utility::getcurrentprimaryweaponsminusalt();
      }

      juggernautweaponpickedup(minigunweapon, previousweapon);
      break;
    }

    waitframe();
  }
}

function function_11863370c607058c(streakinfo) {
  if(getdvarint(@ "hash_e33f3513a88f530c", 0)) {
    return true;
  }

  if(killstreak::currentactivevehiclecount() >= killstreak::maxvehiclesallowed() || level.fauxvehiclecount + 1 >= killstreak::maxvehiclesallowed()) {
    utility::callsharedfunc(#"hud", #"showerrormessage", %"killstreaks/too_many_vehicles");
    return false;
  }

  return true;
}

function juggernautweaponpickedup(juggernautweaponobject, prevweaponobject) {
  if(self.isjuggernaut) {
    return;
  }

  if(prevweaponobject.basename == "iw9_lm_dblmg_mp") {
    maxclipammo = weaponclipsize(prevweaponobject);
    self setweaponammoclip(prevweaponobject, maxclipammo);
    return;
  }

  self.pickedupcoreminigun = 1;
  self.minigunprevweaponobject = prevweaponobject;
  self.playerstreakspeedscale = jugg_getmovespeedscalar();

  if(isDefined(self.playerstreakspeedscale) && !common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
    common::function_ac4bf3256b2545e3("playerStreakSpeedScale", self.playerstreakspeedscale);
    common::function_a6a0ecdb12c8e351(2);
  }

  weapons::updatemovespeedscale();
  val::group_set("fakeJugg", 0);

  if(!level.disablemount) {
    val::set("fakeJugg", "mount_top", 0);
    val::set("fakeJugg", "mount_side", 0);
  }

  watchjuggernautweaponenduse(juggernautweaponobject, prevweaponobject);
}