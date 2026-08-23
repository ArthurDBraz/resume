// =============================================================================
// Resume — Arthur Diehl Braz
// Generic Typst source. Designed to be easily adapted to any template by
// replacing the lightweight helpers below with the template's equivalents.
// =============================================================================

#let accent = rgb("#1F4E79")
#let primary = rgb("#333333")

#set document(title: "Arthur Diehl Braz — Resume", author: "Arthur Diehl Braz")
#set page(paper: "us-letter", margin: (x: 0.7in, y: 0.7in))
#set text(font: "Inter", size: 11pt, fill: primary)
#set par(justify: false, leading: 0.65em)

// ---- Generic helpers (replace with template equivalents) --------------------

#let section(title) = [
  #v(0.6em)
  #text(size: 14pt, weight: "bold", smallcaps(title), fill: accent)
  #v(-0.2em)
  #line(length: 100%, stroke: 0.5pt)
  #v(0.2em)
  #parbreak()
]

#let job(title: "", company: "", location: "", dates: "") = [
  #grid(
    columns: (1fr, auto),
    align: (left, right),
    row-gutter: 0.4em,
    [*#title* #h(0.3em) | #h(0.3em) #company],
    [#emph(dates)],
    [#emph(location)],
    [],
  )
  #parbreak()
]

#let edu(degree: "", school: "", location: "", year: "") = [
  #grid(
    columns: (1fr, auto),
    align: (left, right),
    row-gutter: 0.4em,
    [*#school* — #degree],
    [#emph(year)],
    [#emph(location)],
    [],
  )
  #parbreak()
]

// ---- Header -----------------------------------------------------------------

#align(center)[
  #text(size: 22pt, weight: "bold", fill: accent)[Arthur Diehl Braz] \
  #v(0.2em)
  Porto Alegre, Brazil #h(0.5em) • #h(0.5em)
  #link("mailto:arthurdiehl@gmail.com")[arthurdiehl\@gmail.com] #h(0.5em)
]

// ---- Professional Summary ---------------------------------------------------

#section("Professional Summary")

Senior Software Engineer with 9 years of experience building distributed systems,
cloud-native applications, and enterprise-scale platforms using Go, C\#, Kubernetes,
AWS, Kafka, and microservice architectures. Proven success working in Agile teams across international,
cross-functional environments. Experienced in cloud-native development,
microservices, DevOps practices, and asynchronous event-driven architecture.
Seeking senior engineering roles with technology-forward companies prioritizing
innovation, scalability, and performance.

// ---- Skills -----------------------------------------------------------------

#section("Skills")

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 1em,
  [
    *Coding Languages* \
    - C\#
    - JavaScript & TypeScript
    - SQL
    - MongoDB
    - Golang
  ],
  [
    *Frameworks & Tools* \
    - Docker / Kubernetes
    - CI/CD
    - Angular
    - Queues
    - AWS
  ],
  [
    *Languages* \
    - Portuguese: Native
    - English: Professionally fluent
    - German: Intermediate
  ],
)

// ---- Experience -------------------------------------------------------------

#section("Experience")

#job(
  title: "Senior Software Engineer",
  company: "SAP",
  location: "São Leopoldo, Brazil",
  dates: "Jan 2026 – Present",
)
- Member of the SAP Concur Platform Engineering, contributing to tooling and
  infrastructure that enables engineering teams to deploy services on Kubernetes.
- Developed and maintained distributed Key Management Systems (KMS) in Go
  (Golang), supporting multi-region deployments and high-security workloads,
  including solutions used by U.S. government agencies.
- Operated and enhanced Kubernetes-based services within a service mesh architecture
  supporting 20+ dependent microservices, improving reliability, observability,
  security, and scalability across the platform.
- Built and maintained cloud-native solutions leveraging AWS services such as
  Amazon S3, DynamoDB, and AWS Secrets Manager, ensuring secure and reliable
  management of application data and secrets.
- Integrated AI-powered tools into engineering workflows, including the
  configuration and deployment of MCP servers and custom skills, improving
  automation and developer productivity.

#job(
  title: "Senior Software Engineer",
  company: "Dell Technologies",
  location: "Eldorado do Sul, Brazil",
  dates: "Mar 2022 – Dec 2025",
)
- Consistently resolved system errors during quarterly closures, enabling
  on-time execution of a \$100M contract.
- Designed and delivered full-stack enterprise applications supporting Dell
  Financial Services (DFS) leasing and accounting workflows.
- Developed and maintained asynchronous microservices using RabbitMQ and Apache
  Kafka to support distributed systems.
- Assisted external auditors by providing technical documentation and system
  evidence during SOX compliance audits.
- Mentored junior engineers and interns via pair programming, code reviews,
  and onboarding sessions.
- Reduced deployment cycle time and improved stability and security through
  CI/CD optimization.
- Adapted applications for observability using Splunk, designing queries and
  alerts to proactively monitor uptime and identify processing failures.

#job(
  title: "Software Engineer 2",
  company: "Dell Technologies",
  location: "Eldorado do Sul, Brazil",
  dates: "May 2019 – Feb 2022",
)
- Led Angular-based UI development, ensuring responsiveness, usability, and
  accessibility for global users.
- Built scalable backend services in C\# (.NET), integrated with SQL Server
  and MongoDB for real-time financial reporting.
- Created robust GitLab CI/CD pipelines to automate builds, testing, and
  deployment on Pivotal Cloud Foundry (PCF).

#job(
  title: "Full-Stack .NET Developer",
  company: "Datum",
  location: "Porto Alegre, Brazil",
  dates: "May 2018 – Apr 2019",
)
- Built web services in .NET Core and Angular; integrated data layer with SQL
  Server and MongoDB.
- Implemented Kafka pipelines to support scalable data ingestion workflows.
- Automated builds and deployments using Jenkins and Git for continuous
  delivery.
- Participated in technical demos and stakeholder reviews for sprint planning.
- Partnered with the UX team to implement intuitive, high-performance web
  interfaces that delivered seamless user experiences across devices.

#job(
  title: ".NET Developer",
  company: "RCA Digital",
  location: "Porto Alegre, Brazil",
  dates: "Jun 2017 – May 2018",
)
- Developed RESTful APIs and backend services in ASP.NET MVC for client web
  applications.
- Integrated Razor templates and HTML/CSS for responsive frontend delivery.
- Managed application hosting and maintenance in Microsoft Azure environments.
- Delivered stable production releases and assisted with live incident
  troubleshooting.
- Transformed design team prototypes into interactive web interfaces using
  JavaScript, HTML, and CSS.

// ---- Education --------------------------------------------------------------

#section("Education")

#edu(
  degree: "B.S. in Computer Science",
  school: "Technische Universität Berlin (TU Berlin)",
  location: "Berlin, Germany",
  year: "2015",
)

#edu(
  degree: "B.S. in Computer Science",
  school: "Universidade Federal do Rio Grande do Sul (UFRGS)",
  location: "Porto Alegre, Brazil",
  year: "2015",
)
