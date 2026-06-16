pragma solidity ^0.5.0;
import "../Oracles/IotraderOracle.sol";


/// @title Iotrader oracle factory contract - Allows to create Iotrader oracle contracts
/// @author Iotrader
contract IotraderOracleFactory {

    /*
     *  Events
     */
    event IotraderOracleCreation(
        address indexed creator,
        IotraderOracle iotraderOracle,
        ERC20 collateralToken,
        Oracle oracle,
        uint8 outcomeCount,
        int lowerBound,
        int upperBound,
        MarketMaker marketMaker,
        uint24 fee,
        uint tradingPeriod,
        uint startDate
    );

    /*
     *  Storage
     */
    EventFactory eventFactory;
    StandardMarketWithPriceLoggerFactory marketFactory;
    IotraderOracle public iotraderOracleMasterCopy;

    /*
     *  Public functions
     */
    /// @dev Constructor sets event factory contract
    /// @param _eventFactory Event factory contract
    /// @param _marketFactory Market factory contract
    constructor(IotraderOracle _iotraderOracleMasterCopy, EventFactory _eventFactory, StandardMarketWithPriceLoggerFactory _marketFactory)
        public
    {
        require(address(_eventFactory) != address(0) && address(_marketFactory) != address(0));
        iotraderOracleMasterCopy = _iotraderOracleMasterCopy;
        eventFactory = _eventFactory;
        marketFactory = _marketFactory;
    }

    /// @dev Creates a new Iotrader oracle contract
    /// @param collateralToken Tokens used as collateral in exchange for outcome tokens
    /// @param oracle Oracle contract used to resolve the event
    /// @param outcomeCount Number of event outcomes
    /// @param lowerBound Lower bound for event outcome
    /// @param upperBound Lower bound for event outcome
    /// @param marketMaker Market maker contract
    /// @param fee Market fee
    /// @param tradingPeriod Trading period before decision can be determined
    /// @param startDate Start date for price logging
    /// @return Oracle contract
    function createIotraderOracle(
        ERC20 collateralToken,
        Oracle oracle,
        uint8 outcomeCount,
        int lowerBound,
        int upperBound,
        MarketMaker marketMaker,
        uint24 fee,
        uint tradingPeriod,
        uint startDate
    )
        public
        returns (IotraderOracle iotraderOracle)
    {
        iotraderOracle = IotraderOracle(address(new IotraderOracleProxy(
            address(iotraderOracleMasterCopy),
            msg.sender,
            eventFactory,
            collateralToken,
            oracle,
            outcomeCount,
            lowerBound,
            upperBound,
            marketFactory,
            marketMaker,
            fee,
            tradingPeriod,
            startDate
        )));
        emit IotraderOracleCreation(
            msg.sender,
            iotraderOracle,
            collateralToken,
            oracle,
            outcomeCount,
            lowerBound,
            upperBound,
            marketMaker,
            fee,
            tradingPeriod,
            startDate
        );
    }
}
