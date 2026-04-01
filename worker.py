def main():

    file_list = ["list of file_names to process"]                                # file list to process

    ##################### SLURM rank #####################

    try:
        rank = int(os.environ["SLURM_PROCID"])                                   # load in the job number
    except Exception:
        print("SLURM_PROCID not set (or invalid), defaulting to 0")              # if no SLURM index is given, assume it to 0
        rank = 0

    if rank < 0 or rank >= len(file_list):                                       # if rank > len(file_list): skip
        print(f"[rank {rank}] out of range for file_list_muons. Skipping.")
        return
    
    ################ Loading files with the SLURM rank ##############

    csv_file_name = file_list[rank]                                              # extract file name

    # then insert your main bulk of your code, like loading, processing here


if __name__ == "__main__":
    main()
