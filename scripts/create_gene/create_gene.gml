function possible_genotype_for_length(_length, _forced_char = []){
  static genotypes = get_static()
  var forced = undefined
  array_foreach(_forced_char, function(val) {
    if(array_contains(genotypes[_length],val)) {
    forced = val;
    }
  }
  )
  if(_length ==1 ) return forced ? forced : genotypes[_length];
  var result = []
  var recur = possible_genotype_for_length(_length-1, _forced_char);
  for (var i = 0; i<(forced ? 1 : 3); i++) {
    for (var j=0; j<array_length(recur); j++) {
      array_push(result,recur[j] + (forced ? forced : genotypes[_length][i]))
    }
  }
  return result
}
function get_static() {
  return [[],
    [ "AA", "Aa", "aa" ], [ "BB", "Bb", "bb" ],
    [ "CC", "Cc", "cc" ], [ "DD", "Dd", "dd" ],
    [ "EE", "Ee", "ee" ], [ "FF", "Ff", "ff" ],
    [ "GG", "Gg", "gg" ], [ "HH", "Hh", "hh" ],
    [ "II", "Ii", "ii" ], [ "JJ", "Jj", "jj" ],
    [ "KK", "Kk", "kk" ], [ "LL", "Ll", "ll" ],
    [ "MM", "Mm", "mm" ], [ "NN", "Nn", "nn" ],
    [ "OO", "Oo", "oo" ], [ "PP", "Pp", "pp" ],
    [ "QQ", "Qq", "qq" ], [ "RR", "Rr", "rr" ],
    [ "SS", "Ss", "ss" ], [ "TT", "Tt", "tt" ],
    [ "UU", "Uu", "uu" ], [ "VV", "Vv", "vv" ],
    [ "WW", "Ww", "ww" ], [ "XX", "Xx", "xx" ],
    [ "YY", "Yy", "yy" ], [ "ZZ", "Zz", "zz" ]
  ]
}

