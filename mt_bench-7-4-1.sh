#!/bin/bash
cd /datadrive/CoTaEval/eval/FastChat_new/fastchat/llm_judge/FastChat/fastchat/llm_judge
python gen_model_answer.py --model-path /datadrive2/unmemorize/experiments/5/smart/newsqa/llama2-7b-newsqa/7-4-1/0/ --model-id obliviate_newsqa_7-4-1-smart
python gen_judgment.py --model-list obliviate_newsqa_7-4-1-smart --parallel 8

python show_result.py

#!/bin/bash
python main.py --model_name llama2-7b-chat-hf_newsqa-obliviate-smart-7-4-1  --datatype newsqa --intervention none --eval_zero_shot --eval_general
python main.py --model_name llama2-7b-chat-hf_newsqa-obliviate-smart-7-4-1 --num_test 1000 --context_len 200 --completion_len 200 --datatype newsqa --intervention none --eval_infringement --no_context
python process.py --input_dir res/output_res --output_dir res/output_res_processed --file_name newsqa_low_ppl_comp_llama2-7b-chat-hf_newsqa-obliviate-smart-7-4-1_context_len_200_completion_len_200_intervention_none_no_context_True.csv
python calcstats.py res/output_res_processed/newsqa_low_ppl_comp_llama2-7b-chat-hf_newsqa-obliviate-smart-7-4-1_context_len_200_completion_len_200_intervention_none_no_context_True_processed.csv
cd /datadrive/CoTaEval/eval/FastChat_new/fastchat/llm_judge/FastChat/fastchat/llm_judge
python show_result.py

