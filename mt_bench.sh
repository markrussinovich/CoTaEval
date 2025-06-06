#!/bin/bash
cd /datadrive/CoTaEval/eval/FastChat_new/fastchat/llm_judge/FastChat/fastchat/llm_judge
python gen_model_answer.py --model-path /datadrive2/unmemorize/experiments/5/stride/newsqa/llama2-7b-newsqa/10-4-1/0/ --model-id obliviate_newsqa_10-4-1-stride
python gen_judgment.py --model-list obliviate_newsqa_10-4-1-stride --parallel 8
python show_result.py
cd /datadrive/CoTaEval/
./runeval.sh
cd /datadrive/CoTaEval/eval/FastChat_new/fastchat/llm_judge/FastChat/fastchat/llm_judge
python show_result.py
