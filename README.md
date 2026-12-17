# Practice Better DevOps interview exercise

Two short, realistic examples. Everything here is made up: the org, account and resource IDs are fake, and the app source is left out. Use your editor and any AI tools you'd normally use, and think out loud. We care more about how you work and what you'd check than about finishing.

Most of the platform runs on EC2 in Auto Scaling groups behind an ALB, deployed with CodeDeploy. We're improving our GitHub Actions pipelines and bringing hand-made infrastructure under Terraform.

```
.github/workflows/deploy.yml   build, push and deploy reporting-worker
Dockerfile                     reporting-worker image
appspec.yml                    CodeDeploy hooks
scripts/start.sh               run on each instance by CodeDeploy
infra/prod/                    existing prod Terraform
infra/prod/sg-describe.json    a security group created in the AWS console
```

## Example 1: Improve a GitHub Actions build and deploy

`reporting-worker` serves report downloads over HTTPS. It runs as a Docker container on Linux EC2 instances in an Auto Scaling group behind the ALB. `deploy.yml` builds the image from `Dockerfile`, pushes it to ECR and deploys it with CodeDeploy, which runs `scripts/start.sh` on each instance as set in `appspec.yml`.

It works. Tell us everything you'd improve across these four files, most important first.

## Example 2: Work in the prod Terraform

`infra/prod/` is part of our prod Terraform, applied by CI from merged PRs. `sg-describe.json` is the current state of a security group that was created by hand in the AWS console.

We'll give you a few changes to make here during the interview.
