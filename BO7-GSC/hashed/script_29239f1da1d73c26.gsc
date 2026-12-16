/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29239f1da1d73c26.gsc
**********************************************/

#using scripts\autotests\autotests;

#namespace namespace_d5b607c499796e5c;

function function_ccfc360a003ae9ba(c) {
  result = -1;

  switch (c) {
    case 0:
      result = 10;
      break;
    case 1:
      result = 11;
      break;
    case 2:
      result = 12;
      break;
    case 3:
      result = 13;
      break;
  }

  return result;
}

function function_d4c9a01d5e6efaf7(c) {
  result = "no";

  switch (c) {
    case #"hash_31103fbc01bd840c":
      result = "ra";
      break;
    case #"hash_311042bc01bd88c5":
      result = "rb";
      break;
    case #"hash_311041bc01bd8732":
      result = "rc";
      break;
    case #"hash_31103cbc01bd7f53":
      result = "rd";
      break;
    case #"hash_7038dec66d8275be":
      result = "default";
      break;
  }

  return result;
}

function function_6ca8dc78e9ce7b6f(c) {
  result = "no";

  switch (c) {
    case #"hash_31103fbc01bd840c":
      result = "ma";
      break;
    case 0:
      result = "m0";
      break;
    case #"hash_311042bc01bd88c5":
      result = "mb";
      break;
    case #"hash_31100fbc01bd387c":
      result = "m1";
      break;
    default:
      result = "nope";
      break;
  }

  return result;
}

function function_139f67036edb3dcd(c) {
  result = "";

  switch (c) {
    case 0:
    case 1:
      result = "a";
      break;
    case 2:
    case 3:
      result = "b" + (c % 2 ? "c" : "d");
    case 4:
      result += "e";
      break;
    case 5:
    case 6:
    default:
      result = "f";
      break;
  }

  return result;
}

function function_2f391df2706f6309(c) {
  result = "";

  switch (c) {
    case 0:
    case 1:
    case 2:
    case 3:
      result = "a";
      break;
    case 4:
    case 5:
    default:
      result = "b";
      break;
  }

  return result;
}

function function_484a42c63f760434(c) {
  result = -1;

  switch (c) {
    case #"hash_bec7864bdc9acd1b":
    case #"hash_bec7874bdc9aceae":
    case #"hash_bec7884bdc9ad041":
      result = 1;
      break;
  }

  return result;
}

function function_afa42edceca30a14(c) {
  result = "";

  switch (c) {
    default:
      result = "a";
      break;
  }

  return result;
}

function function_a9ea68a0dad96e83(c) {
  result = -1;

  switch (c) {
    case #"hash_bec7874bdc9aceae":
      result = 1;
      break;
  }

  return result;
}

function switch_case() {
  numcases = [2, 1, 4, 3, 0];
  var_fa10058952378406 = [12, 11, -1, 13, 10];

  foreach(index, c in numcases) {
    x = function_ccfc360a003ae9ba(c);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_numCases: " + c, x, var_fa10058952378406[index], "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 176);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  strcases = ["b", "a", "foo", "d", "c"];
  var_eb4b2dcdeedf0e98 = ["rb", "ra", "no", "rd", "rc"];

  foreach(index, c in strcases) {
    x = function_d4c9a01d5e6efaf7(c);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_strCases: " + c, x, var_eb4b2dcdeedf0e98[index], "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 185);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  mixedcases = ["a", 2, 0, "foo", "b", 1];
  var_d4320ae540d67e17 = ["ma", "nope", "m0", "nope", "mb", "nope"];

  foreach(index, c in mixedcases) {
    x = function_6ca8dc78e9ce7b6f(c);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_mixedCases: " + c, x, var_d4320ae540d67e17[index], "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 194);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  skipcases = [0, 1, 2, 3, 4, 5, 6, 7, 8];
  var_936962600ae7dbd4 = ["a", "a", "bde", "bce", "e", "f", "f", "f", "f"];

  foreach(index, c in skipcases) {
    x = function_139f67036edb3dcd(c);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_skipCases: " + c, x, var_936962600ae7dbd4[index], "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 202);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  var_dc5f75ff8b38acfc = [0, 1, 2, 3, 4, 5, 6, 7];
  var_b9cb52cabe8a4ea2 = ["a", "a", "a", "a", "b", "b", "b", "b"];

  foreach(index, c in var_dc5f75ff8b38acfc) {
    x = function_2f391df2706f6309(c);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_combineCases: " + c, x, var_b9cb52cabe8a4ea2[index], "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 210);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  var_dc5f75ff8b38acfc = ["foo_a", "foo_b", "foo_c", "foo_d"];
  var_b9cb52cabe8a4ea2 = [1, 1, 1, -1];

  foreach(index, c in var_dc5f75ff8b38acfc) {
    x = function_484a42c63f760434(c);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_combineCasesStr: " + c, x, var_b9cb52cabe8a4ea2[index], "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 218);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  singlecases = [0, 1, 2, 3];
  var_da4dc17df1790773 = ["a", "", "", ""];

  foreach(index, c in singlecases) {
    x = function_afa42edceca30a14(c);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_singleCases: " + c, x, var_da4dc17df1790773[index], "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 226);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  singlecases = ["foo_a", "foo_b", "foo_c", "foo_d"];
  var_da4dc17df1790773 = [-1, 1, -1, -1];

  foreach(index, c in singlecases) {
    x = function_a9ea68a0dad96e83(c);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_singleCasesStr: " + c, x, var_da4dc17df1790773[index], "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 234);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function switch_nest() {
  numcases = [0, 0, 0, 1, 0, 2, 1, 0, 1, 1, 1, 2];
  var_28c0a1ffd0184d4f = ["0 0", "0 1", "0 2", "1 0", "1 1", "1 2"];
  i = 0;

  while(i < numcases.size) {
    c0 = numcases[i];
    c1 = numcases[i + 1];
    x = function_acbc4c935ef944d5(c0, c1);
    index = int(floor(i / 2));
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_nest: " + i, var_28c0a1ffd0184d4f[index], x, "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 251);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    i += 2;
  }
}

function function_acbc4c935ef944d5(c0, c1) {
  result = undefined;

  switch (c0) {
    case 0:
      switch (c1) {
        case 0:
          result = "0 0";
          break;
        case 1:
          result = "0 1";
          break;
        case 2:
          result = "0 2";
          break;
      }

      break;
    case 1:
      switch (c1) {
        case 0:
          result = "1 0";
          break;
        case 1:
          result = "1 1";
          break;
        case 2:
          result = "1 2";
          break;
      }

      break;
    default:
      result = "nest bad";
      break;
  }

  return result;
}

function switch_loop() {
  var_87829435c7e9574a = ["03", "1", "2", "3", "4", "5", "6", "7", "8", "9"];

  for(i = 0; i < 10; i++) {
    x = function_7c4e9d80aa548e35(i);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_loop: " + i, var_87829435c7e9574a[i], x, "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 307);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function function_7c4e9d80aa548e35(i) {
  result = string(i);

  switch (i) {
    case 0:
      for(j = 0; j < 5; j++) {
        if(j > 2) {
          break;
        }
      }

      result += j;
      break;
    default:
      break;
  }

  return result;
}

function function_4b51986f1b84c059() {
  var_87829435c7e9574a = ["0ab3", "1b3", "d", "e", "4", "5", "6", "7", "8", "9"];

  for(i = 0; i < 10; i++) {
    x = function_f710160ac2419505(i);
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("switch_returnSwitch: " + i, var_87829435c7e9574a[i], x, "scripts/autotests/gscunittest/test_gscunittest_switch.gsc", 340);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function function_f710160ac2419505(i) {
  result = string(i);

  switch (i) {
    case 0:
      result += "a";
    case 1:
      result += "b";

      for(j = 0; j < 5; j++) {
        if(j > 2) {
          return (result + j);
        }
      }

      result += "c";
      break;
    case 2:
      return "d";
    case 3:
      if(result != "") {
        return "e";
      }
    default:
      break;
  }

  return result;
}

function main() {
  switch_case();
  switch_nest();
  switch_loop();
  function_4b51986f1b84c059();
}