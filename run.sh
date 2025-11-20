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
#bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
#bash scripts/encode_esci.sh $OUTPUT_DIR
#bash scripts/search_esci.sh $OUTPUT_DIR test
############
# top k negatives w/ false negative removal
###########
export NAME=1pos_gc_epoch40_ls8_bs416_nh100_fnkk085_ccr0
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.85
export CCR_BETA=0.0
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test
############
# top k negatives w/ false negative removal, ccr 0.1
###########
export NAME=1pos_gc_epoch40_ls8_bs416_nh100_fnkk085_ccr01
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.85
export CCR_BETA=0.1
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test
############
# top k negatives w/ false negative removal, ccr 0.2
###########
export NAME=1pos_gc_epoch40_ls8_bs416_nh100_fnkk085_ccr02
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.85
export CCR_BETA=0.2
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test
############
# top k negatives w/ false negative removal, ccr 0.3
###########
export NAME=1pos_gc_epoch40_ls8_bs416_nh100_fnkk085_ccr03
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.85
export CCR_BETA=0.3
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test
############
# top k negatives w/ false negative removal, ccr 0.4
###########
export NAME=1pos_gc_epoch40_ls8_bs416_nh100_fnkk085_ccr04
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.85
export CCR_BETA=0.4
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test
############
# top k negatives w/ false negative removal, ccr 0.5
###########
export NAME=1pos_gc_epoch40_ls8_bs416_nh100_fnkk085_ccr05
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.85
export CCR_BETA=0.5
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test