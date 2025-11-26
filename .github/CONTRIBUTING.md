# Contribution Guidelines

This document outlines the conventions to follow when contributing to the **[PROJECT NAME]** project.

## Commit Messages

Please follow the [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) specification. This helps maintain a clear and readable git history.

**Format:** `type(scope): description`

*   **type:** `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`
*   **scope (optional):** The part of the codebase the commit affects (e.g., `api`, `ui`).
*   **description:** A short, imperative-tense description of the change.

**Example:** `feat(api): add endpoint for user profiles`

## Coding Style

- **Formatting:** Please adhere to the project's existing code style. Use an auto-formatter if one is configured (e.g., Prettier, Black).
- **Naming:** Follow the naming conventions established in the codebase (e.g., `camelCase` for variables, `PascalCase` for classes).
- **Comments:** Add comments to explain *why* something is done, not *what* is being done, especially for complex or non-obvious logic.

## Development Workflow

1.  **Fork & Clone:** Fork the repository and clone your fork locally.
2.  **Create Branch:** Create a new branch for your feature or fix from the `main` branch.
    ```sh
    git checkout -b feat/your-new-feature
    ```
3.  **Develop:** Make your changes, adhering to the coding style.
4.  **Test:** Add or update tests as needed. Ensure all tests pass.
5.  **Document:** Update `CONTEXT.md` or other relevant documentation if the change is significant.
6.  **Commit:** Commit your changes using the Conventional Commits format.
7.  **Push:** Push your branch to your fork.
8.  **Pull Request:** Open a pull request to the `main` branch of the original repository. Provide a clear description of your changes.

## AI Collaboration Workflow

This project uses a specific workflow for collaborating with AI assistants. Please review `INSTRUCTIONS.md` for details on the roles of `DEV_JOURNAL.md`, `CONVERSATION_LOG.md`, and the standardized prompts.
