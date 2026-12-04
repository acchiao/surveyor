# surveyor

Landing zone managed by [Spacelift](https://acchiao.app.us.spacelift.io). Spacelift runs OpenTofu and holds the state, so there is no `backend` block.

## Layout

- `spacelift/`: the `surveyor` admin stack. It manages itself and is where further stacks and spaces get defined.
- `gcp/`: the `gcp` stack. It manages the GCP projects.

## Bootstrap

One-time, by hand, because a stack cannot create itself:

1. Give the Spacelift GitHub App access to this repository.
2. In Spacelift, create a stack named `surveyor` in the `root` space: repository `surveyor`, branch `main`, project root `spacelift`, vendor OpenTofu, state managed by Spacelift.
3. At the wizard's "Assign roles" step, add `Space Admin` on the `root` space. On an existing stack this is under Settings, Roles, Manage Roles.
4. Trigger a run. The plan should import the stack and update it in place. Confirm it.

After that, changes merged to `main` plan automatically and wait for confirmation.

## GCP access

The `gcp` stack runs as a service account that Spacelift owns. Its email is the `gcp_service_account_email` output of the `surveyor` stack. Spacelift mints a short-lived token per run, so no key exists.

One-time, by hand, because the stack cannot grant itself access:

```sh
gcloud projects add-iam-policy-binding PROJECT_ID \
  --member="serviceAccount:EMAIL" --role=roles/owner
gcloud billing accounts add-iam-policy-binding BILLING_ACCOUNT_ID \
  --member="serviceAccount:EMAIL" --role=roles/billing.user
```

Run the first command once per project.
