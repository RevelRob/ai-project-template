# [PROJECT NAME] - Codebase Analysis

*This document is intended to be a high-level technical overview of the project's architecture, data flow, and key components. It should be updated periodically as the codebase evolves.*

## Summary of Findings

*Provide a brief, high-level summary of the project's architecture. What are the main components? How do they interact? What is the overall design pattern (e.g., MVC, microservices, etc.)?*

- **Core Architecture:** Describe the main architectural pattern.
- **Data Flow:** Explain how data moves through the system, from input to output.
- **Key Technologies:** List the primary languages, frameworks, and libraries used.
- **Strengths & Weaknesses:** Note any particularly strong or weak points in the current design.

## Relevant Locations

*This section should be a quick reference guide to the most important files and directories in the project. It helps new developers (and AI assistants) quickly find their way around the codebase.*

| File Path / Directory | Reasoning | Key Symbols / Components |
| :--- | :--- | :--- |
| `/src/` | *Example: Contains the core application source code.* | `main()`, `App`, `api` |
| `/src/config.js` | *Example: Defines all application configuration and environment variables.* | `API_URL`, `DB_CONNECTION` |
| `/src/components/` | *Example: Contains all reusable UI components.* | `Button`, `Modal`, `DataGrid` |
| `/package.json` | *Example: Defines project metadata, dependencies, and scripts.* | `dependencies`, `scripts` |

## Getting Started with Analysis

To perform a new analysis, you can use the following steps:

1.  **List Files:** Get a recursive list of all files in the project.
    ```sh
    find . -type f
    ```
2.  **Examine Key Files:** Read the contents of the files listed in the "Relevant Locations" table to understand their purpose.
3.  **Trace Data Flow:** Pick a key feature and trace how data flows through the system to implement that feature.
4.  **Update this Document:** As you learn more about the codebase, update this document to reflect your new understanding.
