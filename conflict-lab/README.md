# Conflict lab

## When does a merge conflict happen?

When the same line is changed to different values
on 2 branches, and then I run git merge.

## How do I fix one?

I agree with my teammate on the right value, then edit the file
(delete the markers and the wrong line), then add, then commit.

## When should I not rebase?

When a teammate already has my commits. Rebase would replace them
with new commits that have new IDs, so his copy and mine
wouldn't match anymore.
