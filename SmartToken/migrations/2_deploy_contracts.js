const SmartToken = artifacts.require("SmartToken"); 
 
module.exports = function(deployer) { 
  deployer.deploy(SmartToken); 
};
