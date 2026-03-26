// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IVestingVault {
    function beneficiary() external view returns (address);
    function token() external view returns (address);
    function released() external view returns (uint256);
    function vestedAmount() external view returns (uint256);
}

interface IVestingFactory {
    function getVaults() external view returns (address[] memory);
}

contract VestingLens {
    struct VaultState {
        address vaultAddress;
        address beneficiary;
        uint256 totalVested;
        uint256 alreadyReleased;
        uint256 claimableNow;
    }

    struct GlobalStats {
        uint256 totalVaults;
        uint256 totalClaimableAcrossAll;
    }

    /**
     * @dev Aggregates data for all vaults in the factory.
     */
    function getGlobalState(address _factory) external view returns (VaultState[] memory, GlobalStats memory) {
        address[] memory vaults = IVestingFactory(_factory).getVaults();
        uint256 count = vaults.length;
        
        VaultState[] memory states = new VaultState[](count);
        uint256 totalClaimable = 0;

        for (uint256 i = 0; i < count; i++) {
            IVestingVault vault = IVestingVault(vaults[i]);
            
            uint256 vested = vault.vestedAmount();
            uint256 released = vault.released();
            uint256 claimable = vested - released;

            states[i] = VaultState({
                vaultAddress: vaults[i],
                beneficiary: vault.beneficiary(),
                totalVested: vested,
                alreadyReleased: released,
                claimableNow: claimable
            });

            totalClaimable += claimable;
        }

        GlobalStats memory stats = GlobalStats({
            totalVaults: count,
            totalClaimableAcrossAll: totalClaimable
        });

        return (states, stats);
    }
}
