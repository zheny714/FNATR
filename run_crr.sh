#!/usr/bin/env bash

set -x
set -e

############
# baseline
###########
#export NAME=1pos_gc_epoch40_ls8_bs416
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=0
export FN=0
export FULL_LOSS=False
export N_HARD=0
export DEDUP=0
export BS=416
#bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
#bash scripts/encode_esci.sh $OUTPUT_DIR
#bash scripts/search_esci.sh $OUTPUT_DIR test
############
# top k negatives
###########
#export NAME=1pos_gc_epoch40_ls8_bs416_nh100
export OUTPUT_DIR=results/biencoder_$NAME
export N_HARD=100
export CCR_BETA=0.0
#bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
#bash scripts/encode_esci.sh $OUTPUT_DIR
#bash scripts/search_esci.sh $OUTPUT_DIR test
############
# top k negatives
###########
export NAME=1pos_gc_epoch40_ls8_bs416_nh100_ccrneg01
export OUTPUT_DIR=results/biencoder_$NAME
export N_HARD=100
export CCR_BETA=0.1
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_nh100_ccrneg02
export OUTPUT_DIR=results/biencoder_$NAME
export N_HARD=100
export CCR_BETA=0.2
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_nh100_ccrneg005
export OUTPUT_DIR=results/biencoder_$NAME
export N_HARD=100
export CCR_BETA=0.05
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_nh100_ccrneg001
export OUTPUT_DIR=results/biencoder_$NAME
export N_HARD=100
export CCR_BETA=0.01
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

#export NAME=1pos_gc_epoch40_ls8_bs416_nh100_ccr01_neg_only
#export OUTPUT_DIR=results/biencoder_$NAME
#export N_HARD=100
#export CCR_BETA=0.1
#bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
#bash scripts/encode_esci.sh $OUTPUT_DIR
#bash scripts/search_esci.sh $OUTPUT_DIR test