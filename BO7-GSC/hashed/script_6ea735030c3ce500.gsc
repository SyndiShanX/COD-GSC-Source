/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ea735030c3ce500.gsc
**********************************************/

#using script_4c1c79908638037;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_script_intel_cs.gsc;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_15c2e964ffd30c82;

function private autoexec __init__system__() {
  system::register(#"hash_c509e445058a5996", undefined, &__init__, undefined);
}

function __init__() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0)) {
    return;
  }

  level._effect["planet_puff"] = loadfxasset("vfx_t10_gameplay_sp_ai_frag_explode_weak");
  namespace_3065b1d980b7d8ad::main();
  level utility::flag_wait("zm_sat_ruby_script_intel_cs_completed");
  level.var_2ec146315b13f7a1 = spawnStruct();
  level.var_2ec146315b13f7a1.var_9a54b4779935c10d = spawnscriptable("zmintel_t10_paper_stack", utility::getStruct("ruby_document2_stack").origin, utility::getStruct("ruby_document2_stack").angles);
  scriptable::scriptable_adddamagedcallback(&function_27404b252322a386);
  level.var_2ec146315b13f7a1.PLUTO = utility::spawn_model("sat_zm_decor_planet_pluto_01", utility::getStruct("pluto_spawn").origin);
  level.var_2ec146315b13f7a1.var_b3ae50d99f2ac00d = 1;
  level.var_2ec146315b13f7a1.var_c7d0c18992ea7254 = getEntArray("ruby_intel_planets", #targetname);
  utility::array_thread(level.var_2ec146315b13f7a1.var_c7d0c18992ea7254, &function_fcd37783d3da35ec);
}

function private function_27404b252322a386(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance getscriptablehaspart("intel_paper_stack_base")) {
    if(instance getscriptablepartstate("intel_paper_stack_base") == "intact") {
      instance setscriptablepartstate("intel_paper_stack_base", "destroyed");
      scriptable::function_dc174fecebb79952(&function_27404b252322a386);
      waitframe();
      intel::function_b5b0f2028390608c(undefined, "ruby_document2_stack", undefined, undefined, "zmintel_sat_ruby_document_2");
    }
  }
}

function private function_fcd37783d3da35ec() {
  level endon(#"game_ended");
  level endon(#"hash_2b1951f14a045a51");

  while(isDefined(self) && level.var_2ec146315b13f7a1.var_b3ae50d99f2ac00d < 9) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(level.var_2ec146315b13f7a1.var_b3ae50d99f2ac00d == int(self.script_noteworthy)) {
      level.var_2ec146315b13f7a1.var_b3ae50d99f2ac00d++;

      iprintlnbold("<dev string:x24>" + self.script_noteworthy);

      if(level.var_2ec146315b13f7a1.var_b3ae50d99f2ac00d > 8) {
        var_1d242bf7811fdc3b = utility::getStruct("ruby_document1_land");
        level.var_2ec146315b13f7a1.PLUTO moveTo(var_1d242bf7811fdc3b.origin, 0.5, 0.5);
        wait 0.5;
        playFX(utility::getfx("planet_puff"), var_1d242bf7811fdc3b.origin);
        playsoundatpos(var_1d242bf7811fdc3b.origin, "eqp_frag_grenade_expl_trans");
        level.var_2ec146315b13f7a1.PLUTO delete();
        intel::function_b5b0f2028390608c(undefined, undefined, var_1d242bf7811fdc3b.origin, var_1d242bf7811fdc3b.angles, "zmintel_sat_ruby_document_1");
        level.var_2ec146315b13f7a1.var_c7d0c18992ea7254 = [];
        level notify(#"hash_2b1951f14a045a51");
      }

      continue;
    }

    if(int(self.script_noteworthy) != level.var_2ec146315b13f7a1.var_b3ae50d99f2ac00d - 1) {
      level.var_2ec146315b13f7a1.var_b3ae50d99f2ac00d = 1;

      iprintlnbold("<dev string:x31>");
    }
  }

  self delete();
}