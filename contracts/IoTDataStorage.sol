// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract IoTDataStorage {
    struct IoTData {
        uint256 timestamp;
        string deviceId;   // e.g., "Sensor ID"
        string dataType;   // e.g., "CO2 Level" or "Temperature"
        string dataValue;  // e.g., "400 ppm" or "25.5 C"
    }

    IoTData[] public dataRecords;
    address public owner;

    event DataStored(uint256 timestamp, string deviceId, string dataType, string dataValue);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function storeData(string memory _deviceId, string memory _dataType, string memory _dataValue) public onlyOwner {
        dataRecords.push(IoTData(block.timestamp, _deviceId, _dataType, _dataValue));
        emit DataStored(block.timestamp, _deviceId, _dataType, _dataValue);
    }

    function getTotalRecords() public view returns (uint256) {
        return dataRecords.length;
    }

    function getRecord(uint256 index) public view returns (uint256, string memory, string memory, string memory) {
        require(index < dataRecords.length, "Index out of bounds");
        IoTData memory record = dataRecords[index];
        return (record.timestamp, record.deviceId, record.dataType, record.dataValue);
    }
}