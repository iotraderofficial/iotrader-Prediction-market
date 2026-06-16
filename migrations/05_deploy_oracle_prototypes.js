module.exports = function (deployer) {
    for(const contractName of [
        'CentralizedOracle',
        'IotraderOracle',
        'MajorityOracle',
        'SignedMessageOracle',
        'UltimateOracle',
    ]) {
        deployer.deploy(artifacts.require(contractName))
    }
}
