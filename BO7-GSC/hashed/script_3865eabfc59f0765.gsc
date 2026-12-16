/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3865eabfc59f0765.gsc
**********************************************/

#using script_16555c1140262e45;
#using scripts\mp\interaction.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_98d7cf583afd0f05;

function function_21ae62668d5518e() {
  callback::add(#"player_death", &function_d04f99b55a2756e);
  callback::add(#"player_laststand", &function_9788e8f60433a9dc);
}

function function_d88a4895de88fa18() {
  if(isalive(self) && !self.var_6cdd505d724efb03) {
    self.pet_interact = interaction::register_interact(self.origin, 26, &function_753dceddb8453544);
    self.pet_interact interaction::function_316e9b54139e4683(&function_9dc999749317f42e);
    self.pet_interact linkTo(self, "tag_origin", (42, 0, 45), (0, 0, 0));
    self.pet_interact.var_5a1a15178b1060b3 = "dawg";
    self.pet_interact.var_69c82d94dce882a5 = 1;
    thread utility::delete_on_death(self.pet_interact);
    self.var_6cdd505d724efb03 = 1;
    self.pet_interact.dawg = self;
  }
}

function function_c9779b57c42e7d09() {
  self.var_6dab35a4bddd36f = undefined;

  if(isDefined(self.var_b2fbf26cdf9b39d8)) {
    self.var_b2fbf26cdf9b39d8 delete();
  }

  if(isDefined(self.pet_interact)) {
    self.var_6cdd505d724efb03 = 0;
    self.pet_interact delete();
  }
}

function private function_753dceddb8453544(player) {
  if(!function_aea2c8207ce235cd(player)) {
    return;
  }

  self.dawg function_786bb6aa1b76c7ee("petting", 1);
  player thread function_3b4023a072e16fff(self.dawg, self);
}

function function_3b4023a072e16fff(dawg, interact) {
  level endon(#"game_ended");
  self setstance("stand", 1, 1, 1);
  interact disableplayeruseforallplayers();
  dawg.var_6dab35a4bddd36f = 1;
  level notify(#"hash_746b4da870ff0dda");
  var_6c61d6f6ea7c3e11 = utility::spawn_model("tag_origin", dawg.origin, (0, 0, 0));
  var_6c61d6f6ea7c3e11 linkTo(dawg, "tag_origin", (51, 0, -1), (0, 180, 0));
  dawg.var_b2fbf26cdf9b39d8 = var_6c61d6f6ea7c3e11;

  if(isPlayer(self)) {
    self.var_5d4535f6b04fb141 = 1;
    self playerlinktoblend(var_6c61d6f6ea7c3e11, "tag_origin", 0.1, 0.1, 0.05);
  }

  if(dawg.turret) {
    dawg.turret.var_e2110bc672e50237 = dawg.turret getturretconvergencetime(0);
    dawg.turret setturretconvergencetime(700, 0);
    dawg.turret dawg_turret::function_d226628e33964c39();
  }

  wait 0.65;

  if(isalive(dawg)) {
    dawg thread asm::function_7256f5ba459c840b("pet_mode_in");
    dawg thread function_68ec6b184860458d(3);
  }

  time = 3;

  if(isPlayer(self)) {
    self freezecontrols(1);
    time = self playviewmodelanim("sat_con_van_pet_vm", 1);
    time *= 0.001;
    self playanimscriptsceneevent("scripted_scene", "sat_zm_con_dog_pet");
  }

  var_6c61d6f6ea7c3e11 utility::delaycall(0.05, &unlink);
  dawg utility::waittill_notify_or_timeout("death", time);

  if(isPlayer(self)) {
    function_258a9822f079c48a();
  }

  if(isDefined(interact)) {
    interact enableplayeruseforallplayers();
  }

  if(isDefined(var_6c61d6f6ea7c3e11)) {
    var_6c61d6f6ea7c3e11 delete();
  }

  if(isDefined(dawg)) {
    dawg.var_6dab35a4bddd36f = undefined;
    dawg notify(#"petting_finished");
  }

  if(dawg.turret) {
    dawg.turret setturretconvergencetime(dawg.turret.var_e2110bc672e50237, 0);
    dawg.turret.var_e2110bc672e50237 = undefined;
    dawg.turret dawg_turret::function_609516267ed6c6b3();
    dawg.turret dawg_turret::function_1943eb45c441101d();
  }
}

function function_68ec6b184860458d(time) {
  self endon(#"death");
  wait 2.3;
  self function_786bb6aa1b76c7ee("petting", 0);
}

function private function_9dc999749317f42e(usable, player) {
  if(isDefined(player) && isDefined(usable)) {
    if(!usable function_aea2c8207ce235cd(player)) {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
    }

    return {
      #var_26bbd300351fde34: 0, #string: &"ai/dawg_pet_hint", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function private function_aea2c8207ce235cd(player) {
  if(!isPlayer(player)) {
    return false;
  }

  if(!player isstanceallowed("stand")) {
    return false;
  }

  if(player.var_6b5c16c263b6b7ac) {
    return false;
  }

  movementdir = vectorNormalize(player getvelocity());
  playerismoving = movementdir != (0, 0, 0);

  if(playerismoving) {
    return false;
  }

  if(isDefined(player.origin) && isDefined(self.dawg.origin)) {
    var_35c0fcf84b31d8e6 = abs(player.origin[2] - self.dawg.origin[2]);

    if(var_35c0fcf84b31d8e6 > 6) {
      return false;
    }
  }

  if(!player isonground()) {
    return false;
  }

  if(!isalive(self.dawg)) {
    return false;
  }

  if(self.dawg.var_6dab35a4bddd36f) {
    return false;
  }

  if(player.inlaststand) {
    return false;
  }

  player_forward = anglesToForward(player.angles);
  var_fe1f45c6cf461856 = anglesToForward(self.dawg.angles);
  dot = vectordot(player_forward, var_fe1f45c6cf461856);

  if(dot > 0) {
    return false;
  } else if(abs(dot) < 0.8) {
    return false;
  }

  if(player function_12e74dd5cd0bf7fb(self.dawg)) {
    return false;
  }

  if(player isreloading() || player isgestureplaying() || player isviewmodelanimplaying() || !isnullweapon(player.highpriorityweapon)) {
    return false;
  }

  var_9ea614d948b6ac1e = self.dawg.origin;
  ground_pos = getgroundposition(var_9ea614d948b6ac1e, 15);
  return true;
}

function private function_12e74dd5cd0bf7fb(dog) {
  var_7259e1e041d483a0 = vectorNormalize(dog.origin - self.origin);
  nearbyai = getplayersandaiarrayinradius(dog.origin, 100);

  foreach(ent in nearbyai) {
    if(ent == self || ent == dog) {
      continue;
    }

    dot = vectordot(vectorNormalize(ent.origin - self.origin), var_7259e1e041d483a0);

    if(isPlayer(ent) && dot > 0.5) {
      if(!ent.var_a2356d4b9a785bfc) {
        return true;
      }

      continue;
    }

    if(isagent(ent) && dot > 0.5) {
      if(ent.var_6dab35a4bddd36f) {
        return true;
      }
    }
  }

  forward = vectorNormalize(anglesToForward(self.angles));
  forward *= 32;
  backward = forward * -1;
  var_82f0fb6dc1c89261 = self getcentroid();
  var_6cf2c9a861d67476 = var_82f0fb6dc1c89261 + backward;
  var_7569a94c218cf5fc = var_82f0fb6dc1c89261 + forward;
  ignore_ents = [1: dog, 0: self];
  contents = trace::create_contents(0, 1, 1, 0, 0, 0, 1, 0, 0, 0);
  var_21ed40f0a175f66f = trace::sphere_trace_passed(var_82f0fb6dc1c89261, var_6cf2c9a861d67476, 32, ignore_ents, contents);
  var_d1b4ef6760959351 = trace::sphere_trace_passed(var_82f0fb6dc1c89261, var_7569a94c218cf5fc, 32, ignore_ents, contents);

  if(!var_21ed40f0a175f66f || !var_d1b4ef6760959351) {
    return true;
  }

  return false;
}

function function_258a9822f079c48a() {
  self.var_5d4535f6b04fb141 = undefined;
  self freezecontrols(0);
  self unlink();
}

function function_d04f99b55a2756e(sparams) {
  if(self.var_5d4535f6b04fb141) {
    function_258a9822f079c48a();
  }
}

function function_9788e8f60433a9dc(sparams) {
  if(self.var_5d4535f6b04fb141) {
    function_258a9822f079c48a();
  }
}