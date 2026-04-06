pragma solidity ^0.8.0;
contract Voting {
    mapping(address => bool) public hasVoted;
    mapping(address => uint) public userVote;
    mapping(uint => uint) public votes;
   uint public totalCandidates;
    event Voted(address voter, uint candidateId);
    constructor(uint _candidates) {
        require(_candidates > 0, "Must have candidates");
        totalCandidates = _candidates;
    }
    function vote(uint candidateId) public {
        require(!hasVoted[msg.sender], "Already voted");
        require(candidateId < totalCandidates, "Invalid candidate");
        hasVoted[msg.sender] = true;
        userVote[msg.sender] = candidateId;
        votes[candidateId]++;
        emit Voted(msg.sender, candidateId);
    }
    function getVotes(uint candidateId) public view returns (uint) {
        return votes[candidateId];
    }
}