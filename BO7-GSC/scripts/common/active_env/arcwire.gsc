/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\active_env\arcwire.gsc
*************************************************/

#using scripts\common\scriptable;
#using scripts\common\utility;

#namespace arcwire;

function init_arcwire() {
  utility::flag_wait("scriptables_ready");
  scriptable::scriptable_addusedcallbackbypart("arcwire_transmitter", &arcwire_transmitter_activate);
  scriptable::scriptable_addnotifycallback("transmitter_damaged", &function_fb950ab48ffdecc9);
  var_ce5ba7916c9dfde7 = getentitylessscriptablearray("arcwire_transmitter", #script_noteworthy);

  foreach(scr_transmitter in var_ce5ba7916c9dfde7) {
    if(scr_transmitter.script_parameters == "singleton") {
      scr_transmitter.var_9524f5b5ce55caac = [];

      foreach(other in var_ce5ba7916c9dfde7) {
        if(scr_transmitter == other) {
          continue;
        }

        if(scr_transmitter.target == other.target && isDefined(other.script_parameters) && other.script_parameters == "singleton") {
          scr_transmitter.var_9524f5b5ce55caac[scr_transmitter.var_9524f5b5ce55caac.size] = other;
        }
      }
    }
  }

  var_5af9b7b7729fb2df = getentitylessscriptablearray("arcwire_receiver", #script_noteworthy);

  foreach(scr_receiver in var_5af9b7b7729fb2df) {
    if(scr_receiver getscriptableparthasstate("arcwire_receiver", "reset")) {
      scr_receiver.archetype = "toggle";
    } else if(scr_receiver getscriptableparthasstate("arcwire_receiver", "auto-reset")) {
      scr_receiver.archetype = "double-action";
    } else {
      scr_receiver.archetype = "do-once";
    }

    scr_receiver scriptable::scriptable_addnotifycallback("standby", &standby_notify);
    scr_receiver thread arcwire_receiver_listen();
  }
}

function private standby_notify(e_instance, str_part, str_state, e_player, var_a0da730933ebe81a, var_6b931c745ae749b7) {
  scr_receiver = e_instance;
  scr_receiver notify(#"standby");
}

function private arcwire_transmitter_activate(e_instance, str_part, str_state, e_player, var_a0da730933ebe81a, var_6b931c745ae749b7) {
  scr_transmitter = e_instance;

  if(!isDefined(scr_transmitter.target)) {
    return;
  }

  var_5af9b7b7729fb2df = getentitylessscriptablearray(scr_transmitter.target, #targetname);

  foreach(scr_receiver in var_5af9b7b7729fb2df) {
    scr_receiver notify(#"activate", scr_transmitter, e_player);
  }

  var_4dcdb89cbfda1a62 = getEntArray(scr_transmitter.target, #targetname);

  foreach(var_b6f78e772da5160d in var_4dcdb89cbfda1a62) {
    var_b6f78e772da5160d notify(#"activate", scr_transmitter, e_player);
  }
}

function private function_fb950ab48ffdecc9(e_instance, var_fbe21110104b5926, var_acc7ae5f813fa77e, var_533710b0b76c405a) {
  scr_transmitter = e_instance;

  if(!isDefined(scr_transmitter.target)) {
    return;
  }

  var_5af9b7b7729fb2df = getentitylessscriptablearray(scr_transmitter.target, #targetname);

  foreach(scr_receiver in var_5af9b7b7729fb2df) {
    scr_receiver notify(#"activate", scr_transmitter, var_533710b0b76c405a);
  }

  var_4dcdb89cbfda1a62 = getEntArray(scr_transmitter.target, #targetname);

  foreach(var_b6f78e772da5160d in var_4dcdb89cbfda1a62) {
    var_b6f78e772da5160d notify(#"activate", scr_transmitter, var_533710b0b76c405a);
  }
}

function private arcwire_receiver_listen() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"activate", scr_transmitter, e_user);

    if(isDefined(self.var_6332ff0696aef6e) && self[[self.var_6332ff0696aef6e]]()) {
      if(scr_transmitter getscriptablepartstate("arcwire_transmitter") != "blocked") {
        scr_transmitter setscriptablepartstate("arcwire_transmitter", "blocked");
      }

      continue;
    }

    thread arcwire_receiver_activate(scr_transmitter);
  }
}

function private arcwire_receiver_activate(scr_transmitter, e_user) {
  level endon(#"game_ended");
  self endon(#"death");
  var_26d93423a6e37631 = self getscriptablepartstate("arcwire_receiver");

  if(isDefined(self.var_e516158d7664e8fc)) {
    self thread[[self.var_e516158d7664e8fc]](e_user);
  }

  if(self.archetype == "toggle") {
    var_a4e59b48c50a4432 = var_26d93423a6e37631 == "standby" || var_26d93423a6e37631 == "reset" ? "set" : "reset";
  } else {
    var_a4e59b48c50a4432 = "set";
  }

  if(isDefined(scr_transmitter)) {
    scr_transmitter setscriptablepartstate("arcwire_transmitter", "activate");

    if(isDefined(scr_transmitter.var_9524f5b5ce55caac)) {
      foreach(scriptable in scr_transmitter.var_9524f5b5ce55caac) {
        scriptable setscriptablepartstate("arcwire_transmitter", "activate");
      }
    }
  }

  if(isDefined(self.delay_min)) {
    delay = self.delay_min;

    if(isDefined(self.delay_max)) {
      delay = randomfloatrange(self.delay_min, self.delay_max);
    }

    wait delay;
  }

  self setscriptablepartstate("arcwire_receiver", var_a4e59b48c50a4432);
  self waittill(#"standby");

  if(self.archetype != "do-once") {
    if(isDefined(scr_transmitter)) {
      if(isDefined(scr_transmitter.var_b53261e80c263351)) {
        wait scr_transmitter.var_b53261e80c263351;
      }

      scr_transmitter setscriptablepartstate("arcwire_transmitter", "standby");

      if(isDefined(scr_transmitter.var_9524f5b5ce55caac)) {
        foreach(scriptable in scr_transmitter.var_9524f5b5ce55caac) {
          scriptable setscriptablepartstate("arcwire_transmitter", "standby");
        }
      }
    }
  }
}