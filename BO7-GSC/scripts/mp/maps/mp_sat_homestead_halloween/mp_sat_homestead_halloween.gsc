/*************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_homestead_halloween\mp_sat_homestead_halloween.gsc
*************************************************************************************/

#using script_16ea1b94f0f381b3;
#using script_208a12cbcccbfa63;
#using script_22b6a37515112f37;
#using script_3c8ea7f78632414c;
#using script_3ee737e622a49ddb;
#using script_44280f644740bac;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_70fa7df687b2e3bf;
#using script_7dfc17b47c17946f;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_homestead_halloween\gen\mp_sat_homestead_halloween_art;
#using scripts\mp\maps\mp_sat_homestead_halloween\mp_sat_homestead_halloween_fx;
#using scripts\mp\maps\mp_sat_homestead_halloween\mp_sat_homestead_halloween_lighting;

#namespace mp_sat_homestead_halloween;

function main() {
  mp_sat_homestead_halloween_art::main();
  namespace_9e29a737285a5260::main();
  namespace_ae7890c46b309a2e::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_homestead");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  var_5a5dd2632899f151 = getdvarint(@ "hash_345ca4336ac289d8", 0) == 1;
  var_9349e424962b8eb0 = getxhash(game_utility::getgametype());
  var_d77656cbb092d408 = !arraycontains([#"prop", #"gun", #"sticks", #"oic"], var_9349e424962b8eb0);

  if(var_d77656cbb092d408 && !var_5a5dd2632899f151) {
    var_b2a916ac0b7783f9 = var_9349e424962b8eb0 == #"sd";
    level thread function_570f7468e3e77ef4(var_b2a916ac0b7783f9);
    level thread namespace_46686fd1b901605b::function_52d0d624138e1a34();
    callback::add(#"player_death", &onplayerdeath);

    if(var_9349e424962b8eb0 != #"infect" && getxhash(game_utility::function_e9de4eeab29754c3()) != #"koth_horde") {
      callback::add(#"on_ai_killed", &onagentkilled);
    }
  }

  level thread function_547299412a9584f4(var_d77656cbb092d408);
  setDvar(@ "hash_1673bfd92c93a024", 320);
  callback::add(#"player_connect", &onplayerconnect);
  level.var_c4186935e13c29bf = [];
  level.var_e8e5881c6875584a = getEnt("trigger_hurt_custom", #script_noteworthy);

  if(isDefined(level.var_e8e5881c6875584a)) {
    trigger::makeenterexittrigger(level.var_e8e5881c6875584a, &function_eea98f0d82d41451, &function_e90486c19cd25171);
  }

  level thread function_6f86e9e5f1a96877();

  namespace_ec33f26de741e14e::function_5a52677cbdd3e5e5("<dev string:x24>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x3e>", "<dev string:x24>", &function_11697c06b2e9b942, "<dev string:x50>", "<dev string:x74>", undefined);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x79>", "<dev string:x24>", &function_315a3838f21e2933, "<dev string:x50>", "<dev string:x8c>", undefined);
  namespace_ec33f26de741e14e::function_67acbc0c7e614803("<dev string:x92>", "<dev string:x24>");
}

function onagentkilled(params) {
  if(self.var_f8c5dd66e2ca06ba) {
    params.eattacker thread points::doscoreevent(#"hash_33d9ea2f49af46f1", undefined, 5);
  }
}

function private on_player_spawned(params) {
  if(!utility::function_cfcadadaf7557e6b(self)) {
    player::_setsuit("sat_defaultsuit_mp_snow_deep");
  }
}

function private function_eea98f0d82d41451(var_fd3a9f9e9a2a06c2, trigger) {
  if(isPlayer(var_fd3a9f9e9a2a06c2)) {
    if(!isalive(var_fd3a9f9e9a2a06c2) || var_fd3a9f9e9a2a06c2 isonground()) {
      return;
    }

    var_fd3a9f9e9a2a06c2 function_184f53ac053b0b15();
  }
}

function private function_e90486c19cd25171(var_cfc19047cc2d028c, trigger) {}

function private function_184f53ac053b0b15() {
  if(!arraycontains(level.var_c4186935e13c29bf, self)) {
    function_dc035b6d9bb172fd();
    level.var_c4186935e13c29bf[level.var_c4186935e13c29bf.size] = self;
  }
}

function private function_c0bb24bd300d7565() {
  if(arraycontains(level.var_c4186935e13c29bf, self)) {
    self.var_b7fd3ebe9ccfa0fd = 0;
    function_dc035b6d9bb172fd();
    level.var_c4186935e13c29bf = arrayremove(level.var_c4186935e13c29bf, self);
  }
}

function private function_aeaeba94d70d29a8(e_player, str_state) {
  e_player setscriptablepartstate("ice_build_FX", str_state);
}

function private function_dc035b6d9bb172fd() {
  self.var_5d5df496d5cf8b43 = 0;
  self.var_b1147892811890e7 = 5;
  self.var_4bfcff2b7dbb34ac = 15;
  self.var_4bc4244463213448 = 0;
  self.var_26d93423a6e37631 = "reset";
  function_aeaeba94d70d29a8(self, "reset");
}

function private function_f1db480eddaacea1() {
  var_58a63c2bf5a14c95 = 0;

  if(self isswimming()) {
    self.var_b7fd3ebe9ccfa0fd = 1;
    return true;
  } else if(self isjumping() && self.var_b7fd3ebe9ccfa0fd) {
    self.var_b7fd3ebe9ccfa0fd = 0;
    return true;
  } else if(self isonground() || self ismantling()) {
    if(self istouching(level.var_e8e5881c6875584a)) {
      self.var_b7fd3ebe9ccfa0fd = 1;
      return true;
    } else {
      self.var_b7fd3ebe9ccfa0fd = 0;
      return false;
    }
  }

  return false;
}

function private function_6f86e9e5f1a96877() {
  level endon(#"game_ended");

  if(level.prematchperiodend > 0) {
    level waittill(#"matchStartTimer_done");
  }

  while(true) {
    var_4a531313ea3ec7d = level.var_c4186935e13c29bf;

    foreach(player in var_4a531313ea3ec7d) {
      if(isalive(player)) {
        if(player.var_5d5df496d5cf8b43 < 1) {
          player.var_5d5df496d5cf8b43 += 0.21;
        }

        if(player.var_5d5df496d5cf8b43 >= 1) {
          player.var_5d5df496d5cf8b43 = 0;

          if(player function_f1db480eddaacea1()) {
            if(player.var_b1147892811890e7 > 0) {
              player.var_b1147892811890e7 -= 1;
            } else if(player.var_4bc4244463213448 < 10) {
              if(player.var_26d93423a6e37631 != "forward") {
                player.var_26d93423a6e37631 = "forward";
                function_aeaeba94d70d29a8(player, "forward");
              }

              player.var_4bc4244463213448 += 1;
            }

            if(player.var_4bfcff2b7dbb34ac > 0) {
              player.var_4bfcff2b7dbb34ac -= 1;
            } else if(!isingodmode(player) && !player isnoclip()) {
              player dodamage(10, player.origin, player, level.var_e8e5881c6875584a, "MOD_FIRE");
              player playsoundtoplayer("chr_ice_freeze_dmg", player);
            }
          } else {
            if(player.var_4bc4244463213448 > 0) {
              if(player.var_26d93423a6e37631 != "reverse") {
                player.var_26d93423a6e37631 = "reverse";
                var_44ebe474a4173728 = int(round(player.var_4bc4244463213448 / 10, 0.25) * 100);

                if(var_44ebe474a4173728 == 0) {
                  function_aeaeba94d70d29a8(player, "reset");
                } else {
                  function_aeaeba94d70d29a8(player, "reverse_" + var_44ebe474a4173728);
                }
              }

              player.var_4bc4244463213448 -= 1;
            } else if(player.var_b1147892811890e7 <= 5) {
              player.var_b1147892811890e7 += 7.5;
            } else {
              player function_c0bb24bd300d7565();
            }

            if(player.var_4bfcff2b7dbb34ac <= 15) {
              player.var_4bfcff2b7dbb34ac += 7.5;
            }
          }

          clamp(player.var_b1147892811890e7, 0, 5);
          clamp(player.var_4bfcff2b7dbb34ac, 0, 15);
          clamp(player.var_4bc4244463213448, 0, 10);
        }
      }

      if(!isalive(player)) {
        player function_c0bb24bd300d7565();
      }
    }

    wait 0.21;
  }
}

function function_570f7468e3e77ef4(var_b2a916ac0b7783f9) {
  level endon(#"game_ended");

  while(!level.var_f334a2aa4deb0aeb) {
    waitframe();
  }

  if(!var_b2a916ac0b7783f9) {
    level thread function_41e0f10f7224e3d6();
  }

  level thread function_54f1d2254e3d19bf();
}

function function_2780aabc3a33768(zombie) {
  zombie namespace_9d8e359c3b1041e5::function_b739495605e4ba8a(1);
  namespace_3047dff6a502386b::function_896d0f86ab8af668(zombie, zombie.team);
}

function function_41e0f10f7224e3d6() {
  level endon(#"game_ended");
  var_68d6f533e6ede86b = utility::getStruct("eating_corpse");
  scene::add_scene_func(var_68d6f533e6ede86b, &function_a92e0e105908a3ae, "callback_init");
  var_68d6f533e6ede86b thread function_29a94f48e7bf7390(undefined, "looping_idle");
  var_68d6f533e6ede86b waittill(#"scene_init_internal");
  var_af40da5c0a40f62c = var_68d6f533e6ede86b scene::get_entity("Actor 1");
  var_10e7215b96a23e52 = var_68d6f533e6ede86b scene::get_entity("Actor 2");
  var_3b6440d754c366c6 = var_68d6f533e6ede86b scene::get_entity("Actor 3");

  for(var_2c81285549953e1c = getplayersinradius(var_68d6f533e6ede86b.origin, 200); var_2c81285549953e1c.size == 0; var_2c81285549953e1c = getplayersinradius(var_68d6f533e6ede86b.origin, 200)) {
    wait 1;
  }

  if(isalive(var_af40da5c0a40f62c)) {
    var_68d6f533e6ede86b thread scene::play(var_af40da5c0a40f62c, "action");
    var_af40da5c0a40f62c thread zombie_utils::function_a8ce00e0448cb6f0("sprint", "homestead_halloween", 1000);
  }

  if(isalive(var_10e7215b96a23e52)) {
    var_68d6f533e6ede86b thread scene::play(var_10e7215b96a23e52, "action");
    var_10e7215b96a23e52 thread zombie_utils::function_a8ce00e0448cb6f0("sprint", "homestead_halloween", 1000);
  }

  if(isalive(var_3b6440d754c366c6)) {
    var_3b6440d754c366c6 utility::ent_flag_set("anim_ended");
    var_3b6440d754c366c6 notify(#"anim_ended");
    var_3b6440d754c366c6.var_772c1d46c61305f8 = 1;
    var_3b6440d754c366c6.var_f654ebe2aeab29f7 = 1;
    var_3b6440d754c366c6.noragdoll = 1;
    var_3b6440d754c366c6.disabledeathorient = 1;
    var_3b6440d754c366c6.var_fd5c989cd241b6c4 = 1;
    var_3b6440d754c366c6 val::set("mp_eating_corpse", "allow_dismember", 0);
    var_3b6440d754c366c6 val::function_fe5fe7cd67808fa1(1);
    var_3b6440d754c366c6 setCanDamage(1);
    var_3b6440d754c366c6 dodamage(var_3b6440d754c366c6.health, var_3b6440d754c366c6.origin);
    var_3b6440d754c366c6 thread scene::cleanup(1);
  }
}

function function_a92e0e105908a3ae() {
  var_68d6f533e6ede86b = self;
  var_68d6f533e6ede86b notify(#"scene_init_internal");
}

function function_54f1d2254e3d19bf() {
  var_35fcd967e73f5151 = utility::getStructArray("clawing_wall");

  if(var_35fcd967e73f5151.size == 0) {
    return;
  }

  var_27c976befca643d4 = var_35fcd967e73f5151[0];
  var_27c976befca643d4 thread function_29a94f48e7bf7390(undefined, undefined, 1);
}

function function_29a94f48e7bf7390(var_5567306b2b96028c, var_c7f2a8856b572ae, var_a9e3af4960ea5384) {
  level endon(#"game_ended");
  thread scene::play(var_5567306b2b96028c, var_c7f2a8856b572ae);

  while(self.scenedata.state != "Setup") {
    waitframe();
  }

  var_fedfc0b2d535d712 = scene::get_entities();

  foreach(var_a6eb29bfca330901 in var_fedfc0b2d535d712) {
    function_2780aabc3a33768(var_a6eb29bfca330901);
    var_a6eb29bfca330901.var_f8c5dd66e2ca06ba = 1;
    var_a6eb29bfca330901.forceannihilate = var_a9e3af4960ea5384;
  }
}

function private onplayerconnect(params) {
  if(!isbot(self)) {
    thread function_1fe16aac35aaeec9();
  }
}

function onplayerdeath(params) {
  victim = params.victim;

  foreach(cyst in level.var_536555dcba9b73a3) {
    var_187a598536e9b63f = distance2d(victim.origin, cyst.origin);

    if(var_187a598536e9b63f < 500) {
      trace = trace::ray_trace(cyst.origin + (20, 0, 0), victim.origin + (0, 0, 20), level.players);
      var_e9740970690c2376 = trace["hittype"] == "hittype_none";

      if(var_e9740970690c2376) {
        cyst thread function_4cbe2e0bf567e6d9(victim.origin);
      }
    }
  }
}

function function_1fe16aac35aaeec9() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_6f90c8aa44b464c1 = getEnt("jump_scare", #targetname);

  level thread function_3ac22b00bfaeaac7(var_6f90c8aa44b464c1);

  var_874b4c1566fbd731 = utility::getfx("ruby_js_image");

  if(!isDefined(self) || !isDefined(var_6f90c8aa44b464c1)) {
    return;
  }

  while(true) {
    if(isalive(self) && self playerads() == 1 && utility::percent_chance(30)) {
      var_196d60be4c843f1c = anglesToForward(self getplayerangles());
      var_4f2d9ae4dd87f856 = vectorNormalize(var_6f90c8aa44b464c1.origin + (70, 66, 300) - self.origin);
      dot = vectordot(var_196d60be4c843f1c, var_4f2d9ae4dd87f856);
      eye_pos = self getEye();

      if(isDefined(eye_pos) && dot > 0.996 && sighttracepassed(eye_pos, var_6f90c8aa44b464c1.origin + (70, 66, 300), 1, self)) {
        playfxontagforclients(var_874b4c1566fbd731, self, "j_head", self);
        self playsoundtoplayer("evt_hs_halloween_jump_scare", self);
        return;
      }
    } else {
      wait 6;
    }

    waitframe();
  }
}

function function_3ac22b00bfaeaac7(var_6f90c8aa44b464c1) {
  while(true) {
    debugstar(var_6f90c8aa44b464c1.origin + (70, 66, 300), (1, 1, 1), 1);
    waitframe();
  }
}

function function_547299412a9584f4(var_d77656cbb092d408) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  level.var_536555dcba9b73a3 = getentitylessscriptablearray("cyst_loot", "script_noteworthy");

  foreach(cyst in level.var_536555dcba9b73a3) {
    if(var_d77656cbb092d408) {
      cyst.var_c4d98959b47e9d8e = utility::getStruct(cyst.target, "targetname").origin;
      continue;
    }

    cyst destructible::destroy();
  }
}

function function_4cbe2e0bf567e6d9(var_875548d64d193f21) {
  level endon(#"game_ended");

  if(!isDefined(self.var_3e580d3d63e85fa2)) {
    self.var_3e580d3d63e85fa2 = 0;
  }

  self.var_3e580d3d63e85fa2++;
  var_71f746e2c7e0fc6 = self.var_3e580d3d63e85fa2 >= 9;

  if(var_71f746e2c7e0fc6) {
    level.var_536555dcba9b73a3 = arrayremove(level.var_536555dcba9b73a3, self);
  }

  var_252d9c373ca9431 = utility::spawn_model("tag_origin", var_875548d64d193f21);
  var_252d9c373ca9431 utility::playsoundontag("evt_zm_cyst_loot_soul_wisp", "tag_origin", 1);
  var_252d9c373ca9431 thread namespace_4243d25bae855713::function_70d5c0528c1c3303(var_875548d64d193f21, self.origin, "vfx_sat_levels_mp_homestead_halloween_loot_cyst_trail", 0, undefined, 0, 5, undefined, 30, 0);
  var_252d9c373ca9431 waittill(#"curve_done");
  var_252d9c373ca9431 delete();
  self setscriptablepartstate("effect", "harvest");
  playsoundatpos(self.origin, "evt_zm_cyst_loot_soul_impact");

  if(var_71f746e2c7e0fc6) {
    destructible::destroy();
    function_333fcb532616c0ae();
  }
}

function function_333fcb532616c0ae() {
  level endon(#"game_ended");
  wait 0.45;
  var_48a64d02f59ff5d0 = randomint(5);
  var_26c2d71737b7024f = ["sat_ks_deathmachine", "sat_ks_warmachine", "sat_ks_handcannon", "sat_ks_smartgun_mp", "sat_ks_sniper_briefcase_mp"];
  var_ad578871a4e37adc = var_26c2d71737b7024f[var_48a64d02f59ff5d0];
  var_c79ab5d00f3320ef = weapon::buildweapon(var_ad578871a4e37adc);
  var_de7a15ffafe34066 = spawn("weapon_" + getcompleteweaponname(var_c79ab5d00f3320ef), self.origin);
  var_3f373c4b0462870d = [(10, 0, 20), (-11, 4.5, 76), (0, 38, 90), (0, 210, -90), (-1, -20, 80)];
  var_de7a15ffafe34066.angles = var_3f373c4b0462870d[var_48a64d02f59ff5d0];
  var_5e267946b5747a62 = [(5, 0, -9), (5, 0, -13), (10, 0, -14.8), (40, 0, -14.8), (0, 0, -13.5)];
  var_de7a15ffafe34066 hudoutlineenable("sat_hmstd_killstreak_outline");
  var_3d935e21790e6ca5 = utility::spawn_model("tag_origin", self.origin, vectortoangles(self.origin - self.var_c4d98959b47e9d8e));
  var_de7a15ffafe34066 enablelinkTo();
  var_de7a15ffafe34066 linkTo(var_3d935e21790e6ca5, "tag_origin");
  var_3d935e21790e6ca5 thread drop_to_ground(self.origin, self.var_c4d98959b47e9d8e + var_5e267946b5747a62[var_48a64d02f59ff5d0]);
  var_de7a15ffafe34066 thread function_243074465002c179(var_48a64d02f59ff5d0, var_c79ab5d00f3320ef);
}

function private drop_to_ground(v_origin, var_c4d98959b47e9d8e) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"delete");
  playFXOnTag(level._effect["vfx_t10_gameplay_zm_loot_trail_legendary"], self, "tag_origin");
  utility::playsoundontag("evt_zm_cyst_loot_soul_wisp", "tag_origin", 1);
  var_242613d130fb5363 = (v_origin + var_c4d98959b47e9d8e) / 2 + (randomintrange(-10, 10), randomintrange(-30, 30), 60);
  thread utility::function_8001268940441423(v_origin, var_c4d98959b47e9d8e, var_242613d130fb5363, 0.4, 0, 1);
}

function private function_243074465002c179(n_index, var_c79ab5d00f3320ef) {
  level endon(#"game_ended");
  self waittill(#"trigger", e_player);
  e_player takeweapon(var_c79ab5d00f3320ef);
  var_946c24998d3dfad9 = ["death_machine_gun", "war_machine_launcher", "hand_cannon", "smart_gun", "sniper_briefcase"];
  var_bcc606d64b6668 = var_946c24998d3dfad9[n_index];
  e_player namespace_9d8e359c3b1041e5::awardkillstreaksharedfunc(var_bcc606d64b6668, "other", undefined, undefined, undefined, 0);
  var_438dd522fc98c08c = e_player killstreaks::getkillstreakinslot(0);
  e_player killstreaks::triggerkillstreak(var_438dd522fc98c08c, 0);
}

function function_11697c06b2e9b942(host, args) {
  level utility::flag_wait("<dev string:xac>");
  var_2875abbda7e0c356 = getentitylessscriptablearray("<dev string:xbe>", "<dev string:xc8>");

  foreach(cyst in var_2875abbda7e0c356) {
    cyst thread function_333fcb532616c0ae();
  }
}

function function_315a3838f21e2933(host, args) {
  if(!isDefined(level.var_82cd6c3319d72df0)) {
    level.var_82cd6c3319d72df0 = 0;
  }

  level.var_82cd6c3319d72df0 = !level.var_82cd6c3319d72df0;
  iprintlnbold("<dev string:xda>" + (level.var_82cd6c3319d72df0 ? "<dev string:x105>" : "<dev string:x10a>"));
}

# /