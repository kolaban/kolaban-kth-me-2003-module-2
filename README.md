# Notebook Analysis Template

This repository serves as a template for projects requiring a structured environment for Jupyter notebooks and data management. It includes a Dockerized setup for running Jupyter Notebook with an organized directory structure for data and notebooks.

## Repository Structure

```
template-repo/
├── notebooks/                    # Jupyter Notebooks or Python scripts
│   ├── data/                     # Data storage folder
│   │   ├── raw/                  # Raw, unprocessed data
│   │   │   └── .gitkeep          # Keeps the folder in version control
│   │   ├── processed/            # Processed or cleaned data
│   │   │   └── .gitkeep          # Keeps the folder in version control
│   │   └── README.md             # Data directory overview
│   ├── 01_python_template.ipynb  # Example python notebook
│   ├── 02_r_template.ipynb       # Example R notebook
│   └── README.md                 # Notebooks directory overview
├── .env                          # Specifies files to ignore in Git
├── .gitignore                    # Specifies files to ignore in Git
├── docker-compose.yml            # Docker Compose configuration file
├── Dockerfile.yml                # Dockerfile
├── Justfile                      # Justfile
└── README.md                     # Project overview
```

## Getting Started

### Prerequisites

Ensure you have the following installed:

- [Docker](https://www.docker.com/get-started)
- [Docker Compose](https://docs.docker.com/compose/install/)

### Running Jupyter Notebook with Docker

To start a Jupyter Notebook server using Docker, run the following command:

```sh
docker-compose up -d
```

This will:

- Start a Jupyter Notebook server inside a Docker container.
- Mount the `notebooks/` directory as the working directory.
- Expose the Jupyter Notebook interface at `http://localhost:8888`.
- By default the password is `mantaflow`

### Stopping the Container

To stop the Jupyter Notebook server, run:

```sh
docker-compose down
```

### Using Just

The [Just program](https://github.com/casey/just) is a task runner that simplifies running frequently used shell commands. It works similarly to a Makefile but is more user-friendly. It relies on the `Justfile` which is located in the root directory of the repo.

To build the Docker image that is used for the template you can run:

```Shell
just build
```

To start the notebook server

```Shell
just up
```

or to shut it down

```Shell
just down
```

## Features

- **Organized Notebook Storage**: Keep all Jupyter notebooks in the `notebooks/` directory.
- **Data Management**: Store raw and processed data separately within `notebooks/data/`.
- **Dockerized Environment**: Ensures consistency across different setups.
- **Version-Controlled Empty Directories**: `.gitkeep` files allow tracking of empty `raw/` and `processed/` folders in Git.

## Customization

If you need to modify the container setup, edit the `docker-compose.yml` file. For example, you can install additional Python packages by modifying the `image` field or adding a `requirements.txt` file.

### Adding additional kernels

To add more kernels for different environments please check out the documentation for the Jupyter Docker Stacks on [adding custom conda environments](https://jupyter-docker-stacks.readthedocs.io/en/latest/using/recipes.html#add-a-custom-conda-environment-and-jupyter-kernel).

## License

This repository template is provided under the MIT License. Modify and distribute it as needed.
