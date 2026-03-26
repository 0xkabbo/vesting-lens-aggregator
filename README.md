# Vesting Lens Aggregator

As a project grows, tracking individual vesting schedules becomes a data bottleneck. This **Lens** contract provides a unified entry point to query the state of the entire ecosystem in a single, gas-efficient call.

## Features
* **Global Totals**: Get the sum of all tokens currently held in the system.
* **Release Projections**: Calculate how many tokens are currently claimable by all beneficiaries combined.
* **Per-User Mapping**: Efficiently find all vaults associated with a specific address.

## Technical Strategy
The contract uses a **Static Call** pattern. It iterates through the factory's registry and queries each proxy. Because it is a `view` function, it costs zero gas when called from an external provider (like Ethers.js) and can return complex structs of data.
