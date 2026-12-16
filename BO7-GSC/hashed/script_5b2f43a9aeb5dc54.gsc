/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5b2f43a9aeb5dc54.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\currency.gsc;
#using script_762e73cd6088bff;
#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_11945d24c38c1bdf;

function private autoexec __init__system__() {
  system::register("specialty_death_perception", undefined, &__init__, undefined);
}

function autoexec preinit() {
  level callback::add(#"register_perk", &function_925213f093801fc5);
}

function __init__() {
  level thread function_89aff21808188e2();
}

function function_925213f093801fc5(params) {
  bundle = level.perkbundles["specialty_death_perception"];

  if(!bundle) {
    return;
  }

  if(isfunction(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_death_perception", &function_f6be7c5d8913bdb1, &function_66f94ad916791fe3);
  }
}

function function_89aff21808188e2() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_death_perception" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_deadshot");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_deadshot");
  var_7c0c0569bf2695fb = var_fcb7626c79b3c98f ?? 2000;
  level thread zombie_perks::function_a01321e09bcca843("specialty_death_perception", str_currency, var_7c0c0569bf2695fb, &function_f6be7c5d8913bdb1, &function_66f94ad916791fe3, 1, 1);
  level utility::flag_set("specialty_death_perception" + "init_complete");
}

function function_f6be7c5d8913bdb1() {
  self notify(#"hash_66721d06dcdeeb27");

  if(utility::issharedfuncdefined(#"hash_ff8677d0e6b8c85", #"hash_9fcdaee78a18dda")) {
    self[[utility::getsharedfunc(#"hash_ff8677d0e6b8c85", #"hash_9fcdaee78a18dda")]]();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deathperception_birds_eye_view")) {
    self.radarmode = "fast_radar";
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deathperception_hidden_gems")) {
    perk::giveperk("specialty_death_perception_augment");
  }

  thread function_bfcd6cf303c762a1();
}

function function_bfcd6cf303c762a1() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_66721d06dcdeeb27");
  var_7053bf4ffd16c29 = [];
  bundle = level.perkbundles["specialty_death_perception"];
  radius = bundle.var_c416715b16caa3b7 ?? 600;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deathperception_further_insight")) {
    var_215bef28ed0c456b = level.zombie_augments[#"deathperception_further_insight"].var_56eb99c274834acd ?? 200;
    radius += var_215bef28ed0c456b;
  }

  self.deathperceptionradius = radius;
  self.var_60c164c3064d05b4 = var_7053bf4ffd16c29;
  var_7331523567b1cfe1 = 0;

  while(true) {
    var_47f15ce9338eef10 = self function_5e625c7b14d50b01();
    var_d226408b94784d5d = isDefined(var_47f15ce9338eef10) ? var_47f15ce9338eef10.origin : self.origin;
    var_6c9784096770989b = getaiarrayinradius(var_d226408b94784d5d, radius);

    foreach(ai in var_7053bf4ffd16c29) {
      if(!isDefined(ai) || arraycontains(var_6c9784096770989b, ai)) {
        if(!self.var_3d090afcb6aae884) {
          continue;
        }
      }

      ai hudoutlinedisableforclient(self);
      var_7053bf4ffd16c29 = arrayremove(var_7053bf4ffd16c29, ai);
      self.var_60c164c3064d05b4 = var_7053bf4ffd16c29;

      if(isDefined(ai) && self issplitscreenplayer()) {
        function_a41238e85ab4cfba(ai);
      }
    }

    var_7053bf4ffd16c29 = function_5713d46873b29625(var_7053bf4ffd16c29);
    self.var_60c164c3064d05b4 = var_7053bf4ffd16c29;

    if(self.visibilitymode.enablevalue) {
      if(!var_7331523567b1cfe1) {
        self.var_2edff02632a566d3 = 1;
        var_7331523567b1cfe1 = 1;
      }
    } else {
      if(self getcamerathirdperson()) {
        player_view = self getcamerathirdpersonorigin();
      } else {
        player_view = self getvieworigin();
      }

      foreach(ai in var_6c9784096770989b) {
        if(ai.team == self.team || ai.team == "neutral" || ai.aicategory == "boss" && !ai.var_25f933db0db285ad || self.var_3d090afcb6aae884) {
          ai hudoutlinedisableforclient(self);

          if(arraycontains(var_7053bf4ffd16c29, ai)) {
            var_7053bf4ffd16c29 = arrayremove(var_7053bf4ffd16c29, ai);
            self.var_60c164c3064d05b4 = var_7053bf4ffd16c29;
          }

          continue;
        }

        if(ai utility::ent_flag("spawn_animating") || self getclientomnvar("ui_hide_hud") == 1) {
          ai hudoutlinedisableforclient(self);

          if(arraycontains(var_7053bf4ffd16c29, ai)) {
            var_7053bf4ffd16c29 = arrayremove(var_7053bf4ffd16c29, ai);
            self.var_60c164c3064d05b4 = var_7053bf4ffd16c29;
          }

          continue;
        }

        if(isDefined(ai) && !ai.var_bfbdd882fff3fed0 && !self.var_3d090afcb6aae884) {
          var_49974990b105362e = "death_perception";

          if(outline::outlineoccluded(player_view, ai getcentroid())) {
            var_49974990b105362e += "_smoke";
          }

          ai hudoutlineenableforclients([self], var_49974990b105362e);
          ai.var_bc1f5f363dd17c7 = var_49974990b105362e;

          if(!arraycontains(var_7053bf4ffd16c29, ai)) {
            var_7053bf4ffd16c29[var_7053bf4ffd16c29.size] = ai;
            self.var_60c164c3064d05b4 = var_7053bf4ffd16c29;
          }
        }
      }

      var_7331523567b1cfe1 = 0;
    }

    waitframe();
  }
}

function private function_a41238e85ab4cfba(ai) {
  foreach(partner in level.players) {
    if(partner == self || !partner issplitscreenplayer()) {
      continue;
    }

    if(!isDefined(partner.var_60c164c3064d05b4) || !arraycontains(partner.var_60c164c3064d05b4, ai)) {
      continue;
    }

    ai hudoutlineenableforclients([partner], ai.var_bc1f5f363dd17c7 ?? "death_perception");
  }
}

function private function_fa6d884f582ae6b8(item) {
  foreach(partner in level.players) {
    if(partner == self || !partner issplitscreenplayer()) {
      continue;
    }

    if(!isDefined(partner.var_9033c53a0f1aa23f) || !arraycontains(partner.var_9033c53a0f1aa23f, item)) {
      continue;
    }

    item hudoutlineenableforclients([partner], "outline_nodepth_white");
  }
}

function function_2490f0bbb35d0116() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_66721d06dcdeeb27");
  var_ecfe00bc6e98152e = [];
  bundle = level.perkbundles["specialty_death_perception"];
  radius = bundle.var_c416715b16caa3b7 ?? 600;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deathperception_further_insight")) {
    var_215bef28ed0c456b = level.zombie_augments[#"deathperception_further_insight"].var_56eb99c274834acd ?? 200;
    radius += var_215bef28ed0c456b;
  }

  while(true) {
    var_47f15ce9338eef10 = self function_5e625c7b14d50b01();

    if(isDefined(var_47f15ce9338eef10)) {
      var_cd05277a8721a440 = getentarrayinradius(undefined, undefined, var_47f15ce9338eef10.origin, radius);
    } else {
      var_cd05277a8721a440 = getentarrayinradius(undefined, undefined, self.origin, radius);
    }

    foreach(item in var_ecfe00bc6e98152e) {
      if(!item function_fa3b6d48f5ffd70c()) {
        continue;
      }

      if(arraycontains(var_cd05277a8721a440, item)) {
        continue;
      }

      item hudoutlinedisableforclient(self);
      var_ecfe00bc6e98152e = arrayremove(var_ecfe00bc6e98152e, item);
      self.var_9033c53a0f1aa23f = var_ecfe00bc6e98152e;

      if(isDefined(item) && self issplitscreenplayer()) {
        function_fa6d884f582ae6b8(item);
      }
    }

    var_ecfe00bc6e98152e = function_5713d46873b29625(var_ecfe00bc6e98152e);
    self.var_9033c53a0f1aa23f = var_ecfe00bc6e98152e;

    foreach(item in var_cd05277a8721a440) {
      if(!item function_fa3b6d48f5ffd70c()) {
        continue;
      }

      if(arraycontains(var_ecfe00bc6e98152e, item)) {
        continue;
      }

      item hudoutlineenableforclients([self], "outline_nodepth_white");
      var_ecfe00bc6e98152e[var_ecfe00bc6e98152e.size] = item;
      self.var_9033c53a0f1aa23f = var_ecfe00bc6e98152e;
    }

    waitframe();
  }
}

function function_fa3b6d48f5ffd70c() {
  return isDefined(self) && utility::ent_flag("perk_death_perception_fx");
}

function function_66f94ad916791fe3(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  self notify(#"hash_66721d06dcdeeb27");
  self.deathperceptionradius = undefined;
  self.var_60c164c3064d05b4 = undefined;
  bundle = level.perkbundles["specialty_death_perception"];
  radius = bundle.var_c416715b16caa3b7 ?? 600;

  if(isDefined(self.perks["specialty_death_perception_augment"])) {
    perk::removeperk("specialty_death_perception_augment");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deathperception_further_insight")) {
    var_215bef28ed0c456b = level.zombie_augments[#"deathperception_further_insight"].var_56eb99c274834acd ?? 200;
    radius += var_215bef28ed0c456b;
  }

  radius *= 1.5;
  var_6c9784096770989b = getaiarrayinradius(self.origin, radius);
  self.radarmode = "normal_radar";

  if(!self.visibilitymode.enablevalue) {
    foreach(ai in var_6c9784096770989b) {
      if(!isDefined(ai)) {
        continue;
      }

      ai hudoutlinedisableforclient(self);
    }

    var_cd05277a8721a440 = getentarrayinradius(undefined, undefined, self.origin, radius);

    foreach(item in var_cd05277a8721a440) {
      if(!item function_fa3b6d48f5ffd70c()) {
        continue;
      }

      item hudoutlinedisableforclient(self);
    }

    return;
  }

  if(self.visibilitymode.enablevalue) {
    self.var_2edff02632a566d3 = 1;
  }
}