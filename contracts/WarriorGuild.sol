// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WarriorGuild {
    struct Warrior {
        string name;
        uint256 power;
        bool isRegistered;
    }

    mapping(address => Warrior) public members;

    function register(string memory _name) public virtual {
        members[msg.sender] = Warrior(_name, 10, true);
    }

    function attack() public view virtual returns (string memory, uint256) {
        return ("Basic Attack", members[msg.sender].power);
    }
}

contract Knight is WarriorGuild {
    function attack() public view override returns (string memory, uint256) {
        return ("Shield Bash", members[msg.sender].power + 5);
    }
}

contract Mage is WarriorGuild {
    function attack() public view override returns (string memory, uint256) {
        return ("Fireball", members[msg.sender].power * 2);
    }
}

contract Assassin is WarriorGuild {
    function attack() public view override returns (string memory, uint256) {
        return ("Backstab", members[msg.sender].power + 20);
    }
}