/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_775914951e078881.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_1706b3ff95df083d;

function private autoexec __init__system__() {
  system::register(#"ruby_ee_rocket", #"zm_quest", &function_38142600daee17a2, &function_9a8922152d8b4033);
}

function private function_38142600daee17a2() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level._effect["ruby_bst_hit"] = loadfxasset("vfx_t10_levels_zm_quartz_sl_takedown_explo");
  level._effect["ruby_bst_trail"] = loadfxasset("vfx_t10_levels_zm_quartz_sl_fire_burn_trail");
  level._effect["ruby_bst_impact"] = loadfxasset("vfx_sat_wc_libra_mech_mortar_impact");
  zm_quest::register_quest_step(#"ruby_ee_rocket", #"hit_rocket", &function_b586bc739fdd739c, &function_9a3d6926f327282c);
}

function private function_9a8922152d8b4033() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level utility::flag_wait("zm_init_done");
  zm_save::function_1f44a48caae2acbf();
  level callback::add("on_round_start", &function_7671f522b2be4300);
}

function private function_7671f522b2be4300(params) {
  if(params.roundnumber == 15 || getdvarint(@ "hash_ce1eef9ce8fc9e6b", 0)) {
    level thread zm_quest::start_quest(#"ruby_ee_rocket");
    level callback::remove("on_round_start", &function_7671f522b2be4300);
  }
}

function private function_b586bc739fdd739c(b_skipped, var_97787b06ac7d7c0f) {
  if(var_97787b06ac7d7c0f) {
    return;
  }

  level.var_6877527cd881ec30 = getEnt("ruby_ee_rocket", #targetname);
  var_66e289bbd56b5226 = level.var_6877527cd881ec30;
  var_66e289bbd56b5226 show();
  var_66e289bbd56b5226 setCanDamage(1);
  level thread function_8bded534943f8a61(var_66e289bbd56b5226);
  var_66e289bbd56b5226 waittill(#"hash_7563563629108fc4", player);
  var_66e289bbd56b5226 function_66fb4034ff3a293e(player);
}

function private function_9a3d6926f327282c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !var_97787b06ac7d7c0f) {
    getEnt("<dev string:x24>", #targetname) function_66fb4034ff3a293e();
  }
}

function private function_66fb4034ff3a293e(eattacker = level.players[0], vdir = vectorNormalize(vpoint - eattacker.origin), vpoint = self.origin) {
  v_landing = eattacker.origin;
  playfxanydistance(level._effect["ruby_bst_hit"], vpoint);
  eattacker playsoundtoplayer("evt_ee_complete_success_stinger", eattacker);
  self notify(#"ruby_bst_hit");
  self rotatevelocity(vdir * 100, 10, 0.1);
  self moveTo(self.origin + vdir * 200000, 30);
  e_mover = utility::spawn_model("tag_origin", vpoint);
  e_mover forcenetfieldhighlod(1);
  waitframe();
  playFXOnTag(level._effect["ruby_bst_trail"], e_mover, "tag_origin");
  e_mover moveTo(v_landing, 10, 9, 0.1);
  e_mover waittill(#"movedone");
  e_mover delete();
  playFX(level._effect["ruby_bst_impact"], v_landing);
  level thread function_3d65a83fbe6bd54d(v_landing);
  spawnoptions = common_item::function_bc5ff2958b71a708(v_landing + (0, 0, 3), (0, 0, 90));
  common_item::function_61c2c0251e742ffd(%"itemspawnentry:zm_sat_item_weapon_pi_raygun", undefined, spawnoptions);
  thread utility::delete_on_notify("movedone");
}

function private function_3d65a83fbe6bd54d(v_landing) {
  a_ai = getaiarrayinradius(v_landing, 256, level.var_ece703e3d116381c);
  a_ai = utility::get_array_of_closest(v_landing, a_ai);
  var_4b0880417c5579d5 = 0;

  foreach(ai in a_ai) {
    if(!issubstr(ai.subclass, "zombie_base") && !issubstr(ai.subclass, "galileo_drone")) {
      continue;
    }

    if(var_4b0880417c5579d5 < 6) {
      var_27838677a3d781a0 = 5000 + randomintrange(-1000, 1000);
      ai zm_cleanup_manager::function_dd62e2042418b7e5();
      ai kill();
      corpse = ai getcorpseentity();

      if(corpse) {
        vec = vectorNormalize(ai.origin - v_landing);
        vec = (vec[0], vec[1], randomfloatrange(0.75, 1));
        corpse startragdollfromimpact("torso_lower", vec * var_27838677a3d781a0);
        var_4b0880417c5579d5++;
      }

      waitframe();
      continue;
    }

    ai thread zombie_knockdown::function_6fc167d4a3590991(v_landing, var_27838677a3d781a0, 35);
  }
}

function private function_8bded534943f8a61(var_66e289bbd56b5226) {
  var_66e289bbd56b5226 endon(#"ruby_bst_hit");
  level thread function_e8d779121b0c2be2(var_66e289bbd56b5226);
  var_f78511be97bccc3f = utility::getStruct(var_66e289bbd56b5226.target);
  var_1db5941ced941f3a = [var_f78511be97bccc3f.origin];

  if(getdvarint(@ "hash_ce1eef9ce8fc9e6b", 0)) {
    var_1db5941ced941f3a = [];
    var_66e289bbd56b5226.origin = var_f78511be97bccc3f.origin;
  }

  while(var_f78511be97bccc3f.target) {
    var_7b97f011bb3a6659 = utility::getStruct(var_f78511be97bccc3f.target);
    var_f78511be97bccc3f = var_7b97f011bb3a6659;
    var_1db5941ced941f3a[var_1db5941ced941f3a.size] = var_7b97f011bb3a6659.origin;
  }

  var_1db5941ced941f3a[var_1db5941ced941f3a.size] = var_66e289bbd56b5226.origin;

  while(var_66e289bbd56b5226) {
    foreach(v_move in var_1db5941ced941f3a) {
      var_66e289bbd56b5226 moveTo(v_move, 150);
      var_66e289bbd56b5226 rotateby((10800, 0, 0), 150);
      wait 150;
    }
  }
}

function private function_e8d779121b0c2be2(var_66e289bbd56b5226) {
  var_66e289bbd56b5226 endon(#"ruby_bst_hit");

  if(!getdvarint(@ "hash_ce1eef9ce8fc9e6b", 0)) {
    wait 120;
  }

  while(var_66e289bbd56b5226) {
    played_count = 0;

    foreach(player in level.players) {
      if(player.var_cf31ec6a5798e4fc) {
        continue;
      }

      if(player && player playerads() == 1 && player zm_utility::function_9a02825c59859e49(var_66e289bbd56b5226.origin, 50000, 5)) {
        v_start = player utility::function_cb612570614b3();
        v_end = v_start + anglesToForward(player getplayerangles()) * 9999;
        var_1fc124a869ec23ef = trace::ray_trace_passed(v_start, v_end, player);

        if(var_1fc124a869ec23ef) {
          player playsoundtoplayer(#"mus_ruby_rocket", player, var_66e289bbd56b5226);
          player.var_cf31ec6a5798e4fc = 1;
          played_count++;

          if(played_count >= level.players.size) {
            return;
          }
        }
      }
    }

    wait 2;
  }
}