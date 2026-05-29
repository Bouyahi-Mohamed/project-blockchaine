// SPDX-License-Identifier: MIT 
pragma solidity ^0.8.0; 
 
contract SmartToken { 
    mapping(address => uint256) private tokens; 
 
    event OnValueChanged(address indexed _from, uint256 _value); 
 
    function depositToken(address recipient, uint256 value) public returns (bool) { 
        require(recipient != address(0), "Adresse invalide"); 
        tokens[recipient] += value; 
        emit OnValueChanged(recipient, tokens[recipient]); 
        return true; 
    } 
 
    function withdrawToken(address recipient, uint256 value) public returns (bool) { 
        require(recipient != address(0), "Adresse invalide"); 
        require(tokens[recipient] >= value, "Solde insuffisant"); 
        tokens[recipient] -= value; 
        emit OnValueChanged(recipient, tokens[recipient]); 
        return true; 
    } 
 
    function getTokens(address recipient) public view returns (uint256) { 
        return tokens[recipient]; 
    } 
}
