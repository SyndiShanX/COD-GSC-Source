/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_959e1f542272fda.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ee_roll_cs.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_ash.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\loot\common_item;

#namespace namespace_f0065c8c719696a;

function private autoexec __init__system__() {
  system::register(#"hash_899ab4c712222eeb", #"zm_quest", &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {
  level._effect["celebrate_confetti"] = loadfxasset("vfx_sat_firefly_confetti_falling_cam");
}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_a7e7c6427056574b", 0) || !getdvarint(@ "hash_af29da0589cc9b9", 1)) {
    return;
  }

  namespace_b427b0e71c21a1b5::main();
  level utility::flag_wait("zm_quest_initialized");
  level.var_d26a84668667b2a6 = zm_quest::get_quest(#"hash_6afdb4c08c298e8e");
  level.var_d26a84668667b2a6.var_170dd9432044afb5 = 0;
  level.var_d26a84668667b2a6.var_686ed4e0b6cb8bb9 = 0;
  level.var_d26a84668667b2a6.var_b4a6409160fe3774 = function_db41ba452dfbe5a5();
  level.var_d26a84668667b2a6.var_fada4ab6d64960f1 = 2.5;
  level.var_d26a84668667b2a6.var_8349343dfac96e71 = 1.5;
  scriptable::scriptable_adddamagedcallback(&function_145bfe89ae0313e5);
  zm_quest::register_quest_step(#"hash_6afdb4c08c298e8e", #"hash_8a374d6449678787", &function_79d2cfdb166d7479, &function_4199b2ba7fac127a);
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_6afdb4c08c298e8e");
  level thread function_b050bb87edfd6807();
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_1efb8069b25a2a0a", &function_117a9ca9647f8787);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"charm_pufferfish", &function_1fe555ddab82c1e2);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_addba97528ef61ad", &function_c503e2601e2dbfd2);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_f1c2bd0d24094227", &function_cb297ed3daf76986);
}

function private function_79d2cfdb166d7479(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_c9d1422140f296d6();
  level waittill("sh_" + "zone_second_bailey" + "_cl");

  if(!level.var_d26a84668667b2a6.var_170dd9432044afb5) {
    level.var_d26a84668667b2a6.var_170dd9432044afb5 = 1;

    foreach(player in level.players) {
      player thread zm_vo::function_8c1a12974bd11f01("hornet_gachapon_purify_ash_first_time");
    }
  }
}

function private function_c9d1422140f296d6() {
  level utility::flag_wait("scriptables_ready");
  s_spawn = utility::getStruct("gch_bar");
  level.var_d26a84668667b2a6.machine = spawnscriptable(%"hash_1ddf21c5704b5a80", s_spawn.origin, s_spawn.angles);
  level.var_d26a84668667b2a6.machine setscriptablepartstate("model", "variable");
}

function private function_4199b2ba7fac127a(b_skipped, var_97787b06ac7d7c0f) {
  if(!isDefined(level.var_d26a84668667b2a6.machine)) {
    s_spawn = utility::getStruct("gch_bar");
    level.var_d26a84668667b2a6.machine = spawnscriptable(%"hash_1ddf21c5704b5a80", s_spawn.origin, s_spawn.angles);
  }

  level.var_d26a84668667b2a6.machine setscriptablepartstate("model", "gch");
  level.var_d26a84668667b2a6.machine setscriptablepartstate("usable_state", "enabled");
  interaction::function_2558ae94964fd952(level.var_d26a84668667b2a6.machine, &function_db7de8e2a3951c09);
  level.var_d26a84668667b2a6.machine interaction::function_316e9b54139e4683(&function_2137126d2094048f);
  level.var_d26a84668667b2a6.s_start = utility::getStruct("gch_r_start");
  level.var_d26a84668667b2a6.var_4b4e6b999024cf0d = utility::getStruct("gch_r_end");
  level.var_d26a84668667b2a6.var_9c125691cbffe41d = utility::getStruct("gch_r_ctrl");
  level.var_d26a84668667b2a6.var_45602b4ab3e83f38 = utility::getStruct("gch_cam");
  level.var_5393d0ee668cd203.var_160b0b1f71aadde2 = 1;
  level callback::add("on_round_end", &function_12bd13c8a7b57cb);

  if(!isDefined(level.var_d26a84668667b2a6.var_cda87b83aa3adbd8)) {
    level.var_d26a84668667b2a6.var_cda87b83aa3adbd8 = 0;
  }

  level callback::add(#"hash_9aafcac01b1facc6", &function_102bef7562480a9d);
  level callback::add(#"hash_f22ab85a92e1bfd9", &function_7c61d6a51ae79014);

  if(var_97787b06ac7d7c0f) {
    level thread function_23be2494871c3455();
  }
}

function private function_12bd13c8a7b57cb(sparams) {
  foreach(player in level.players) {
    player.var_88820b6a35bf0f81 = 0;
  }
}

function private function_b050bb87edfd6807() {
  level endon(#"game_ended");
  level endon(#"hash_3bcaecf894fe8303");
  var_ec34c59c739dd8b2 = 2;
  level utility::flag_wait("ash_initialized");

  while(true) {
    if(level.var_5393d0ee668cd203.var_160b0b1f71aadde2 || namespace_c885ed79305d37ad::function_b9de21f5d423463e("zone_second_bailey")) {
      foreach(player in level.players) {
        if(player namespace_c885ed79305d37ad::function_a153d005cc1fc4bc()) {
          player setclientomnvar("buff_condition_met", 1);
          continue;
        }

        player setclientomnvar("buff_condition_met", 0);
      }
    } else {
      foreach(player in level.players) {
        player setclientomnvar("buff_condition_met", 0);
      }
    }

    wait var_ec34c59c739dd8b2;
  }
}

function private function_db41ba452dfbe5a5() {
  var_24c350963fd9a36d = utility::getStruct("gch_trail_path", "targetname");
  var_d00b944707343dc9 = [var_24c350963fd9a36d.origin];

  while(var_24c350963fd9a36d.target) {
    var_24c350963fd9a36d = utility::getStruct(var_24c350963fd9a36d.target, "targetname");
    var_d00b944707343dc9[var_d00b944707343dc9.size] = var_24c350963fd9a36d.origin;
  }

  return var_d00b944707343dc9;
}

function private function_145bfe89ae0313e5(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isDefined(level.var_d26a84668667b2a6.machine) || instance != level.var_d26a84668667b2a6.machine) {
    return;
  }

  if(smeansofdeath != "MOD_MELEE" || !isPlayer(eattacker)) {
    return;
  }

  if(eattacker.var_f45589e115285c29 && !utility::time_has_passed(eattacker.var_f45589e115285c29, 0.5)) {
    return;
  }

  if(zm_quest::function_99235977fdf12feb(#"hash_6afdb4c08c298e8e")) {
    eattacker.var_f45589e115285c29 = gettime();
    function_5afec83fb66a502b(eattacker);
    return;
  }

  if(!eattacker namespace_c885ed79305d37ad::function_a153d005cc1fc4bc()) {
    return;
  }

  function_de239896a57f6f78(eattacker);
}

function private function_5afec83fb66a502b(player) {
  if(player.var_339f6f0b35a9b171) {
    player.var_339f6f0b35a9b171 = undefined;
    return;
  }

  player.var_339f6f0b35a9b171 = 1;
}

function private function_de239896a57f6f78(player) {
  if(level.var_d26a84668667b2a6.var_686ed4e0b6cb8bb9) {
    return;
  }

  if(!namespace_c885ed79305d37ad::function_b9de21f5d423463e("zone_second_bailey")) {
    return;
  }

  level.var_d26a84668667b2a6.var_686ed4e0b6cb8bb9 = 1;
  level thread function_1b37ce86cbf0aa14(player);
}

function private function_1b37ce86cbf0aa14(player) {
  level endon(#"game_ended");
  var_d00b944707343dc9 = level.var_d26a84668667b2a6.var_b4a6409160fe3774;
  e_mover = utility::spawn_model("tag_origin", var_d00b944707343dc9[0], (0, 0, 0));
  trail = spawnscriptable(%"zm_sat_hornet_oth_trail", var_d00b944707343dc9[0]);
  trail scriptablesetparententity(e_mover, (0, 0, 0), (0, 0, 0));
  trail setscriptablepartstate("visual", "gold");
  playsoundatpos(e_mover.origin, "evt_orb_spawn");
  e_mover thread utility::play_loop_sound_on_entity("evt_trail_lp");

  if(var_d00b944707343dc9.size >= 4) {
    e_mover utility::function_2159dd4196ff4b81(var_d00b944707343dc9, 3, 1, 0);
  } else {
    var_2da9944b4d9bd76b = 3 / (var_d00b944707343dc9.size - 1);

    for(i = 1; i < var_d00b944707343dc9.size; i++) {
      e_mover moveTo(var_d00b944707343dc9[i], var_2da9944b4d9bd76b);
      e_mover waittill(#"movedone");
    }
  }

  e_mover utility::stop_loop_sound_on_entity("evt_trail_lp");
  playsoundatpos(e_mover.origin, "evt_trail_impact");
  trail freescriptable();
  e_mover delete();
  level thread function_3be6b95f45a45b6f();
}

function private function_3be6b95f45a45b6f() {
  level endon(#"game_ended");
  level.var_d26a84668667b2a6.var_7e7749b5c5ed8c88 = 0;
  level thread function_8373da7e7a7294d8();
  level utility::waittill_any("gch_purify_done", "sh_" + "zone_second_bailey" + "_end");

  if(!level.var_d26a84668667b2a6.var_7e7749b5c5ed8c88) {
    level.var_d26a84668667b2a6.var_686ed4e0b6cb8bb9 = 0;
  }
}

function private function_8373da7e7a7294d8() {
  level endon(#"game_ended");
  level endon("sh_" + "zone_second_bailey" + "_end");
  level.var_d26a84668667b2a6.var_7e7749b5c5ed8c88 = 0;
  namespace_c885ed79305d37ad::function_17c9d94eccb26376("zone_second_bailey");
  level.var_d26a84668667b2a6.var_7e7749b5c5ed8c88 = 1;
  level.var_d26a84668667b2a6.var_686ed4e0b6cb8bb9 = 0;
  level notify(#"gch_purify_done");
}

function private function_db7de8e2a3951c09(player) {
  if(player.var_88820b6a35bf0f81) {
    return;
  }

  w_current = player getcurrentweapon();

  if(!isnullweapon(w_current) && (class::ismeleeweapon(w_current) || weapon::iswonderweapon(w_current))) {
    return;
  }

  if(!player currency::attempt_purchase(#"essence", 500)) {
    return;
  }

  if(!player.var_3b28df377a60aa8c) {
    player.var_3b28df377a60aa8c = 1;
    player thread zm_vo::function_8c1a12974bd11f01("hornet_gachapon_machine_first_use", #"hash_5212ed7ec42f115a");
  }

  player.var_88820b6a35bf0f81 = 1;
  player function_db7a2fb77c20b161();
}

function private function_2137126d2094048f(usable, player) {
  if(player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  obj = {
    #icon: "ui_icon_question_mark", #var_d3e5c3e8160e26e1: 500, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #description: &"ZM_SAT_HORNET/GACHA_INTERACT_DESC", #title: &"ZM_SAT_HORNET/GACHA_INTERACT_TITLE", #buttoncallout: &"shared_hintstrings/hint_buy", #type: "HINT_BUTTON"};
  w_current = player getcurrentweapon();

  if(!isnullweapon(w_current) && (class::ismeleeweapon(w_current) || weapon::iswonderweapon(w_current))) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(player.var_88820b6a35bf0f81) {
    obj.aux_text = &"shared_hintstrings/trap_cooldown_hint";
    obj.interactable = 0;
    return obj;
  }

  if(player currency::function_a1686337d9f29f1f(#"essence", 500)) {
    return obj;
  }

  obj.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
  obj.interactable = 0;
  return obj;
}

function private function_db7a2fb77c20b161() {
  level endon(#"game_ended");
  charm = utility::random_weighted(["cos_sat_327_beckcat", "cos_sat_328_puffer", "cos_sat_330_puppet", "cos_sat_329_ninjakite"], [10, 30, 30, 30]);
  function_62a9edb32bafeace(charm);
  var_bc2da704bc22608e = ["cos_sat_327_beckcat", "cos_sat_328_puffer", "cos_sat_330_puppet", "cos_sat_329_ninjakite"];

  for(i = 0; i < var_bc2da704bc22608e.size; i++) {
    if(var_bc2da704bc22608e[i] == charm) {
      level zm_quest::function_4eefe6de31f5ddab(#"hash_6afdb4c08c298e8e", #"hash_73974f740d3fda62", i + 1);
      break;
    }
  }

  if(!self) {
    return;
  }

  if(!self.var_339f6f0b35a9b171) {
    weapon = self getcurrentweapon();

    if(!isnullweapon(weapon)) {
      new_weapon = function_b813a0aba2b74fd7(weapon, charm);

      if(!isnullweapon(new_weapon) && new_weapon != weapon) {
        function_f1adcf6e411f375b(weapon, new_weapon);
        self forceweaponinspect();
      }
    }
  }

  function_95853fca0cc9129();

  switch (charm) {
    case #"hash_ef2391c11e2525ec":
      function_60119bae018cc872();
      break;
    case #"hash_a8d20d75590e110c":
      function_cad3c2af0b7bada8();
      break;
    case #"hash_2f92638adeb1a725":
      function_31b9cc051d4081ea();
      break;
    case #"hash_14e66cd027d27104":
    default:
      function_d5512f520456ee5a();
      break;
  }

  self notify(#"hash_ab3aa59b1e0b9da3");
}

function private function_62a9edb32bafeace(charm) {
  level endon(#"game_ended");
  thread function_6e4bb6c3dbcea344();
  level.var_d26a84668667b2a6.machine setscriptablepartstate("vfx", "roll");
  wait 1.4;
  var_c24d32046283dd39 = utility::spawn_model(charm, level.var_d26a84668667b2a6.s_start.origin, level.var_d26a84668667b2a6.s_start.angles);
  trail = spawnscriptable(%"zm_sat_hornet_oth_trail", level.var_d26a84668667b2a6.s_start.origin);
  trail scriptablesetparententity(var_c24d32046283dd39, (0, 0, 0), (0, 0, 0));

  if(charm != "cos_sat_329_ninjakite") {
    trail setscriptablepartstate("visual", "gold");
  }

  offset_up = getdvarint(@ "hash_55629a3bbe3642ac", 0);
  var_c242ba5b6b5dd728 = getdvarint(@ "hash_504b3de043ae3053", 10);
  var_c24d32046283dd39 utility::function_8001268940441423(level.var_d26a84668667b2a6.s_start.origin, level.var_d26a84668667b2a6.var_4b4e6b999024cf0d.origin + (0, 0, offset_up), level.var_d26a84668667b2a6.var_9c125691cbffe41d.origin, 0.6);

  if(self) {
    self playsoundtoplayer("evt_ee_complete_success_stinger", self);
  }

  if(charm != "cos_sat_329_ninjakite") {
    trail setscriptablepartstate("visual", "gold_glow");
  }

  var_2043bf368759ae7e = 3;
  var_8132b7eeee33c563 = 3.6 / 2 * var_2043bf368759ae7e;
  var_289763c200c240e1 = var_8132b7eeee33c563 / 3;

  for(i = 0; i < var_2043bf368759ae7e; i++) {
    var_c24d32046283dd39 movez(-2, var_8132b7eeee33c563, var_289763c200c240e1, var_289763c200c240e1);
    var_c24d32046283dd39 waittill(#"movedone");
    var_c24d32046283dd39 movez(2, var_8132b7eeee33c563, var_289763c200c240e1, var_289763c200c240e1);
    var_c24d32046283dd39 waittill(#"movedone");
  }

  if(self) {
    self notify(#"hash_259e84acc2415ae");
  }

  level.var_d26a84668667b2a6.machine setscriptablepartstate("vfx", "none");
  trail freescriptable();
  var_c24d32046283dd39 moveTo(var_c24d32046283dd39.origin + (0, 0, -50), 0.7, 0.5, 0);
  var_c24d32046283dd39 waittill(#"movedone");
  var_c24d32046283dd39 delete();
}

function private function_6e4bb6c3dbcea344() {
  self endon(#"death_or_disconnect");
  val::set("gch_watcher", "ignoreme", 1);
  val::set("gch_watcher", "damage", 0);
  val::set("gch_watcher", "show_hud", 0);
  val::set("gch_watcher", "freezecontrols", 1);
  val::set("gch_watcher", "weapon_switch", 0);
  val::set("gch_watcher", "fire", 0);
  val::set("gch_watcher", "killstreaks", 0);
  val::set("gch_watcher", "offhand_weapons", 0);
  val::set("gch_watcher", "offhand_primary_weapons", 0);
  val::set("gch_watcher", "offhand_secondary_weapons", 0);
  val::set("gch_watcher", "melee", 0);
  self setstance("crouch");
  self.var_1fcc789d67f6dfc2 = utility::spawn_tag_origin(self.origin, self.angles);
  self playerlinktodelta(self.var_1fcc789d67f6dfc2, "tag_origin", 1, 0, 0, 0, 0, 1, 1);
  movetotime = 0.3;
  self.var_1fcc789d67f6dfc2 moveTo((3079, -20582, 383), movetotime, 0.1, 0.1);
  self.var_1fcc789d67f6dfc2 rotateTo((353, 355, 0), movetotime, 0.1, 0.1);
  self waittill(#"hash_ab3aa59b1e0b9da3");
  val::reset("gch_watcher", "freezecontrols");
  val::reset("gch_watcher", "fire");
  val::reset("gch_watcher", "show_hud");
  val::reset("gch_watcher", "weapon_switch");
  val::reset("gch_watcher", "killstreaks");
  val::reset("gch_watcher", "fire");
  val::reset("gch_watcher", "offhand_weapons");
  val::reset("gch_watcher", "offhand_primary_weapons");
  val::reset("gch_watcher", "offhand_secondary_weapons");
  val::reset("gch_watcher", "melee");
  self.var_1fcc789d67f6dfc2 delete();
  self setstance("stand");
  wait 3;
  val::reset("gch_watcher", "ignoreme");
  val::reset("gch_watcher", "damage");
}

function private function_b813a0aba2b74fd7(weapon, charm) {
  camo = getweaponcamoname(weapon);
  reticle = function_4af0b444e167186d(weapon);

  if(isstring(reticle) && issubstr(reticle, "scope")) {
    reticle = int(removesubstr(reticle, "scope"));

    if(reticle == 0) {
      reticle = undefined;
    }
  } else {
    reticle = undefined;
  }

  variantid = getweaponvariantindex(weapon);
  cosmeticattachment = charm;
  stickers = [weapon.stickerslot0, weapon.stickerslot1, weapon.stickerslot2, weapon.stickerslot3, weapon.var_73762c7cb8b2063 ?? "sticker_none"];
  attachments = weapon.attachments;
  var_f1614eef81f0bdd2 = weapon.attachmentvarindices;
  var_f581dedba4f25efb = weapon::function_2374da6f1b4fad4e(weapon.basename, variantid);
  var_101633ed971732ba = weapon::buildweapon(weapon.basename, attachments, camo, reticle, variantid, var_f1614eef81f0bdd2, cosmeticattachment, stickers, undefined, undefined, undefined, var_f581dedba4f25efb);
  return var_101633ed971732ba;
}

function private function_f1adcf6e411f375b(var_3248d20086ef13a0, new_weapon) {
  var_3bb181f15a404e4e = self getweaponammoclip(var_3248d20086ef13a0);
  var_efe292aab202dd44 = self getweaponammostock(var_3248d20086ef13a0);
  var_3650bf559199eaba = undefined;

  if(var_3248d20086ef13a0.isdualwield) {
    var_3650bf559199eaba = self getweaponammoclip(var_3248d20086ef13a0, "left");
  }

  var_258c20f5f055a8d3 = undefined;
  var_a8284fcdea62227d = undefined;
  alt_weapon = var_3248d20086ef13a0.alt;

  if(isDefined(alt_weapon) && !isnullweapon(alt_weapon)) {
    var_258c20f5f055a8d3 = self getweaponammoclip(alt_weapon);
    var_a8284fcdea62227d = self getweaponammostock(alt_weapon);
  }

  var_951c89546ec50477 = utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", var_3248d20086ef13a0);
  var_4c506782108851c7 = utility::callsharedfunc(#"ammo_mod", #"hash_cf1012c4d313de70", var_3248d20086ef13a0, 0);
  n_rarity = utility::callsharedfunc(#"zombie", #"getplayerweaponrarity", var_3248d20086ef13a0);
  self takeweapon(var_3248d20086ef13a0);
  self giveweapon(new_weapon);
  self switchtoweaponimmediate(new_weapon);
  self setweaponammoclip(new_weapon, var_3bb181f15a404e4e);
  self setweaponammostock(new_weapon, var_efe292aab202dd44);

  if(isDefined(var_3650bf559199eaba)) {
    self setweaponammoclip(new_weapon, var_3650bf559199eaba, "left");
  }

  if(isDefined(var_258c20f5f055a8d3)) {
    var_240b3e2ed9e52098 = new_weapon.alt;

    if(isDefined(var_240b3e2ed9e52098) && !isnullweapon(var_240b3e2ed9e52098)) {
      self setweaponammoclip(var_240b3e2ed9e52098, var_258c20f5f055a8d3);
      self setweaponammostock(var_240b3e2ed9e52098, var_a8284fcdea62227d);
    }
  }

  if(var_951c89546ec50477 > 0) {
    utility::callsharedfunc(#"pack_a_punch", #"set_pap_level", new_weapon, var_951c89546ec50477, 1, var_3248d20086ef13a0);
  }

  if(var_4c506782108851c7) {
    utility::callsharedfunc(#"ammo_mod", #"add_ammo_mod_to_weapon", new_weapon, var_4c506782108851c7, 1, 1, 0);
  }

  if(n_rarity > 0) {
    utility::callsharedfunc(#"zombie", #"hash_e546039029657cd5", new_weapon, n_rarity);
  }
}

function private function_60119bae018cc872() {
  if(self.var_7ecb3e5a288bc03c) {
    return;
  }

  self.var_7ecb3e5a288bc03c = 1;
  function_c403e031db022ac5(#"hash_c537969580b28e6c", self);

  if(!level.var_d26a84668667b2a6.var_abe3efb3f16befe5) {
    level.var_d26a84668667b2a6.var_abe3efb3f16befe5 = 1;
    common_item::function_5734400f32ca9803("salvage", &function_cbd4e205f2746b7e);
  }
}

function private function_cad3c2af0b7bada8() {
  if(self.var_b9e0669182add8f3) {
    return;
  }

  self.var_b9e0669182add8f3 = 1;
  function_c403e031db022ac5(#"charm_pufferfish", self);

  if(!isDefined(level.var_d26a84668667b2a6.var_cda87b83aa3adbd8)) {
    level.var_d26a84668667b2a6.var_cda87b83aa3adbd8 = 0;
  }

  if(!level.var_d26a84668667b2a6.var_203b19fe79951ca5) {
    level.var_d26a84668667b2a6.var_203b19fe79951ca5 = 1;
    level callback::add("on_zombie_ai_killed", &function_bc68b1a59194f077);
  }
}

function private function_31b9cc051d4081ea() {
  if(self.var_c25d0d7274ec3c7d) {
    return;
  }

  self.var_c25d0d7274ec3c7d = 1;
  function_c403e031db022ac5(#"hash_addba97528ef61ad", self);
}

function private function_d5512f520456ee5a() {
  if(self.var_578f66e52894da77) {
    return;
  }

  self.var_578f66e52894da77 = 1;
  function_c403e031db022ac5(#"hash_f1c2bd0d24094227", self);
}

function private function_bc68b1a59194f077(params) {
  player = params.eattacker;

  if(!isPlayer(player) || !player.var_b9e0669182add8f3) {
    return;
  }

  n_max = function_569f5d49066387d();

  if(level.var_d26a84668667b2a6.var_cda87b83aa3adbd8 >= n_max) {
    return;
  }

  if(!utility::percent_chance(4)) {
    return;
  }

  var_2a638c2082862e57 = level.zombie_augments[#"toxic_growth_plant_food"].var_cd8ddaf98102287f;

  if(var_2a638c2082862e57) {
    if(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", self.origin)) {
      spawn_options = common_item::function_65c7b093a7001815(self.origin, self.angles);
      spawn_options.var_4a4b419f66681601 = level.players;
      spawn_options.var_c580c0e8b49f1fcc = 1;
      items = common_item::function_38cde6a6acb68ea6(var_2a638c2082862e57, 1, spawn_options);

      if(items) {
        level.var_d26a84668667b2a6.var_cda87b83aa3adbd8++;
      }
    }
  }
}

function private function_569f5d49066387d() {
  switch (level.players.size) {
    case 1:
      return 5;
    case 2:
      return 7;
    case 3:
      return 9;
    default:
      return 10;
  }
}

function private function_cbd4e205f2746b7e(params) {
  item = params.item;

  if(!item) {
    return;
  }

  if(level.var_d26a84668667b2a6.var_5bbcff5f4baa5e66) {
    return;
  }

  foreach(player in level.players) {
    if(!player.var_7ecb3e5a288bc03c) {
      continue;
    }

    if(utility::percent_chance(int(25))) {
      waittillframeend();

      if(item) {
        level.var_d26a84668667b2a6.var_5bbcff5f4baa5e66 = 1;
        spawn_options = common_item::function_65c7b093a7001815(item.origin + (0, 0, 25), (0, 0, 0));
        spawn_options.var_4a4b419f66681601 = [player];
        spawn_options.var_c580c0e8b49f1fcc = 1;
        common_item::function_38cde6a6acb68ea6(%"hash_3f771c8c63105ac6", 1, spawn_options);
        waitframe();
        level.var_d26a84668667b2a6.var_5bbcff5f4baa5e66 = 0;
      }
    }
  }
}

function private function_c403e031db022ac5(var_e043970478d2c9dd, player) {
  level zm_quest::function_4eefe6de31f5ddab(#"hash_6afdb4c08c298e8e", var_e043970478d2c9dd, 1);
}

function private function_6ff25f485bb578b1(var_e043970478d2c9dd) {
  level zm_quest::function_4eefe6de31f5ddab(#"hash_6afdb4c08c298e8e", var_e043970478d2c9dd, 0);
}

function private function_23be2494871c3455() {
  var_c05225eadb335d26 = [#"charm_pufferfish", #"hash_f1c2bd0d24094227", #"hash_addba97528ef61ad", #"hash_c537969580b28e6c"];
  var_2b343c91c84cfb8d = [ &function_cad3c2af0b7bada8, &function_d5512f520456ee5a, &function_31b9cc051d4081ea, &function_60119bae018cc872];
  player = level.players[0];

  if(!player) {
    level waittill(#"connected", player);
  }

  for(i = 0; i < var_c05225eadb335d26.size; i++) {
    val = zm_quest::function_73720cdf21c3cfd7(#"hash_6afdb4c08c298e8e", var_c05225eadb335d26[i]) ?? 0;

    if(val > 0) {
      player[[var_2b343c91c84cfb8d[i]]]();
    }
  }
}

function private function_95853fca0cc9129() {
  if(self.var_b9e0669182add8f3) {
    self.var_b9e0669182add8f3 = 0;
    function_6ff25f485bb578b1(#"charm_pufferfish");
  }

  if(self.var_578f66e52894da77) {
    self.var_578f66e52894da77 = 0;
    function_6ff25f485bb578b1(#"hash_f1c2bd0d24094227");
  }

  if(self.var_c25d0d7274ec3c7d) {
    self.var_c25d0d7274ec3c7d = 0;
    function_6ff25f485bb578b1(#"hash_addba97528ef61ad");
  }

  if(self.var_7ecb3e5a288bc03c) {
    self.var_7ecb3e5a288bc03c = 0;
    function_6ff25f485bb578b1(#"hash_c537969580b28e6c");
  }
}

function function_dc47b8489d21c714(weapon) {
  if(!weapon.var_d6c5c33b303588a) {
    return;
  }

  var_46f7c904c48812e7 = weapon.var_d6c5c33b303588a.charmref;

  if(!var_46f7c904c48812e7) {
    return;
  }

  var_8b33a9964906654e = ["cos_sat_327_beckcat", "cos_sat_328_puffer", "cos_sat_330_puppet", "cos_sat_329_ninjakite"];

  foreach(charm in var_8b33a9964906654e) {
    if(var_46f7c904c48812e7 == charm) {
      return charm;
    }
  }
}

function private function_56d312e57367fc18(var_235792a42844cf1b) {
  switch (var_235792a42844cf1b) {
    case #"hash_ef2391c11e2525ec":
      function_60119bae018cc872();
      break;
    case #"hash_a8d20d75590e110c":
      function_cad3c2af0b7bada8();
      break;
    case #"hash_2f92638adeb1a725":
      function_31b9cc051d4081ea();
      break;
    case #"hash_14e66cd027d27104":
      function_d5512f520456ee5a();
      break;
  }
}

function private function_102bef7562480a9d(params) {
  player = params.player;
  weapon = params.objweapon;

  if(!player || !weapon) {
    return;
  }

  var_235792a42844cf1b = function_dc47b8489d21c714(weapon);

  if(var_235792a42844cf1b) {
    player function_56d312e57367fc18(var_235792a42844cf1b);
  }
}

function private function_7c61d6a51ae79014(params) {
  player = params.player;
  weapon = params.objweapon;

  if(!player || !weapon) {
    return;
  }

  var_235792a42844cf1b = function_dc47b8489d21c714(weapon);

  if(!var_235792a42844cf1b) {
    return;
  }

  foreach(var_f25742aae2576552 in player.primaryinventory) {
    var_4e1ebd748fd5d14e = function_dc47b8489d21c714(var_f25742aae2576552);

    if(var_4e1ebd748fd5d14e == var_235792a42844cf1b) {
      return;
    }
  }

  switch (var_235792a42844cf1b) {
    case #"hash_ef2391c11e2525ec":
      player.var_7ecb3e5a288bc03c = 0;
      function_6ff25f485bb578b1(#"hash_c537969580b28e6c");
      break;
    case #"hash_a8d20d75590e110c":
      player.var_b9e0669182add8f3 = 0;
      function_6ff25f485bb578b1(#"charm_pufferfish");
      break;
    case #"hash_2f92638adeb1a725":
      player.var_c25d0d7274ec3c7d = 0;
      function_6ff25f485bb578b1(#"hash_addba97528ef61ad");
      break;
    case #"hash_14e66cd027d27104":
      player.var_578f66e52894da77 = 0;
      function_6ff25f485bb578b1(#"hash_f1c2bd0d24094227");
      break;
  }
}

function private function_b5fcd3ed165ff384(player, charm) {
  if(!isalive(player)) {
    return;
  }

  weapon = player getcurrentweapon();

  if(!isnullweapon(weapon)) {
    new_weapon = player function_b813a0aba2b74fd7(weapon, charm);

    if(!isnullweapon(new_weapon) && new_weapon != weapon) {
      player function_f1adcf6e411f375b(weapon, new_weapon);
    }
  }

  player function_56d312e57367fc18(charm);
}

function private function_117a9ca9647f8787(params) {
  player = level.players[0];

  if(player) {
    function_b5fcd3ed165ff384(player, "cos_sat_327_beckcat");
  }
}

function private function_1fe555ddab82c1e2(params) {
  player = level.players[0];

  if(player) {
    function_b5fcd3ed165ff384(player, "cos_sat_328_puffer");
  }
}

function private function_c503e2601e2dbfd2(params) {
  player = level.players[0];

  if(player) {
    function_b5fcd3ed165ff384(player, "cos_sat_330_puppet");
  }
}

function private function_cb297ed3daf76986(params) {
  player = level.players[0];

  if(player) {
    function_b5fcd3ed165ff384(player, "cos_sat_329_ninjakite");
  }
}