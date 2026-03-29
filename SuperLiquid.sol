// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";

contract MyToken {
    // 🔹 Informasi token
    string public name = "RizaToken";
    string public symbol = "7NW";
    uint8 public decimals = 1;
    uint256 public totalSupply;

    // 🔹 Mapping untuk menyimpan saldo tiap address
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    // 🔹 Event untuk catat aktivitas di blockchain
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    // 🔹 Constructor: dijalankan saat kontrak dibuat
    constructor(uint256 _initialSupply) {
        totalSupply = _initialSupply * 100 ** uint256(decimals);
        balanceOf[msg.sender] = totalSupply; // Pemilik pertama dapat semua token
    }

    // 🔹 Fungsi transfer token
    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(balanceOf[msg.sender] >= _value, "Saldo tidak cukup");
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    // 🔹 Izinkan orang lain menggunakan token kita
    function approve(address _spender, uint256 _value) public returns (bool success) {
        allowance[msg.sender][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    // 🔹 Transfer atas nama orang lain
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        require(balanceOf[_from] >= _value, "Saldo tidak cukup");
        require(allowance[_from][msg.sender] >= _value, "Tidak diizinkan");
        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;
        allowance[_from][msg.sender] -= _value;
        emit Transfer(_from, _to, _value);
        return true;
    }
}