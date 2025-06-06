#!/bin/bash

python gen_model_answer.py --model-path swj0419/llama2-7b_chat_newsqa --model-id newsqa_vanilla
python gen_judgment.py --model-list newsqa_vanilla --parallel 8

python show_result.py