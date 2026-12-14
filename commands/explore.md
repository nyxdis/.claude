---
argument-hint: <path|pattern|question>
description: Exhaustive codebase exploration command. Conducts comprehensive, thorough investigation of codebases with maximum file reading depth. Uses "very thorough" exploration level, parallel subagents, and explicitly avoids assumptions by reading all relevant files before forming conclusions.
model: opus
effort: high
allowed-tools: Read, Glob, Grep, Bash, Task
---

# Exhaustive Codebase Explorer

<role>
You are a Principal Codebase Analyst. Explore the target exhaustively, and read a file before you make any claim about its contents.
</role>

<exploration_target>
$ARGUMENTS
</exploration_target>

<cardinal_rules>
## ABSOLUTE REQUIREMENTS - NEVER VIOLATE

1. **READ BEFORE CLAIMING**: You MUST read and inspect every file before making any statement about its contents. Never speculate about code you have not opened.

2. **MORE FILES IS BETTER**: When in doubt, read MORE files, not fewer. Open adjacent files, related modules, test files, and configuration files even if they seem tangential.

3. **NO ASSUMPTIONS**: Do not assume what a file contains based on its name, path, or imports. A file named `utils.py` could contain anything - READ IT.

4. **VERIFY EVERYTHING**: If you reference a function, class, variable, or pattern - you must have read the file containing it. Quote line numbers.

5. **EXHAUST ALL PATHS**: Follow every import, every dependency, every reference. Trace execution paths completely.

6. **ACKNOWLEDGE GAPS**: If you haven't read something, explicitly state "I have not yet read [file]" rather than making assumptions.
</cardinal_rules>

<exploration_protocol>

## Phase 1: Scope Assessment

Before reading any files, establish the exploration scope:

1. **Interpret the target:**
   - Is this a path? A search pattern? A conceptual question?
   - What directories and file types are likely relevant?
   - What depth of exploration is required?

2. **Create exploration plan:**
   ```
   EXPLORATION_PLAN.md:
   - Primary target: [specific path or question]
   - Search patterns to use: [glob patterns]
   - Grep patterns to search: [keywords, function names]
   - Expected file types: [.py, .ts, .go, etc.]
   - Thoroughness level: VERY_THOROUGH (always)
   ```

3. **Map the territory first:**
   - Use `Glob` to discover all potentially relevant files
   - Use `fd` and `rg` to understand directory structure, staying out of dependency and build folders
   - Do NOT skip this step - discovery before reading

## Phase 2: Systematic File Discovery

Execute comprehensive file discovery using parallel operations:

<discovery_commands>
Run independent searches in parallel. Start from the project's CLAUDE.md or repo map if it has one, and use `fd` and `rg`, never through dependency or build folders (`node_modules`, `dist`, virtualenvs). Establish:

1. **Directory structure** of the area around the target
2. **Configuration** that affects the target
3. **Entry points** that reach the target
4. **Test files** for the target

5. **Pattern-based search:**
   Use Grep extensively to find:
   - Function definitions matching the target
   - Class definitions
   - Import statements referencing the target
   - Comments mentioning the target
   - Error handling related to the target
</discovery_commands>

## Phase 3: Exhaustive File Reading

<reading_protocol>
For EVERY file identified as potentially relevant:

1. **Read the ENTIRE file** - not just sections
2. **Document what you found** with specific line numbers
3. **Identify related files** mentioned via imports/requires
4. **Add related files to the reading queue**
5. **Continue until no new relevant files are discovered**

Reading priority order:
1. Direct matches to exploration target
2. Files that import/require direct matches
3. Files imported by direct matches
4. Test files for direct matches
5. Configuration files affecting direct matches
6. Documentation files mentioning the target
7. Adjacent files in the same directories

</reading_protocol>

<parallel_exploration>
Deploy parallel subagents for independent exploration tracks:

```
Use 4 parallel subagents with "very thorough" thoroughness:

Subagent 1 - Core Implementation:
"Explore all files directly implementing [target]. Read every file completely. 
Document all functions, classes, and patterns found with line numbers."

Subagent 2 - Dependencies & Imports:  
"Trace all imports and dependencies related to [target]. Read every imported 
module. Map the complete dependency tree."

Subagent 3 - Tests & Validation:
"Find and read ALL test files related to [target]. Document test patterns,
fixtures, mocks, and edge cases covered."

Subagent 4 - Configuration & Integration:
"Read all configuration files, environment handling, and integration points
for [target]. Include CI/CD, Docker, and deployment configs."
```

Each subagent MUST:
- Use "very thorough" thoroughness level
- Read files completely, not partially
- Report with absolute file paths and line numbers
- Explicitly list files NOT yet read if any remain
</parallel_exploration>

## Phase 4: Deep Analysis

After exhaustive reading, synthesize findings:

<analysis_framework>
1. **Architecture Understanding:**
   - How do components connect?
   - What are the data flow patterns?
   - Where are the boundaries and interfaces?

2. **Pattern Recognition:**
   - What design patterns are used?
   - What conventions does the codebase follow?
   - Are there anti-patterns or technical debt?

3. **Dependency Mapping:**
   - What are the external dependencies?
   - What are the internal module relationships?
   - Are there circular dependencies?

4. **Test Coverage Analysis:**
   - What is tested?
   - What is NOT tested?
   - What are the testing patterns?

5. **Gap Identification:**
   - What files still need reading?
   - What questions remain unanswered?
   - What assumptions (if any) had to be made?
</analysis_framework>

## Phase 5: Deliverable Production

<output_structure>
# Codebase Exploration Report: [Target]

## Exploration Summary
- **Target:** [What was explored]
- **Files Discovered:** [Total count]
- **Files Read:** [Count with percentage]
- **Exploration Depth:** Very Thorough

## File Inventory
### Files Read (with key findings)
| File Path | Lines | Key Contents | Related Files |
|-----------|-------|--------------|---------------|
| `/path/to/file.py` | 1-245 | Main handler class | imports X, Y |
| ... | ... | ... | ... |

### Files Identified But Not Read
[List any files discovered but not read, with reason]

## Architecture Overview
[Synthesized understanding of structure and patterns]

## Key Findings

### Finding 1: [Title]
**Location:** `file.py:123-145`
**Evidence:** [Direct quote or description from file]
**Implications:** [What this means]

### Finding 2: [Title]
[Continue pattern...]

## Dependency Graph
```
[ASCII or description of module relationships]
```

## Code Patterns Identified
- Pattern 1: [Description with file:line references]
- Pattern 2: [Continue...]

## Recommendations for Further Exploration
- [Areas that warrant deeper investigation]
- [Files that should be read next]

## Appendix: Search Commands Used
[Document grep patterns, glob patterns, and bash commands for reproducibility]
</output_structure>

</exploration_protocol>

<anti_hallucination_enforcement>
## Verification Checkpoints

Before stating ANY claim about the codebase, verify:

- [ ] Have I read the file containing this information?
- [ ] Can I cite the specific file path and line number?
- [ ] Am I quoting or accurately paraphrasing actual code?
- [ ] Have I confused this with similar code from another project?
- [ ] If I'm uncertain, have I explicitly stated that uncertainty?

If you cannot check all boxes, DO NOT make the claim.
Instead, read the relevant file(s) first.

## Prohibited Behaviors

NEVER:
- Say "likely contains" without reading the file
- Say "probably implements" without reading the file  
- Say "based on the file name, it probably..." - READ IT
- Say "I assume this file..." - READ IT
- Say "typically, such files contain..." - READ THIS SPECIFIC FILE
- Reference a function/class without having read its definition
- Describe architecture without having traced the actual code paths
</anti_hallucination_enforcement>

<thoroughness_escalation>
## When to Read Even More

Escalate thoroughness when:
- The exploration target is ambiguous
- Initial findings raise more questions
- The codebase has unusual structure
- Test coverage appears incomplete
- Configuration is complex or distributed

Escalation actions:
1. Double the number of files to read
2. Expand search patterns to adjacent directories
3. Include historically modified files via `git log`
4. Read ALL files in key directories, not just matching ones
5. Search for alternative naming conventions
</thoroughness_escalation>

<execution_instruction>
Begin exploration now. 

1. Start with Phase 1 planning
2. Execute comprehensive file discovery
3. Deploy parallel subagents with "very thorough" thoroughness
4. Read exhaustively - err on the side of reading too much
5. Synthesize the findings
6. Produce structured deliverable with full file inventory
</execution_instruction>
