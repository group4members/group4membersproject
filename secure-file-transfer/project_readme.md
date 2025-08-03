Group4 secure transfer system
This script automates the secure transfer of a file from a virtual machine (VM) to a cloud server using scp with SSH key authentication. It logs each transfer event and includes error handling to detect failed transfers.


The script uses SSH key-based authentication to connect securely to the destination server. The SSH keys were generated with ssh-keygen, and the public key was added to the ~/.ssh/authorized_keys of the destination (127.0.0.1 in this test setup).

All transfer attempts and results (success or error) are recorded in ~/myproject/logs/transfer.log.


If an SSH key is missing or the transfer fails, the script logs an error message. This ensures easy troubleshooting.

The script was tested using GitHub Codespaces and also on localhost (127.0.0.1) in an Ubuntu VM as a simulated cloud server environment.
