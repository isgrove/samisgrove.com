#import "@preview/basic-resume:0.2.10": *

#let name = "Sam Isgrove"
#let location = "Sydney, NSW"
#let email = "samis@hey.com"
#let github = "github.com/isgrove"
#let linkedin = "linkedin.com/in/isgrove"
#let phone = "+61 451 312 905"

#show: resume.with(
  author: name,
  location: location,
  email: email,
  github: github,
  linkedin: linkedin,
  phone: phone,
  accent-color: "#0049c6",
  font: "New Computer Modern",
  paper: "a4",
  author-position: left,
  personal-info-position: left,
  lang: "en",
)

/*
* Lines that start with == are formatted into section headings
* You can use the specific formatting functions if needed
* The following formatting functions are listed below
* #edu(dates: "", degree: "", gpa: "", institution: "", location: "")
* #work(company: "", dates: "", location: "", title: "")
* #project(dates: "", name: "", role: "", url: "")
* #extracurriculars(activity: "", dates: "")
* There are also the following generic functions that don't apply any formatting
* #generic-two-by-two(top-left: "", top-right: "", bottom-left: "", bottom-right: "")
* #generic-one-by-two(left: "", right: "")
*/

== Skills
- *Languages & Frameworks:* C\# (.NET 8), ASP.NET Core, TypeScript/JavaScript, Hono, Python, SQL, Lua
- *Cloud:* Azure (App Service, Functions, Service Bus, SignalR, Confidential Compute), Cloudflare, OCI
- *Data & Messaging:* PostgreSQL (pgvector), SQL Server, MongoDB, SQLite, MassTransit
- *DevOps:* Terraform, Ansible, Docker, GitHub Actions, Azure DevOps, Kargo, Linux (Ubuntu, RHEL)
- *Security:* Confidential computing (#link("https://www.amd.com/en/developer/sev.html")[AMD SEV]), end-to-end encryption, zero-knowledge design
- *Compliance environments:* SOC 2 Type II, PCI DSS, IRAP PROTECTED

== Work Experience

#work(
  company: "Monoova",
  location: "Sydney, NSW",
  title: "Software Engineer",
  dates: dates-helper(start-date: "Jul 2025", end-date: "Jul 2026"),
)
- Built .NET microservices, deployed on Kubernetes (AKS), for a SOC 2 Type II and PCI DSS payments platform, including a Confirmation of Payee (CoP) API.
- Helped split the monolith into independent microservices, cutting release cycles from months to days because QA could test and ship each component on its own.
- Built a gateway service over Cuscal's banking APIs, so new API versions required for compliance could be adopted quickly, often at short notice.
- Added card pre-authorisation with deferred capture (hold funds now, charge later) via Primer, and extended the Merchant SDK, the sample integration clients build from, in TypeScript and C\#.
- Led the move of source repositories and CI/CD from Azure DevOps to GitHub, GitHub Actions and Kargo.

#work(
  company: "DekkoSecure",
  location: "Sydney, NSW",
  title: "Software Engineer",
  dates: dates-helper(start-date: "Jun 2021", end-date: "Jul 2025"),
)
- Implemented confidential computing (AMD SEV) for document collaboration and media playback, letting finance, defence, law-enforcement and healthcare customers move to the cloud while meeting data sovereignty rules.
- Designed an event-driven, end-to-end encrypted full-text search service on Azure Confidential Compute and Service Bus, with sub-second queries and no exposure of document contents (zero-knowledge).
- Led a migration to a multi-cloud architecture (Azure + OCI) with Terraform and Ansible, cutting cloud spend by 50% while absorbing a 3× increase in customer demand with no service disruption.
- Built Ember.js and ASP.NET Web API applications on Azure App Service that achieved #link("https://www.cyber.gov.au/irap")[IRAP PROTECTED] certification, opening the government and defence market.
- Built a serverless .NET 8 Azure Function that combined data from the production database, HubSpot and Stripe into per-tenant snapshots in Cosmos DB, which solutions engineers used to find expansion opportunities.

== Projects

#project(
  name: "Art Explore",
  url: "art-explore.com",
  dates: dates-helper(start-date: "Nov 2026", end-date: "Present"),
)
- Built a web app to explore *1.6M+ public-domain works* from 50+ collections by fame, search and similarity.
- Built a resumable Python ingestion pipeline with 25+ importers (museum APIs, bulk dumps, OAI-PMH, Wikidata) that hashes content and images, so reruns redo only changed work and duplicates are caught.
- Sped up image fetching 42× with concurrent downloads and batched writes, saturating source rate limits.
- SigLIP2 image embeddings computed on serverless GPUs (Modal); similar works served from a pgvector HNSW index by a TypeScript (Hono) API on Cloudflare Workers with edge caching. React on Cloudflare Pages, images on R2.

#project(
  name: "chat.nvim",
  url: "github.com/isgrove/chat.nvim",
  dates: dates-helper(start-date: "2024", end-date: "2025"),
)
- Lua plugin for command-driven AI coding in Neovim, with one interface over OpenAI, Anthropic and Azure.

== Community

#project(
  role: "Co-founder",
  name: "Matcha Monday",
  url: "matchamonday.net",
  dates: dates-helper(start-date: "2023", end-date: "Present"),
)
- Co-founded a weekly morning meetup in Sydney for founders, builders and artists, with occasional meetups in SF and NYC too. Collaborated with other members on the site and built its photo feed (Cloudflare Workers, D1, R2).

== Education

#edu(
  institution: "TAFE NSW",
  location: "Sydney, NSW",
  dates: dates-helper(start-date: "Jun 2021", end-date: "Jun 2022"),
  degree: "Diploma of Software Development & Cert IV in Programming",
)
