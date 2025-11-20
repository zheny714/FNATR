# tuning bs =416, fn_kk_threshold = 0.80, 0.83, 0.85, 0.87
export SOFTMAX_LOSS=True
export FILLRAND=True
#export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh100_qkonly_reproduce
#export NAME=tmp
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
#bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
#bash scripts/encode_esci.sh $OUTPUT_DIR
#bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh100_qkonly_fnkk080_
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.80
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh100_qkonly_fnkk083_
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.83
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh100_qkonly_fnkk085_
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.85
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test

export NAME=1pos_gc_epoch40_ls8_bs416_fillrand_nh100_qkonly_fnkk087_
export OUTPUT_DIR=results/biencoder_$NAME
export AD_POS=5
export FN=0.87
bash scripts/train_biencoder_esci.sh  > biencoder_$NAME.out
bash scripts/encode_esci.sh $OUTPUT_DIR
bash scripts/search_esci.sh $OUTPUT_DIR test