# Crowdfunding Smart Contract

This project contains a **Crowdfunding Smart Contract** deployed on the Core testnet.

The contract allows people to contribute ETH towards a funding goal. The owner can withdraw the funds if the goal is reached. If the funding goal is not reached by the deadline, contributors can get a refund.

## Deployment Information
- **Contract Name**: Crowdfunding
- **Deployed Address**:  0x8Ad4B97d068D8E582def44C9B576B036Ca2608e6
- **Goal**: Configurable in ETH
- **Duration**: Configurable in seconds

## Usage

1. **Contribute**
   - Call `contribute()` and send ETH to participate.

2. **Withdraw Funds (Owner only)**
   - The owner can call `withdraw()` after the goal is reached.

3. **Refund**
   - Contributors can call `refund()` if the goal was not reached after the deadline.

## Notes
- Make sure the deployer wallet has enough ETH for gas.
- The contract tracks contributions per address.
- The funding goal and deadline are set during deployment.

---

✅ Ready to deploy using Hardhat.