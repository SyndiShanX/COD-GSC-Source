/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\temp_v_teleport_superpower.gsc
***************************************************************/

#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\equipment\temp_v;
#using scripts\mp\hud_message;
#using scripts\mp\supers;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;

#namespace temp_v_teleport_superpower;

function autoexec main() {
  init();
}

function init() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_teleport_deploy", undefined, undefined, &function_b4b917a3042b1cf, &function_cd0162316a36224b, undefined, undefined, undefined);
}

function function_b4b917a3042b1cf() {
  if(!isalive(self) || self isparachuting() || self isskydiving() || self isonladder() || self isonascender() || self isinexecutionattack() || self isinexecutionvictim()) {
    return false;
  }

  if(self.inlaststand || isDefined(self.usingremote) || self.isdeploying || self.usingascender || player_utility::function_cdedd9a19069ca4c(self) || self.isjuggernaut || self.var_7d8f815745a82164) {
    return false;
  }

  if(isDefined(self.vehicle)) {
    return false;
  }

  thread hud_message::showsplash("super_teleport_deploy" + "_activate", undefined, self, undefined, undefined, undefined, 1);
  self setclientomnvar("ui_field_upgrade_use", 0);
  perk::giveperk("specialty_third_person");
  function_70d533e6a80e82a3(1);
  self.plotarmor = 1;
  thread function_dbb006883bd085f4();
  utility::delaythread(getdvarfloat(@ "hash_96dbd55b49ef1c2b", 0.1), &function_85c31b33cb97267d, 1);
  utility::delaythread(getdvarfloat(@ "hash_81dbead1ca86d536", 0.2), &superteleport_hide, 1);
  thread function_1f143a75d66792a3();
  return true;
}

function function_cd0162316a36224b(fromdeath, attacker) {
  return true;
}

function superteleport_hide(shouldhide) {
  if(shouldhide) {
    player_utility::function_dbe5a52a6654a982();
    player_utility::function_9d378d725bb4831e("temp_v_teleport_superpower::superTeleport_hide()");
    return;
  }

  player_utility::function_b54a1e23734ef07();
  player_utility::function_4688d689820ff1ed("temp_v_teleport_superpower::superTeleport_hide()");
}

function function_70d533e6a80e82a3(isteleporting) {
  if(isteleporting) {
    blockedvalues = ["ads", "weapon_switch", "weapon_pickup", "weapon_switch_clip", "reload", "allow_jump", "usability", "vehicle_use", "execution_attack", "execution_victim"];
    player::_freezecontrols(1);
    val::set_array("teleport_superpower", blockedvalues, 0);
    return;
  }

  player::_freezecontrols(0);
  val::reset_all("teleport_superpower");
}

function function_1f143a75d66792a3() {
  var_904684246d746a16 = getdvarfloat(@ "hash_62c67df9c015a11b", 1);
  wait var_904684246d746a16;
  game_utility::fadetoblackforplayer(self, 1, 0.25);
  perk::removeperk("specialty_third_person");
  self setOrigin(function_e9d0930e62e09fb7());
  self skydive_beginfreefall();
  utility::delaythread(0.15, &superteleport_hide, 0);
  utility::delaythread(0.2, &function_85c31b33cb97267d, 0);
  self.plotarmor = undefined;
  function_70d533e6a80e82a3(0);
  game_utility::fadetoblackforplayer(self, 0, 0.25);
  temp_v::function_6fde086c9d1330d9();
}

function function_e9d0930e62e09fb7() {
  initialstart = self.origin + (0, 0, getdvarint(@ "hash_6607bd90c44f0838", 5000));
  caststart = initialstart;
  cachedposition = self.origin;
  safeheight = 1000;
  mapcenter = level.mapcenter;
  var_e585f049463d3959 = 0;

  while(true) {
    if(var_e585f049463d3959 > 20) {
      position = cachedposition;
      break;
    }

    castend = caststart + (0, 0, -2000);
    trace = trace::ray_trace(caststart, castend, self, trace::create_default_contents(1));
    positionsafe = 0;
    position = caststart;
    dist = distance(caststart, trace["position"]);

    if(dist >= 1000) {
      positionsafe = 1;
    }

    if(canspawn(position)) {
      if(positionsafe) {
        break;
      } else {
        cachedposition = position;
      }
    }

    dir = utility::flatten_vector(vectorNormalize(mapcenter - caststart));
    caststart += dir * randomintrange(250, 1000);

    if(!positionsafe) {
      caststart = (caststart.x, caststart.y, initialstart.z);
      caststart += (0, 0, safeheight - dist);
    }

    waitframe();
  }

  return position;
}

function function_85c31b33cb97267d(isout) {
  if(isout) {
    playFX(utility::getfx("superPower_teleportOut"), self.origin);
    return;
  }

  self setscriptablepartstate("superpowers", "teleportIn", 0);
}

function function_dbb006883bd085f4() {
  self setscriptablepartstate("superpowers", "teleportOut", 0);
  soundorigin = self.origin + (0, 0, 15);
  soundent = spawn("script_origin", soundorigin);
  soundent playSound("br_the_boys_teleport_out_npc", self, soundent);
  wait 2;
  soundent delete();
}