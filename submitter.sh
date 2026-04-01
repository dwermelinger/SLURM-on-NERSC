#!/bin/bash
#SBATCH --job-name=PDE_claculations_fsd
#SBATCH --account=dune
#SBATCH --qos=regular
#SBATCH --constraint=cpu
#SBATCH --nodes=8
#SBATCH --ntasks-per-node=88
#SBATCH --time=02:00:00
#SBATCH --output=logs/pde_calculation_%j.out
#SBATCH --error=logs/pde_calculation_%j.err

mkdir -p logs

source ~/ndlar_flow.venv/bin/activate

#starting the scripts, the index of the files are given as: index = int(os.environ["SLURM_PROCID"])
# run with "sbatch starter.sh" in terminal

# check on job in real time monitoring with: 
# watch -n 2 squeue -u $USER

srun python3 worker.py