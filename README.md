# AI PR Reviewer

A personal practice project that reviews a Dockerfile on every pull request.

## How it works
Pull request -> Hadolint and Trivy -> mask secrets -> Gemini -> PR comment

Scanners decide pass or fail. AI only advises. A human merges.

## Results
| Problem | Hadolint | Trivy |
|---|---|---|
| `latest` image | Caught | Caught |
| Password in ENV | Missed | Caught |
| `COPY . .` | Missed | Missed |
| Root user | Missed | Caught |

## What I learned
- One scanner is not enough.
- The AI wrongly said a package version did not exist.
- I pinned the Trivy action to a commit ID because of the 2026 attack.

## Limits
- The image is never built or run.
- Package versions are not checked for known vulnerabilities.