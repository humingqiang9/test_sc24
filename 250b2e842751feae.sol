// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录用户操作
    event UserAction(
        address indexed user,
        uint256 value,
        string action,
        uint256 timestamp
    );
    
    // 另一个事件示例，用于记录状态变更
    event StatusChanged(
        uint256 indexed id,
        string oldStatus,
        string newStatus
    );
    
    // 存储状态的映射
    mapping(uint256 => string) public statuses;
    
    // 触发UserAction事件的函数
    function performAction(uint256 _value, string memory _action) public {
        emit UserAction(
            msg.sender,
            _value,
            _action,
            block.timestamp
        );
    }
    
    // 触发StatusChanged事件的函数
    function updateStatus(uint256 _id, string memory _newStatus) public {
        string memory oldStatus = statuses[_id];
        statuses[_id] = _newStatus;
        
        emit StatusChanged(
            _id,
            oldStatus,
            _newStatus
        );
    }
}