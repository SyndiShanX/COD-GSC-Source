/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_626bbccd4337bfac.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d595888aac12e52;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\ob\points.gsc;
#using script_3ab6e780a7cbd499;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_56c5d4a1842a6f0c;
#using scripts\mp\ob\systems\ob_exfil.gsc;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using script_7c5632db7555b4f5;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\coop;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\objidpoolmanager;

#namespace namespace_c892f3e1612aa3ea;

function private autoexec __init__system__() {
  system::register(#"hash_4b003dba66744d57", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_QUARANTINE_ISLAND", &function_bc65776d7c87cc0b);
}

function function_bc65776d7c87cc0b() {
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ISLAND", 0, &function_9acd69a891a772fc);
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ISLAND", 1, &function_197a81d3bc22cabc);
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ISLAND", 2, &function_c6bbb83a5b8b4bb9);
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ISLAND", 3, &function_f264825de0a633);
  activity_common::function_944074f3079c1d4e("REV_OB_QUARANTINE_ISLAND", 5, &function_fec785b14862caa0);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_b37b142675bcd25e, "REV_OB_QUARANTINE_ISLAND");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_6e24c25d25963496, "REV_OB_QUARANTINE_ISLAND");

  if(!isDefined(level.var_5414e7d7de569c92)) {
    scriptable::scriptable_adddamagedcallback(&function_771b56e9e2b0af77);
    level.var_5414e7d7de569c92 = 1;
  }
}

function function_9acd69a891a772fc() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  self.var_c4ba58fd936d79f1 = utility::getStruct(self.varianttag + "_main", "targetname");

  if(!isDefined(self.var_c4ba58fd936d79f1)) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
  }

  self.difficulty_region = "difficulty5";
  self.var_e3ea4b4047a82291 = 15;
  self.var_80b3ef000405f99e = 0;
  self.var_a4eb7594f9bf23a3 = 15;
  self.var_264c033b7f94e6c5 = 30;
  self.var_9f1e3d1d5eca5857 = 45;
  self.var_51605e15466687e2 = "floodfill_1";
  self.var_3ddf278a43256d8d = 0;
  self.var_210bad60eab3ed26 = 0;
  self.var_414531652cd3271 = 200;
  self.var_2541d1c0b34aefc3 = 100;
  self.var_58f16cb9744ac1d5 = 0;

  if(getdvarint(@ "hash_2b80d2d1cd1f3c27", 0)) {
    self.var_2541d1c0b34aefc3 = 20;
  }

  self.var_2ecaecd2562f45e = self.var_2541d1c0b34aefc3 * 100;
  self.var_c2127c21995e9409 = self.var_2ecaecd2562f45e;
  self.var_5efb395e6b88cee8 = self.var_2ecaecd2562f45e * 0.666667;
  self.var_400228510f338a3a = self.var_2ecaecd2562f45e * 0.333333;
  self.started = 0;
  function_dd5bacebef0ca71a();
  thread function_146e5ca91230b880();
  function_228b0875339d6aa8();
  spatial_zone_container::function_11cd1f1428a0af78(0, &function_4a81af1f88d93532);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_dd5bacebef0ca71a() {
  all_structs = utility::getStructArray(self.var_c4ba58fd936d79f1.targetname, "target");
  self.var_a6d723b1cf7bbca8 = [];

  foreach(struct in all_structs) {
    if(struct.targetname == "s_cyst_spawn") {
      self.var_a6d723b1cf7bbca8[self.var_a6d723b1cf7bbca8.size] = struct;
    }
  }

  if(isDefined(self.var_c4ba58fd936d79f1.var_5bf3f724a0920d67)) {
    var_b88cff45f0beffdb = utility::getStructArray(self.var_c4ba58fd936d79f1.var_5bf3f724a0920d67, "targetname");
    self.var_c0c940b175bdf3ca = function_47c86977a18df38b(var_b88cff45f0beffdb, self.var_c4ba58fd936d79f1.origin, 1000);
  }

  self.var_a6d723b1cf7bbca8 = getentitylessscriptablearray("s_cyst_spawn", #targetname);
}

function function_146e5ca91230b880() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  utility::flag_wait("ammorestock_initialized");
  var_2d4aa5f55d3c1c84 = spatial_zone_container::function_f7fc3e6c249a8256(activity_instance, "Awareness_Zone");
  radius = spatial_zone_container::function_231d9e91d8ef7b5f(var_2d4aa5f55d3c1c84[0]);
  scriptables = getentitylessscriptablearray(undefined, undefined, activity_instance.var_c4ba58fd936d79f1.origin, radius ?? 4000, #"military_ammo_restock");

  foreach(scriptable in scriptables) {
    function_9bebf79aee6c7add(scriptable);
    scriptable setscriptablepartstate(#"military_ammo_restock", #"useable_on");
  }
}

function function_228b0875339d6aa8() {
  self.var_f13640703a255fe4 = function_99d7cbd66a1e53e4(self.var_a6d723b1cf7bbca8, self.var_414531652cd3271);
  self.cysts = [];
  self.var_f775475e2fa76046 = [];
  self.var_cb5d5d4281b46515 = [];
  self.scriptable = spawnscriptable(%"sat_ob_quarantine_zone_activity_scriptable", self.var_c4ba58fd936d79f1.origin);

  foreach(cyst in self.var_f13640703a255fe4) {
    cyst.var_e27a194b79c45c14 = 100;
    cyst setscriptablepartstate("body", "pristine");
    cyst.health = 100;
    cyst.activity_instance = self;
  }
}

function function_99d7cbd66a1e53e4(var_9a96fa274354e104, var_8412f95215fbbd9b) {
  buckets = [];
  var_9a1678f7ef97fff9 = [];

  foreach(struct in var_9a96fa274354e104) {
    if(isDefined(struct.script_noteworthy)) {
      if(!isDefined(buckets[struct.script_noteworthy])) {
        buckets[struct.script_noteworthy] = [];
        var_9a1678f7ef97fff9[var_9a1678f7ef97fff9.size] = struct.script_noteworthy;
      }

      buckets[struct.script_noteworthy][buckets[struct.script_noteworthy].size] = struct;
    }
  }

  if(var_9a1678f7ef97fff9.size > 0) {
    var_9a1678f7ef97fff9 = arrayrandomize(var_9a1678f7ef97fff9);
    var_1ae876dd9d5fb5b6 = [];
    var_f7fd09c5a87e1ba1 = [];
    i = 0;
    var_6a675f9417c99269 = min(var_8412f95215fbbd9b, var_9a96fa274354e104.size);

    while(var_1ae876dd9d5fb5b6.size < var_6a675f9417c99269) {
      var_2a88723414227592 = i % var_9a1678f7ef97fff9.size;

      if(buckets[var_9a1678f7ef97fff9[var_2a88723414227592]].size > 0) {
        var_a4f4dea85619f7a8 = utility::array_random(buckets[var_9a1678f7ef97fff9[var_2a88723414227592]]);
        buckets[var_9a1678f7ef97fff9[var_2a88723414227592]] = arrayremove(buckets[var_9a1678f7ef97fff9[var_2a88723414227592]], var_a4f4dea85619f7a8);
        var_1ae876dd9d5fb5b6[var_1ae876dd9d5fb5b6.size] = var_a4f4dea85619f7a8;
      }

      i += 1;
    }

    foreach(var_b658eedfb3948150 in var_9a1678f7ef97fff9) {
      foreach(var_f20554084839cbee in buckets[var_b658eedfb3948150]) {
        var_f7fd09c5a87e1ba1[var_f7fd09c5a87e1ba1.size] = var_f20554084839cbee;
      }
    }

    self.var_83f9ef790511dfc3 = var_f7fd09c5a87e1ba1;
    return var_1ae876dd9d5fb5b6;
  }

  return utility::array_slice(arrayrandomize(var_9a96fa274354e104), 0, var_8412f95215fbbd9b);
}

function function_771b56e9e2b0af77(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "sat_ob_quarantine_island_flower_scriptable" || instance.destroyed) {
    return;
  }

  var_4b86d93f7f57c529 = instance;

  if(isDefined(var_4b86d93f7f57c529.spawner)) {
    var_4b86d93f7f57c529.spawner notify(#"start_spawn");
  }

  if(weapon::iswonderweapon(objweapon)) {
    idamage = function_dadb12e90fff3806(idamage);
  }

  if(isDefined(var_4b86d93f7f57c529.health)) {
    var_4b86d93f7f57c529.health -= idamage;

    if(isPlayer(eattacker)) {
      var_4b86d93f7f57c529.var_5e68ee58ee2d303 = arraycombineunique(var_4b86d93f7f57c529.var_5e68ee58ee2d303, [eattacker]);

      if(mp_agent_damage::function_e7d118eb7b017fa4()) {
        mp_agent_damage::function_eb8ba16055d6da7c(eattacker, var_4b86d93f7f57c529.var_6ae174d782d4ae, "none", smeansofdeath, objweapon, int(idamage), undefined, 0, undefined, 0, 0);
      }

      eattacker damagefeedback::updatehitmarker("standard", var_4b86d93f7f57c529.health <= 0, 0, 0, undefined);

      if(!arraycontains(var_4b86d93f7f57c529.activity_instance.playerparticipants, eattacker)) {
        activity_participation::function_bc67362dace4370c(var_4b86d93f7f57c529.activity_instance, eattacker);
      }
    }

    var_4b86d93f7f57c529.activity_instance.var_1d0b08fe550caf30 = eattacker;

    if(!var_4b86d93f7f57c529.activity_instance.started) {
      var_4b86d93f7f57c529.activity_instance notify(#"hash_b648820de9965f23");
    }

    var_4b86d93f7f57c529.activity_instance function_6aa09da8e2df2dd7(idamage);

    if(var_4b86d93f7f57c529.health <= 0) {
      eattacker points::function_8f8d3922cb0eaa5b(#"ob_aethernest_cyst_destroyed");
      var_4b86d93f7f57c529 thread function_3c16757649be7f50(eattacker);
      params = spawnStruct();
      params.player = eattacker;
      params.cyst = var_4b86d93f7f57c529;
      eattacker callback::callback("aethernest_cyst_destroyed", params);
      return;
    }

    var_4b86d93f7f57c529 utility::function_32b24db3127bff40("body", "damaged");
  }
}

function private function_dadb12e90fff3806(idamage) {
  return int(max(idamage, 500));
}

function private function_3c16757649be7f50(attacker) {
  self endon(#"death");
  var_4b86d93f7f57c529 = self;
  activity_instance = var_4b86d93f7f57c529.activity_instance;
  var_4b86d93f7f57c529.destroyed = 1;
  var_4b86d93f7f57c529 setscriptablepartstate("health", "ignore_damage");
  var_4b86d93f7f57c529 setscriptablepartstate("body", "bursted");
  activity_instance.cysts = arrayremove(activity_instance.cysts, var_4b86d93f7f57c529);
  activity_instance.var_f775475e2fa76046[activity_instance.var_f775475e2fa76046.size] = var_4b86d93f7f57c529;
  activity_instance.var_a2ed9abc2487b403 = var_4b86d93f7f57c529.origin;
  activity_instance.var_58f16cb9744ac1d5++;
  namespace_9085ae059032a84f::updateprogress(int(min(100, activity_instance.var_58f16cb9744ac1d5)), activity_instance);

  if(isPlayer(attacker)) {
    activity_instance thread function_58a9b552bf6adb6c(attacker);
  }

  if(activity_instance.var_58f16cb9744ac1d5 >= activity_instance.var_2541d1c0b34aefc3) {
    activity_instance notify(#"nest_cleared");
  }
}

function function_58a9b552bf6adb6c(attacker) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!activity_instance.var_832a01b4068ce719) {
    if(activity_instance.var_58f16cb9744ac1d5 < activity_instance.var_414531652cd3271) {
      activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcaquashflowerelim", [attacker]);
      activity_instance.var_832a01b4068ce719 = 1;
      wait 2;
      activity_instance.var_832a01b4068ce719 = 0;
    }
  }
}

function function_4a81af1f88d93532(var_54c779cf281bb58d) {
  if(activity_instance_common::getactivitytype(self) != "REV_OB_QUARANTINE_ISLAND") {
    return;
  }

  player = var_54c779cf281bb58d.player;

  if(!isDefined(self.players_nearby)) {
    self.players_nearby = [];
  }

  if(!isDefined(self.var_70e9ace0eb08368b)) {
    self.var_70e9ace0eb08368b = [];
  }

  var_fb90f1115003df74 = self.players_nearby;
  self.players_nearby = [[var_54c779cf281bb58d.var_de8af980c94ffa6b]](var_54c779cf281bb58d);

  if(self.players_nearby.size > var_fb90f1115003df74.size && var_fb90f1115003df74.size == 0) {
    if(!arraycontains(self.var_70e9ace0eb08368b, player)) {
      haskey = 1;

      if(haskey) {
        squad = player squad_utility::getsquadmembers();

        if(squad.size == 0) {
          squad = [player];
        }

        if(randomint(100) > 50) {
          var_e2ef761bbafd0ecc = "vo_intro_swimtoisland";
        } else {
          var_e2ef761bbafd0ecc = "vo_intro_swimtoisland_alt";
        }

        thread overlord::playconversation(var_e2ef761bbafd0ecc, [player]);
        self.var_70e9ace0eb08368b[self.var_70e9ace0eb08368b.size] = player;

        foreach(squadmate in squad) {
          squadmate callback::callback("on_approach_zm_stronghold");
        }
      }
    }

    foreach(s_cyst in self.var_f13640703a255fe4) {
      cyst = s_cyst;

      if(cyst.health > 0) {
        cyst.var_6ae174d782d4ae = cyst;
        cyst.var_6ae174d782d4ae.var_d62ad5bfd64ba592 = "tag_origin";
        cyst.activity_instance = self;
        cyst setscriptablepartstate(#"health", #"damage_detect");
        cyst setscriptablepartstate(#"body", #"pristine");
        self.cysts[self.cysts.size] = cyst;
      } else {
        cyst setscriptablepartstate(#"health", #"ignore_damage");
        cyst setscriptablepartstate(#"body", #"bursted");
      }

      if(!isDefined(level.ob.cysts)) {
        level.ob.cysts = [];
      }

      level.ob.cysts[level.ob.cysts.size] = cyst;
      self.var_cb5d5d4281b46515[self.var_cb5d5d4281b46515.size] = cyst;

      if(getbuildversion() != "<dev string:x24>") {
        cyst thread function_b54867ea1a5c5a69();
      }
    }

    return;
  }

  if(self.players_nearby.size == 0) {
    foreach(cyst in self.var_cb5d5d4281b46515) {
      if(isDefined(cyst) && isDefined(cyst.health)) {
        if(isDefined(level.ob.cysts) && arraycontains(level.ob.cysts, cyst)) {
          level.ob.cysts = arrayremove(level.ob.cysts, cyst);
        }

        cyst utility::function_32b24db3127bff40("body", "hidden");
      }
    }

    self.var_cb5d5d4281b46515 = [];
    self.cysts = [];
  }
}

function function_197a81d3bc22cabc() {
  self notify(#"hash_50b51b1e0b5c5104");
  self endon(#"hash_50b51b1e0b5c5104");
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  function_784cb3aefe6c224e();

  foreach(cyst in self.var_f13640703a255fe4) {
    if(cyst getscriptablepartstate("body") == "pristine") {
      cyst setscriptablepartstate("body", "reset");
    }
  }

  thread function_10cd4e060325f113();
  thread function_7516304bb8d6a60d();
  thread function_549d80cae85b131f();

  self.scriptable setscriptablepartstate(#"audio_notifications", #"nest_started");
  self.started = 1;
  thread function_73a64e94aea8a311();
  self waittill(#"nest_cleared");
  self.scriptable setscriptablepartstate(#"audio_notifications", #"nest_cleared");
  earthquake(0.6, 1.7, self.var_c4ba58fd936d79f1.origin, 500);
  playrumbleonposition("grenade_rumble", self.var_c4ba58fd936d79f1.origin);
  thread namespace_3192fb6d0258167::function_cb4750c84882dd07("nest_cleared", self.playerparticipants);
  wait 1;
  function_98bf2a2296f3bbd8();
  thread function_2c4bcdfdc0517907();
  self waittill(#"hash_7aca011d816aefde");
  thread function_93fa590a2c5a9a9f(1);
  level thread overlord::playconversation("convo_falkner_death_final", self.playerparticipants);
  level musicbank_utility::function_4f253fd35ec68cbc(self.playerparticipants, #"hash_dc8288d3dfd2bf3d");
  namespace_34bb2a33b8502c64::function_36f1eac78c060f20(0, 0, 1, self.playerparticipants, self.difficulty_region, self.category, 1);
  self.var_efd211ce143892f6 = 1;
}

function function_784cb3aefe6c224e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_fec1e5de5dbef42b = 0;

  while(true) {
    nearby_players = sortbydistancecullbyradius(level.players, self.var_c4ba58fd936d79f1.origin, 4000);

    if(nearby_players.size > 0) {
      self.nearby_players = nearby_players;

      if(!var_fec1e5de5dbef42b) {
        var_fec1e5de5dbef42b = 1;
        thread function_e87d241a8e610347(%"hash_4c2dd4212c7b5957");
        thread function_4c5a6f50cb7192db(%"hash_7684d931356e6c15");
        break;
      }
    }

    wait 0.5;
  }
}

function private function_93fa590a2c5a9a9f(var_2e80bd8758e422d9 = 0) {
  namespace_76de21d55cf80789::function_46dadc3aca2ffac0(self.var_f36ff4ff31cd7750, var_2e80bd8758e422d9);
  namespace_76de21d55cf80789::function_46dadc3aca2ffac0(self.var_3a746a2761decff2, var_2e80bd8758e422d9);

  if(self.var_7052dab2d836159f) {
    namespace_76de21d55cf80789::function_46dadc3aca2ffac0(self.var_7052dab2d836159f, var_2e80bd8758e422d9);
  }
}

function function_6aa09da8e2df2dd7(damage) {
  var_ab8007f32d8a3abe = function_b22734d243473367();
  var_b44147cf877e9402 = var_ab8007f32d8a3abe + damage;

  if(var_b44147cf877e9402 >= self.var_5efb395e6b88cee8 && var_ab8007f32d8a3abe <= self.var_5efb395e6b88cee8) {
    self notify(#"hash_6640d50b329a360c");
    return;
  }

  if(var_b44147cf877e9402 >= self.var_400228510f338a3a && var_ab8007f32d8a3abe <= self.var_400228510f338a3a) {
    self notify(#"hash_5d56f363fd654588");
  }
}

function function_b22734d243473367() {
  var_ab8007f32d8a3abe = (self.var_2541d1c0b34aefc3 - self.var_58f16cb9744ac1d5) * 100;
  self.var_c2127c21995e9409 = var_ab8007f32d8a3abe;
  return var_ab8007f32d8a3abe;
}

function function_4c5a6f50cb7192db(bundle, var_b173416a9b8b9cd, var_bbb3c3d3da789bf4, var_bd0350f46c5cad9f, var_8f088104449168cc) {
  var_b7e6d2d89bfacd6 = 500;
  var_cef0dcb3971b4e64 = 50;
  centerpoint = self.var_c4ba58fd936d79f1.origin;

  if(!isDefined(centerpoint)) {
    return;
  }

  self.var_3a746a2761decff2 = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_7684d931356e6c15", centerpoint, var_b7e6d2d89bfacd6, 1, 1, 1, 0);

  if(isDefined(self.var_3a746a2761decff2)) {
    namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_3a746a2761decff2, &function_64015a02e5cd3b4a, self);
    ai_spawn_director::function_53289c032f506bb1(self.var_3a746a2761decff2, &function_1e5a62f7153fc8c9, self);
    ai_spawn_director::function_c99d360d62c49a9c(self.var_3a746a2761decff2, &function_451ad7c95d7c78ae, self);
  }
}

function function_e87d241a8e610347(bundle) {
  var_b7e6d2d89bfacd6 = 500;

  if(self.playerparticipants.size) {
    centerpoint = self.playerparticipants[0].origin;
  } else {
    centerpoint = self.var_c4ba58fd936d79f1.origin;
  }

  thread function_3e832efec56fcf4();
  self.var_f36ff4ff31cd7750 = namespace_76de21d55cf80789::function_eb8506829193f5eb(bundle, centerpoint, var_b7e6d2d89bfacd6, 1, 1, 1, 0);
  function_1a9d724a960fa19d(self.var_f36ff4ff31cd7750, self.var_51605e15466687e2, 1);

  if(isDefined(self.var_f36ff4ff31cd7750)) {
    namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_f36ff4ff31cd7750, &function_8508a93f90edb25, self);
    ai_spawn_director::function_53289c032f506bb1(self.var_f36ff4ff31cd7750, &function_3318bd915c3c29be, self);
    ai_spawn_director::function_c99d360d62c49a9c(self.var_f36ff4ff31cd7750, &function_1a5260b1c22a36e7, self);
    function_bbd192652d1a9e18(self.var_f36ff4ff31cd7750, self.var_e3ea4b4047a82291);
    thread function_2bc04886d2f642a();
  }
}

function private function_3e832efec56fcf4() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_1cca761071eadcf1");
  self.var_51605e15466687e2 = "floodfill_1";
  self waittill(#"hash_6640d50b329a360c");
  function_1a9d724a960fa19d(self.var_f36ff4ff31cd7750, self.var_51605e15466687e2, 0);
  self.var_51605e15466687e2 = "floodfill_2";
  function_1a9d724a960fa19d(self.var_f36ff4ff31cd7750, self.var_51605e15466687e2, 1);
  self waittill(#"hash_5d56f363fd654588");
  function_1a9d724a960fa19d(self.var_f36ff4ff31cd7750, self.var_51605e15466687e2, 0);
  self.var_51605e15466687e2 = "floodfill_3";
  function_1a9d724a960fa19d(self.var_f36ff4ff31cd7750, self.var_51605e15466687e2, 1);
}

function private function_1a5260b1c22a36e7(encounterid, userdata) {
  if(encounterid == userdata.var_f36ff4ff31cd7750) {
    if(!isDefined(userdata.started)) {
      return false;
    }

    var_9e3b54a70ee22a87 = function_da26e38f24f90f2f(encounterid);

    if(userdata.var_671d26837f0f7fb2) {
      function_1ac3703e7bc56a8(userdata.var_f36ff4ff31cd7750, userdata.var_671d26837f0f7fb2.origin, 256);
    }

    if(var_9e3b54a70ee22a87 < userdata.var_e3ea4b4047a82291) {
      var_ab8007f32d8a3abe = userdata function_b22734d243473367();

      if(!isDefined(var_ab8007f32d8a3abe)) {
        return false;
      }

      if(var_ab8007f32d8a3abe <= userdata.var_400228510f338a3a) {
        var_724e4dcb77338f22 = userdata.var_9f1e3d1d5eca5857 + userdata.var_264c033b7f94e6c5 + userdata.var_a4eb7594f9bf23a3;
      } else if(var_ab8007f32d8a3abe <= userdata.var_5efb395e6b88cee8) {
        var_724e4dcb77338f22 = userdata.var_264c033b7f94e6c5 + userdata.var_a4eb7594f9bf23a3;
      } else {
        var_724e4dcb77338f22 = userdata.var_a4eb7594f9bf23a3;
      }

      if(var_724e4dcb77338f22 > var_9e3b54a70ee22a87 + userdata.var_80b3ef000405f99e) {
        userdata.var_210bad60eab3ed26 = 0;
        return true;
      }

      if(userdata.var_80b3ef000405f99e >= var_724e4dcb77338f22) {
        userdata.var_210bad60eab3ed26 = 1;
      }

      return false;
    }
  }

  return true;
}

function private function_3318bd915c3c29be(params, userdata) {
  return false;
}

function private function_2bc04886d2f642a() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"nest_cleared");

  while(true) {
    wait 5;

    if(self.var_210bad60eab3ed26) {
      if(self.var_3ddf278a43256d8d < gettime() - 5000) {
        self.var_80b3ef000405f99e -= 1;
      }
    }
  }
}

function function_451ad7c95d7c78ae(encounterid, userdata) {
  if(encounterid == userdata.var_3a746a2761decff2) {
    if(!isDefined(userdata.started)) {
      return false;
    }

    if(!userdata.var_8f65d759d8c5dc75) {
      userdata.var_8f65d759d8c5dc75 = 0;
    }

    var_9e3b54a70ee22a87 = function_da26e38f24f90f2f(encounterid);

    if(var_9e3b54a70ee22a87 < 15 && userdata.var_58f16cb9744ac1d5 > userdata.var_8f65d759d8c5dc75) {
      userdata.var_8f65d759d8c5dc75 = userdata.var_58f16cb9744ac1d5;
      function_1ac3703e7bc56a8(userdata.var_3a746a2761decff2, userdata.var_a2ed9abc2487b403, 64);
      wait 0.25;
      return true;
    } else {
      userdata.var_8f65d759d8c5dc75 = userdata.var_58f16cb9744ac1d5;
      return false;
    }
  }

  return true;
}

function function_1e5a62f7153fc8c9(params, userdata) {
  return false;
}

function private function_ebef81106cdde6c7() {
  if(self.playerparticipants.size) {
    centerpoint = self.playerparticipants[0].origin;
  } else {
    centerpoint = self.var_c4ba58fd936d79f1.origin;
  }

  if(!self.var_1fea009a8b8e3d5b) {
    var_5476d7151a6b332c = ["convo_falkner_intro_david", "convo_falkner_intro_5050", "convo_falkner_intro_harper", "convo_falkner_intro_samuels", "convo_falkner_intro_nohero"];
    overlord::playconversation(utility::array_random(var_5476d7151a6b332c), self.playerparticipants);
    self.var_1fea009a8b8e3d5b = 1;
  } else {
    overlord::playevent("vo_falkner_return", self.playerparticipants);
  }

  self.var_7052dab2d836159f = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_60b4c79cd2654f9d", centerpoint, 500, 1, 1, 1, 0);
  function_64ac8c4e752f4dca(self.var_7052dab2d836159f, 0);

  if(isDefined(self.var_7052dab2d836159f)) {
    namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_7052dab2d836159f, &function_cf76c5654595b986, self);
  }
}

function function_73a64e94aea8a311() {
  self notify(#"hash_350d81c360c63696");
  self endon(#"hash_350d81c360c63696");
  self endon(#"hash_1cca761071eadcf1");
  var_1b427daee5caa57c = self.var_2ecaecd2562f45e * 0.1;
  var_ce2731053e0369a6 = self.var_2ecaecd2562f45e;

  while(true) {
    wait 0.5;
    self.var_ab8007f32d8a3abe = function_b22734d243473367();

    if(var_ce2731053e0369a6 - self.var_ab8007f32d8a3abe >= var_1b427daee5caa57c) {
      var_ce2731053e0369a6 -= var_1b427daee5caa57c;
      function_ebef81106cdde6c7();
    }

    if(self.var_ab8007f32d8a3abe <= self.var_2ecaecd2562f45e * 0.1) {
      break;
    }
  }
}

function private function_2c4bcdfdc0517907() {
  activityinstance = self;
  var_65b8a77d2eaddba7 = activityinstance namespace_76de21d55cf80789::function_92b671064b0b1ce2("quarantine_island_disciple_boss_encounter", 0, 1, 1, 0);
  activityinstance namespace_76de21d55cf80789::function_52d1342183200a8f(var_65b8a77d2eaddba7, &function_bc913628609156b0, activityinstance);
  function_ef57f478f96b050c(var_65b8a77d2eaddba7, 1);
  self.var_7052dab2d836159f = var_65b8a77d2eaddba7;
}

function private function_bc913628609156b0(requestid, activityinstance, agent, data) {
  agent.activityinstance = activityinstance;
  agent.var_789b7a49ee864fec = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_quarantine_island_disciple_boss_marker", 0, 1);
  objidpoolmanager::update_objective_onentity(agent.var_789b7a49ee864fec, agent);
  agent callback::add(#"on_ai_killed", &function_d95900ae8256eaf9);
  agent callback::add(#"on_ai_killed", &function_c236ac0f808adf07);
  agent.var_a13bed1ac47e1b2c = 1;
  agent.var_8cb76cd23ca3591a = 1;
  agent function_fa32376aaa88a7a2(agent.origin, 4000);
  agent.var_de78bb36bf41406e = 1;
  activityinstance.var_371e152e74739b23 = 1;
  activityinstance.var_671d26837f0f7fb2 = agent;

  foreach(player in activityinstance.playerparticipants) {
    agent getenemyinfo(player);
  }

  agent function_57ef2f4341a81279();
  agent callback::add("on_zombie_ai_damaged", &function_f49d8de897904a01);
  agent zombie_utils::function_dfae6a5bd222c586(&function_a0da7c1ccc848222);

  if(getdvarint(@ "hash_2b80d2d1cd1f3c27", 0)) {
    agent ai::function_38dbe69f03da5207(10000);
  }
}

function function_c236ac0f808adf07(params) {
  if(self.activityinstance.var_55bbc65dda630713.size > 0) {
    foreach(boss in self.activityinstance.var_55bbc65dda630713) {
      boss dodamage(boss.health, boss.origin);
    }
  }

  if(self.var_b6fba264632f0984 != "despawn") {
    self.activityinstance function_a9ddd35121f9c2bf(self);
  }
}

function private function_a9ddd35121f9c2bf(agent) {
  activityinstance = self;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  activityinstance notify(#"hash_7aca011d816aefde");

  foreach(player in activityinstance.playerparticipants) {
    if(player.var_71c37977095602df == "ob_boss_falkner") {
      player ob_story_mission_utils::function_5a707116af438c92();
    }
  }

  thread function_8ca6d59d3cdd1b4a(agent.origin, agent.angles);
  spawnoptions = common_item::function_65c7b093a7001815(agent.origin, agent.angles);
  var_33eb9653c605b125 = common_item::function_61c2c0251e742ffd(%"hash_6746660b468e32bb", undefined, spawnoptions);
  var_33eb9653c605b125.var_a9f68714997a078a = var_33eb9653c605b125 getscriptableindex();

  foreach(player in activityinstance.playerparticipants) {
    player calloutmarkerping::function_920a63c06abdefe8(var_33eb9653c605b125.var_a9f68714997a078a);
  }
}

function private function_8ca6d59d3cdd1b4a(agent_origin, angles) {
  origin = getgroundposition(agent_origin, 15);
  scriptable = spawnscriptable("sat_ob_quarantine_island_fake_boss_vfx", origin, angles);
  scriptable setscriptablepartstate("body", "cradle_spawn_start");
  wait 1;
  activityinstance = self;
  animnode = {
    #angles: angles, #origin: origin
  };
  animnode scene::set_scriptbundle("scene_sat_endgame_quarantine_island_falkner_dead");
  animnode thread scene::play();
  activityinstance.var_a1cef16160342665 = animnode;
  var_3fca795b5b4699fa = spawnscriptable("sat_ob_quarantine_island_hvt_interact", origin, angles);
  var_3fca795b5b4699fa setscriptablepartstate("interact", "usable");
  activityinstance.var_3fca795b5b4699fa = var_3fca795b5b4699fa;
  interact = interaction::function_2558ae94964fd952(var_3fca795b5b4699fa, &function_bf829b0db1d1d7d4);
  interact.activity_instance = activityinstance;
  var_3fca795b5b4699fa function_7653c765b6c7b815();

  foreach(player in activityinstance.playerparticipants) {
    var_3fca795b5b4699fa enablescriptableplayeruse(player);
  }

  activityinstance.var_8af354fddb48614f = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_quarantine_island_falkner_marker", 0, 1);
  objidpoolmanager::update_objective_position(activityinstance.var_8af354fddb48614f, origin);
  wait randomfloatrange(2.5, 4);
  scriptable freescriptable();
}

function private function_bf829b0db1d1d7d4(player) {
  interact = self;

  if(player.var_19fcd75db86e0a15) {
    return;
  }

  interact disablescriptableplayeruse(player);
  objidpoolmanager::objective_playermask_hidefrom(interact.activity_instance.var_8af354fddb48614f, player);
  player.var_19fcd75db86e0a15 = 1;
  level overlord::playconversation("convo_endgame_success_part1", [player]);
  level thread overlord::playevent("vo_falkner_endgame_success_part2", [player]);
  function_e2e0304dba81bd86(player);
}

function private function_64015a02e5cd3b4a(requestid, userdata, agent, data) {
  agent endon(#"death");

  if(isalive(agent)) {
    agent function_fa32376aaa88a7a2(agent.origin, 4000);
    agent.activityinstance = userdata;
    agent region_difficulty_manager::function_410b4f83b0a5b98(agent.activityinstance.difficulty_region);
  }
}

function private function_8508a93f90edb25(requestid, userdata, agent, data) {
  agent endon(#"death");
  activityinstance = userdata;

  if(isalive(agent)) {
    target = utility::array_random(activityinstance.nearby_players);
    agent region_difficulty_manager::function_410b4f83b0a5b98(activityinstance.difficulty_region);
    agent function_fa32376aaa88a7a2(agent.origin, 4000);
    agent callback::add(#"on_ai_killed", &function_f923300894bf44bc);
    agent.activityinstance = activityinstance;
  }
}

function private function_f923300894bf44bc(params) {
  if(self.activityinstance) {
    self.activityinstance.var_80b3ef000405f99e++;
    self.activityinstance.var_3ddf278a43256d8d = gettime();
  }
}

function private function_cf76c5654595b986(requestid, userdata, agent, data) {
  activityinstance = userdata;

  if(isalive(agent) && isDefined(activityinstance) && activityinstance.state == "Active") {
    agent.activityinstance = activityinstance;
    agent.var_789b7a49ee864fec = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_quarantine_island_boss_marker", 0, 1);
    objidpoolmanager::update_objective_onentity(agent.var_789b7a49ee864fec, agent);
    agent utility::ent_flag_set("ghoul_evolve_disabled");
    agent callback::add(#"on_ai_killed", &function_d95900ae8256eaf9);
    agent callback::add("on_zombie_ai_damaged", &function_6f82158381305ca7);
    agent region_difficulty_manager::function_410b4f83b0a5b98(activityinstance.difficulty_region);
    agent.var_a13bed1ac47e1b2c = 1;

    if(!isDefined(activityinstance.var_55bbc65dda630713)) {
      activityinstance.var_55bbc65dda630713 = [];
    }

    activityinstance.var_55bbc65dda630713[activityinstance.var_55bbc65dda630713.size] = agent;
    return;
  }

  assertmsg("<dev string:x29>");
  activityinstance notify(#"boss_killed");
}

function function_d95900ae8256eaf9(params) {
  if(isDefined(self.activityinstance) && self.activityinstance.state == "Active") {
    self.activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_789b7a49ee864fec);
    self.activityinstance.var_55bbc65dda630713 = arrayremove(self.activityinstance.var_55bbc65dda630713, self);

    if(self.var_b6fba264632f0984 == "despawn") {
      return;
    }

    if(!self.activityinstance.var_cfecca66474f9f5d) {
      self.activityinstance.var_cfecca66474f9f5d = 1;
      level thread overlord::playevent("vo_falkner_first_kill", self.activityinstance.playerparticipants);
    }
  }
}

function function_98bf2a2296f3bbd8() {
  self.var_55bbc65dda630713 = utility::array_removedead_or_dying(self.var_55bbc65dda630713);

  if(!isDefined(self.var_55bbc65dda630713) || self.var_55bbc65dda630713.size == 0) {
    return;
  }

  foreach(boss in self.var_55bbc65dda630713) {
    boss.activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(boss.var_789b7a49ee864fec);
    boss callback::remove(#"on_ai_killed", &function_d95900ae8256eaf9);
  }
}

function function_6f82158381305ca7(dmg_struct) {
  if(dmg_struct.idamage > self.health) {
    if(!isexplosivedamagemod(dmg_struct.smeansofdeath) && !utility::isimpactdamage(dmg_struct.smeansofdeath)) {
      self.var_1b16c4669615e38b = 2.9 + level.framedurationseconds;
    }
  }

  if(self.health < self.maxhealth * 0.7) {
    thread function_67700e9452561ae3(self.origin, self.angles);
    self.nocorpse = 1;
    wait 0.2;
    self kill();
  }
}

function private function_67700e9452561ae3(origin, angles) {
  var_3ab079f07862c8b7 = origin + (0, 0, 24);
  scriptable = spawnscriptable("sat_ob_quarantine_island_fake_boss_vfx", var_3ab079f07862c8b7, angles);
  scriptable setscriptablepartstate("body", "cradle_spawn_start");
  wait randomfloatrange(3.5, 5);
  scriptable freescriptable();
}

function function_f49d8de897904a01(dmg_struct) {
  if(dmg_struct.idamage > self.health) {
    if(!isexplosivedamagemod(dmg_struct.smeansofdeath) && !utility::isimpactdamage(dmg_struct.smeansofdeath)) {
      self.var_1b16c4669615e38b = 2.9 + level.framedurationseconds;
    }
  }

  function_57ef2f4341a81279();
}

function private function_a0da7c1ccc848222(dmg_struct) {
  damage = dmg_struct.idamage;

  if(dmg_struct.objweapon.basenamehash == % "death_machine_sat_ob") {
    damage *= getdvarfloat(@ "hash_1c5b06ca10d4c781", 0.5);
  }

  return damage;
}

function private function_8878a4153f4ddcbd(player) {
  player endon(#"disconnect");

  if(!player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
    if(!player.var_71c37977095602df) {
      player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_falkner", self);
    } else if(player.var_71c37977095602df == "ob_boss_falkner") {
      player ob_story_mission_utils::function_8461cd72518a3a5b();
    } else if(player ob_story_mission_utils::function_6ec505041dcea08e(self)) {
      player ob_story_mission_utils::function_5a707116af438c92();
      player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_falkner", self);
    }
  } else if(player ob_story_mission_utils::function_6ec505041dcea08e(self)) {
    player ob_story_mission_utils::function_5a707116af438c92();
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_falkner", self);
  }

  if(player.var_71c37977095602df == "ob_boss_falkner") {
    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function private function_57ef2f4341a81279() {
  foreach(player in self.activityinstance.playerparticipants) {
    thread function_8878a4153f4ddcbd(player);
  }
}

function function_44ec91ea48500936(obj) {
  if(isDefined(obj)) {
    obj delete();
  }
}

function function_fec785b14862caa0(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = self.var_c4ba58fd936d79f1.origin;
  var_983974fc347bb3cb.angles = self.var_c4ba58fd936d79f1.angles;
}

function function_b37b142675bcd25e(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  self notify(#"hash_3aefff10778f0131");
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, self.var_58f16cb9744ac1d5, self.var_2541d1c0b34aefc3);
  level musicbank_utility::function_5aca66c390aa347d(player_list, #"hash_dc8288d3dfd2bf3d");
}

function function_6e24c25d25963496(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  level musicbank_utility::function_4f253fd35ec68cbc(player_list, #"hash_dc8288d3dfd2bf3d");

  foreach(player in player_list) {
    if(isPlayer(player)) {
      if(isDefined(self) && self.state != "Ended") {
        if(!self.var_efd211ce143892f6) {
          overlord::playevent("vo_quarantine_zone_player_left", [player]);
        }

        if(isPlayer(player) && player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324() && player.var_71c37977095602df == "ob_boss_falkner") {
          player ob_story_mission_utils::function_5a707116af438c92();
        }
      }

      player notify(#"hash_87dffbad58833d8c");
    }
  }

  if(self.playerparticipants.size == 0) {
    thread function_7f216ad0f1f6694b();
  }
}

function function_7f216ad0f1f6694b() {
  self notify(#"hash_c1caedc9dbf37d67");
  self endon(#"hash_c1caedc9dbf37d67");
  self endon(#"instance_destroyed");
  self endon(#"activity_ended");
  self endon(#"hash_3aefff10778f0131");
  var_10113e46926bb71c = getdvarint(@ "hash_bb00ccb78d660f70", 240);
  wait var_10113e46926bb71c;
  self notify(#"hash_1cca761071eadcf1");

  if(self.var_efd211ce143892f6) {
    self.var_3fca795b5b4699fa freescriptable();
    self.var_a1cef16160342665 scene::stop();
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  foreach(cyst in self.var_f775475e2fa76046) {
    cyst.var_e27a194b79c45c14 = 100;
    cyst setscriptablepartstate("body", "pristine");
    cyst setscriptablepartstate("health", "damage_detect");
    cyst.health = 100;
    cyst.var_5e68ee58ee2d303 = [];
    cyst.destroyed = 0;
    cyst.activity_instance = self;
  }

  self.var_f775475e2fa76046 = [];
  self.var_58f16cb9744ac1d5 = 0;
  namespace_9085ae059032a84f::updateprogress(0, self);
  self.var_c2127c21995e9409 = self.var_2ecaecd2562f45e;

  if(self.var_7052dab2d836159f) {
    function_64ac8c4e752f4dca(self.var_7052dab2d836159f, 1);
  }

  function_93fa590a2c5a9a9f(1);
  thread function_197a81d3bc22cabc();
}

function function_c6bbb83a5b8b4bb9(activity_succeeded) {
  self endon(#"instance_destroyed");
  thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();
  level musicbank_utility::function_4f253fd35ec68cbc(self.playerparticipants, #"hash_dc8288d3dfd2bf3d");

  foreach(player in self.playerparticipants) {
    squadmembers = player squad_utility::getsquadmembers();
    var_ed3bfe52a1af3641 = namespace_e81a4357e5094976::function_9d4e8b8c2a6ccc45(17086, "quest_s0_a3t4_springcln_success", squadmembers);

    if(!var_ed3bfe52a1af3641) {
      if(utility::percent_chance(50)) {
        var_ca461ac67741e21e = ["zm_stronghold_clear_ravenov_miller", "zm_stronghold_clear_ravenov_greene", "zm_stronghold_clear_ravenov_barrera"];
        thread namespace_3192fb6d0258167::function_cb4750c84882dd07(var_ca461ac67741e21e[randomint(3)], [player]);
        continue;
      }

      thread namespace_3192fb6d0258167::function_cb4750c84882dd07("zm_stronghold_clear_ravenov_noresp", [player]);
    }
  }

  if(isDefined(self.scriptable)) {
    self.scriptable freescriptable();
  }

  if(isDefined(self.var_a2bed8e497f66fe5)) {
    foreach(Gas in self.var_a2bed8e497f66fe5) {
      Gas setscriptablepartstate(#"state", #"hidden");
    }
  }

  if(isDefined(self.gas_vfx)) {
    foreach(vfx in self.gas_vfx) {
      function_44ec91ea48500936(vfx);
    }
  }

  if(isDefined(self.var_592890cbcd7cfad1) && self.var_592890cbcd7cfad1.size > 0) {
    namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_592890cbcd7cfad1);
  }

  namespace_20068dc888f24d36::function_efed3b94b1f93a();
}

function function_f264825de0a633() {
  self endon(#"instance_destroyed");
  thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();

  if(isDefined(self.gas_vfx)) {
    foreach(vfx in self.gas_vfx) {
      function_44ec91ea48500936(vfx);
    }
  }

  if(isDefined(self.scriptable)) {
    self.scriptable freescriptable();
  }
}

function function_f6d5e7607c0c23ea() {}

function private function_e2e0304dba81bd86(player) {
  player endon(#"death_or_disconnect");
  player.var_38711c96f60b694b = 1;
  player.var_5cd415442d3a3551 = 1;
  player.var_22bd8935826c4bc5 = 1;
  player.var_bdeeca1e699ddbdb = 1;
  player namespace_8847b452ba111ea8::function_b1b5b47fe399f1e7(1);

  if(!player.inventoryfinalized) {
    player namespace_8847b452ba111ea8::function_8fd84f733b81e456();
  }

  var_fdc2f46ee7c362b6 = player getplayerdata(level.var_6f9b00680ed002d8, "hasCompletedEndGameBoss");
  player setplayerdata(level.var_6f9b00680ed002d8, "hasCompletedEndGameBoss", 1);
  player setplayerdata(level.var_6f9b00680ed002d8, "firstTimeEndGameCredits", var_fdc2f46ee7c362b6 == 0);

  if(!isDefined(player.s_exfil)) {
    player.s_exfil = {};
  }

  player.s_exfil.origin = player.origin;
  player val::set("exfil", "ignoreme", 1);
  player val::set("exfil", "freezecontrols", 1);
  player val::set("exfil", "damage", 0);
  player val::set("exfil", "weapon", 0);
  player val::set("exfil", "breath_system", 0);
  player val::set("exfil", "cg_drawcrosshair", 0);
  player val::set("exfil", "show_weapon_hud", 0);
  player cleardamageindicators();
  wait 0.35;
  player playerhide();
  player function_653663dfacfb73da(var_fdc2f46ee7c362b6 != 0);
  thread namespace_3a2a361a08f89b78::function_7945ba0143ab037d(player, #"hash_8387230f6a9afb9c");
}

function function_653663dfacfb73da(skippable) {
  self endon(#"death_or_disconnect");
  var_8ceb03bcd308e92e = 0;
  var_a0559c761d5a74bb = 5;
  var_33f5b5f4851b6009 = 60;
  var_6dd96f4faff41856 = 0;
  self setclientomnvar("ui_coop_bink_overlay_state", var_a0559c761d5a74bb);
  self setclientomnvar("ui_is_bink_skippable", skippable);
  var_3a2e6ef0dea2917f = "sat_endgame_outro";
  flag = "bink_complete" + "_" + var_3a2e6ef0dea2917f;
  self.var_f8e3ddb304fc7caf = var_3a2e6ef0dea2917f;
  utility::ent_flag_clear(flag, 1);
  self playcinematicforplayer(var_3a2e6ef0dea2917f, 1, var_6dd96f4faff41856);
  utility::ent_flag_wait(flag);
  self stopcinematicforplayer();
  self setclientomnvar("ui_coop_bink_overlay_state", var_8ceb03bcd308e92e);
}

function function_b54867ea1a5c5a69() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(!isDefined(self)) {
      return;
    }

    if(getdvarint(@ "hash_3114c84b5ad2054a", 0)) {
      if(self getscriptablepartstate("<dev string:x74>") != "<dev string:x79>") {
        sphere(self.origin, 32, (1, 1, 0), 0, int(1 / (level.framedurationseconds ?? 0.48)));

        self setscriptablepartstate(#"debug", #"on");
      } else {
        self setscriptablepartstate(#"debug", #"off");
      }
    } else {
      self setscriptablepartstate(#"debug", #"off");
    }

    wait 1;
  }
}

function function_10cd4e060325f113() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_c08965ff0cb719e5", 0)) {
      setDvar(@ "hash_c08965ff0cb719e5", 0);
      function_ebef81106cdde6c7();
    }

    if(getdvarint(@ "hash_4818e42889e8ee7b", 0)) {
      setDvar(@ "hash_4818e42889e8ee7b", 0);
      function_2c4bcdfdc0517907();
    }

    wait 1;
  }
}

function function_b380814665287fc() {
  while(true) {
    dvar_val = getdvarint(@ "hash_72f2d8fecd5d8d59", 0);

    if(dvar_val) {
      switch (dvar_val) {
        case 1:
          self.difficulty_region = "<dev string:x83>";
          break;
        case 2:
          self.difficulty_region = "<dev string:x93>";
          break;
        case 3:
          self.difficulty_region = "<dev string:xa5>";
          break;
        case 4:
          self.difficulty_region = "<dev string:xb5>";
          break;
        case 5:
          self.difficulty_region = "<dev string:xcb>";
          break;
        case 6:
          self.difficulty_region = "<dev string:xd7>";
          break;
      }

      setDvar(@ "hash_72f2d8fecd5d8d59", 0);
      iprintlnbold("<dev string:xe3>" + string(dvar_val));
    }

    wait 1;
  }
}

function function_7516304bb8d6a60d() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_75ed64bd458e6e50", 0)) {
      setDvar(@ "hash_75ed64bd458e6e50", 0);
      coop::function_dd1f5272db910886("<dev string:x104>");
    }

    wait 1;
  }
}

function function_549d80cae85b131f() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_6f039dc3b1adddb6", 0)) {
      setDvar(@ "hash_6f039dc3b1adddb6", 0);
      self notify(#"nest_cleared");
    }

    wait 1;
  }
}

# /