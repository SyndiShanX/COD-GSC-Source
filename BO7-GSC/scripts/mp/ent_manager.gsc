/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ent_manager.gsc
**************************************/

#namespace ent_manager;

function init() {
  level.entbudgetused = 0;
  level.var_6120a4e67fa8822 = 0;
  level.entbudget = getdvarint(@ "hash_3e029cf0de92274b", 200);
  level.budgetedents = [];
  level.var_42353f51a3bffe46 = 1000;

  if(level.entbudget < 10) {
    level.entbudget = 10;
    assertmsg("<dev string:x24>" + 10);
  }

  if(getdvarint(@ "hash_59d5109d6df33a4e", 0)) {
    level thread function_c9c1693194b68697();
  }
}

function private function_c9c1693194b68697() {
  while(true) {
    var_660401f4b666814b = 0;
    keys = getarraykeys(level.budgetedents);

    foreach(key in keys) {
      ent = level.budgetedents[key];
      var_660401f4b666814b += ent.var_1d5418aa1b4de756.entcount ?? 0;
    }

    var_660401f4b666814b += level.var_6120a4e67fa8822;
    assert(level.entbudgetused == var_660401f4b666814b);

    if(level.entbudgetused != var_660401f4b666814b) {
      wait 2;
    }

    waitframe();
  }
}

function registerspawncount(entcount) {
  assert(!isDefined(self.var_1d5418aa1b4de756));
  self.var_1d5418aa1b4de756 = {
    #var_dc241468aee0fac6: 1, #entcount: entcount
  };
  level.entbudgetused += entcount;
  level.var_6120a4e67fa8822 += entcount;
  updatebudget();
}

function deregisterspawn() {
  if(self.var_1d5418aa1b4de756.entcount && !self.var_1d5418aa1b4de756.deregistered) {
    level.entbudgetused -= self.var_1d5418aa1b4de756.entcount;

    if(self.var_1d5418aa1b4de756.var_dc241468aee0fac6) {
      level.var_6120a4e67fa8822 -= self.var_1d5418aa1b4de756.entcount;
    }

    self.var_1d5418aa1b4de756.entcount = undefined;
    self.var_1d5418aa1b4de756.deregistered = 1;

    if(level.entbudgetused < 0) {
      assertmsg("<dev string:x51>");
      level.entbudgetused = 0;
    }

    if(level.var_6120a4e67fa8822 < 0) {
      assertmsg("<dev string:x81>");
      level.var_6120a4e67fa8822 = 0;
    }
  }

  if(self.var_1d5418aa1b4de756.entdeletefunc) {
    var_e4eefe2a464b6eb4 = self.var_1d5418aa1b4de756.var_1c46d16c818077e9;

    if(var_e4eefe2a464b6eb4) {
      level.budgetedents[var_e4eefe2a464b6eb4] = undefined;
    } else {
      assertmsg("<dev string:xb7>");
    }

    self.var_1d5418aa1b4de756.entdeletefunc = undefined;
  }
}

function registerspawn(entcount, entdeletefunc) {
  if(!isDefined(self)) {
    return;
  }

  assert(!isDefined(self.var_1d5418aa1b4de756));
  var_1c46d16c818077e9 = level.var_42353f51a3bffe46;
  self.var_1d5418aa1b4de756 = {
    #var_1c46d16c818077e9: var_1c46d16c818077e9, #entdeletefunc: entdeletefunc, #entcount: entcount
  };
  level.entbudgetused += entcount;
  level.var_42353f51a3bffe46++;
  level.budgetedents[var_1c46d16c818077e9] = self;
  updatebudget();
}

function private updatebudget() {
  profilestart();

  if(level.entbudgetused > level.entbudget) {
    if(function_6b3644165a072576(level.budgetedents)) {
      function_d181115ea926247c(function_f943bef551ff028c(level.budgetedents));
      profilestop();
      return;
    }

    firstkey = getfirstarraykey(level.budgetedents);

    if(firstkey) {
      oldent = level.budgetedents[firstkey];
      var_1d5418aa1b4de756 = oldent.var_1d5418aa1b4de756;

      if(var_1d5418aa1b4de756.entcount && !var_1d5418aa1b4de756.deregistered) {
        var_1d5418aa1b4de756.deregistered = 1;
        level.entbudgetused -= var_1d5418aa1b4de756.entcount;
        var_1d5418aa1b4de756.entcount = undefined;

        if(level.entbudgetused < 0) {
          assertmsg("<dev string:xce>");
          level.entbudgetused = 0;
        }
      }

      if(var_1d5418aa1b4de756.entdeletefunc) {
        oldent[[var_1d5418aa1b4de756.entdeletefunc]]();
        var_1d5418aa1b4de756.entdeletefunc = undefined;
      } else {
        assertmsg("<dev string:xec>");
      }

      level.budgetedents[firstkey] = undefined;
    } else if(level.var_6120a4e67fa8822 > level.entbudget) {
      assertmsg("<dev string:x118>");
    } else {
      assertmsg("<dev string:x17b>");
    }
  }

  profilestop();
}

function private function_d181115ea926247c(var_8756315aa6f920a6) {
  profilestart();
  entbudgetused = 0;

  foreach(ent in var_8756315aa6f920a6) {
    entbudgetused += ent.var_1d5418aa1b4de756.entcount ?? 0;
  }

  level.entbudgetused = entbudgetused;
  level.budgetedents = var_8756315aa6f920a6;
  profilestop();
}

function function_83d7500b56501ebf() {
  if(isDefined(level.budgetedents)) {
    foreach(ent in level.budgetedents) {
      if(isDefined(ent.var_1d5418aa1b4de756.entdeletefunc)) {
        ent[[ent.var_1d5418aa1b4de756.entdeletefunc]]();
      }
    }
  }
}

# /