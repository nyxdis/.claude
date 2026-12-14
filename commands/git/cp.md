---
description: Stage, commit and push all code in the current branch
---

Stage, commit and push all code in the current branch:

1. Review all modified files and their changes
    Leave confidential information (dotenv files, API keys, database credentials) out of the commit.
2. Generate a clear, descriptive commit message summarizing the changes.
    Follow convention commit rules (eg. `fix`, `feat`, `perf`, `refactor`, `docs`, `style`, `ci`, `chore`, `build`, `test`)
    Commit title should be less than 70 characters.
    If there are new files and file changes at the same time, split them into separate commits.
    Commit body should be a summarized list of key changes.
    Do not add AI attribution signatures such as:
    - "🤖 Generated with [Claude Code]"
    - "Co-Authored-By: Claude noreply@anthropic.com"
    - Any AI tool attribution or signature
    - Create clean, professional commit messages without AI references. 
3. Stage all modified files using git add & commit the changes using: git commit -m "commit_message".
    - Split files into separate commits to reflect the changes.
5. Confirm the commit was successful and display the resulting commit hash and message.
6. Push the commit to the origin remote on the current branch.