/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc
******************************************************************/

#using scripts\common\utility;

#namespace zombie_vox;

function function_ab265471e60fa655() {
  self.var_b2ad1e9d78432fca = &function_8af3dcaafbf8f895;
}

function function_e7828eef0e4316d6(ai, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  ai endon(#"death");

  if(getdvarint(@ "hash_d01570d79c646246", 0) != 0) {
    return;
  }

  if(!isDefined(ai)) {
    return;
  }

  if(ai.var_99ae508ac039ff18) {
    return;
  }

  if(isDefined(priority) && isDefined(ai.var_a479d0a33d0f561c[priority])) {
    if(gettime() < ai.var_a479d0a33d0f561c[priority]) {
      return;
    }
  }

  if(ai utility::ent_flag("playing_vo") && isDefined(ai.var_f72fc6bc696c30fc) && isDefined(priority)) {
    if(priority < ai.var_f72fc6bc696c30fc || priority == 1) {
      return;
    }

    ai notify(#"hash_5ecce2eb6bdf4968");

    if(ai isscriptable()) {
      ai utility::function_7c10ea82c1e305b8("sound_vo", "off");
    }

    if(priority > ai.var_f72fc6bc696c30fc && !level.var_73cb209b69f024e2) {
      var_41fd1f667b65256d = ai function_60b4e7f5dcc09735();
      ai stopsoundchannel(var_41fd1f667b65256d);
      level thread function_1380856042b5a072();
    }

    waitframe();
  }

  if(soundexists(alias) || isDefined(scriptable_state)) {
    ai.var_f72fc6bc696c30fc = priority;
    ai utility::ent_flag_set("playing_vo");

    if(!isDefined(var_9a3bc44f9b1e1618)) {
      var_9a3bc44f9b1e1618 = 1000;
    }

    time = var_9a3bc44f9b1e1618;

    if(isDefined(scriptable_state)) {
      if(!ai isscriptable()) {
        assert(0, "<dev string:x24>" + ai.agent_type + "<dev string:x42>");
      } else {
        ai utility::function_7c10ea82c1e305b8("sound_vo", scriptable_state);
      }
    } else if(isDefined(soundexists(alias))) {
      ai playsoundonmovingent(alias);
    }

    ai endon(#"hash_5ecce2eb6bdf4968");
    ai utility::ent_flag_clear_delayed("playing_vo", utility::function_6f5d2e1f1ff70482(time));

    if(ai isscriptable()) {
      ai utility::function_7c10ea82c1e305b8("sound_vo", "off");
    }

    ai.var_f72fc6bc696c30fc = 0;
    return;
  }

  println("<dev string:x55>" + alias);
}

function function_1380856042b5a072() {
  level.var_73cb209b69f024e2 = 1;
  waitframe();
  level.var_73cb209b69f024e2 = 0;
}

function function_60b4e7f5dcc09735() {
  if(self.aicategory == "special" || self.aicategory == "elite" || self.aicategory == "hvt" || self.aicategory == "boss") {
    return "voice_zmb_elite_3d";
  }

  return "voice_zmb_1_3d";
}

function function_bb5be6a2c88bc5f4(time_ms, priority) {
  if(!isDefined(self.var_a479d0a33d0f561c)) {
    self.var_a479d0a33d0f561c = [];
  }

  self.var_a479d0a33d0f561c[priority] = gettime() + time_ms;
}

function function_2373b7dab1283d18() {
  if(!isDefined(self.var_99ae508ac039ff18)) {
    self.var_99ae508ac039ff18 = 0;
  }

  self.var_99ae508ac039ff18 = 1;
}

function function_21120aecc1ba904b() {
  if(!isDefined(self.var_99ae508ac039ff18)) {
    self.var_99ae508ac039ff18 = 0;
  }

  self.var_99ae508ac039ff18 = 0;
}

function function_28083d2f068d5967(notify_string, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  if(!isDefined(level.var_4673fbd4bbc7bd55)) {
    level.var_4673fbd4bbc7bd55 = [];
  }

  if(!isDefined(level.var_4673fbd4bbc7bd55[self.basearchetype])) {
    level.var_4673fbd4bbc7bd55[self.basearchetype] = [];
  }

  state = spawnStruct();
  state.scriptable_state = scriptable_state;
  state.priority = priority;
  state.alias = alias;
  state.var_9a3bc44f9b1e1618 = var_9a3bc44f9b1e1618;
  level.var_4673fbd4bbc7bd55[self.basearchetype][notify_string] = state;
}

function function_3e1f4a0d10aabdeb(var_7d70e93d05da03c, notify_string, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  if(!isDefined(level.var_4673fbd4bbc7bd55)) {
    level.var_4673fbd4bbc7bd55 = [];
  }

  if(!isDefined(level.var_4673fbd4bbc7bd55[self.basearchetype])) {
    level.var_4673fbd4bbc7bd55[self.basearchetype] = [];
  }

  state = spawnStruct();
  state.scriptable_state = scriptable_state;
  state.priority = priority;
  state.alias = alias;
  state.var_9a3bc44f9b1e1618 = var_9a3bc44f9b1e1618;
  level.var_4673fbd4bbc7bd55[self.basearchetype][notify_string + var_7d70e93d05da03c] = state;
}

function private function_8af3dcaafbf8f895(state) {
  function_5ac4bed4a907abf5(state);
}

function function_5ac4bed4a907abf5(event) {
  if(!isDefined(self.basearchetype)) {
    return;
  }

  if(!isDefined(level.var_4673fbd4bbc7bd55[self.basearchetype])) {
    return;
  }

  if(isDefined(self.subclass) && isDefined(level.var_4673fbd4bbc7bd55[self.basearchetype][event + self.subclass])) {
    event += self.subclass;
  }

  var_ef1f0d3ceff86400 = level.var_4673fbd4bbc7bd55[self.basearchetype][event];

  if(!isDefined(var_ef1f0d3ceff86400)) {
    return;
  }

  scriptable_state = var_ef1f0d3ceff86400.scriptable_state;
  alias = var_ef1f0d3ceff86400.alias;
  priority = var_ef1f0d3ceff86400.priority;
  var_9a3bc44f9b1e1618 = var_ef1f0d3ceff86400.var_9a3bc44f9b1e1618;

  if(isDefined(self.var_5c587a870b93bd7b)) {
    level thread[[self.var_5c587a870b93bd7b]](event, self, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
    return;
  }

  level thread function_e7828eef0e4316d6(self, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function function_7d3ef48380693515(var_5c587a870b93bd7b) {
  self.var_5c587a870b93bd7b = var_5c587a870b93bd7b;
}