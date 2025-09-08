FROM jupyter/r-notebook:lab-3.3.0
LABEL maintainer="Oscar Ramfelt <kolaban@gmail.com>"
LABEL key="1.0.0"

# Name your environment and choose the Python version
ARG python_env_name=default_python
ARG py_ver=3.10
ARG r_env_name=default_r

# R standard method help provide more up to date packages
# Upgrade R and tidyverse
# GGtree needs to be atleast 3.6.1 version
# RUN mamba install -y R r-tidyverse 
# RUN Rscript -e "install.packages(c('BiocManager', 'gggenes', 'ggprism', 'svglite', 'maps', 'scatterpie', 'ggstatsplot', 'cowplot', 'phylotools', 'rvcheck', 'ggstar'), repos = 'http://cran.us.r-project.org')"
# RUN Rscript -e "BiocManager::install('ggtree')" 
# RUN Rscript -e "BiocManager::install('ggtreeExtra')" 

# Create the python environment
# You can add additional libraries here
RUN mamba create --yes \
    -p "${CONDA_DIR}/envs/${python_env_name}" \
    python=${py_ver} \
    'ipykernel' \
    'jupyterlab' \
    'pandas' \
    'matplotlib' && \
    mamba clean --all -f -y

# Create Python kernel and link it to jupyter
RUN "${CONDA_DIR}/envs/${python_env_name}/bin/python" -m ipykernel install --user --name="${python_env_name}" && \
    fix-permissions "${CONDA_DIR}" && \
    fix-permissions "/home/${NB_USER}"

# Create the R environment
# You can add additional libraries here
# Examples include:
# - gggenes
# - ggprism
# - svglite
# - maps
# - scatterpie
# - ggstatsplot
# - cowplot
# - phylotools
# - rvcheck    
RUN mamba create --yes -c bioconda \
    -p "${CONDA_DIR}/envs/${r_env_name}" \
    python=${py_ver} \
    'ipykernel' \
    'jupyterlab' \
    'r' \
    'r-irkernel' \
    'r-tidyverse' \
    'bioconductor-ggtree' \
    'bioconductor-ggtreeextra' \
    'r-ggstar' && \
    mamba clean --all -f -y

# Create Python kernel and link it to jupyter
RUN "${CONDA_DIR}/envs/${r_env_name}/bin/R" -e "IRkernel::installspec(displayname='${r_env_name}')" && \
    fix-permissions "${CONDA_DIR}" && \
    fix-permissions "/home/${NB_USER}"

# Get some extensions that are nice to have
RUN jupyter labextension install jupyterlab-tailwind-theme && \
    mamba install -y jupyterlab_code_formatter && \
    mamba install -y r-formatR && \
    mamba install -y rpy2

USER ${NB_UID}