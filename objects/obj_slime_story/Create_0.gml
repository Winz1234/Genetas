body = 0;
eyes = 0;

color = c_white;
enum MODE {
  SELECTION,
  SELECTED
}

gene1 = function() {
  var newStr = "";
  for(var i = 1;i<=string_length(genotype);i+=2) {
    newStr+=string_char_at(genotype,i);
  }
  return newStr
}
gene2 = function() {
  var newStr = "";
  for(var i = 2;i<=string_length(genotype);i+=2) {
    newStr+=string_char_at(genotype,i);
  }
  return newStr
}

geneAmount = function() {
  return string_length(gene1()) 
}