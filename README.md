# surveyor

Landing zone managed by [Spacelift](https://acchiao.app.us.spacelift.io). Spacelift runs OpenTofu and holds the state, so there is no `backend` block.

## Layout

- `spacelift/`: the `surveyor` admin stack. It manages itself and is where further stacks and spaces get defined.

## Bootstrap

One-time, by hand, because a stack cannot create itself:

1. Give the Spacelift GitHub App access to this repository.
2. In Spacelift, create a stack named `surveyor` in the `root` space: repository `surveyor`, branch `main`, project root `spacelift`, vendor OpenTofu, state managed by Spacelift.
3. At the wizard's "Assign roles" step, add `Space Admin` on the `root` space. On an existing stack this is under Settings, Roles, Manage Roles.
4. Trigger a run. The plan should import the stack and update it in place. Confirm it.

After that, changes merged to `main` plan automatically and wait for confirmation.
