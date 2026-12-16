/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d2fc60b215c93d3.gsc
**********************************************/

#using scripts\mp\common\equipment\emp_grenade.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using script_4a3480d2e0833b9b;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_7b1e082b2533e255;
#using scripts\anim\battlechatter;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\entityheadicons;
#using scripts\mp\hud_message;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace bubble_shield;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  staticdata = level.superglobals.staticsuperdata["super_bubble_shield"];

  if(!isDefined(staticdata)) {
    return;
  }

  rootname = getweaponrootstring(staticdata.objweapon);
  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_bubble_shield", undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  scriptable::scriptable_adddamagedcallback(&function_4f4873403a781676);
  level callback::add(#"on_ai_killed", &function_36f2214e7a9900dc);
  level callback::add(#"player_death", &function_36f2214e7a9900dc);
  weapons::registerusedcallback(rootname, &function_159b933384f8d622);
  function_9b3902b41590e087();
}

function private function_751fa2f4b6cda662(var_d528f4d3e5fe0628) {
  slot = supers_mp::function_d46fc482bb0d0edd("super_bubble_shield");
  supers_mp::function_dd6d97545b84597d(var_d528f4d3e5fe0628, slot);
}

function private function_901be5321a579086() {
  return self isonground() && !self isjumping();
}

function private function_41c8d34fadc925fc() {
  if(function_a590d92f796f1ad6()) {
    return false;
  }

  return true;
}

function private init_data() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  data = {};
  data.var_7ff2b15d178975ed = bundle.var_24f0532b0a0098f8 ?? 0;
  var_135e34021a3776b7 = self.var_2373875a7731acb7.bundle.var_cae1d202b3f179c5 ?? 0;
  data.health = (self.var_f6ce3f6c3c2ead86.bundle.var_480290b6ae0cd3b9 ?? bundle.bubbleshieldhealth ?? 1600) + var_135e34021a3776b7;
  data.lifetime = supers_mp::function_b302d192481449e7(level.superglobals.staticsuperdata["super_bubble_shield"]);
  data.var_f712d8e7c67c035a = bundle.var_9b68e6e30b5860f1 ?? 1;
  data.var_3080e759a26cd844 = bundle.var_446db2ad6d1ca831;
  data.var_6ed782b00e2247f = bundle.var_b8ef4ce26234af32;
  data.var_48afd0d39aecdecc = bundle.var_b9092e554648f288 ?? 1;
  data.var_1956e86f35009d24 = bundle.var_4a64e6e075d1821b ?? 0;
  data.var_2417fceafb5af915 = bundle.var_1e81197115e9a40e ?? 0;
  data.var_130a5cdc70c98749 = bundle.var_74e2daa5af97f986;
  data.var_8d82e19b407e8a9d = bundle.var_b20851ca588bf324;
  data.var_fd66655416004272 = bundle.var_3704ef361818bf55;
  data.xmodel = bundle.var_1bff71f32e38282c;
  data.var_f7f3c29a983ac216 = bundle.var_f7f3c29a983ac216 ?? 1000;
  data.var_c272397339d03bc2 = bundle.var_ef38ec7471ff4caf;
  data.var_7466ff13ec4679d4 = bundle.var_9416a2eea30b924b;
  data.var_3f469df3353cc979 = bundle.var_8b579fc538551ca0;
  data.var_366598a7478a3ab5 = bundle.var_7c7b182f000fd78;
  data.var_b0c39c758eb1764 = utility::function_b720276ae54a4d70(bundle.var_10ba77f9ae48fc53, "Bubble shield needs a valid max pre-activation time.");
  data.var_6708353a02eb3e88 = bundle.var_4e79633582d364c1;
  data.var_2c3ba7b73d8c41c8 = bundle.var_2c3ba7b73d8c41c8;
  self.var_76d21985b86ceb6d = data;
}

function private function_31c2c3f7530be71b(grenade) {
  assert(grenade, "<dev string:x24>");
  data = self.var_76d21985b86ceb6d;
  assert(data.xmodel, "<dev string:x4b>");
  var_7c170ceae0649b57 = [#"teamselect", self.team];
  scriptablename = self.var_76d21985b86ceb6d.var_2c3ba7b73d8c41c8 ? "super_bubble_shield_noteam" : "super_bubble_shield";
  shield = spawnscriptable(scriptablename, (0, 0, data.var_7ff2b15d178975ed), (0, 0, 0), grenade, var_7c170ceae0649b57);
  shield.connectedplayer = self;
  shield.var_f712d8e7c67c035a = data.var_f712d8e7c67c035a;
  shield.var_3080e759a26cd844 = data.var_3080e759a26cd844;
  shield.var_6ed782b00e2247f = data.var_6ed782b00e2247f;
  shield.maxhealth = max(data.health, 1);
  shield.health = data.health;
  shield.radius = function_decb653c5689e4ca(data.xmodel)[1];
  shield.var_c272397339d03bc2 = data.var_c272397339d03bc2;
  shield.var_7466ff13ec4679d4 = data.var_7466ff13ec4679d4;
  shield.var_3f469df3353cc979 = data.var_3f469df3353cc979;
  shield.var_cd361b3d06fd5f62 = data.var_366598a7478a3ab5 ? shield.radius * data.var_366598a7478a3ab5 : shield.radius;
  shield.var_f7f3c29a983ac216 = data.var_f7f3c29a983ac216;
  shield.var_6708353a02eb3e88 = data.var_6708353a02eb3e88;
  shield.var_8d82e19b407e8a9d = data.var_8d82e19b407e8a9d;

  if(data.var_130a5cdc70c98749) {
    assert(data.var_8d82e19b407e8a9d > 0, "<dev string:x64>");
    shield.var_9812589bfcf2d959 = createnavbadplacebyshape(grenade.origin, shield.angles, 8, shield.var_8d82e19b407e8a9d * shield.radius, shield.radius, "team_hundred_ninety", "team_two_hundred");

    if(grenade getlinkedparent()) {
      grenade thread function_17bb190e2627faed(shield);
    }
  }

  if(data.var_fd66655416004272 > 0) {
    assert(data.var_130a5cdc70c98749, "<dev string:xa4>");
    shield.var_cc208bbfff8ff140 = zombie_attractor_manager::add_attractor(shield, 1, shield.radius * data.var_fd66655416004272, 1, &function_56cc52510ed5b1db, &function_fd810fdeb06e25a2);
  }

  if(!isDefined(level.var_a0dcc921bb9a5edb)) {
    level.var_a0dcc921bb9a5edb = [];
  }

  level.var_a0dcc921bb9a5edb[level.var_a0dcc921bb9a5edb.size] = shield;

  if(!isDefined(self.var_6c00fba3cff48bda)) {
    self.var_6c00fba3cff48bda = [];
  }

  self.var_6c00fba3cff48bda[self.var_6c00fba3cff48bda.size] = shield;
  shield.var_e0fea5cb3722761c = shield;
  shield.var_a16ffdbb5f30f3c3 = 0;
  var_575c05e759c7104d = spawn("trigger_radius", shield.origin, 0, shield.radius, shield.radius);
  var_575c05e759c7104d.owner = shield;

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](var_575c05e759c7104d, &function_4ee4ebc9b12f02b7, &function_ae4917dc2ca7bdf1);
  }

  var_575c05e759c7104d enablelinkTo();
  var_575c05e759c7104d linkTo(grenade);
  shield.var_575c05e759c7104d = var_575c05e759c7104d;
  shield thread function_1b7d3833afc00fed();
  grenade thread function_d5b6bd083a200368(var_575c05e759c7104d);
  grenade thread function_77670871a9253fef(shield);
  slot = supers_mp::function_d46fc482bb0d0edd("super_bubble_shield");
  supers_mp::function_dd6d97545b84597d(0, slot);
  battlechatter::broadcastnotify(self.origin, 1000, "react_player", "react_bubble_shield", {
    #var_282bf9970a98e27e: self.team, #otherent: self
  });
  return shield;
}

function private function_17bb190e2627faed(shield) {
  shield endon(#"hash_e95ced04f8eba21a");

  while(true) {
    if(shield.var_9812589bfcf2d959) {
      destroynavobstacle(shield.var_9812589bfcf2d959);
    }

    if(self) {
      shield.var_9812589bfcf2d959 = createnavbadplacebyshape(shield.origin, shield.angles, 8, shield.var_8d82e19b407e8a9d * shield.radius, shield.radius, "team_hundred_ninety", "team_two_hundred");
    } else {
      return;
    }

    wait 0.1;
  }
}

function private function_1b7d3833afc00fed() {
  self endon(#"death");

  if(level.br_circle_disabled) {
    return;
  }

  if(isbrgamemode()) {
    while(true) {
      wait 1;

      if(function_5569e869ba67ae22()) {
        self notify(#"bubble_shield_end");
      }
    }
  }
}

function private function_5569e869ba67ae22() {
  if(level.br_circle_disabled) {
    return 0;
  }

  var_8b217f269a1d0c8d = exclusion_zones::function_1efc19de6199fff6(self.origin, 0, 0) == -1 && !br_circle_util::ispointindangercircle(self.origin, level.var_ea96217a33eb6457);
  return var_8b217f269a1d0c8d;
}

function function_9b3902b41590e087() {
  if(isbrgamemode()) {
    weapons::function_2cd25260a11d5e40(#"mutation_shield", &function_752abfea748ebb6);
  }
}

function private function_752abfea748ebb6(params) {
  if(level.br_circle_disabled) {
    return;
  }

  if(function_5569e869ba67ae22()) {
    hud_message::showerrormessage(%"equipment/plant_failed");
    self playsoundtoplayer("ui_select_purchase_deny", self);
    self canceloffhands();
  }
}

function private function_fd810fdeb06e25a2(attractor, zombie) {
  var_2af5847588086068 = player_utility::isfriendly(zombie.team ?? zombie.agentteam, attractor.source.connectedplayer);

  if(var_2af5847588086068) {
    return false;
  }

  return attractor.source.var_5512e79e2c1c0098 > 0;
}

function private function_56cc52510ed5b1db(attractor, zombie) {
  shield = attractor.source;
  offset = vectornormalize2(zombie.origin - shield.origin);
  goalpoint = shield.origin + offset;
  return goalpoint;
}

function function_4ee4ebc9b12f02b7(player, trigger) {
  if(isPlayer(player)) {
    if(!player function_df3b303de1dcc86()) {
      player callback::add(#"hash_652eb614ba902b3d", &function_ae1d4449c07fe167);
    }

    if(trigger.owner) {
      trigger.owner.var_5512e79e2c1c0098 = (trigger.owner.var_5512e79e2c1c0098 ?? 0) + 1;
    }

    if(!isDefined(player.var_ae2956efdf721fbe)) {
      player.var_ae2956efdf721fbe = [];
    }

    player.var_ae2956efdf721fbe[player.var_ae2956efdf721fbe.size] = trigger.owner;
    player callback::callback(#"hash_c68091d0c9dcd5d5");

    if(trigger.owner callback::exists_any(#"hash_4dad37a52569e8b0")) {
      params = {
        #player: player
      };
      trigger.owner callback::callback(#"hash_4dad37a52569e8b0", params);
    }

    player.var_b6f2224be9ed1a1b = 1;
  }
}

function function_ae4917dc2ca7bdf1(player, trigger) {
  if(isPlayer(player) && player function_df3b303de1dcc86()) {
    if(trigger.owner.var_5512e79e2c1c0098) {
      trigger.owner.var_5512e79e2c1c0098 -= 1;
    }

    player.var_ae2956efdf721fbe = arrayremove(player.var_ae2956efdf721fbe, trigger.owner);
    player callback::callback(#"hash_c68091d0c9dcd5d5");

    if(trigger.owner callback::exists_any(#"hash_4dad37a52569e8b0")) {
      params = {
        #player: player
      };
      trigger.owner callback::callback(#"player_exit_bubble_shield", params);
    }

    if(player.var_ae2956efdf721fbe.size == 0) {
      player callback::callback("player_exit_bubble_shield");
      player.var_b6f2224be9ed1a1b = undefined;
      player callback::remove(#"hash_652eb614ba902b3d", &function_ae1d4449c07fe167);
    }
  }
}

function function_fbdc182c2e4aac5f(trigger) {
  if(!trigger.owner) {
    return;
  }

  playersinradius = getplayersinradius(trigger.owner.origin, trigger.owner.radius, trigger.owner.radius);

  foreach(player in playersinradius) {
    function_ae4917dc2ca7bdf1(player, trigger);

    if(isDefined(trigger.owner.var_ac0fc14229cfc93b) && arraycontains(trigger.owner.var_ac0fc14229cfc93b, player)) {
      player playsoundevent(trigger.owner.var_7466ff13ec4679d4);
      player clearsoundsubmix(trigger.owner.var_3f469df3353cc979);
    }
  }

  if(trigger) {
    trigger delete();
  }
}

function function_d5b6bd083a200368(trigger) {
  self waittill(#"death");
  function_fbdc182c2e4aac5f(trigger);
}

function private function_77670871a9253fef(shield) {
  self endon(#"death");
  shield endon(#"hash_e95ced04f8eba21a");

  while(true) {
    var_4ec328e85d3f730d = getplayersinradius(shield.origin, shield.var_cd361b3d06fd5f62, shield.var_cd361b3d06fd5f62);

    if(!isDefined(shield.var_ac0fc14229cfc93b)) {
      shield.var_ac0fc14229cfc93b = [];
    }

    var_60f4e3672e19042a = [];

    foreach(player in var_4ec328e85d3f730d) {
      eyepos = player getEye();
      dist = distance(eyepos, shield.origin);

      if(dist <= shield.var_cd361b3d06fd5f62) {
        if(!isDefined(var_60f4e3672e19042a)) {
          var_60f4e3672e19042a = [];
        }

        var_60f4e3672e19042a[var_60f4e3672e19042a.size] = player;

        if(!arraycontains(shield.var_ac0fc14229cfc93b, player)) {
          if(shield.var_c272397339d03bc2) {
            player playsoundevent(shield.var_c272397339d03bc2);
          }

          if(shield.var_3f469df3353cc979) {
            player setsoundsubmix(shield.var_3f469df3353cc979);
          }

          if(!isDefined(shield.var_ac0fc14229cfc93b)) {
            shield.var_ac0fc14229cfc93b = [];
          }

          shield.var_ac0fc14229cfc93b[shield.var_ac0fc14229cfc93b.size] = player;
        }
      }
    }

    var_274582eab17a29d = arrayremove(shield.var_ac0fc14229cfc93b, var_60f4e3672e19042a);

    foreach(player in var_274582eab17a29d) {
      player playsoundevent(shield.var_7466ff13ec4679d4);
      player clearsoundsubmix(shield.var_3f469df3353cc979);
      shield.var_ac0fc14229cfc93b = arrayremove(shield.var_ac0fc14229cfc93b, player);
    }

    wait 0.3;
  }
}

function private function_cd5b174d65783365(var_8f69c955fdeea3da) {
  self endon(#"hash_e95ced04f8eba21a");

  while(true) {
    ai_array = getaiarrayinradius(self.origin, self.radius);

    foreach(agent in ai_array) {
      if(agent.agentteam != self.connectedplayer.team) {
        agent effect_slow::slow("super_bubble_shield", var_8f69c955fdeea3da, 0.5, self.connectedplayer);
      }
    }

    wait 0.5;
  }
}

function private function_159b933384f8d622(grenade) {
  grenade endon(#"death");
  level endon(#"game_ended");

  if(function_901be5321a579086()) {
    function_751fa2f4b6cda662(1);
  } else {
    function_dcd0be752f6a3759(grenade);
    return;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  assert(isDefined(bundle), "<dev string:xe8>");
  init_data();

  if(bundle.var_1bff71f32e38282c) {
    players = getplayersinradius(grenade.origin, 500);

    foreach(player in players) {
      player prestreamasset("model", bundle.var_1bff71f32e38282c, 500);
      player thread function_c3ce29ab93cae117(bundle.var_1bff71f32e38282c, grenade);
    }
  }

  var_55e1dc48cb4368f4 = self.var_76d21985b86ceb6d.var_b0c39c758eb1764;
  msg = grenade utility::waittill_any_timeout(var_55e1dc48cb4368f4, "missile_stuck");

  if(msg == "timeout") {
    function_dcd0be752f6a3759(grenade);
    return;
  }

  wait 0.2;

  if(grenade function_41c8d34fadc925fc()) {
    function_751fa2f4b6cda662(0);
  } else {
    function_dcd0be752f6a3759(grenade);
    return;
  }

  grenade setscriptablepartstate(#"visibility", #"show", 1);

  if(self.var_6c00fba3cff48bda.size >= self.var_76d21985b86ceb6d.var_48afd0d39aecdecc) {
    bubble_shield_end(self.var_6c00fba3cff48bda[0]);
  }

  shield = function_31c2c3f7530be71b(grenade);

  if(bundle.var_c8193eb70d370b44) {
    grenade.health = int(bundle.var_c8193eb70d370b44);
    grenade.shield = shield;
    grenade function_210ee90ac15bdf05();
  }

  grenade.superref = "super_bubble_shield";
  entityheadicons::setheadicon_fieldupgrade(grenade, undefined, undefined, 1);
  grenade setscriptablepartstate(#"active", #"active", 1);
  self notify(#"hash_7d3ff51786c6bca0", shield);
  shield thread function_5c8bd21a54425f4b(self.var_76d21985b86ceb6d.lifetime);

  if(self.var_76d21985b86ceb6d.var_1956e86f35009d24 && self.var_76d21985b86ceb6d.var_2417fceafb5af915) {
    assert(self.var_76d21985b86ceb6d.var_1956e86f35009d24 >= self.var_76d21985b86ceb6d.var_2417fceafb5af915, "<dev string:x145>");
    var_e4ef945ff07e0fa7 = self.var_76d21985b86ceb6d.lifetime - self.var_76d21985b86ceb6d.var_1956e86f35009d24;
    var_7214160b86d92c98 = self.var_76d21985b86ceb6d.var_1956e86f35009d24 - self.var_76d21985b86ceb6d.var_2417fceafb5af915;
    shield thread function_17e3d2b7a35618a7(var_e4ef945ff07e0fa7, var_7214160b86d92c98);
  }

  thread function_a9b73497aea883d8(shield);

  if(bundle.var_8b9eade13fbfb044) {
    assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel, shield));
    callback::add(#"hash_c01295ba6fceedef", &cancel, shield);
  }

  if(isDefined(bundle.var_38dff5fa9f7c1d43)) {
    shield thread function_cd5b174d65783365(bundle.var_38dff5fa9f7c1d43);
  }

  foreach(BubbleShield in self.var_6c00fba3cff48bda) {
    if(!BubbleShield.var_a16ffdbb5f30f3c3) {
      BubbleShield.var_a16ffdbb5f30f3c3 = 1;
      BubbleShield thread function_345da524948089f8(grenade);
    }
  }
}

function private function_dcd0be752f6a3759(grenade) {
  function_cc96cf6590d4e0f4();
  slot = supers_mp::function_d46fc482bb0d0edd("super_bubble_shield");
  supers_mp::refundsuper(slot);
  grenade delete();
}

function private function_a590d92f796f1ad6() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  var_d3ca909f42a5fbbe = bundle.var_7b2c06a450677db1;

  if(var_d3ca909f42a5fbbe) {
    var_ddb3ed44d569b98a = !utility::ispointinwater(self.origin + (0, 0, var_d3ca909f42a5fbbe));

    if(!var_ddb3ed44d569b98a) {
      return true;
    }
  }

  return false;
}

function private cancel(params, BubbleShield) {
  if(isDefined(BubbleShield)) {
    bubble_shield_end(BubbleShield, 1, #"hash_c01295ba6fceedef");
  }
}

function private function_345da524948089f8(grenade) {
  self waittill(#"hash_e95ced04f8eba21a", end_reason);
  var_b5588c944e40aa30 = grenade && end_reason != #"hash_c01295ba6fceedef" && end_reason != "game_ended";

  if(!var_b5588c944e40aa30) {
    return;
  }

  assert(grenade, "<dev string:x199>");
  grenade setscriptablepartstate(#"destroy", #"active", 1);
  wait 0.5;

  if(grenade) {
    grenade delete();
  }
}

function private function_5c8bd21a54425f4b(lifetime) {
  self endon(#"hash_e95ced04f8eba21a");
  wait lifetime;
  self notify(#"bubble_shield_end");
}

function private function_17e3d2b7a35618a7(var_e4ef945ff07e0fa7, var_7214160b86d92c98) {
  self notify(#"hash_facc18116e023a94");
  self endon(#"hash_facc18116e023a94");
  self endon(#"hash_e95ced04f8eba21a", #"hash_353c6844c5390a77");
  wait var_e4ef945ff07e0fa7;
  function_4c933c70377b9554("shield_light_damaged");
  wait var_7214160b86d92c98;
  function_4c933c70377b9554("shield_heavy_damaged");
}

function private function_a9b73497aea883d8(BubbleShield) {
  BubbleShield endon(#"death");
  result = BubbleShield utility::waittill_any_return("bubble_shield_end", "bubble_shield_broken", "bubble_shield_overridden", "game_ended");

  if(result == "bubble_shield_broken") {
    thread supers_mp::superusefinished();
  }

  bubble_shield_end(BubbleShield, 0, result);
}

function private function_210ee90ac15bdf05() {
  self setCanDamage(1);
  thread damage::monitordamage(self.health, "hitequip", &function_3251f73a9b560b18);
}

function function_3251f73a9b560b18(damagedata) {
  if(!isDefined(self)) {
    return;
  }

  self setCanDamage(0);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  damagedata.attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_afb5519f3a738c44);
  self.shield notify(#"bubble_shield_broken");
}

function function_4f4873403a781676(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!(isDefined(instance) && isDefined(instance.type))) {
    return;
  }

  if(instance function_6a5838bd447d3d9b() && emp_grenade::function_9e4362841ea3a4fa(einflictor) && isDefined(einflictor.owner.team) && einflictor.owner.team != instance.team) {
    einflictor detonate();
    instance thread function_5c8bd21a54425f4b(0.5);
    return;
  }

  if(!instance function_6a5838bd447d3d9b()) {
    return;
  }

  if(smeansofdeath == "MOD_MELEE") {
    if(!instance.var_6708353a02eb3e88 || !isagent(eattacker)) {
      return;
    }
  }

  if(!utility::playerwithindistance(eattacker, instance.origin, instance.radius)) {
    instance.health -= idamage;
    eattacker damagefeedback::updatedamagefeedback("hitequip", instance.health <= 0, 0, undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined);

    if(instance.connectedplayer callback::exists_any(#"hash_595d203e0287916d")) {
      params = {
        #smeansofdeath: smeansofdeath, #attacker: eattacker
      };
      instance.connectedplayer callback::callback(#"hash_595d203e0287916d", params);
    }

    if(isPlayer(instance.connectedplayer) && utility::issharedfuncdefined(#"challenges", #"hash_331a82c13105b9dd")) {
      bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
      instance.connectedplayer[[utility::getsharedfunc(#"challenges", #"hash_331a82c13105b9dd")]]({
        #lootid: bundle.lootid, #idamage: idamage
      });
    }
  }

  healthpercent = instance.health / instance.maxhealth;

  if(instance.health <= 0) {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
    eattacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_afb5519f3a738c44);
    instance notify(#"bubble_shield_broken");
  } else if(healthpercent <= instance.var_6ed782b00e2247f) {
    instance function_4c933c70377b9554("shield_heavy_damaged");
  } else if(healthpercent <= instance.var_3080e759a26cd844) {
    instance function_4c933c70377b9554("shield_light_damaged");
  }

  if(!instance.var_de268bc611446f83 && instance.maxhealth - instance.health >= instance.var_f7f3c29a983ac216) {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
    instance.connectedplayer namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_fe8c837b55f4d149);
    instance.var_de268bc611446f83 = 1;
  }
}

function function_6a5838bd447d3d9b() {
  return self.type == "super_bubble_shield" || self.type == "super_bubble_shield_noteam";
}

function private function_36f2214e7a9900dc(params) {
  if(!isDefined(params.victim)) {
    return;
  }

  attacker = params.attacker ?? params.eattacker;

  if(!isDefined(attacker)) {
    return;
  }

  if(isPlayer(attacker) && attacker player_utility::isenemy(params.victim) && attacker function_89b041c6de8fef6a()) {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
    attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(bundle.var_76f16eec430397c9);
  }
}

function private function_4c933c70377b9554(new_state) {
  var_87705ec7eac1724b = self getscriptablepartstate("shield_base");

  if(isDefined(var_87705ec7eac1724b) && var_87705ec7eac1724b != new_state) {
    self setscriptablepartstate("shield_base", new_state);

    if(new_state == "shield_heavy_damaged") {
      self notify(#"hash_353c6844c5390a77");
    }
  }
}

function private function_cc96cf6590d4e0f4() {
  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"hash_54af55626a2f0622");
  }
}

function private bubble_shield_end(BubbleShield, var_cdc765ea8454942 = 0, end_reason) {
  if(!var_cdc765ea8454942) {
    BubbleShield.var_e0fea5cb3722761c setscriptablepartstate("shield_base", "shield_destroyed");
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");

  if(bundle.var_8b9eade13fbfb044) {
    assert(callback::exists(#"hash_c01295ba6fceedef", &cancel, BubbleShield));
    callback::remove(#"hash_c01295ba6fceedef", &cancel, BubbleShield);
  }

  BubbleShield notify(#"hash_e95ced04f8eba21a", end_reason);

  if(isDefined(BubbleShield.var_9812589bfcf2d959)) {
    destroynavobstacle(BubbleShield.var_9812589bfcf2d959);
    BubbleShield.var_9812589bfcf2d959 = undefined;
  }

  if(BubbleShield.var_cc208bbfff8ff140) {
    zombie_attractor_manager::remove_attractor(BubbleShield.var_cc208bbfff8ff140);
  }

  assert(arraycontains(level.var_a0dcc921bb9a5edb, BubbleShield), "<dev string:x216>");
  level.var_a0dcc921bb9a5edb = arrayremove(level.var_a0dcc921bb9a5edb, BubbleShield);

  if(BubbleShield.connectedplayer) {
    BubbleShield.connectedplayer.var_6c00fba3cff48bda = arrayremove(BubbleShield.connectedplayer.var_6c00fba3cff48bda, BubbleShield);
  }

  BubbleShield.var_de268bc611446f83 = undefined;

  if(!var_cdc765ea8454942) {
    wait 1;
  }

  BubbleShield.var_e0fea5cb3722761c freescriptable();
  BubbleShield.var_e0fea5cb3722761c = undefined;
}

function private function_df3b303de1dcc86() {
  return self.var_ae2956efdf721fbe && self.var_ae2956efdf721fbe.size > 0;
}

function private function_89b041c6de8fef6a() {
  foreach(BubbleShield in self.var_ae2956efdf721fbe) {
    if(BubbleShield.connectedplayer.team == self.team) {
      return true;
    }
  }

  return false;
}

function private function_c3ce29ab93cae117(var_2c8bae8aeb289cc1, grenade) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  grenade waittill(#"missile_stuck");
  wait 2;
  self prestreamasset("model", var_2c8bae8aeb289cc1, -1);
}

function private function_ae1d4449c07fe167(data) {
  if(!data.vpoint) {
    return;
  }

  foreach(BubbleShield in self.var_ae2956efdf721fbe) {
    var_3ade75e26faffd0c = data.vpoint - BubbleShield.origin;
    var_b3df7f88eaa626b8 = length(var_3ade75e26faffd0c);
    var_139e799cb41b85f1 = BubbleShield.radius * BubbleShield.var_f712d8e7c67c035a;
    var_68272db571dc93de = data.eattacker.origin - BubbleShield.origin;
    var_1f84a7e703c5fe1e = length(var_68272db571dc93de);

    if(var_1f84a7e703c5fe1e < var_139e799cb41b85f1) {
      return;
    }

    if(getdvarint(@ "hash_f13bd4736e473cff", 0) == 1) {
      if(var_b3df7f88eaa626b8 < var_139e799cb41b85f1) {
        self iprintlnbold("<dev string:x241>");
      } else {
        difference = var_b3df7f88eaa626b8 - var_139e799cb41b85f1;
        self iprintlnbold("<dev string:x253>" + difference);
      }
    }

    if(var_b3df7f88eaa626b8 < var_139e799cb41b85f1) {
      data.idamage = 0;
      break;
    }

    if(self.var_71ef7e54d65ba63d == gettime() && data.smeansofdeath == "MOD_EXPLOSIVE") {
      if(BubbleShield.var_2449f5c0cb1137f2 != self.var_71ef7e54d65ba63d) {
        BubbleShield function_4f4873403a781676(data.einflictor, data.eattacker, BubbleShield, data.idamage, data.idflags, data.smeansofdeath, data.objweapon, data.vdir, data.vpoint);
        BubbleShield.var_2449f5c0cb1137f2 = self.var_71ef7e54d65ba63d;
      }

      data.idamage = 0;
      break;
    }
  }
}