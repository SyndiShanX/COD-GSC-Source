/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\weapon_drop.gsc
************************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\equipment\ammo_box;
#using scripts\mp\killstreaks\helper_drone;
#using scripts\mp\utility\killstreak_utility;

#namespace weapon_drop;

function weapondrop_init() {
  level._effect["weapon_drop_impact"] = loadfxasset("vfx_iw9_strk_smoke_signal_carepkg_landing_dust");
}

function weapondrop_beginsuper() {
  thread weapondrop_givedropweapon();
  return true;
}

function weapondrop_givedropweapon() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();
  streakinfo = killstreak_utility::createstreakinfo("weapondrop", self);
  streakinfo.deployweaponobj = makeweapon("deploy_weapondrop_mp");
  val::set("giveDropWeapon", "killstreaks", 0);
  deployresult = killstreakdeploy::streakdeploy_doweaponfireddeploy(streakinfo, streakinfo.deployweaponobj, "grenade_fire");
  val::reset_all("giveDropWeapon");

  if(deployresult) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");

    if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
      [[utility::getsharedfunc(#"supers", #"superusefinished")]]();
    }

    return;
  }

  if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
    [[utility::getsharedfunc(#"supers", #"superusefinished")]](1);
  }
}

function weapondrop_used(grenade) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade waittill(#"explode", pos);
  grenade weapondrop_deploydrone(self, pos);
  return true;
}

function weapondrop_deploydrone(owner, pos) {
  drone = owner helper_drone::deliverydrone_delivertopoint(pos, &weapondrop_dronedelivery);

  if(isDefined(drone)) {
    deliverybox = spawn("script_model", drone.origin);
    deliverybox setModel("military_crate_field_upgrade_01");
    deliverybox setotherent(owner);
    deliverybox.owner = owner;
    deliverybox.team = owner.team;
    deliverybox linkTo(drone, "tag_origin", (0, 0, -15), (0, 0, 0));
    deliverybox enableplayermarks(#"killstreak");

    if(level.teambased) {
      deliverybox filteroutplayermarks(owner.team);
    } else {
      deliverybox filteroutplayermarks(owner);
    }

    drone.deliverybox = deliverybox;
    drone thread weapondrop_createdropondeath(deliverybox);
  }
}

function weapondrop_dronedelivery() {
  self.deliverybox weapondrop_createdrop();
}

function weapondrop_createdropondeath(deliverybox) {
  level endon(#"game_ended");
  level endon(#"prematch_cleanup");
  deliverybox endon(#"deliverybox_dropped");
  deliverybox endon(#"death");
  self waittill(#"death");
  deliverybox thread weapondrop_createdrop();
}

function weapondrop_createdrop() {
  if(self.hasdropped) {
    return;
  }

  self.hasdropped = 1;
  self notify(#"deliverybox_dropped");
  self unlink();
  cratephysicson();
  targetlocation = self.origin - (0, 0, 1000);
  killstreak_utility::function_e6fc48237c0a5166(#"carepackage_drop", targetlocation, self.team, self.owner);
  thread watchcrateimpact();
  thread watchcratesettle();
}

function deletecrate() {
  cratephysicsoff();
  self delete();
}

function cratephysicson() {
  if(self.physicson) {
    return;
  }

  self.physicson = 1;
  self.unresolved_collision_kill = 1;
  self physicslaunchserver((0, 0, 0), (0, 0, 0), 1200);
  bodyid = self physics_getbodyid(0);
  physics_setbodycenterofmassnormal(bodyid, (0, 0, -0.75));
  self physics_registerforcollisioncallback();
}

function cratephysicsoff() {
  if(!self.physicson) {
    return;
  }

  self notify(#"hash_f044f0fe86fc111c");
  self.physicson = undefined;
  self.unresolved_collision_kill = undefined;
  self physicsstopserver();
  self physics_unregisterforcollisioncallback();
  self stoploopsound("mp_care_package_drop_lp");
  killstreak_utility::function_43ef8750f44fafce();
}

function watchcratesettle() {
  self endon(#"hash_f044f0fe86fc111c");
  watchcratesettleinternal();

  if(utility::issharedfuncdefined(#"entity", #"touchingbadtrigger")) {
    if(self[[utility::getsharedfunc(#"entity", #"touchingbadtrigger")]]()) {
      thread deletecrate();
      return;
    }
  }

  self.owner thread ammo_box::ammobox_settled(self);
  thread cratephysicsoff();
}

function watchcratesettleinternal() {
  wait 1;
  endtime = gettime() + 10000;

  while(gettime() < endtime) {
    bodyid = self physics_getbodyid(0);
    velocity = physics_getbodylinvel(bodyid);

    if(lengthsquared(velocity) <= 0.5) {
      break;
    }

    waitframe();
  }
}

function watchcrateimpact(delay) {
  self endon(#"hash_f044f0fe86fc111c");
  self playLoopSound("mp_care_package_drop_lp");

  if(isDefined(delay)) {
    wait delay;
  }

  var_a0dc21757f0d4d96 = 0;

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);

    if(isDefined(ent) && ent helper_drone::ishelperdrone()) {
      ent thread helper_drone::helperdrone_handledeathdamage();
    }

    if(gettime() - var_a0dc21757f0d4d96 >= 200) {
      var_a0dc21757f0d4d96 = gettime();
      surface = physics_getsurfacetypefromflags(flag1);
      surfacetype = getsubstr(surface["name"], 9);

      if(surfacetype == "user_terrain1") {
        surfacetype = "user_terrain_1";
      }

      if(surfacetype == "user_terrain5") {
        surfacetype = "oil_puddle";
      }

      playcrateimpactfx(position, normal, impulse, surfacetype);
    }
  }
}

function playcrateimpactfx(position, normal, impulse, surfacetype) {
  playFX(utility::getfx("weapon_drop_impact"), position, normal);

  if(impulse < 150) {
    self playsurfacesound("mp_care_package_low_impact", surfacetype);
  } else if(impulse < 300) {
    self playsurfacesound("mp_care_package_med_impact", surfacetype);
  } else {
    self playsurfacesound("mp_care_package_high_impact", surfacetype);
  }

  self stoploopsound("mp_care_package_drop_lp");
}