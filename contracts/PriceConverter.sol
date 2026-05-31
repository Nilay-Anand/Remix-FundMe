// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
library PriceConverter{
    function getprice() internal view returns(uint256){
        //Address: 0x694AA1769357215DE4FAC081bf1f309aDC325306 
        AggregatorV3Interface priceFeed =  AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
        (, int256 price, , , ) = priceFeed.latestRoundData();
        // price = price of eth in terms of usd
        return uint256(price*1e10);
    }

    function getConversionrate(uint256 ethAmount) internal view returns(uint256) {
        uint256 ethPrice = getprice();
        uint256 ethAmountinUSD = (ethPrice*ethAmount)/1e18;
        return ethAmountinUSD;
    }

    function getVersion() internal view returns(uint256){
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).version();
    }

}