const EventFactory = artifacts.require('EventFactory')
const IotraderOracle = artifacts.require('IotraderOracle')
const IotraderOracleFactory = artifacts.require('IotraderOracleFactory')
const StandardMarketWithPriceLoggerFactory = artifacts.require('StandardMarketWithPriceLoggerFactory')

module.exports = function (deployer) {
    deployer.deploy(IotraderOracleFactory, IotraderOracle.address, EventFactory.address, StandardMarketWithPriceLoggerFactory.address)
}
