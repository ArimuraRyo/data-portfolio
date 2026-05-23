# Ethical Practice in Health Data Contexts
### Applying the AIATSIS Code of Ethics to Primary Health Network Reporting

**Author:** Ryo Arimura | Student ID: 14624338  
**Subject:** 43030 Professional Practice in Computing — UTS

---

## Introduction

This reflection applies the AIATSIS Code of Ethics for Aboriginal and Torres Strait Islander Research (AIATSIS, 2020) to a hypothetical data reporting scenario at WentWest, the Primary Health Network (PHN) for Western Sydney. The scenario involves producing a health needs report using aggregated patient data from GP practices in the region, including practices serving Aboriginal and Torres Strait Islander communities.

The purpose of this reflection is not to produce a compliance checklist, but to demonstrate that ethical responsibility in data work extends well beyond technical accuracy — into questions of governance, community voice, and the longer-term consequences of how data is framed and used.

---

## The Scenario

WentWest is preparing an annual health needs assessment that will inform commissioning decisions — that is, decisions about which health services receive funding in Western Sydney. The report will include data on chronic disease prevalence, service utilisation rates, and unmet need, disaggregated by geographic area, age, and cultural background.

As the Data Analyst responsible for producing this report, I have access to de-identified patient data from participating GP practices, hospital admission data, and a community health survey. The report will be published publicly and shared with government health agencies.

---

## Applying the AIATSIS Code of Ethics

### 1. Respect and Recognition of Rights

The AIATSIS Code establishes that Aboriginal and Torres Strait Islander peoples have the right to self-determination over research that involves their communities and data (AIATSIS, 2020, Principle 1). In this scenario, this means that producing and publishing health data about Indigenous communities — even aggregated and de-identified data — without community involvement is not ethically neutral.

A technically correct analysis that shows, for example, high rates of diabetes in a particular suburb could be framed in ways that stigmatise a community or that ignore the structural factors (access to healthy food, historical displacement, underfunding of services) that produce those outcomes. Respecting Indigenous rights means ensuring that Indigenous community representatives have input into how data about their communities is framed before it is published.

**Practical implication:** Before finalising the report, I would need to confirm with WentWest whether community consultation has occurred with relevant Aboriginal Community Controlled Health Organisations (ACCHOs) in the region, and whether they have had the opportunity to review how their community's data is represented.

### 2. First Do No Harm

The Code's second principle requires researchers and analysts to actively consider whether their work could cause harm, embarrassment, or disadvantage to communities (AIATSIS, 2020, Principle 2). In health data contexts, harm can occur even through accurate reporting — for example, if high disease prevalence data is used to justify reducing rather than increasing services, or if geographic disaggregation inadvertently identifies small communities despite de-identification.

**Practical implication:** I would need to consider whether small cell sizes in any suburb-level analysis could effectively re-identify community members, and apply suppression rules (e.g., suppressing counts below 5) consistent with ABS standards for Indigenous data.

### 3. Equitable Sharing of Benefits

The AIATSIS Code requires that research benefits are shared with, not simply extracted from, communities (AIATSIS, 2020, Principle 4). In a commissioning context, the intended benefit of the health needs assessment is improved service funding. Ethical practice requires transparency about how the report's findings will translate into funding decisions, and whether communities have input into those decisions — not just into the data collection.

**Practical implication:** The report should include a plain-language summary accessible to community members, and the commissioning process should include mechanisms for Aboriginal community organisations to respond to the report's findings before funding decisions are made.

---

## Reflection

Before studying the AIATSIS Code, I understood 'ethical data practice' primarily as a matter of individual conduct — do not misrepresent data, protect privacy, be transparent about methods. This remains important, but it is insufficient in a health context involving Indigenous communities.

The more challenging realisation is that a technically impeccable analysis can still cause harm if it is produced without community involvement, published without community input into framing, or used in decision-making processes that communities have no power to influence. Indigenous data sovereignty is not a constraint on good data analysis; it is a condition for good data analysis in these contexts.

As an aspiring Data Analyst, this means that becoming competent involves more than mastering SQL and Python. It requires developing the professional judgment to ask: whose data is this? Who benefits from this analysis? Who was involved in deciding what questions to ask? These questions belong in my professional practice from the beginning of my career, not as an afterthought.

---

## References

AIATSIS. (2020). *AIATSIS Code of Ethics for Aboriginal and Torres Strait Islander Research*. Australian Institute of Aboriginal and Torres Strait Islander Studies. https://aiatsis.gov.au/research/ethical-research/code-ethics

Kukutai, T., & Taylor, J. (Eds.). (2016). *Indigenous Data Sovereignty: Toward an Agenda*. ANU Press. https://doi.org/10.22459/CAEPR38.11.2016

Walter, M., & Andersen, C. (2013). *Indigenous Statistics: A Quantitative Research Methodology*. Left Coast Press.
