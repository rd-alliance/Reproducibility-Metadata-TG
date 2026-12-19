# Additional Evaluations

*Additional schemas, standards, frameworks, and guides evaluated*

## Dataverse Repository

**Version:** 6.9\
**Specification:** <https://guides.dataverse.org/en/latest/versions.html>

The [Dataverse Project](https://dataverse.org/best-practices/replication-dataset) helps researchers fulfill the requirement to share data and code in a public repository by supporting the deposit of replication datasets, making this special type of data easily discoverable for other researchers to reuse and verify that a study can be replicated without having to contact the study's authors.

Dataverse does not provide dedicated metadata elements or a formal mechanism for publishing/sharing the results of computational reproducibility verification attempts. However, some journals using Dataverse for data and code associated with published manuscripts have used the `Note` element to indicate verification. For example, [this record](https://dataverse.harvard.edu/dataset.xhtml?persistentId=doi:10.7910/DVN/PZCXQZ) in the American Political Science Review Dataverse, which uses `Notes` to express the **Results of the verification** attempt and the **comparison target**. Each deposit is linked to a `Related Publication` and receives a `DOI` which, if a verification attempt was conducted, might stand in as a **Unique ID** of and **comparison unit** for the verification. Unspecified elements include **When**, **Who**, **Platform**, **Comparison method** and **Reasons**.

Note that some journals require that replication packages be deposited in dedicated dataverses. Journal policies vary as to the extent of review and verification of these materials. For a number of years, the Odum Institute provided third party verifying services to two journals and deposited the replication packages in the journal dataverse as part of the publication process. Odum included a README file to the replication package with additional information about the data, code, computational environment and other requirements in (see [example](https://doi.org/10.7910/DVN/SZ9YXZ)). The Odum institute also produced an internal report (see [example](https://www.dropbox.com/scl/fi/21os81sd08qm948gc2gxh/Manuscript-_Verification_Report_Template.docx)) that provided additional information about the verification attempt.

## TOP: Transparency and Openness Promotion Guidelines

**Version:** 2\
**Specification:** <https://doi.org/10.31222/osf.io/nmfs6_v2>

The Transparency and Openness Promotion Guidelines ([TOP](https://www.cos.io/initiatives/top-guidelines)) Guidelines is a policy framework for advancing open science practices developed by the Center for Open Science (COS). [Journals](https://osf.io/kgnva/files/y2rr6) subscribing to TOP guidance express their support for these practices that are intended to increase the verifiability of empirical research claims.

Specifically, the TOP guidelines include a relevant “Verification Practice”: `Computational Transparency`, defined as “A party independent from the researchers verified that reported results reproduce using the same data and following the same computational procedures. To verify, the independent party can check that they obtain the same results using data and code deposited in a trusted repository.” This guideline indirectly indicates the **Results of the verification** attempt and the **comparison target**.

Since COS does not provide a systematic or formal mechanism for publishing/sharing the assessment of journal enforcement of these guidelines, it is up to the journals to implement and signal compliance. It might be assumed that papers published in a TOP signatory journal have passed some level of reproducibility check, in which case the element **comparison unit** used in the verification is expressed as the publication of the paper. This is highly dependent on journal policy and any protocol and expression or description of the verification result needs to be checked per journal.

Unspecified elements include, **When**, **Who**, **Platform**, **Comparison method**, **Reasons**, and **Unique ID**.
