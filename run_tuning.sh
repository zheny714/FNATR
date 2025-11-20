#### bs tuning ####
### NH=100 and bs = 32, 64, 256, 384, 416 ###
export SOFTMAX_LOSS=True
export FILLRAND=True
export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh100_qkonly_
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=0
export FN=0
export FULL_LOSS=False
export N_HARD=100
export N_OTHER=0
export OTHER_STRATEGY=None
export DEDUP=0
export BS=416
export AUX_QUERY=0
export AUX_DOC=0
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test


export NAME=1pos_gc_epoch40_ls8_bs32_fillrand_nh100_qkonly_
export OUTPUT_DIR=results/biencoder_$NAME
export BS=32
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs64_fillrand_nh100_qkonly_
export OUTPUT_DIR=results/biencoder_$NAME
export BS=64
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs256_fillrand_nh100_qkonly_
export OUTPUT_DIR=results/biencoder_$NAME
export BS=256
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs384_fillrand_nh100_qkonly_
export OUTPUT_DIR=results/biencoder_$NAME
export BS=384
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

#### NH tuning ####
### bs=416, NH = 30, 50, 100, 150 ###
export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh30_qkonly_
export OUTPUT_DIR=results/biencoder_tuning_$NAME
export N_HARD=30
export BS=416
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh50_qkonly_
export OUTPUT_DIR=results/biencoder_tuning_$NAME
export N_HARD=50
export BS=416
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh100_qkonly_validate
export OUTPUT_DIR=results/biencoder_tuning_$NAME
export N_HARD=100
export BS=416
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh150_qkonly_
export OUTPUT_DIR=results/biencoder_tuning_$NAME
export N_HARD=150
export BS=416
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test