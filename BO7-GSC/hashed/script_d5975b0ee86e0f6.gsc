/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_d5975b0ee86e0f6.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\common\intel.gsc;
#using scripts\mp\interaction.gsc;
#using script_4c1c79908638037;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_70c7c18875e0f7c6;

function private autoexec __init__system__() {
  system::register(#"hash_7df2547849f0cba", undefined, &__init__, undefined);
}

function __init__() {
  if(!getdvarint(@ "hash_a848de4270c1778d", 0)) {
    return;
  }

  level thread function_25226fd67ec6c870();
}

function function_25226fd67ec6c870() {
  level.var_5ed4d974a006bed1 = spawnStruct();
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("zm_sat_hornet_intel_create_script_completed");
  zm_save::function_1f44a48caae2acbf();
  level.var_5ed4d974a006bed1.var_90e023c8a7c51368 = spawnscriptable("zmintel_sat_scroll_stack", utility::getStruct("hornet_scroll_stack").origin, utility::getStruct("hornet_scroll_stack").angles);
  scriptable::scriptable_adddamagedcallback(&function_a5cf5c037cc24391);
  function_83aa81f082f9660c();
  level utility::flag_wait("begin_round_logic");

  if(!intel::function_1ba3132f2aafe8cc("zmintel_sat_hornet_audiolog_10") || !intel::function_1ba3132f2aafe8cc("zmintel_sat_hornet_audiolog_11")) {
    level thread function_a73db405c33ab9c9();
    level thread function_c9a98a40d5396bc9();
  }

  level callback::add(#"hash_73183322369e0f9c", &function_5aa950c956a3009a);
}

function private function_a73db405c33ab9c9() {
  level endon(#"game_ended");
  var_1c28dc4b540b3d = utility::getStruct("hornet_audiolog_10_landing", "targetname");
  var_8aa6960ad5a8f44b = 0;

  while(var_8aa6960ad5a8f44b == 0) {
    foreach(player in level.players) {
      if(distance2dsquared(player.origin, var_1c28dc4b540b3d.origin) < 40000 && var_8aa6960ad5a8f44b == 0) {
        var_8aa6960ad5a8f44b = 1;
        pizza = intel::function_b5b0f2028390608c(undefined, undefined, var_1c28dc4b540b3d.origin + (0, 0, 50), var_1c28dc4b540b3d.angles, "zmintel_sat_hornet_audiolog_10", undefined, 1);

        foreach(var_62de4e9b67fedd28 in pizza.var_6a35211b3039b6be) {
          var_62de4e9b67fedd28 thread function_2c1f20d661b59fa9(var_1c28dc4b540b3d);
        }
      }
    }

    wait 1;
  }
}

function private function_2c1f20d661b59fa9(var_1c28dc4b540b3d) {
  var_62de4e9b67fedd28 = self;
  v_offset = (0, 0, var_62de4e9b67fedd28.owningplayer getentitynumber() / 3);
  var_62de4e9b67fedd28.var_e9f96558475b3a52 = utility::spawn_model("tag_origin", var_62de4e9b67fedd28.origin, var_62de4e9b67fedd28.angles);
  var_62de4e9b67fedd28 utility::scriptable_setparententity(var_62de4e9b67fedd28.var_e9f96558475b3a52);
  var_62de4e9b67fedd28.var_e9f96558475b3a52 moveTo(var_1c28dc4b540b3d.origin + v_offset, 0.5, 0.5);
  var_62de4e9b67fedd28.var_e9f96558475b3a52 waittill(#"movedone");
  var_62de4e9b67fedd28 utility::scriptable_clearparententity();
  var_62de4e9b67fedd28.var_e9f96558475b3a52 delete();
  var_62de4e9b67fedd28 function_7653c765b6c7b815();
  var_62de4e9b67fedd28 enablescriptableplayeruse(var_62de4e9b67fedd28.owningplayer);
}

function private function_c9a98a40d5396bc9() {
  level endon(#"game_ended");

  for(var_e424e48ff4295502 = 0; !var_e424e48ff4295502; var_e424e48ff4295502 = 1) {
    level waittill(#"hash_30343364f2f8a3ab", var_7a0f0020cf8738fc);

    if(var_7a0f0020cf8738fc == "zmintel_sat_hornet_audiolog_10") {
      intel::function_b5b0f2028390608c(undefined, "zmintel_sat_hornet_audiolog_11", undefined, undefined, "zmintel_sat_hornet_audiolog_11");
    }
  }
}

function private function_a5cf5c037cc24391(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(isDefined(instance) && instance getscriptablehaspart("intel_paper_stack_base")) {
    if(instance getscriptablepartstate("intel_paper_stack_base") == "intact") {
      instance setscriptablepartstate("intel_paper_stack_base", "destroyed");
      scriptable::function_dc174fecebb79952(&function_a5cf5c037cc24391);
      waitframe();
      intel::function_b5b0f2028390608c(undefined, "hornet_scroll_stack", undefined, undefined, "zmintel_sat_hornet_document_8");
    }
  }
}

function private function_83aa81f082f9660c() {
  var_18fc57057b665d50 = utility::getStructArray("hornet_document6_interact");
  level.var_5ed4d974a006bed1.var_f785fe03c4157bba = var_18fc57057b665d50.size;

  foreach(var_6feb2a081ced85e3 in var_18fc57057b665d50) {
    var_f408968dff1776cd = spawnscriptable("firefly_hay_bale_intel_interact", var_6feb2a081ced85e3.origin);

    if(isDefined(var_6feb2a081ced85e3.script_noteworthy)) {
      var_f408968dff1776cd.s_landing = utility::getStruct(var_6feb2a081ced85e3.script_noteworthy);
    }

    var_f408968dff1776cd = interaction::function_2558ae94964fd952(var_f408968dff1776cd, &function_c7b131ba4dc3b573);
    var_f408968dff1776cd interaction::function_316e9b54139e4683(&function_13be941878848ce3);
  }
}

function private function_13be941878848ce3(usable, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_c7b131ba4dc3b573(player) {
  self setscriptablepartstate("base", "off");
  playsoundatpos(self.origin, "evt_bloodstone_bookshelf_interact");

  if(level.var_5ed4d974a006bed1.var_f785fe03c4157bba < 1) {
    return;
  }

  if(randomint(level.var_5ed4d974a006bed1.var_f785fe03c4157bba) == 0) {
    iprintlnbold("<dev string:x24>");

    v_landing = isDefined(self.s_landing) ? self.s_landing.origin : player.origin;
    s_intel = intel::function_b5b0f2028390608c(undefined, undefined, self.origin, self.angles, "zmintel_sat_hornet_document_6", v_landing);
    level.var_5ed4d974a006bed1.var_f785fe03c4157bba = 0;
    wait 0.6;

    if(isDefined(s_intel.mdl_intel) && !isDefined(self.s_landing.origin)) {
      v_ground = getgroundposition(s_intel.mdl_intel.origin, 8);

      if(!isDefined(v_ground)) {
        v_ground = s_intel.mdl_intel.origin;
      }

      s_intel.mdl_intel.origin = v_ground + (0, 0, 2);
    }
  } else {
    level.var_5ed4d974a006bed1.var_f785fe03c4157bba--;
  }

  self freescriptable();
}

function private function_5aa950c956a3009a(params) {
  if(issubstr(params.item.customweaponname, "me_elnath") && params.loot_source != "magicbox") {
    utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_hornet_artifact_6");
  }
}