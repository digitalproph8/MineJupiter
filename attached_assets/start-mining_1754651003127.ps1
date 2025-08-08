# -------------------------------------------------
# Python Example - Run SRBMiner from Python
# -------------------------------------------------

import subprocess

# Command to start SRBMiner
command = [
    "SRBMiner-MULTI.exe",
    "--algorithm", "randomx",
    "--pool", "stratum+tcp://rx.unmineable.com:3333",
    "--wallet", "JUP:8FK2zGjbYApVW77eaNvUzSFZ5AqK3a1R4zNBNL5ByW7P.unmineable_worker_fqyinvze",
    "#gse8-vr3z"
]

# Run the command
process = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE)

# Capture output (optional)
stdout, stderr = process.communicate()

print(stdout.decode())  # Print miner output
if stderr:
    print(stderr.decode())  # Print errors if any

# -------------------------------------------------
# Bash Script Example - Run SRBMiner on Linux/macOS
# -------------------------------------------------

#!/bin/bash

# Start mining with SRBMiner
./SRBMiner-MULTI.exe --algorithm randomx --pool stratum+tcp://rx.unmineable.com:3333 --wallet JUP:8FK2zGjbYApVW77eaNvUzSFZ5AqK3a1R4zNBNL5ByW7P.unmineable_worker_fqyinvze#gse8-vr3z

# Save as 'start-mining.sh' and run it using: chmod +x start-mining.sh && ./start-mining.sh

# -------------------------------------------------
# Node.js Example - Run SRBMiner from Node.js
# -------------------------------------------------

const { exec } = require('child_process');

// Command to run SRBMiner
const command = 'SRBMiner-MULTI.exe --algorithm randomx --pool stratum+tcp://rx.unmineable.com:3333 --wallet JUP:8FK2zGjbYApVW77eaNvUzSFZ5AqK3a1R4zNBNL5ByW7P.unmineable_worker_fqyinvze#gse8-vr3z';

exec(command, (error, stdout, stderr) => {
  if (error) {
    console.error(`exec error: ${error}`);
    return;
  }

  // Output from the miner
  console.log(`stdout: ${stdout}`);
  console.error(`stderr: ${stderr}`);
});

# -------------------------------------------------
# C# Example - Run SRBMiner from C#
# -------------------------------------------------

using System;
using System.Diagnostics;

class Program
{
    static void Main()
    {
        // Command to run SRBMiner
        string command = "SRBMiner-MULTI.exe";
        string arguments = "--algorithm randomx --pool stratum+tcp://rx.unmineable.com:3333 --wallet JUP:8FK2zGjbYApVW77eaNvUzSFZ5AqK3a1R4zNBNL5ByW7P.unmineable_worker_fqyinvze#gse8-vr3z";

        // Start the process
        ProcessStartInfo startInfo = new ProcessStartInfo
        {
            FileName = command,
            Arguments = arguments,
            RedirectStandardOutput = true,
            RedirectStandardError = true,
            UseShellExecute = false
        };

        Process process = Process.Start(startInfo);
        process.OutputDataReceived += (sender, args) => Console.WriteLine(args.Data);
        process.ErrorDataReceived += (sender, args) => Console.WriteLine("Error: " + args.Data);
        process.BeginOutputReadLine();
        process.BeginErrorReadLine();
        process.WaitForExit();
    }
}

# -------------------------------------------------
# PowerShell Example - Run SRBMiner from PowerShell
# -------------------------------------------------

# Start SRBMiner
Start-Process -FilePath "SRBMiner-MULTI.exe" -ArgumentList "--algorithm randomx --pool stratum+tcp://rx.unmineable.com:3333 --wallet JUP:8FK2zGjbYApVW77eaNvUzSFZ5AqK3a1R4zNBNL5ByW7P.unmineable_worker_fqyinvze#gse8-vr3z"

# -------------------------------------------------
# Java Example - Run SRBMiner from Java
# -------------------------------------------------

import java.io.*;

public class MinerRunner {
    public static void main(String[] args) {
        try {
            String command = "SRBMiner-MULTI.exe";
            String arguments = "--algorithm randomx --pool stratum+tcp://rx.unmineable.com:3333 --wallet JUP:8FK2zGjbYApVW77eaNvUzSFZ5AqK3a1R4zNBNL5ByW7P.unmineable_worker_fqyinvze#gse8-vr3z";

            ProcessBuilder builder = new ProcessBuilder(command, arguments);
            builder.redirectErrorStream(true);

            Process process = builder.start();
            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));

            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println(line); // Print miner output
            }

            process.waitFor(); // Wait for the process to finish
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

# -------------------------------------------------
# Notes for Execution:
# -------------------------------------------------

# Python:
# - Run with `python filename.py`

# Bash:
# - Run with `chmod +x start-mining.sh` and `./start-mining.sh` on Linux/macOS

# Node.js:
# - Run with `node miner.js`

# C#:
# - Run using Visual Studio or command line (dotnet run)

# PowerShell:
# - Run using PowerShell with `.\start-mining.ps1`

# Java:
# - Compile and run using `javac MinerRunner.java` and `java MinerRunner`
