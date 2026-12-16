/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\fulton.gsc
**************************************************/

#using script_194f8050b4a6d3a1;
#using script_208a12cbcccbfa63;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_7b1e082b2533e255;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\anim;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\parachute;
#using scripts\mp\supers;

#namespace fulton;

function fulton_init() {
  fulton_initrepository();
  game["dialog"]["plunder_extract_fail_fulton"] = "pxff_wzan_plnd";
  level._effect["vfx_fulton_explode"] = loadfxasset("vfx_iw8_br_gameplay_money_fulton_destr");

  setdevdvarifuninitialized(@ "hash_480475a0dec18661", 1);
  setdevdvarifuninitialized(@ "hash_491b43c08b40fe8c", 1);
  setdevdvarifuninitialized(@ "scr_fultonusetime", 0.75);
  setdevdvarifuninitialized(@ "scr_fultonuseamount", 250);
  setdevdvarifuninitialized(@ "scr_fultoncapacity", 1500);
  setdevdvarifuninitialized(@ "scr_fultoncountdown", 20);
}

#using_animtree("script_model");

function fulton_initanims() {
  level.scr_animtree["fulton"] = #animtree;
  level.scr_anim["fulton"]["fulton_open"] = % wm_skyhook_ground_open;
  level.scr_anim["fulton"]["fulton_open_idle"] = % wm_skyhook_ground_idle_open;
  level.scr_anim["fulton"]["fulton_takeoff"] = % wm_skyhook_ground_takeoff;
}

function fulton_initrepository() {
  leveldataforrepository = br_plunder::plunder_getleveldataforrepository("equip_mp_fulton", 1);
  leveldataforrepository.type = 0;
  leveldataforrepository.usetime = getdvarfloat(@ "scr_fultonusetime", 0.75);
  leveldataforrepository.useeventtype = 2;
  leveldataforrepository.useeventamount = getdvarint(@ "scr_fultonuseamount", 250);
  leveldataforrepository.teamuseonly = 1;
  leveldataforrepository.teamanchoredwidget = 1;
  leveldataforrepository.usefailcapacitymsg = % "mp/cannot_deposit_cash_balloon_full";
  leveldataforrepository.usefailextractingmsg = % "mp/cannot_deposit_cash_balloon_leaving";
  leveldataforrepository.scriptableusepart = "fulton_use_cache";
  leveldataforrepository.scriptableusestate = "usable";
  leveldataforrepository.scriptablenousestate = "unusable";
  leveldataforrepository.extractcountdown = getdvarint(@ "scr_fultoncountdown", 20);
  leveldataforrepository.extractcountdownmsg = % "mp/cash_balloon_leaving_in_n";
  leveldataforrepository.capacity = getdvarint(@ "scr_fultoncapacity", 1500);
  leveldataforrepository.countdownendcallback = &fulton_repositorycountdownendcallback;
  leveldataforrepository.extractcallback = &fulton_repositoryextractcallback;
  leveldataforrepository.atcapacitycallback = &fulton_repositoryatcapacitycallback;
  leveldataforrepository.extractionmethod = "fulton";
  leveldataforrepository.dropplunder = getdvarint(@ "hash_491b43c08b40fe8c", 1) > 0;
  leveldataforrepository.cantakedamage = getdvarint(@ "hash_480475a0dec18661", 1) > 0;
}

function fulton_create(grenade) {
  fulton = spawn("script_model", grenade.origin);
  fulton setautoboxcalculationusingdobj(1);
  var_1ee733f09e84db4e = function_96c3633ea865c9e2();
  fulton setModel(var_1ee733f09e84db4e);
  fulton.angles = grenade.angles;
  fulton.owner = self;
  fulton.team = self.team;

  if(isDefined(grenade.moving_platform)) {
    fulton.moving_platform = grenade.moving_platform;
  }

  fulton.animname = "fulton";
  fulton animation::setanimtree();
  self.fulton = fulton;
  fulton thread fulton_planted();
}

function fulton_destroy(damagedata) {
  leveldataforrepository = br_plunder::plunder_getleveldataforrepository("equip_mp_fulton");
  thread br::teamsplashbr("br_fulton_balloon_shot_down", self.owner, self.team, undefined, "splash_list_br_plunder_iw9_mp");
  br_plunder::entityplunderlosealldeposited(leveldataforrepository.dropplunder);
  playFX(utility::getfx("vfx_fulton_explode"), self.origin, anglesToForward(self.angles));
  playsoundatpos(self.origin, "br_fulton_extract_exp");
  function_d6cfdd18fb0a2453(self);
  thread fulton_deletenextframe();
}

function fulton_deletenextframe() {
  self notify(#"death");

  if(isDefined(self.owner)) {
    self.owner.fulton = undefined;
  }

  self hide();
  damage::monitordamageend();
  self setscriptablepartstate("fulton_use_cache", "unusable", 0);
  self setscriptablepartstate("fulton_use_extract", "unusable", 0);
  self setscriptablepartstate("effects", "neutral", 0);
  br_plunder::plunder_deregisterrepositoryinstance(self);
  self stopanimScripted();

  if(isDefined(self.scenenode)) {
    self.scenenode delete();
  }

  waitframe();

  if(isDefined(self)) {
    self delete();
  }
}

function fulton_used(grenade) {
  self endon(#"disconnect");
  grenade endon(#"death");

  if(!level.br_plunder_enabled) {
    return;
  }

  var_6b79e488b074b27b = function_96c3633ea865c9e2();
  self prestreamasset("model", var_6b79e488b074b27b, 0);
  thread function_66d390986d8b3da0(grenade);
  grenade waittill(#"missile_stuck", stuckto);

  if(!isalive(self)) {
    if(isDefined(grenade)) {
      grenade delete();
    }

    self prestreamclear("model");
    return;
  }

  if(isDefined(stuckto)) {
    if(getdvarint(@ "hash_269506ff08a558cd", 1) == 1) {
      fulton_check_for_moving_platform(grenade, stuckto);
    }

    if(!isDefined(grenade.moving_platform)) {
      self playlocalsound("fly_pickup_deny");
      hud_message::showerrormessage(%"mp/cash_balloon_cannot_place");

      if(isDefined(self.super)) {
        fulton_refundsuper();
      }

      grenade delete();
      return;
    }
  }

  if(!fulton_cancreate(grenade)) {
    self playlocalsound("fly_pickup_deny");
    hud_message::showerrormessage(%"mp/cash_balloon_blocked");

    if(isDefined(self.super)) {
      fulton_refundsuper();
    }

    grenade delete();
    return;
  } else if(1 && isDefined(self.fulton)) {
    self playlocalsound("fly_pickup_deny");
    hud_message::showerrormessage(%"mp/cash_balloon_too_many");

    if(isDefined(self.super)) {
      fulton_refundsuper();
    }

    grenade delete();
    return;
  }

  if(isDefined(self.super)) {
    supers_mp::superusefinished(undefined, undefined, undefined, 1);
  }

  thread fulton_create(grenade);
  self prestreamclear("model");

  if(isDefined(grenade)) {
    grenade delete();
  }
}

function fulton_check_for_moving_platform(grenade, stuckto) {
  if(isDefined(stuckto.linked_brush)) {
    if(isDefined(stuckto.linked_brush.targetname)) {
      if(stuckto.linked_brush.targetname == "train_wz") {
        grenade.moving_platform = stuckto;
      }
    }

    return;
  }

  if(stuckto.targetname == "train_wz") {
    grenade.moving_platform = stuckto;
  }
}

function fulton_planted() {
  self endon(#"death");
  self endon(#"hash_a6c483312458ad11");
  playsoundatpos(self.origin, "iw9_extraction_balloon_drop");
  thread br::teamsplashbr("br_fulton_device_placed", self.owner, self.team, undefined, "splash_list_br_plunder_iw9_mp");
  players = teams::getfriendlyplayers(self.team);
  br_plunder::plunder_registerrepositoryinstance(self, "equip_mp_fulton");
  thread br_plunder::plunder_repositorywatchcountdown(self, players);
  br_plunder::plunder_updateanchoredwidgetforplayers(self, players);
  var_89b16645b9c46d0d = spawn("trigger_radius", self.origin, 0, 128, 128);
  self.var_89b16645b9c46d0d = var_89b16645b9c46d0d;
  var_89b16645b9c46d0d.fulton = self;
  trigger::makeenterexittrigger(var_89b16645b9c46d0d, &function_eecaf90e73ca1e5e, &function_fbdc36cad50c4f08);
  scenenode = spawn("script_model", self.origin);
  scenenode setModel("tag_origin");
  scenenode.angles = self.angles * (0, 1, 0);
  scenenode.fulton = self;
  self.scenenode = scenenode;

  if(isDefined(self.moving_platform)) {
    self linkTo(self.moving_platform);
    scenenode linkTo(self.moving_platform);
  }

  fulton_open();
  leveldataforrepository = br_plunder::plunder_getleveldataforrepository("equip_mp_fulton", 1);

  if(leveldataforrepository.cantakedamage) {
    thread damage::monitordamage(300, "", &fulton_handlefataldamage, &fulton_handledamage);
  }
}

function fulton_open() {
  self setscriptablepartstate("effects", "fillUp", 0);
  self.scenenode animation::anim_single_solo(self, "fulton_open");
  childthread fulton_openidle_sfx();
  childthread fulton_openidle();
}

function fulton_openidle() {
  while(true) {
    self.scenenode animation::anim_single_solo(self, "fulton_open_idle");
  }
}

function fulton_openidle_sfx() {
  self endon(#"death");
  var_b2184937f554f45e = "iw9_extraction_balloon_idle_lp";
  utility::play_loop_sound_on_entity(var_b2184937f554f45e, (0, 0, 72));
  self waittill(#"fulton_takeoff");
  utility::stop_loop_sound_on_entity(var_b2184937f554f45e);
}

function fulton_handledamage(damagedata) {
  damage = damagedata.damage;

  if(!player_utility::playersareenemies(damagedata.attacker, self.owner)) {
    damage = 0;
  } else {
    damage = damage::handleshotgundamage(damagedata.objweapon, damagedata.meansofdeath, damagedata.damage);

    if(damagedata.meansofdeath == "MOD_MELEE") {
      damage = int(ceil(self.maxhealth / 6));
    } else if(isexplosivedamagemod(damagedata.meansofdeath)) {
      if(damagedata.damage >= 50) {
        damage = int(ceil(self.maxhealth / 1));
      }
    }
  }

  return damage;
}

function fulton_handlefataldamage(damagedata) {
  thread fulton_destroy(damagedata);
}

function fulton_repositoryusecallback(entity, player, amount) {
  leveldataforrepository = br_plunder::plunder_getleveldataforrepository("equip_mp_fulton");
  player thread br_plunder::playerplunderevent(amount, leveldataforrepository.useeventtype, entity);
}

function fulton_repositorycountdownendcallback(entity, fromtimeout) {
  if(isDefined(entity.owner)) {
    entity.owner.fulton = undefined;
  }

  function_d6cfdd18fb0a2453(entity);
  br_plunder::plunder_repositoryextract(entity);
}

function fulton_repositoryextractcallback(entity) {
  entity endon(#"death");
  leveldataforrepository = br_plunder::plunder_getleveldataforrepository("equip_mp_fulton");
  entity damage::monitordamageend();
  data = br_plunder::entityplunderbankalldeposited();
  thread br::teamsplashbr("br_fulton_balloon_successfully_away", self.owner, self.team, undefined, "splash_list_br_plunder_iw9_mp");
  self notify(#"fulton_takeoff");
  self playsoundonmovingent("iw9_extraction_balloon_takeoff");
  self.scenenode animation::anim_single_solo(self, "fulton_takeoff");
  thread fulton_deletenextframe();
}

function fulton_repositoryatcapacitycallback(entity) {
  thread br::teamsplashbr("br_fulton_balloon_full", entity.owner, entity.team, undefined, "splash_list_br_plunder_iw9_mp");
}

function function_eecaf90e73ca1e5e(ent, trigger) {
  if(isPlayer(ent)) {
    entity = trigger.fulton;
    br_plunder::plunder_updaterepositorywidgetforplayer(ent, entity.plunderinstanceid, 0, 1, entity.plundercountdownendtime, entity.plundertotal);
    br_plunder::plunder_sendrepositorywidgetomnvar(ent);
  }
}

function function_fbdc36cad50c4f08(ent, trigger) {
  if(isPlayer(ent)) {
    br_plunder::plunder_clearrepositorywidgetforplayer(ent);
  }
}

function fulton_cancreate(grenade) {
  if(br_public::function_379fb7b09f4ef13e()) {
    return true;
  }

  var_ac4b2840d73fab5a = 25;
  planeflyheight = parachute::getc130height();
  start = grenade.origin + (0, 0, var_ac4b2840d73fab5a + 1);
  end = (grenade.origin[0], grenade.origin[1], planeflyheight);
  contents = trace::create_contents(0, 1, 1, 1, 1, 1, 0);
  trc = trace::sphere_trace(start, end, var_ac4b2840d73fab5a, grenade, contents);
  return trc["fraction"] == 1;
}

function fulton_refundsuper() {
  self notify(#"super_use_finished_lb");
  self notify(#"super_use_finished");
  superinfo = supers_mp::getcurrentsuper();
  supers_mp::setsuperisinuse(0);
  supers_mp::setsuperexpended(0);
  superinfo.wasrefunded = 1;
  supers_mp::refundsuper();
}

function function_2ef7ac94142e93a6() {
  if(equipment_mp::hasequipment("equip_extract")) {
    equipment_mp::incrementequipmentammo("equip_extract", 1);
  }
}

function function_96c3633ea865c9e2() {
  var_1ee733f09e84db4e = "military_skyhook_far_mp";

  if(level.var_c13e18e90aee7c5c) {
    var_1ee733f09e84db4e = "military_skyhook_far_plunder";
  }

  return var_1ee733f09e84db4e;
}

function function_66d390986d8b3da0(grenade) {
  self endon(#"disconnect");
  grenade endon(#"missile_stuck");
  grenade waittill(#"death");
  self prestreamclear("model");

  if(isalive(self) && isDefined(self.super)) {
    fulton_refundsuper();
  }
}

function function_6cdbcf6ccef161a9() {
  return 128;
}

function function_d6cfdd18fb0a2453(ent) {
  if(ent.var_89b16645b9c46d0d) {
    radius = function_6cdbcf6ccef161a9();
    players = getplayersinradius(ent.var_89b16645b9c46d0d.origin, radius, radius);

    foreach(player in players) {
      function_fbdc36cad50c4f08(player, ent.var_89b16645b9c46d0d);
    }

    ent.var_89b16645b9c46d0d delete();
  }
}