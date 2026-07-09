# Quick CiviCRM Onboarding using DDEV

## Prerequisites

### Docker and DDEV

#### Install Docker

We assume that you have installed Ubuntu. 
Therefore, you should follow the [official Docker installation instructions](https://docs.docker.com/engine/install/ubuntu/).

You can use the [convenience script](https://docs.docker.com/engine/install/ubuntu/#install-using-the-convenience-script) (recommended):

```shell
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
```

You should also configure Docker to [run without `sudo`](https://docs.docker.com/engine/install/linux-postinstall/#manage-docker-as-a-non-root-user):

```shell
sudo groupadd docker
sudo usermod -aG docker $USER
newgrp docker

## Verify that you can run docker without sudo
docker run hello-world
```

### Install DDEV

Follow the [official DDEV installation instructions](https://docs.ddev.com/en/stable/users/install/ddev-installation/):

```shell
# Add DDEV’s GPG key to your keyring
sudo sh -c 'echo ""'
sudo apt-get update && sudo apt-get install -y curl
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://pkg.ddev.com/apt/gpg.key | gpg --dearmor | sudo tee /etc/apt/keyrings/ddev.gpg > /dev/null
sudo chmod a+r /etc/apt/keyrings/ddev.gpg

# Add DDEV releases to your package repository
sudo sh -c 'echo ""'
echo "deb [signed-by=/etc/apt/keyrings/ddev.gpg] https://pkg.ddev.com/apt/ * *" | sudo tee /etc/apt/sources.list.d/ddev.list >/dev/null

# Update package information and install DDEV
sudo sh -c 'echo ""'
sudo apt-get update && sudo apt-get install -y ddev

# One-time initialization of mkcert
mkcert -install
```

## Install and start CiviCRM Standalone

> If a local Apache web server is already running on your system, you may need to stop it to free up port 80 for DDEV:
>
> ```shell
> sudo systemctl stop apache2
> ```

Clone this repository in an empty project directory and run:

```shell
./setup-civicrm.sh
```

This will configure a new DDEV project with CiviCRM installed and open it in your browser.

You can reach the CiviCRM website at `https://civicrm-standalone.ddev.site/`.

You can log in with the default credentials: `admin` / `admin`.

The database connection string is `mysql://db:db@db/db`.

### Update DDEV configuration

We need to make sure that the local `git` user can be used inside the DDEV container. Inside your project directory, run:

```shell
mkdir -p ~/.ddev/homeadditions/.ssh
cp ~/.ssh/config .ddev/homeadditions/.ssh/config
cp ~/.gitconfig .ddev/homeadditions/.gitconfig
touch .ddev/homeadditions/.gitignore
ddev auth ssh # use SSH agent forwarding
ddev restart
```

### Additional tools and services

Type `ddev describe` to see the list of services in your project.

#### phpMyAdmin

If you prefer to use phpMyAdmin to access the database, you can access it at `https://civicrm-standalone.ddev.site:8037`. (or type `ddev phpmyadmin`).

#### Mailpit

You can access Mailpit at `https://civicrm-standalone.ddev.site:8026`.

#### CiviCRM CLI Tools

The following commands are available in the project directory:

```shell
ddev cv
ddev civix
ddev civistrings
ddev coworker
```