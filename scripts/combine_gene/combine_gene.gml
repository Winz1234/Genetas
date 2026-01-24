global.geneCache = {}
function recurse(_length, _possibles) {
  if(_length = 1) return array_map(_possibles,function(val) {return val[0]});
  var recur = recurse(_length-1,_possibles)
  var result = []
  for(var i=0;i<4;i++) {
    for(var j=0;j<array_length(recur);j++) {
      array_push(result, recur[j] + _possibles[i][_length-1])  
    }
  }
  return result
}

function calculate_punnet (_parent1, _parent2) {
  var cache_hash = variable_get_hash(_parent1.genotype>_parent2.genotype ? _parent1.genotype+_parent2.genotype : _parent2.genotype+_parent1.genotype)
  if(struct_exists_from_hash(global.geneCache, cache_hash)) {
    return struct_get_from_hash(global.geneCache, cache_hash)
  }
  var g1 = _parent1.gene1(); // father1
  var g2 = _parent1.gene2(); // father2
  var g3 = _parent2.gene1(); // mother1
  var g4 = _parent2.gene2(); // mother2
  var possibleGenes = [
    combine_genes(g1, g3), // upper left
    combine_genes(g2, g3), // upper right
    combine_genes(g1, g4), // lower left
    combine_genes(g2, g4)  // lower right
  ]
  var result = recurse(string_length(g1),possibleGenes)
  struct_set_from_hash(global.geneCache, cache_hash, result)
  return result
}

/// @param {string} _a
/// @param {string} _b
function combine_genes(_a,_b) {
  show_debug_message("combining {0} and {1}", _a, _b)
  if(string_length(_a)!= string_length(_b)) 
  {
    return game_end(1)
  }
  var result = array_create(string_length(_a));
  for (var i=1;i<=string_length(_a);i++) {
    result[i-1]=combine_gene(string_char_at(_a,i),string_char_at(_b,i))
  }
  return result
}

function combine_gene(_a, _b) {
    return _a > _b ? _b + _a : _a + _b;
}