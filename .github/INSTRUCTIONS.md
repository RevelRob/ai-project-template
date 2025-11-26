# AI Collaboration Workflow Instructions

This document explains how to use the files in this template to streamline your development process, especially when collaborating with an AI assistant. This workflow is designed to ensure context is never lost between sessions and that the project's history is well-documented.

## The Core Idea

The goal is to maintain a set of "context files" that the AI can review at the start of each session. This allows the AI to get up to speed quickly on the project's status, history, and conventions, leading to more efficient and accurate assistance.

## The Files

Here's a breakdown of each file and its purpose:

### 1. `STARTING_PROMPT.txt`
- **What it is:** A pre-written prompt to start a new session with your AI assistant.
- **How to use it:** At the beginning of a new conversation, copy the entire content of this file and paste it as your first message. This directs the AI to read all the other context files.

### 2. `COMMIT_PROMPT.txt`
- **What it is:** A pre-written prompt for when you are ready to commit your work.
- **How to use it:** When you've reached a good stopping point and want to commit, copy and paste the content of this file. The AI will then perform a "pre-commit sequence": updating logs, reviewing changes, and generating a commit message for you.

### 3. `CONTRIBUTING.md`
- **What it is:** Standard contribution guidelines for your project.
- **How to use it:** Define your project's coding standards, commit message format (like [Conventional Commits](https://www.conventionalcommits.org/)), and development workflow. The AI will use this to ensure its contributions match your project's style.

### 4. `CHANGELOG.md`
- **What it is:** The **user-facing** log of changes.
- **How to use it:** Record high-level features, bug fixes, and breaking changes for each version of your project. This is what your users will see.

### 5. `CONTEXT.md`
- **What it is:** The **developer-facing** log of technical decisions.
- **How to use it:** This is the project's technical history. Use it to document *why* architectural decisions were made, how major bugs were fixed, and the reasoning behind significant refactors. It helps avoid repeating past mistakes and gives context to the codebase.

### 6. `DEV_JOURNAL.md`
- **What it is:** A log of your development sessions.
- **How to use it:** At the end of each work session, you and the AI will add a new entry summarizing what was accomplished, any open questions, and the goals for the next session. It's like a daily stand-up meeting with yourself and the AI.

### 7. `CONVERSATION_LOG.md`
- **What it is:** A complete transcript of your interactions with the AI.
- **How to use it:** This is the ultimate source of truth for your collaboration. The AI should update this file after every interaction, providing a detailed record that can be reviewed if any context is lost or if you need to recall a specific piece of information.

### 8. `ANALYSIS.md`
- **What it is:** A high-level technical overview of the project.
- **How to use it:** The AI will use this file to understand the project's architecture, data flow, and key components. It's a living document that should be updated as the project evolves.

### 9. `TODO.md`
- **What it is:** Your project's to-do list.
- **How to use it:** Keep track of planned features, bugs, and tasks that are in progress. This helps you and the AI prioritize work.

### 10. `diffs/` (Directory)
- **What it is:** A directory containing a diff file for every commit made.
- **How to use it:** After each commit, a file named `<commit-hash>.diff` is created here. This provides a granular, commit-by-commit history of all changes, which is invaluable for debugging and understanding the evolution of the code.

### 11. `commit_message.txt`
- **What it is:** A temporary file to hold the generated commit message.
- **How to use it:** After you run the `COMMIT_PROMPT.txt`, the AI will write the proposed commit message here for your review before you commit it.

## The Workflow in Practice

1.  **Start a Session:** Copy/paste `STARTING_PROMPT.txt` into your chat with the AI.
2.  **Work on your code:** Collaborate with the AI on your tasks.
3.  **Commit your work:**
    a. Tell the AI you're ready to commit by pasting the content of `COMMIT_PROMPT.txt`.
    b. The AI updates the logs (`DEV_JOURNAL.md`, `CONTEXT.md`, etc.).
    c. The AI generates a commit message and saves it to `commit_message.txt`.
    d. You review the message, `git add .`, and `git commit -F commit_message.txt`.
    e. You inform the AI that the commit is done.
    f. The AI generates the diff file for the new commit and saves it in the `diffs/` directory.
4.  **Repeat.**
