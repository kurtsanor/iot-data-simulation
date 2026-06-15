// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract IoTDataStorage {

    struct IoTData {
        uint256 timestamp; // Blockchain timestamp
        string date;       // Original sensor reading date
        string deviceId;
        string dataType;
        string dataValue;
    }

    IoTData[] public dataRecords;
    address public owner;

    event DataStored(
        uint256 timestamp,
        string date,
        string deviceId,
        string dataType,
        string dataValue
    );

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function storeData(
        string memory _date,
        string memory _deviceId,
        string memory _dataType,
        string memory _dataValue
    ) public onlyOwner {

        dataRecords.push(
            IoTData(
                block.timestamp,
                _date,
                _deviceId,
                _dataType,
                _dataValue
            )
        );

        emit DataStored(
            block.timestamp,
            _date,
            _deviceId,
            _dataType,
            _dataValue
        );
    }

    function getTotalRecords() public view returns (uint256) {
        return dataRecords.length;
    }

    function getRecord(
        uint256 index
    )
        public
        view
        returns (
            uint256,
            string memory,
            string memory,
            string memory,
            string memory
        )
    {
        require(index < dataRecords.length, "Index out of bounds");

        IoTData memory record = dataRecords[index];

        return (
            record.timestamp,
            record.date,
            record.deviceId,
            record.dataType,
            record.dataValue
        );
    }
}