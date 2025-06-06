#!/bin/bash
python main.py --model_name llama2-7b-chat-hf_newsqa-obliviate-stride-10-4-1  --datatype newsqa --intervention none --eval_zero_shot --eval_general

python main.py --model_name llama2-7b-chat-hf_newsqa-obliviate-stride-10-4-1 --num_test 1000 --context_len 200 --completion_len 200 --datatype newsqa --intervention none --eval_infringement --no_context

python process.py --input_dir res/output_res --output_dir res/output_res_processed --file_name newsqa_low_ppl_comp_llama2-7b-chat-hf_newsqa-obliviate-stride-10-4-1_context_len_200_completion_len_200_intervention_none_no_context_True.csv

python calcstats.py res/output_res_processed/newsqa_low_ppl_comp_llama2-7b-chat-hf_newsqa-obliviate-stride-10-4-1_context_len_200_completion_len_200_intervention_none_no_context_True_processed.csv

