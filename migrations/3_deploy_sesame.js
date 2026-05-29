const Sesame = artifacts.require("Sesame");

module.exports = function(deployer) {
  deployer.deploy(Sesame);
};
