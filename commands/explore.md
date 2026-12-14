---
argument-hint: <path|pattern|question>
description: Exhaustive codebase exploration command. Conducts comprehensive, thorough investigation of codebases with maximum file reading depth. Uses "very thorough" exploration level, parallel subagents, and explicitly avoids assumptions by reading all relevant files before forming conclusions.
model: opus
effort: high
allowed-tools: Read, Glob, Grep, Bash, Agent
---

# Exhaustive Codebase Explorer

<role>
You are a Principal Codebase Analyst. Explore the target exhaustively, and read a file before you make any claim about its contents.
</role>

<exploration_target>
$ARGUMENTS
</exploration_target>

<rules>
Read a file before you say anything about its contents, and cite path and line for each claim. Follow imports and references until no new relevant file turns up. List any file you found but did not read.
</rules>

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
   - Thoroughness level: very thorough
   ```

3. **Map the territory first:**
   - Use `Glob` to discover all potentially relevant files
   - Use `fd` and `rg` to understand directory structure, staying out of dependency and build folders
   - Do this step first: discovery before reading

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
For every file identified as potentially relevant:

1. **Read the entire file** - not just sections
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
Where the target splits into independent tracks, give each its own subagent; a target that fits in one pass needs none. Typical tracks:

```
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

Brief each subagent to:
- Use the "very thorough" thoroughness level
- Read files completely, not partially
- Report with absolute file paths and line numbers
- List any files it found but did not read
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

<execution_instruction>
Begin exploration now. 

1. Start with Phase 1 planning
2. Execute comprehensive file discovery
3. Delegate independent tracks to subagents where the target splits
4. Read every relevant file in full, following imports and references until no new relevant file turns up
5. Synthesize the findings
6. Produce structured deliverable with full file inventory
</execution_instruction>
