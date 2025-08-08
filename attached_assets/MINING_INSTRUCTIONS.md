# Jupiter (JUP) Mining Instructions

## Overview
This folder contains SRBMiner-MULTI, a cryptocurrency mining software that can be used to mine Jupiter (JUP) tokens using your computer's CPU resources.

## Quick Start
1. Simply double-click the `start-mining-jupiter.bat` file in this folder to begin mining.
2. A command prompt window will open with information about the mining process.
3. Press Ctrl+C to stop mining at any time.

## Important Notes
- Mining uses significant CPU resources and will increase power consumption.
- The default wallet address in the mining script is an example. To receive mined tokens, you should replace it with your own Jupiter wallet address.
- Mining fees: SRBMiner-MULTI charges a 0.85% developer fee for RandomX algorithm, and the Unmineable pool also charges a fee.

## Customization
To use your own Jupiter wallet address, edit the `start-mining-jupiter.bat` file and replace the wallet address with your own:

```
--wallet JUP:YOUR_WALLET_ADDRESS_HERE.worker_name
```

## Advanced Configuration

### CPU Usage Control
By default, the miner will use all available CPU threads. To reduce CPU usage and power consumption, you can limit the number of threads used by adding the `--cpu-threads` parameter to the batch file.

For example, to use only 50% of your CPU:
```
SRBMiner-MULTI.exe --algorithm randomx --pool stratum+tcp://rx.unmineable.com:3333 --wallet YOUR_WALLET_ADDRESS --cpu-threads 4
```

Adjust the number based on your CPU:
- For 8-core CPUs: use 4 threads for 50% usage
- For 4-core CPUs: use 2 threads for 50% usage
- For 6-core CPUs: use 3 threads for 50% usage

### Other Configuration Options
For additional configuration options, refer to the SRBMiner-MULTI documentation in the `SRBMiner-Multi-2-9-5\Help` folder or run:

```
SRBMiner-MULTI.exe --help
```

## Alternative Mining Methods
This folder also contains example scripts for mining Jupiter in various programming languages:
- `mining-python_1754651003127.py` - Python example
- `miner_1754651003126.js` - Node.js example
- `start-mining_1754651003127.sh` - Bash script example
- `start-mining_1754651003127.ps1` - PowerShell example
- `MinerRunner_1754651003127.java` - Java example
- `Program_1754651003127.cs` - C# example

These scripts demonstrate how to programmatically start the mining process from different languages.