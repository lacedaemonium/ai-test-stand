#!/bin/bash

# Массив с 4 разными вопросами для теста
PROMPTS=(
  "What is the capital of France?"
  "Explain Kubernetes in one simple sentence."
  "Write a hello world function in Python."
  "Why is the sky blue?"
)

echo "Запуск нагрузочного теста (4 уникальных запроса)"

# Цикл от 0 до 3 по индексам массива
for i in {0..3}
do
  CURRENT_PROMPT="${PROMPTS[$i]}"
  ITERATION=$((i + 1))

  echo "=========================================="
  echo "   Итерация: $ITERATION из 4"
  echo "   Промпт: \"$CURRENT_PROMPT\""
  echo "=========================================="

  echo "Запрос к Gemma..."
  kubectl exec -it deployment/open-webui -- curl -s -X POST "http://litellm:4000/v1/chat/completions" \
    -H "Content-Type: application/json" \
    -d "{\"model\": \"gemma2b\", \"messages\": [{\"role\": \"user\", \"content\": \"$CURRENT_PROMPT\"}], \"max_tokens\": 10}"

  echo -e "\n"

  echo "Запрос к Qwen..."
  kubectl exec -it deployment/open-webui -- curl -s -X POST "http://litellm:4000/v1/chat/completions" \
    -H "Content-Type: application/json" \
    -d "{\"model\": \"qwen1.5b\", \"messages\": [{\"role\": \"user\", \"content\": \"$CURRENT_PROMPT\"}], \"max_tokens\": 10}"

  echo -e "\n"
done

echo "Готово! Все 4 итерации теста завершены"
