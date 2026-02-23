// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IQuest {
    function startQuest(uint256 questId) external;
    function completeQuest(uint256 questId) external;
    function getReward(uint256 questId) external view returns (uint256);
}

contract QuestManager is IQuest {
    struct Player {
        uint256 level;
        uint256 experience;
        mapping(uint256 => bool) activeQuests;
        mapping(uint256 => bool) completedQuests;
    }

    mapping(address => Player) public players;
    mapping(uint256 => uint256) public questRewards; 

    event QuestStarted(address indexed player, uint256 questId);
    event QuestCompleted(address indexed player, uint256 questId, uint256 reward);

    constructor() {
        questRewards[1] = 100;
        questRewards[2] = 250;
    }

    function startQuest(uint256 questId) external override {
        require(!players[msg.sender].completedQuests[questId], "Quest already done");
        players[msg.sender].activeQuests[questId] = true;
        emit QuestStarted(msg.sender, questId);
    }

    function completeQuest(uint256 questId) external override {
        require(players[msg.sender].activeQuests[questId], "Quest not active");
        
        players[msg.sender].activeQuests[questId] = false;
        players[msg.sender].completedQuests[questId] = true;
        
        players[msg.sender].level += 1;
        
        uint256 reward = getReward(questId);
        emit QuestCompleted(msg.sender, questId, reward);
    }

    function getReward(uint256 questId) public view override returns (uint256) {
        return questRewards[questId];
    }
}