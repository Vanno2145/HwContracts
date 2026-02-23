// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

library ResourceUtils {
    function calculateUpgradeCost(uint256 basePrice, uint256 currentLevel) internal pure returns (uint256) {
        return basePrice * (currentLevel + 1);
    }

    function applyDiscount(uint256 amount, uint256 playerLevel) internal pure returns (uint256) {
        if (playerLevel >= 10) {
            return (amount * 90) / 100;
        }
        return amount;
    }
}

contract ResourceManager {
    using ResourceUtils for uint256;

    mapping(address => uint256) public gold;
    mapping(address => uint256) public energy;
    mapping(address => uint256) public castleLevel;

    function refillEnergy() external {
        energy[msg.sender] = 100;
    }

    function upgradeCastle(uint256 playerLevel) external {
        uint256 cost = ResourceUtils.calculateUpgradeCost(100, castleLevel[msg.sender]);
        uint256 finalCost = ResourceUtils.applyDiscount(cost, playerLevel);

        require(gold[msg.sender] >= finalCost, "Not enough gold");
        
        gold[msg.sender] -= finalCost;
        castleLevel[msg.sender] += 1;
    }

    function mintGold(uint256 amount) external {
        gold[msg.sender] += amount;
    }
}