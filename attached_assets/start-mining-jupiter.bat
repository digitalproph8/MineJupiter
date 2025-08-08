@echo off
echo Starting Jupiter (JUP) mining with SRBMiner-MULTI...
echo.
echo This will use your CPU to mine Jupiter tokens using the RandomX algorithm
echo through the Unmineable pool.
echo.
echo Press Ctrl+C to stop mining at any time.
echo.

cd "%~dp0\SRBMiner-Multi-2-9-5"

SRBMiner-MULTI.exe --algorithm randomx --pool stratum+tcp://rx.unmineable.com:3333 --wallet JUP:8FK2zGjbYApVW77eaNvUzSFZ5AqK3a1R4zNBNL5ByW7P.unmineable_worker_fqyinvze#gse8-vr3z --cpu-threads 4

pause