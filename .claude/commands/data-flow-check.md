---
description: Validate DATA_FLOW.md against the repository and correct material gaps
---

# `/data-flow-check`

Review this repository's `DATA_FLOW.md` against the actual repository contents.

The purpose of the review is to catch omissions or unsupported assertions that would make the document misleading when combined with data-flow summaries from other repositories.

Concentrate on cross-system relationships.

Specifically search for important references that may have been missed:

* HTTP/HTTPS URLs and hostnames
* S3 buckets, keys and key prefixes
* database hosts, schemas, tables and views
* input and output filenames
* API routes
* ports
* cron/scheduling configuration
* Docker and deployment configuration
* environment variables controlling data locations
* CloudFront, ALB, EC2, ECS, Lambda, RDS, Varnish, Apache/Nginx or DNS references
* generated files or intermediate data products
* names of other internal repositories or applications

Then evaluate whether `DATA_FLOW.md` correctly describes:

**inputs → transformations → outputs → consumers**

Pay special attention to claims about where something runs and who consumes an output. These are easy to infer incorrectly.

Update `DATA_FLOW.md` to correct material problems or omissions.

Do not expand it merely to document more implementation detail.

At the end, report:

1. material omissions you found,
2. assertions you downgraded from Observed to Inferred or Unknown,
3. remaining uncertainties that probably require evidence outside this repository.

