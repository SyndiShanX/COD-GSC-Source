/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_636245b7a249bfe2.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using script_4c1c79908638037;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_intel_cs.gsc;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6ecadeb198423bc7;

function private autoexec __init__system__() {
  system::register(#"hash_979e6abed3bb57db", undefined, &__init__, undefined);
}

function __init__() {
  if(!getdvarint(@ "hash_e0341a7c41406166", 0)) {
    return;
  }

  level._effect["tank_blast"] = loadfxasset("vfx_t10_gameplay_sp_ai_frag_explode_weak");
  namespace_90f1f4f36b6e1206::main();
  level utility::flag_wait("zm_sat_firefly_script_intel_cs_completed");
  level.var_8a8c482f8a840028 = spawnStruct();
  level.var_8a8c482f8a840028.var_610e82c5afff1625 = getEnt("janus_tank_damage_trigger", #targetname);
  level.var_8a8c482f8a840028.var_184397e718906732 = getEnt("firefly_document1_target", #targetname);
  level.var_8a8c482f8a840028.var_610e82c5afff1625 thread function_c6568c429079f746();
  level.var_8a8c482f8a840028.var_184397e718906732 thread function_ced6ee0ed023b3c9();
  level.var_8a8c482f8a840028.var_a79f429ccfc251ef = spawnscriptable("zmintel_t10_paper_stack", utility::getStruct("firefly_document2_stack").origin, utility::getStruct("firefly_document2_stack").angles);
  scriptable::scriptable_adddamagedcallback(&function_c82012a8e3d8c63c);
  function_e0352349b3713f56();
}

function private function_c82012a8e3d8c63c(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance getscriptablehaspart("intel_paper_stack_base")) {
    if(instance getscriptablepartstate("intel_paper_stack_base") == "intact") {
      instance setscriptablepartstate("intel_paper_stack_base", "destroyed");
      scriptable::function_dc174fecebb79952(&function_c82012a8e3d8c63c);
      waitframe();
      intel::function_b5b0f2028390608c(undefined, "firefly_document2_stack", undefined, undefined, "zmintel_sat_firefly_document_2");
    }
  }
}

function private function_c6568c429079f746() {
  level endon(#"game_ended");
  self endon(#"death");
  var_89e99ed9be30705d = 0;
  var_5609b701181d6e4f = utility::getStruct("tank_doc_landing", "targetname");
  var_f613258a01a6a5a1 = utility::getStruct("tank_barrel", "targetname");

  while(isDefined(self)) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(smeansofdeath == "MOD_MELEE" && eattacker utility::ent_flag("perk_m_mod_active")) {
      var_89e99ed9be30705d++;

      if(var_89e99ed9be30705d >= 3) {
        playsoundatpos(var_f613258a01a6a5a1.origin, "eqp_frag_grenade_expl_trans");
        playFX(utility::getfx("tank_blast"), var_f613258a01a6a5a1.origin);
        intel::function_b5b0f2028390608c(undefined, undefined, var_f613258a01a6a5a1.origin, var_5609b701181d6e4f.angles, "zmintel_sat_firefly_document_6", var_5609b701181d6e4f.origin);
        self delete();
        continue;
      }

      playsoundatpos(var_f613258a01a6a5a1.origin, "evt_intel_tank_startup_fail_" + var_89e99ed9be30705d);
    }
  }
}

function private function_ced6ee0ed023b3c9() {
  level endon(#"game_ended");
  self endon(#"death");
  var_deed454376e1f4fb = utility::getStruct("bullseye_doc_landing", "targetname").origin;

  while(isDefined(self)) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(smeansofdeath == "MOD_RIFLE_BULLET" || smeansofdeath == "MOD_PISTOL_BULLET") {
      dist = distance2d(eattacker.origin, self.origin);

      if(isPlayer(eattacker) && dist > 190) {
        intel::function_b5b0f2028390608c(undefined, undefined, self.origin, self.angles, "zmintel_sat_firefly_document_1", var_deed454376e1f4fb);
        self delete();
      }
    }
  }
}

function private function_e0352349b3713f56() {
  var_2ec4bec67a94bbc6 = utility::getStructArray("firefly_document4_interact", "targetname");
  level.var_8a8c482f8a840028.var_f785fe03c4157bba = var_2ec4bec67a94bbc6.size;

  foreach(var_6b20f1b8575211b1 in var_2ec4bec67a94bbc6) {
    var_f3bbbc2e93cf1157 = spawnscriptable("firefly_hay_bale_intel_interact", var_6b20f1b8575211b1.origin);

    if(isDefined(var_6b20f1b8575211b1.script_noteworthy)) {
      var_f3bbbc2e93cf1157.s_landing = utility::getStruct(var_6b20f1b8575211b1.script_noteworthy);
    }

    var_f3bbbc2e93cf1157 = interaction::function_2558ae94964fd952(var_f3bbbc2e93cf1157, &function_58a53610aaaafcbd);
    var_f3bbbc2e93cf1157 interaction::function_316e9b54139e4683(&function_200a359062199781);
  }
}

function private function_200a359062199781(usable, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_58a53610aaaafcbd(player) {
  self setscriptablepartstate("base", "off");
  playsoundatpos(self.origin, "evt_intel_hay_rustle");

  if(level.var_8a8c482f8a840028.var_f785fe03c4157bba < 1) {
    return;
  }

  if(randomint(level.var_8a8c482f8a840028.var_f785fe03c4157bba) == 0) {
    iprintlnbold("<dev string:x24>");

    v_landing = isDefined(self.s_landing) ? self.s_landing.origin : player.origin;
    s_intel = intel::function_b5b0f2028390608c(undefined, undefined, self.origin, self.angles, "zmintel_sat_firefly_document_4", v_landing);
    level.var_8a8c482f8a840028.var_f785fe03c4157bba = 0;
    wait 0.6;

    if(isDefined(s_intel.mdl_intel) && !isDefined(self.s_landing.origin)) {
      v_ground = getgroundposition(s_intel.mdl_intel.origin, 8);
      s_intel.mdl_intel.origin = v_ground + (0, 0, 2);
    }
  } else {
    level.var_8a8c482f8a840028.var_f785fe03c4157bba--;
  }

  self freescriptable();
}