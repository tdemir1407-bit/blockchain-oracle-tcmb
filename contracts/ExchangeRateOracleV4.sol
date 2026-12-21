// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ExchangeRateOracleV4 {

    address public owner;
    address public authorizedOracle;

    struct ExchangeRate {
        uint256 rate;
        string source;
        string dataDate;
        uint256 updateTime;
    }

    mapping(string => ExchangeRate) public rates;

    event AuditLog(
        address indexed actor,
        string username,
        string operation,
        string currency,
        uint256 oldRate,
        uint256 requestedRate,
        string source,
        string dataDate,
        bool success,
        string reason,
        uint256 timestamp
    );

    constructor() {
        owner = msg.sender;
        authorizedOracle = msg.sender;
    }

    function setOracle(address newOracle) public {
        require(msg.sender == owner, "Only owner");
        require(newOracle != address(0), "Invalid address");
        authorizedOracle = newOracle;
    }

    function addRate(
        string memory username,
        string memory currency,
        uint256 newRate,
        string memory source,
        string memory date
    ) public {
        _process(
            username, "ADD", currency,
            newRate, source, date
        );
    }

    function updateRate(
        string memory username,
        string memory currency,
        uint256 newRate,
        string memory source,
        string memory date
    ) public {
        _process(
            username, "UPDATE", currency,
            newRate, source, date
        );
    }

    function deleteRate(
        string memory username,
        string memory currency
    ) public {
        _process(
            username, "DELETE", currency,
            0, "", ""
        );
    }

    function _process(
        string memory username,
        string memory operation,
        string memory currency,
        uint256 newRate,
        string memory source,
        string memory date
    ) internal {

        uint256 oldRate = rates[currency].rate;
        bool success = false;
        string memory reason = "";

        if (
            msg.sender != authorizedOracle ||
            keccak256(bytes(username)) != keccak256(bytes("tdemir"))
        ) {
            reason = "Unauthorized user";
        }
        else if (
            keccak256(bytes(currency)) != keccak256(bytes("USD")) &&
            keccak256(bytes(currency)) != keccak256(bytes("EUR"))
        ) {
            reason = "Unsupported currency";
        }
        else if (
            keccak256(bytes(operation)) == keccak256(bytes("ADD"))
        ) {
            if (oldRate != 0) {
                reason = "Currency already exists";
            } else if (newRate == 0) {
                reason = "Invalid rate";
            } else {
                rates[currency] = ExchangeRate(
                    newRate, source, date, block.timestamp
                );
                success = true;
                reason = "Rate added";
            }
        }
        else if (
            keccak256(bytes(operation)) == keccak256(bytes("UPDATE"))
        ) {
            if (oldRate == 0) {
                reason = "Currency does not exist";
            } else if (newRate == 0) {
                reason = "Invalid rate";
            } else {
                rates[currency] = ExchangeRate(
                    newRate, source, date, block.timestamp
                );
                success = true;
                reason = "Rate updated";
            }
        }
        else if (
            keccak256(bytes(operation)) == keccak256(bytes("DELETE"))
        ) {
            if (oldRate == 0) {
                reason = "Currency does not exist";
            } else {
                delete rates[currency];
                success = true;
                reason = "Rate deleted";
            }
        }
        else {
            reason = "Invalid operation";
        }

        emit AuditLog(
            msg.sender,
            username,
            operation,
            currency,
            oldRate,
            newRate,
            source,
            date,
            success,
            reason,
            block.timestamp
        );
    }

    function getRate(string memory currency)
        public view
        returns (
            uint256,
            string memory,
            string memory,
            uint256
        )
    {
        ExchangeRate memory data = rates[currency];

        return (
            data.rate,
            data.source,
            data.dataDate,
            data.updateTime
        );
    }
}
