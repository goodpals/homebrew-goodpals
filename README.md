# Goodpals brew tap

## How do I install these formulae?
`brew install goodpals/goodpals/<formula>`

## What's in here?
| Name | Status | Description |
| --- | --- | --- |
| [`simcleaner`](https://github.com/goodpals/simcleaner) | Good | CLI tool for cleaning iOS simulator devices & runtimes |
| [`yot`](https://github.com/goodpals/ye_olde_todos) | Good | Ye Olde Todos: tool for finding todo comments in code and sorting them by age |
| [`tuna`](https://github.com/goodpals/tuna) | WIP | CLI guitar tuner |
| [`barcoder`](https://github.com/goodpals/barcoder) | Inactive | Simple CLI barcode generator |

## Updating formulae (maintainer instructions)
This section is just for Alex/Cal/Steve so we don't forget.

- Make sure the tool's repo has a release+tag
- Run `bin/bump Formula/something.rb x.y.z`
- Make a PR for this with name like '<formula> x.y.z'
- Wait for CI to pass
- Trigger the `brew pr-pull` workflow with the PR number (Actions → `brew pr-pull` → Run workflow, or `gh workflow run` interactively, or `gh workflow run publish.yml -f pull_request=<num>`).
- The bot will bottle, push to `main`, and close the PR—don't merge or close it manually, do not merge or close manually after adding the label!
