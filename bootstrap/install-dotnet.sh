# Add the microsoft package repository
wget https://packages.microsoft.com/config/debian/12/packages-microsoft-prod.deb -O packages-microsoft-prod.deb
sudo dpkg -i packages-microsoft-prod.deb
rm packages-microsoft-prod.deb

# Install the SDK
sudo apt-get update && \
  sudo apt-get install -y dotnet-sdk-9.0


# Install runtime
sudo apt-get install -y dotnet-runtime-9.0

# Install dotnet-script tool for .csx script file support
dotnet tool install -g dotnet-script

# Install inklecate
mkdir -p ./bin
curl -L "https://github.com/inkle/ink/releases/download/v.1.2.0/inklecate_linux.zip" -o temp.zip && unzip -o temp.zip -d ./bin && rm temp.zip

