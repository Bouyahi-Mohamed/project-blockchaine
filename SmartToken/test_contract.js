const SmartToken = artifacts.require("SmartToken");

module.exports = async function(callback) {
  try {
    const accounts = await web3.eth.getAccounts();
    const address = accounts[0];
    console.log("Testing with address:", address);

    const instance = await SmartToken.deployed();

    console.log("Depositing 100 tokens...");
    await instance.depositToken(address, 100);

    let balance = await instance.getTokens(address);
    console.log("Balance after deposit:", balance.toString());

    console.log("Withdrawing 40 tokens...");
    await instance.withdrawToken(address, 40);

    let newBalance = await instance.getTokens(address);
    console.log("Balance after withdrawal:", newBalance.toString());

    callback();
  } catch (error) {
    console.error(error);
    callback(error);
  }
};
