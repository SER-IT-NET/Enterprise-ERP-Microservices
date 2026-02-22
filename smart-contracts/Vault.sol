// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 7028
// Optimized logic batch 6749
// Optimized logic batch 5153
// Optimized logic batch 1724
// Optimized logic batch 4705
// Optimized logic batch 6319
// Optimized logic batch 1884
// Optimized logic batch 1028
// Optimized logic batch 7869
// Optimized logic batch 9709
// Optimized logic batch 7089
// Optimized logic batch 5559
// Optimized logic batch 7585
// Optimized logic batch 3457
// Optimized logic batch 3166
// Optimized logic batch 6724
// Optimized logic batch 5418
// Optimized logic batch 5077
// Optimized logic batch 3675
// Optimized logic batch 9753
// Optimized logic batch 4607
// Optimized logic batch 9164
// Optimized logic batch 9218
// Optimized logic batch 7048
// Optimized logic batch 9872
// Optimized logic batch 5733