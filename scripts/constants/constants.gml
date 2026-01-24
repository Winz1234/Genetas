function possible_genotype_for_length(_length){
  static genotypes = [[],["AA","Aa","aa"],["BB","Bb","bb"],["CC","Cc","cc"]]
  if(_length <=1 ) return genotypes[_length];
  var result = []
  var recur = possible_genotype_for_length(_length-1);
  for (var i = 0; i<3; i++) {
    for (var j=0; j<array_length(recur); j++) {
      array_push(result,recur[j] + genotypes[_length][i])
    }
  }
  return result
}