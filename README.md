# FINALES-Broker
**F**ast **IN**tention **A**gnostic **LE**arning **S**emantic-Broker

# Documents

Documents related to this project and its broader context can be found on the respective Wiki page of this project: [https://github.com/BIG-MAP/FINALES2/wiki/Links](https://github.com/BIG-MAP/FINALES2/wiki/Links)

# Setup of the Docker environment

Follow these steps to set up Docker for deploying the latest development version of FINALES.

1. You need an ssh key for the repository. You can follow this tutorial to set it up: https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent
    1. If you encounter an error when running the command `$ ssh-keygen -t ed25519 -C "your_email@example.com"` stating, that the command is not found, try to type the command manually instead of copying and pasting it.

1. Install Docker on your system and make sure to keep the WSL configuration unchanged when using Windows. This build was tested on a proxmox-lxc (debian-13) container running docker (which was setup using the [Proxmox-VE-helper-scripts](https://community-scripts.org/scripts?q=docker&preview=docker))

1. Clone the repository to a directory of your choice

1. Run the Docker container for the FINALES environment using the following commands:

    1. In a terminal, navigate to the repository directory

    1. Inside the FINALES-Broker directory run `docker build -t finales:v0.1 .` (Do not overlook the trailing dot.)

    1. Run `docker volume create finales_data`

    1. Navigate into the .docker/ directory containing the docker-compose.yml file
  
    1. Ping the host, which ran your docker from within the network and make sure this is successful. Once you identified the IP-Address edit the yml-file e.g. using nano `nano docker-compose.yml` and add the IP-Adress in the extra-hosts section.
   ```
   extra_hosts:
       - FINALEShost:<the IP of your host in the network>
   ``` 

    1. Run `docker compose up -d`\
    The first two commands (`docker build -t finales:v0.1 .` and `docker volume create finales_data`) are only ran the first time and are used to create the image and the volume (for data persistence) respectively. The third command uses the image/docker_compose.yml to start the container. The container can be composed (`docker compose up -d`) and decomposed (`docker compose down`) using these commands. Once composed you can start and stop the docker container using `docker start docker-finales-1` and `docker stop docker-finales-1` respectively. Running containers can be monitored using `docker ps`, while all containers (running and stopped once) can be displayed with `docker ps -a`. To look at the container logs use `docker compose logs -f`.  

        1. Skip if SQL-database should not be exposed: Modify environment variable to make endpoint for database dump applicable for the instance of the server \
        If one wish to open the endpoint database-dump in the API for a user, allowing the user to download the entire database e.g. for an archiving tenant, first open the docker-compose.yml file. Here the environment variable KEY_DATABASE_DUMP_ENDPOINT_ACCESS defines the key the user needs to access the endpoint. The default variable is called "DEFAULT_KEY_PLACEHOLDER", which is the only string not allowed for security measure. Change the key and run 'docker-compose up' to initiate the newly defined environment variable as the key

    1. Visit `http://<the IP of your docker host machine in the network>:8887/lab?token=qwerty0123` in your browser to check, if the container is running. If everything works it should open a jupyter lab notebook in your web browser.\
    You can select another passwort/port to the jupyter notebook by updating the docker_compose.yml (keep in mind to freshly compose it then)
  
# Start of the FINALES2-Server

1. Click on the terminal option on the jupyter notebook to have direct access to the docker container environment  
  
1. Initialize the database of FINALES by running `finales db init` in the jupyter terminal

1. Add a first user using `finales db add user <user name>` in the jupyter termional. You are then two times requested to provide also a user password. 

1. Start the FINALES server by running `finales server start --ip 0.0.0.0 --port 13372`.

1. Open a new browser tab and enter `http://<the IP of your docker host machine in the network>:8888/docs` to access the server interface.

1. Press on the top right Authorize button and log in using the credentials you just created in the steps before.

1. Congratulations, you've successfully setup the FINALES2 server!   


# Local installation of the package

The FINALES2 repository has a file structure, which allows it to be installed like a regular Python package using pip. For this to work, please follow the steps below:

1. Clone the repository to your local machine.

1. Navigate to the folder containing the repository. This folder should contain the src folder.

1. Open a terminal in this path and enter `pip install -e ./` to install the package as an editable package, which applies changes to your local clone of the repository. You can also use `pip install ./` or `pip install .` to install it in non-editable mode, which is rather advisable for deployment, but not for development.

All the code for the FINALES2 package needs to go to the src/FINALES2 folder. Sub folders to this directory are possible.

The tutorial I followed and further details can be found in the following two links:
[https://python-packaging-tutorial.readthedocs.io/en/latest/setup_py.html](https://python-packaging-tutorial.readthedocs.io/en/latest/setup_py.html)
[https://packaging.python.org/en/latest/tutorials/packaging-projects/](https://packaging.python.org/en/latest/tutorials/packaging-projects/)


# Acknowledgements

## Original FINALES2 software 
The original software implementation of [FINALES2](https://github.com/BIG-MAP/FINALES2), which was mirrored initially as a starting point, received funding from the European Union’s [Horizon 2020 research and innovation programme](https://ec.europa.eu/programmes/horizon2020/en) under grant agreement [No 957189](https://cordis.europa.eu/project/id/957189) (BIG-MAP). The authors acknowledge BATTERY2030PLUS, funded by the European Union’s Horizon 2020 research and innovation program under grant agreement no. 957213. This work contributes to the research performed at CELEST (Center for Electrochemical Energy Storage Ulm-Karlsruhe) and was co-funded by the German Research Foundation (DFG) under Project ID 390874152 (POLiS Cluster of Excellence).

## FINALES-Broker
The development continued .... 
