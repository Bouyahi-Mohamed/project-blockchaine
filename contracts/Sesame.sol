// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Sesame {
    struct Dataset {
        string name;
        string description;
        address creator;
        uint256 totalVotes;
        uint256 sumRatings;
    }

    Dataset[] public datasets;
    mapping(address => uint256) public tokenBalances;
    // Mapping: datasetId => userAddress => hasVoted
    mapping(uint256 => mapping(address => bool)) public hasVoted;
    
    event DatasetAdded(uint256 id, string name, address indexed creator);
    event Voted(uint256 datasetId, uint256 rating, address indexed voter);
    event TokensAwarded(address indexed user, uint256 amount);

    // Ajouter un nouveau dataset
    function addDataset(string memory _name, string memory _description) public {
        datasets.push(Dataset({
            name: _name,
            description: _description,
            creator: msg.sender,
            totalVotes: 0,
            sumRatings: 0
        }));
        
        emit DatasetAdded(datasets.length - 1, _name, msg.sender);
    }

    // Voter pour un dataset (note de 1 à 5)
    // Chaque vote rapporte 10 tokens à l'utilisateur (une seule fois par dataset)
    function vote(uint256 _datasetId, uint256 _rating) public {
        require(_datasetId < datasets.length, "Dataset inexistant");
        require(_rating >= 1 && _rating <= 5, "La note doit etre entre 1 et 5");
        require(!hasVoted[_datasetId][msg.sender], "Vous avez deja vote pour ce dataset");

        datasets[_datasetId].totalVotes += 1;
        datasets[_datasetId].sumRatings += _rating;
        
        // Marquer comme vote
        hasVoted[_datasetId][msg.sender] = true;

        // Recompense simple : 10 tokens par vote
        tokenBalances[msg.sender] += 10;

        emit Voted(_datasetId, _rating, msg.sender);
        emit TokensAwarded(msg.sender, 10);
    }

    // Retourne le nombre total de datasets
    function getDatasetsCount() public view returns (uint256) {
        return datasets.length;
    }

    // Fonction utilitaire pour voir si l'utilisateur a des tokens
    function getBalance(address _user) public view returns (uint256) {
        return tokenBalances[_user];
    }
}
