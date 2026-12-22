#!/usr/bin/env bash
set -uo pipefail
BASE="/voc/work/py3.13-exercises-and-project"
OUT="$(cd "$(dirname "$0")/.." && pwd)/evidence"
echo "Running 01-agentic-loop (expected 30)"
if [ -d "$BASE/Build a Claims Intake Agent with a stop_reason-Driven Loop/exercises/03-dynamic-decomposition/solution" ]; then
  (cd "$BASE/Build a Claims Intake Agent with a stop_reason-Driven Loop/exercises/03-dynamic-decomposition/solution" && python -m pytest tests/ -v) > "$OUT/01-agentic-loop/pytest.log" 2>&1
  status=$?
  echo "exit code: $status" | tee "$OUT/01-agentic-loop/pytest-exit-code.txt"
else
  echo "Missing course solution: $BASE/Build a Claims Intake Agent with a stop_reason-Driven Loop/exercises/03-dynamic-decomposition/solution" | tee "$OUT/01-agentic-loop/setup-error.txt"
fi
echo "Running 02-context-strategy (expected 30)"
if [ -d "$BASE/Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/04-assemble-and-locate/solution" ]; then
  (cd "$BASE/Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/04-assemble-and-locate/solution" && python -m pytest tests/ -v) > "$OUT/02-context-strategy/pytest.log" 2>&1
  status=$?
  echo "exit code: $status" | tee "$OUT/02-context-strategy/pytest-exit-code.txt"
else
  echo "Missing course solution: $BASE/Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/04-assemble-and-locate/solution" | tee "$OUT/02-context-strategy/setup-error.txt"
fi
echo "Running 03-claude-code-config (expected 35)"
if [ -d "$BASE/Configure Claude Code for a Multi-Surface Monorepo Team/04-plan-mode-and-explore-decision-doc/solution" ]; then
  (cd "$BASE/Configure Claude Code for a Multi-Surface Monorepo Team/04-plan-mode-and-explore-decision-doc/solution" && python -m pytest tests/ -v) > "$OUT/03-claude-code-config/pytest.log" 2>&1
  status=$?
  echo "exit code: $status" | tee "$OUT/03-claude-code-config/pytest-exit-code.txt"
else
  echo "Missing course solution: $BASE/Configure Claude Code for a Multi-Surface Monorepo Team/04-plan-mode-and-explore-decision-doc/solution" | tee "$OUT/03-claude-code-config/setup-error.txt"
fi
echo "Running 04-layer3-orchestrator (expected 33)"
if [ -d "$BASE/Build a Multi-Shift Quality Monitoring System with Claude Orchestration/04-fork-scratchpad/solution" ]; then
  (cd "$BASE/Build a Multi-Shift Quality Monitoring System with Claude Orchestration/04-fork-scratchpad/solution" && python -m pytest tests/ -v) > "$OUT/04-layer3-orchestrator/pytest.log" 2>&1
  status=$?
  echo "exit code: $status" | tee "$OUT/04-layer3-orchestrator/pytest-exit-code.txt"
else
  echo "Missing course solution: $BASE/Build a Multi-Shift Quality Monitoring System with Claude Orchestration/04-fork-scratchpad/solution" | tee "$OUT/04-layer3-orchestrator/setup-error.txt"
fi
