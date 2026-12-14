---
description: Commit the current changes, one commit per logical change, and push the current branch
---

Commit the current changes and push the current branch:

1. Review all modified files and their changes
    Leave confidential information (dotenv files, API keys, database credentials) out of the commit.
2. Generate a clear, descriptive commit message summarizing the changes.
    Follow convention commit rules (eg. `fix`, `feat`, `perf`, `refactor`, `docs`, `style`, `ci`, `chore`, `build`, `test`)
    Commit title should be less than 70 characters.
    If the changes cover more than one logical change, plan one commit for each.
    Commit body should be a summarized list of key changes.
    Do not add AI attribution signatures such as:
    - "🤖 Generated with [Claude Code]"
    - "Co-Authored-By: Claude noreply@anthropic.com"
    - Any AI tool attribution or signature
    - Create clean, professional commit messages without AI references. 
3. For each planned commit, stage its files with git add and commit them with git commit -m "commit_message".
4. Confirm each commit was successful and display the resulting commit hash and message.
5. Push the commits to the origin remote on the current branch.