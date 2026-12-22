# Claude Harness Engineering Capstone

Evidence and reflection submission scaffold for four Udacity reference systems. **This archive does not include the course-provided implementations or genuine run results.** Copy the reference solutions from your Cloud Resources workspace and execute there.

## Run

```bash
source /voc/data/py313-venv/bin/activate
python --version
bash scripts/collect_tests.sh
```

The script uses the four specified final-exercise solution directories under `/voc/work/py3.13-exercises-and-project/`. It writes actual pytest output into `evidence/`. Run each system's README commands to generate live run artifacts and save them alongside logs. System 2's two output-dependent tests must be rerun after its first run.

## Requirements

- System 1: 30 tests, routing/escalation outputs, turn-by-turn `stop_reason` trace.
- System 2: 30 tests, `budget.json` showing >=50% reduction, >=5/6 evaluation answers, regression in control variant.
- System 3: 35 tests, validator OK exit 0, CLAUDE.md imports, scoped rules, command and forked skill.
- System 4: 33 tests, SQL-filtered shift, hot state under ~5 KB, recovery and fork evidence.

Complete `reflection-brief.md` using your own run outputs. Never claim a test passed unless its log demonstrates it.
