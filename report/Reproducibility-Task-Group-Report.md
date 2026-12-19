---
title: Reproducibility Metadata Task Group Report
author:
- RDA Metadata Interest Group
- RDA Reproducibility Interest Group
date: December 2026

lang: en-US
mainfont: Roboto
monofont: Roboto Mono
monofontoptions:
- FakeStretch=0.9
fontsize: 12pt
geometry:
- hmargin=30mm
- tmargin=25mm
secnumdepth: 3
block-headings: true
cref: true
figPrefix:
- Figure
- Figures
secPrefix:
- section
- sections
tblPrefix:
- Table
- Tables
...

\begingroup\raggedright

Editors

: Alex Ball, Limor Peer

Contributors

: Claire Austin, Alex Ball, Ramiro Bravo, Lauren Cadwallader, Dominique Charles, Romain David, Jan Dvorak, Patricia Feeney, Mandy Gooch, Tomasz Miksa, Daniel Nüst, Milan Ojsteršek, Limor Peer, Stephen Richard, Dhwani Solanki, Slava Tykhonov

\endgroup

| Version  | Date | Description |
| :--- | :--- | :---------- |
| Version 1 | 2026-03-13 | DRAFT to be presented at VP26 |
| Version 2 | 2026-09-28 | Added section on evaluation of quality |

# Introduction

Assessing computational reproducibility involves using the data and code that originally produced the results described in a given article, according to the reported methodology. These materials are referred to as a *research compendium*; alternative names include a replication file, replication package, or reproducibility file bundle [@willis2020tbv].

While metadata to describe these materials as digital objects – data and code – exists, it may not be clear how to express “reproducibility metadata,” that is, structured information that describes either the *potential for* or the *verification of* the computational reproduction of the reported results. In other words, data producers may not know how to encode in metadata all the information necessary for a third party to attempt the reproduction of a computation; and those performing such an attempt may not know how to encode in metadata the results of that attempt, so they can be used to test the validity of the associated scientific claims. This topic was identified as a priority for the [Reproducibility IG](https://www.rd-alliance.org/groups/reproducibility-ig/) at a session on *Reproducibility at RDA and beyond: What do we know and what do we need* during the 23rd RDA Plenary [@peer2024rrb].

The Reproducibility IG began working closely with the [Metadata IG](https://www.rd-alliance.org/groups/metadata-ig/) – expert in all aspects of metadata for research data bar none, and whose mission includes coordinating the efforts of other RDA groups concerned with metadata to produce a coherent approach to metadata – and the co-chairs of both groups agreed to join forces to explore this topic. During the 24th RDA Plenary, the two IGs held a Birds-of-a-Feather session on *Metadata for Reproducibility* [@ball2025mfr]. Following the BoF, in October 2025, the two IGs created a task group motivated by the following questions: What are the standard elements that constitute reproducibility metadata? Can we identify metadata schemas that already include these elements?

The term *reproducibility* in this context requires further definition. Reproducibility refers to the ability to verify scientific claims using the same materials used by the scientists who made the original claim. Following the Reproducibility IG, we adopt the broad definition of reproducibility stated by Turing Way [@ttw2022ttw, s.v. “Guide for Reproducible Research – Overview – Definitions”] in order to provide an inclusive framework for discussions: “A result is reproducible when the *same* analysis steps performed on the *same* dataset consistently produces the *same* answer.” To clarify, reproducibility here closely relates to “computational reproducibility,” that is, the ability to obtain “consistent results using the same input data, computational methods, and conditions of analysis” [@nasem2019rra]. The [Reproducibility Checklist WG](https://www.rd-alliance.org/groups/rda-reproducibility-checklist-working-group/activity/), a focused effort advancing an adjacent priority of the Reproducibility IG, elaborates this definition by offering the following [@rcwg2025sow]:

> Reproducible data and code means that the final data and code are computationally reproducible within some tolerance interval or defined limits of precision and accuracy, ie a 3rd party will be able to verify the data lineage and processing, reanalyze the data and obtain consistent computational results using the same input raw data, computational steps, methods, computer software & code, and conditions of analysis in order to determine if the same result emerges from the reprocessing and reanalysis.
>
> *“Same result”* can mean different things in different contexts: identical measures in a fully deterministic context, the same numerical results but differing in some irrelevant detail, statistically similar results in a non-deterministic context, or validation of a hypothesis.
>
> All data and code are made available for 3rd-party verification of reproducibility.
>
> Note that reproducibility is a different concept from replicability. In the latter case, the final published data are linked to sufficiently detailed methods and information for a 3rd-party to be able to verify the results based on the independent collection of new raw data using similar or different methods but leading to comparable results.

In this report, we identify and document gaps with respect to reproducibility in existing metadata schemas; identify any schemas that can express reproducibility metadata, and how they do so; and suggest strategies for including reproducibility metadata in schemas that lack explicit support for it.

## Reproducibility in evaluations of quality {#sec:quality}

A full evaluation of the robustness of a scientific claim involves consideration of each step of the research process, from the formulation of hypotheses or research questions, through study design (including such things as sampling techniques and the selection or design of data collection instruments), data cleaning, and data analysis, to the final results where the initial hypotheses are tested, or research questions answered, using the analyzed data. Computational reproducibility specifically relates to the analysis stage, and tests whether the data output by a computation is inevitable given the input data.

One way of approaching such an evaluation is to consider the *quality* of the various concrete parts of the process: the methodological protocol, the instruments used, the raw data, the processing software, and the derived data. Computational reproducibility does not feature neatly in such an approach, but is a useful concept to bear in mind when assessing the quality of software and derived data; conversely, the various dimensions of data and software quality provide insights into the metadata elements that should be considered relevant to the potential for and verification of computational reproducibility.

Dimensions of data quality relevant to computational reproducibility include the following:

* *Completeness.* Are all the data required to reproduce the computation available? Missing data may prevent the computation from running at all, or lead to incomparable results.

  * *Potential for reproducibility:* The input data for the computation should be identified and accessible.

  * *Verification of reproducibility:* Incomplete input data may be given as a reason for an attempt failing.

* *Consistency.* Are there any contradictions within the input data or with other related datasets? Inconsistencies may lead to chaotic or non-deterministic processing of the data.

  * *Verification of reproducibility:* Inconsistent input data may be given as a reason for an attempt failing.

* *Validity.* Do the input data conform with the expectations of the computational resources? Do they conform with schemas, formats, domains, or validation rules used by the software? Invalid values or formats may make the computation run differently if the computing environment cannot be reproduced exactly.

  * *Verification of reproducibility:* Invalid input data may be given as a reason for an attempt failing.

* *Versioning and File Integrity.* Have the data been altered or corrupted since the original computation? If they have, this may lead to incomparable results.

  * *Potential for reproducibility:* The data identified as input and output should be the same version as used in the original computation; the input and output data for the computation should have an associated checksum, so that file integrity can be tested.

  * *Verification of reproducibility:* Corrupted input data may be given as a reason for an attempt failing.

Dimensions of software quality relevant to computational reproducibility include the following:

* *Completeness.* If the computation is a workflow involving multiple scripts, applications or services, are all the component resources available?

  * *Potential for reproducibility:* All software needed for the computation should be identified and accessible.

  * *Verification of reproducibility:* An incomplete workflow may be given as a reason for an attempt failing.

* *Versioning.* Can the exact version of the software used in the original computation be identified? Different versions can process data differently.

  * *Potential for reproducibility:* The exact version of the software needed for the computation should be identified.

* *Installability.* Can the software be installed by an independent reproducer?

  * *Potential for reproducibility:* If applicable, instructions or tools should be provided for installing the software.

  * *Verification of reproducibility:* Uninstallable software may be given as a reason for an attempt failing.

* *Executability.* Have all relevant settings or parameters for the computation been documented? Can the software be executed under the documented conditions?

  * *Potential for reproducibility:* If applicable, instructions should be provided for configuring and executing the software.

  * *Verification of reproducibility:* Software not running may be given as a reason for an attempt failing.

* *Dependency completeness.* Are all the software dependencies required for reproduction documented and accessible?

  * *Potential for reproducibility:* All software dependencies needed for the computation should be identified and accessible.

  * *Verification of reproducibility:* An incomplete set of dependencies may be given as a reason for an attempt failing.

* *Environment reconstructability.* Can the original computational environment be recreated or emulated satisfactorily?

  * *Potential for reproducibility:* All pertinent details about the computational environment of the original computation should be provided.

  * *Verification of reproducibility:* Platform inconsistencies may be given as a reason for an attempt failing.

* *Determinism.* Are repeated executions under identical conditions expected to produce identical outputs?

  * *Verification of reproducibility:* The comparison target (i.e., the standard of similarity used to determine if the reproduction was successful) should be specified.

## Survey of existing standards

In order to characterize current levels of support for reproducibility metadata, the Task Group ran a survey of existing standards between December 2025 and February 2026. Since the survey could not hope to be comprehensive, metadata standards were chosen to cover a broad range of use cases, such that most researchers should be able to find one that would be appropriate for them to use. While the focus was on standards that describe research data, also included were standards describing the wider research process, such as the RDA machine-actionable Data Management Plan standard.

The survey sought to characterize support from two perspectives:

* From the perspective of a data creator, is it possible to include reproducibility metadata in records compliant with the given metadata standard, by whatever means but without deviating from the established semantic intent of the given elements?

* From the perspective of a data consumer, would it be possible to pinpoint where reproducibility metadata might have been supplied within a record that complies with a given metadata standard, and if so, could that metadata be identified and extracted automatically (e.g., using a simple algorithm)?

When deciding on the kinds of information for which we wanted to consider support, we broke down the definition of reproducibility metadata given above in the following way.

Regarding the *potential* for computational reproducibility, the motivation is to allow someone outside the original research team to run the same computational process using the same data inputs as the research team used, and then compare and contrast the outputs from that process and the research team’s original computation. Logically, therefore, *at a minimum* one would need to be able to locate and access the input data; locate, access, and execute the script(s) or workflow(s) that define the computational process; and locate and access the original output data for comparison with the new output data just generated. Considering how information supporting these tasks might be encoded, we developed the following list of information elements one might include in a record describing a dataset:

1. Locating and accessing (the correct version of) the **input data**:

   a. If the input data are included in the dataset, which files hold the input data?

   b. If the input data are not included in the dataset, from where and how may the input data be obtained?

2. Locating and accessing (the correct version of) the scripts, executables, services, or workflows that define the **computational process**:

   a. If the scripts are included in the dataset, which files are the scripts?

   b. If the scripts are not included in the dataset, from where and how may the scripts be obtained?

3. What are the **prerequisites** for running the processing scripts, in terms of the computing environment? Relevant information may include particular hardware, operating system(s), software dependencies (name/id, version), services that must be available, and so on.

4. **Installation notes**: Do the scripts need to be installed or set up in a particular way before use, and if so, how?

5. **Execution notes**: Are any special instructions needed for running the scripts and inputting data, and if so, what are they? This may include using environment variables, parameters, or settings peculiar to a given run of the scripts.

6. Locating and accessing (the correct version of) the **output data**:

   a. If the output data are included in the dataset, which files hold the output data?

   b. If the output data are not included in the dataset, from where and how may the output data be obtained

Regarding the *verification* of computational reproducibility, the motivation is to provide sufficient information about previous reproduction attempts to allow a data consumer to evaluate the reliability, robustness and repeatability of the computation. Without claiming to have covered the topic comprehensively, we identified some key questions one might need to ask about an attempt in order to make such an evaluation:

1. **When** was the computation attempted? (Due to platform and software changes, computational reproducibility is expected to become more difficult over time.)

2. **Who** made the attempt? (An attempt by someone within or close to the original project team would carry less weight than one made entirely independently.)

3. On what **platform** was the computation attempted? (Different outputs might be obtained depending on operating systems, software dependencies, versions, and package managers, execution parameters and configuration, and so on.)

4. What comparison was used to judge the success or failure of the attempt? (Depending on the circumstances, it might be important that the whole output of the computation is bitwise identical each time, or only that particular data points derived from the output remain sufficiently similar.)

   a. What was the **comparison unit**: what part of the original output was compared against the reproduction? (Data point, figure or table, dataset, etc.)

   b. What was the **method** of comparison? (Human/visual inspection, hash algorithm, file diff computation, etc.)

   c. What was the **comparison target**: what standard of similarity was used in the comparison? (Typically this would be either identical or sufficiently similar output.)

5. What was the **result** of the attempt? (Typical results may include: full success, success running the computation but without generating some or all of the expected output, success running a partial workflow, or failure to run the computation at all.)

6. Is there a system in place for assigning a **unique ID** to the result of the attempt (report, badge, certification)?

In order to characterize the support offered by a metadata standard for each of the above pieces of information, we considered the following aspects:

1. **Element.** Which element, if any, in the scheme is the one whose semantic scope most narrowly encompasses all (or most) of the information in question? Is any part of the information outside the element’s semantic scope? Is the information split across several elements without a common ancestor?

2. **Structured.** Is the element identified in (1) constrained in how the information may be encoded? Is it free text? Does the value need to be drawn from a controlled vocabulary or follow a syntactical convention? Does the element wrap around other elements instead of (or as well as) taking a literal value of its own?

3. **Dedicated.** Is the semantic scope of the element identified in (2) an exact match for the information in question, or does it include other pieces of information as well? Can the scheme’s native structure (e.g., attributes) be used to narrow the scope of the element to just the information in question, or could structure from other sources be used for this purpose, or must the value be read and understood before its relevance to computational reproducibility can be determined?

To make the above more concrete, @tbl:structured-dedicated shows some possible ways in which a metadata scheme might identify which of the component files of a dataset are the input to a computational process.

: Illustrative examples of structured, non-structured, dedicated, and non-dedicated metadata elements. {#tbl:structured-dedicated}

+----------------+--------------------------------+-------------------------------+
|                | Not dedicated                  | Dedicated                     |
+================+================================+===============================+
| Not structured | \footnotesize                  | \footnotesize                 |
|                | ```xml                         | ```xml                        |
|                | <contents>                     | <filedesc type="raw-data">    |
|                |   This dataset contains the    |   input.dat (34kB),           |
|                |   input data (input.dat),      |   licensed CC0,               |
|                |   [...]                        |   STM data                    |
|                | </contents>                    | </filedesc>                   |
|                | ```                            | ```                           |
+----------------+--------------------------------+-------------------------------+
| Structured     | \footnotesize                  | \footnotesize                 |
|                | ```xml                         | ```xml                        |
|                | <files>                        | <manifest>                    |
|                |   <file>                       |   <item id="d1"               |
|                |     <url>input.dat</url>       |         inputTo="p1">         |
|                |     <label>Input data</label>  |     input.dat                 |
|                |   </file> [...]                |   </item> [...]               |
|                | </files>                       | </manifest>                   |
|                | ```                            | ```                           |
+----------------+--------------------------------+-------------------------------+

* The `<contents>` and `<filedesc>` elements are both “not structured” because their values are unconstrained free text, whereas the `<file>` and `<item>` elements are “structured” because they have controlled subelements or syntactically constrained text values.

* The `<contents>` and `<file>` elements are “not dedicated” because they can describe other files as well, and one needs to read the free text in `<contents>` or `<label>` to work out that the information in the element refers to input data. Even though the `<filedesc>` and `<item>` elements might also be used to describe various types of file, they are “dedicated” because native structure – the (controlled) attributes “`type`” and “`inputTo`” respectively – has been used to constrain them to describe only input data; it would therefore be possible to identify the relevant elements using an XPath query, for example.

The point of characterizing support in this way was to explore the balance a given scheme has struck between giving flexibility to metadata authors and reliability to metadata consumers, and whether the latter might be assisted by establishing a set of common conventions.

# Schemas and standards

## *Potential for computational reproducibility*

### Bioschemas ComputationalWorkflow Profile for Schema.org

**Version:** 1.0-RELEASE\
**Specification:** <https://bioschemas.org/profiles/ComputationalWorkflow/1.0-RELEASE>

Bioschemas is a community project to extend Schema.org to cover more of the entity types and properties that are of particular interest in life sciences research. Many of those types and properties could also be useful for describing research resources more broadly. Schema.org itself is a Linked Data standard and is usually serialized as JSON-LD.

The `ComputationalWorkflow` type is intended to document a workflow definition, and as such could be employed to document a computation more generally.

* The **input** and **output data** could each be modelled as a `FormalParameter`, related to the computation as follows.

  * `ComputationalWorkflow` › `input`  › `FormalParameter`

  * `ComputationalWorkflow` › `output` › `FormalParameter`

  However, the `FormalParameter` type is intended to document the set of all possible inputs/outputs, rather than the particular input used and output generated on a given occasion, and therefore does not have many available properties. One workaround might be to describe the data more fully in a separate Schema.org `Dataset` or `DataDownload` record, and give both the `FormalParameter` and `Dataset`/`DataDownload` records the same value for the `identifier` property (as distinct from the `@id` attribute) or `url` property, although other approaches might be preferable.

* The `ComputationalWorkflow` has properties for `version` and `conditionsOfAccess`.

* A URL for accessing the **computational resources** can be given in the `url` property.

* The compiler or interpreter for a script can be given in the `programmingLanguage` property. Software products and services can be identified by `name`, `version`, and `sdPublisher`.

* **Prerequisites** for computation can be given in the `runtimePlatform`, `softwareRequirements`, and `targetProduct` properties.

* **Installation** and **execution notes** can be given as free text under the `documentation` property.

### CERIF {#sec:cerif-survey}

**Version:** 1.6.1\
**Specification:** <https://github.com/EuroCRIS/CERIF-DataModel>

CERIF (Common European Research Information Format) is a data model developed and maintained by euroCRIS for representing information about research stakeholders, resources, activities, and outputs. CERIF is typically used in the context of a Current Research Information System rather than for standalone records; thus to use CERIF to describe a research compendium, one would need to treat the input data, output data, and computational resources as separate intellectual works rather than as a singular work.

* The computation itself can be modelled as a `cf:Project`; a suitable type would have to be used to identify it as Computational Activity. If used to represent an abstract workflow, the steps can each be modelled as a `cf:Project`, linked to the workflow `cf:Project` via a `Has-part`/`Is-part-of` relationship. Multiple instances of a computation can be grouped into a class `cf:Project` via an `Is-executed-in`/`Executes` relationship.

* The **input** and **output data** can each be modelled as a `cf:ResultProduct` of type Dataset (as defined in CERIF’s Output Types classification scheme), using `cf:Medium` for individual files, API responses and so on.

  * Input data would be identified by a relationship `cf:Project` › `Sources` › `cf:ResultProduct` (or the inverse Is-source-for).

  * Output data would be identified by a relationship `cf:Project` › `Produces` › `cf:ResultProduct` (or the inverse Is-product-of).

* Alternatively, if the output data are a few numbers, each could be modelled as a `cf:Measurement` instantiating a specific `cf:Indicator`.

* **Computational resources** may be represented in the following ways:

  * Scripts, source code and executable software can be represented by `cf:ResultProduct` of type Software, using `cf:Medium` for individual files.

  * APIs and other services can be represented by `cf:Service`.

* **Prerequisites** for the computation can also be modelled as a `cf:Service` (environment) or `cf:ResultProduct` (dependencies) or, if written as a document, a `cf:Medium`.

* Instructions for **installing** and **executing** the computational resources can be written in a document and modelled as a `cf:Medium`.

* A `cf:ResultProduct` can be described by various properties (such as version) and related to other entities such as agents with particular roles (`cf:Person` or `cf:OrgUnit` as creator, contributor, funder), research projects (`cf:Project`), funding (`cf:Funding`).

It should be noted that at the time of writing a major revision of CERIF is underway.

### CodeMeta {#sec:codemeta-survey}

**Version:** 3.1\
**Specification:** <https://w3id.org/codemeta>

CodeMeta is an extension to Schema.org that defines two additional types, `SoftwareSourceCode` and `SoftwareApplication`, in order to document software in more detail. Since the focus of the extension is to describe various computational resources, when providing reproducibility metadata it is perhaps best used in conjunction with `bioschemas:ComputationalWorkflow`, with the latter describing the computation that acted on input and produced output.

* If not using other mechanisms, the following properties could be used to identify **input** and **output data** respectively, although with some limitations:

  * `SoftwareSourceCode/SoftwareApplication` › `supportingData` › `DataFeed` (feed of input)

  * `SoftwareSourceCode/SoftwareApplication` › `referencePublication` › `ScholarlyArticle` (article containing data visualizations)

* Information on accessing the **software** can be given using Schema.org properties such as `codeRepository`, `downloadUrl`, `installUrl`, and `url`. It may also be appropriate to identify the software by `name` and `softwareVersion`/`version`, or `identifier`.

* **Prerequisites** for running the software can be given under Schema.org properties such as `memoryRequirements`, `operatingSystem`, `processorRequirements`, `programmingLanguage`, `softwareRequirements`, and `storageRequirements`. Optional dependencies can be given under CodeMeta’s `softwareSuggestions`, though for the purposes of reproducibility one would have to specify whether those dependencies were used for a given run.

* **Installation** instructions should be given in a separate document referenced by URL under `buildInstructions`.

* There is no dedicated property for **execution** instructions, but these could be included under one of the following properties:

  * `SoftwareSourceCode/SoftwareApplication` › `description` › free text

  * `SoftwareSourceCode/SoftwareApplication` › `softwareHelp` › `CreativeWork`

  * `SoftwareSourceCode/SoftwareApplication` › `readme` › `URL`

### CSMD: Core Scientific Metadata Model

**Version:** 4.0\
**Specification:** <https://icatproject-contrib.github.io/CSMD/csmd-4.0.html>

CSMD was developed by the Science and Technology Research Council (STFC) in the UK for use in large-scale research facilities. A profile of it is used by the ICAT data catalog system, used by ISIS facility and Central Laser Facility at STFC, the European Synchrotron Radiation Facility, the ALBA Synchtrotron Light Source, and several other facilities.

While focused on documenting datasets, it has an entity model that encompasses many aspects of the wider research process. This means it is possible to express some reproducibility metadata for a given computation in the following way:

* The computation itself can be modelled as a `csmd:Job`.

* The **input data** can be modelled as a `csmd:Datafile`, related to the `csmd:Job` in either of the following ways:

  * `csmd:Job` › `csmd:inputDataFile` › `csmd:Datafile`

  * `csmd:Job` › `csmd:inputDataSet` › `csmd:Dataset` › `csmd:dataset_datafile` › `csmd:Datafile`

* The **software used for the computation** can be modelled as a `csmd:Application` related to the `csmd:Job` as follows:

  * `csmd:Job` › `csmd:application_job` › `csmd:Application`

* The **output data** can similarly be modelled as a `csmd:Datafile`, related to the `csmd:Job` in either of the following ways:

  * `csmd:Job` › `csmd:outputDataFile` › `csmd:Datafile`

  * `csmd:Job` › `csmd:outputDataSet` › `csmd:Dataset` › `csmd:dataset_datafile` › ` csmd:Datafile`

The attributes available for each of these entities should be sufficient to allow the data to be located (with a DOI field for semi-automatic retrieval and a free-text location field), and to identify software by name and version (but not to locate it).

There do not seem to be any straightforward native solutions for identifying ad hoc scripts used in computations, other than as additional input datafiles, nor for communicating **prerequisites** for computation, **installation** or **execution** instructions. As a standard based around Linked Open Data triples, a profile could be provided that fills these gaps with predicates from other standards.

### DataCite Metadata Schema

**Version:** 4.7\
**Specification:** <https://doi.org/10.14454/qdd3-ps68>

The DataCite Metadata Schema is a metadata specification maintained by [DataCite](https://datacite.org/). It is designed to facilitate the consistent citation, discovery, and reuse of research data and other scholarly outputs; and is used to register and maintain DOI records deposited with DataCite. Designed to be resource-type agnostic, the schema can describe a wide range of digital objects, from datasets and software to audiovisual materials and preprints.

The DataCite schema doesn’t provide specific structured support for aspects of computational reproducibility like verification and process information, but some reproducibility metadata can be expressed if the input data, processing software, and output data are all given individual metadata records:

* **Input** and **output data** can be marked as such by their mutual relationships:

  * In the input data record, the `relationType` `IsSourceOf` can be used with `RelatedIdentifier` or `RelatedItem` to provide the ID or citation information (respectively) of the output data.

  * In the output data record, the `relationType` `IsDerivedFrom` can be used with `RelatedIdentifier` or `RelatedItem` to provide the ID or citation information of the input data.

* **Processing software** and **output data** can be marked as such by their mutual relationships:

  * In the software record, the `relationType` `Compiles` can be used with `RelatedIdentifier` or `RelatedItem` to provide the ID or citation information of the output data.

  * In the output data record, the `relationType` `IsCompiledBy` can be used with `RelatedIdentifier` or `RelatedItem` to provide the ID or citation information of the software.

* The `Version` of the resource can be specified.

* The `Rights` element could be used to provide information on access rights and restrictions, but is intended mainly for license information.

* In the software record, the **prerequisites** for computation should be written in free text in a `Description` with `descriptionType` `TechnicalInfo`. That description may also include information on how to **install** the software, and notes on how to **use** the software in general.

* The output data record could describe how the processing software was **used to generate** the data in a `Description` with `descriptionType` `Methods`.

### DCAT: Data Catalog Vocabulary

**Version:** 3\
**Specification:** <https://www.w3.org/TR/vocab-dcat-3/>

DCAT is a W3C Recommendation based around Linked Open Data triples, whose aim is to provide a common metadata model for describing data catalogs, repositories and archives, their services and data holdings. It is particularly suited to aggregating dataset records into virtual catalogs and dynamically cross-searching data catalogs. DCAT incorporates predicates and concepts from several other standards, such as Dublin Core Terms and PROV.

The following entities and predicates are particularly relevant to the potential for computational reproducibility:

* The computation itself can be modelled as a `prov:Activity`.

* The processing scripts, input data and output data could all be modelled as `dcat:Dataset` entities. They can be identified by `dcterms:identifier` and `dcat:version`. The ways of accessing them would be recorded in `dcat:Distribution` entities, using predicates such as `dcat:downloadURL`, `dcat:accessURL`, and `dcat:accessService`. Both types of entity have a `dcterms:accessRights` predicate.

* The `dcat:Dataset` entities representing processing scripts could be distinguished as executable code using a `dcterms:type` predicate.

* Several approaches could be used to identify the roles of the various computational components:

  * using a `dcat:qualifiedRelation` to express the relationships between the **input data**, **processing scripts**, and **output data**;

  * describing the role of each `dcat:Dataset` using the `dcat:keyword` or `dcat:description` predicates;

  * using more specific techniques as described below.

* **Input data** could be identified by a relation `prov:Activity` › `prov:used` › `dcat:Dataset`.

* **Processing scripts** could be identified by a relation `prov:Activity` › `prov:used` or `prov:wasAssociatedWith` › `dcat:Dataset`.

* **Output data** could be identified by a relation such as `prov:Activity` › `prov:generated` › `dcat:Dataset` or its inverse `dcat:Dataset` › `prov:wasGeneratedBy` › `prov:Activity`.

Within the DCAT specification, there are no suggestions for how to represent other resources for running the computational process, such as Web services or third-party software applications. There are also no native means for communicating **prerequisites** for computation, **installation** or **execution** instructions. As an RDF-based standard, a profile could be provided that fills these gaps with predicates from other standards; suitable points of extension would be the `prov:Activity` entity, or using the `prov:qualifiedGeneration` predicate to qualify a `prov:wasGeneratedBy` relationship (creating a `prov:Generation` entity).

### DDI Lifecycle {#sec:ddi-survey}

**Version:** 3.3\
**Specification:** <https://ddialliance.org/ddi-lifecycle>

DDI Lifecycle is one of a family of standards developed by the Data Documentation Initiative, focusing on social science research. Other standards include DDI Codebook, which is effectively a subset of DDI Lifecycle, and Structured Data Transformation Language (SDTL). Unlike many of the other standards described in this survey, the DDI standards consider datasets first and foremost as collections of variables (table columns) and document separately how these are arranged physically, that is, into files.

The following elements are particularly relevant to the potential for computational reproducibility. Unless otherwise mentioned, they are all deeply structured:

* The **input** and **output data** are represented logically by `<LogicalProduct>`, with their arrangement as files documented by `<PhysicalDataProduct>` and `<PhysicalInstance>`. The means of accessing the data can be documented with `<Archive>`.

* The **computational process** can be described by `<ProcessingEventScheme>` and `<ProcessingInstructionScheme>`. Scripts could be described by `<PhysicalInstance>`, with other software and services possibly identified and described using `<Archive>`.

  * It is possible to go into a large degree of detail of what the computation is actually doing, by specifying a series of `<GenerationInstruction>` elements. SDTL can be used here to express computation steps precisely.

  * Elements such as `<InParameter>`, `<outParameter>`, `<Binding>`, and `<InputVariableReference>` can be used within `<GenerationInstruction>`, and simple properties `producesDataframe` and `consumesDataframe` can be used in SDTL, to establish the inputs and outputs of the computation.

  * It is worth noting that SDTL is machine actionable, so it would be theoretically possible to use SDTL metadata instead of the original software to reproduce the computation.

* There are no dedicated elements for describing the technical **prerequisites**, **installation** instructions, or **execution** instructions for given software resources; however, these details could be given as formatted text within a `<Description>` element within, say, `<GenerationInstruction>` or `<PhysicalInstanceGroup>`.

### DPV: Data Privacy Vocabulary

**Version:** 2.2\
**Specification:** <https://w3id.org/dpv/>

DPV is a metadata specification based around Linked Open Data triples, designed to communicate how data is used and processed so that compliance with data protection legislation can be tracked. It is an output of the W3C Data Privacy Vocabularies and Controls Community Group.

The following entities and predicates are particularly relevant to the potential for computational reproducibility. The majority of them are drawn from the Technologies extension.

* The computation itself can be identified using `dpv:Technology`.

* The **scripts, software or services** used to perform the computation can be identified using the following relations:

  * `dpv:Technology` › `tech:hasAlgorithm` › `tech:Algorithm`

  * `dpv:Technology` › `tech:hasAPI` › `tech:API`

  * `dpv:Technology` › `tech:hasApplication` › `tech:Application`

  * `dpv:Technology` › `tech:hasService` › `tech:Service`

  * `dpv:Technology` › `tech:hasSoftware` › `tech:Software`

  * `dpv:Technology` › `tech:hasSystem` › `tech:System`

* The **input data** can be identified using `tech:InputData` and related to the process as follows:

  * `dpv:Technology` › `tech:hasInput` or `tech:hasInputData` › `tech:InputData`

* The **output data** can be identified using `tech:OutputData` and related to the process as follows:

  * `dpv:Technology` › `tech:hasOutput` or `tech:hasOutputData` › `tech:OutputData`

* Certain **prerequisites** for the computation can be expressed as follows:

  * `dpv:Technology` › `tech:hasDevice` › `tech:Device`

  * `dpv:Technology` › `tech:hasHardware` › `tech:Hardware`

  * `dpv:Technology` › `tech:hasInfrastructure` › `tech:Infrastructure`

  * `dpv:Technology` › `tech:hasOperatingEnvironment` › `tech:OperatingEnvironment`

  * `dpv:Technology` › `tech:hasOperatingFactor` › `tech:OperatingFactor`

  * `dpv:Technology` › `tech:hasPlatform` › `tech:Platform`

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Specification`

* **Installation notes** could be included in various forms of documentation:

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Documentation`

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Guide`

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Instructions`

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Manual`

* **Execution notes** could be included in various forms of documentation:

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Documentation`

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Guide`

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Instructions`

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Manual`

  * `dpv:Technology` › `tech:hasDocumentation` › `tech:Plan`

The focus is on classifying and relating entities, so there is no special provision for communicating how to access or obtain the data or software, or for embedding the necessary documentation. As an RDF-based standard, a profile could be provided that fills these gaps with predicates from other standards.

### EML: Ecological Metadata Language

**Version:** 2.2.0\
**Specification:** <https://eml.ecoinformatics.org/>

EML is a metadata standard designed for documenting research data in the earth and environmental sciences. It is canonically serialized to XML, though the underlying content model could in principle be adapted to other serializations.

It does not contain explicit semantics for chaining together data files and computational software, but such relationships could be implied or included in free text descriptions.

* **Input** and **output data** are represented as `<dataset>` entities.

  * The method for accessing or obtaining the data is given in a structured manner under the `<distribution>` property, or possibly `<storedProcedure>` or `<view>` if those should be used to extract the data from a database.

  * The role of the dataset as input to or output of a computation could be included in the `<purpose>` property, or in narrative form in the `<methods>` property of the output dataset or in the `<description>` of one or more `<proceduralStep>` elements in a `<protocol>` entity.

* The **software** used to perform the computation is described using a `<software>` entity. If the computation involves more than a single operation of one piece of software, the `<protocol>` entity can be used to describe the steps involved.

  * There is a `<version>` element, and the `<implementation>` element includes a `<checksum>` element.

  * The method for accessing or obtaining the `<software>` is given in a structured manner under the `<distribution>` property; this can be given generally or on a per-`<implementation>` basis.

* The **prerequisites** for running a particular piece of `<software>` are given in a structured manner in an `<implementation>` element. Various properties are available, such as `<operatingSystem>`, `<machineProcessor>`, `<virtualMachine>`, `<programmingLanguage>`, and `<dependency>`. An implementation-agnostic `<dependency>` element is also available.

* Notes on how to **install** `<software>` could be given in its `<additionalInfo>` property.

* Notes on how to **execute** the `<software>` could be given in its `<additionalInfo>` property; alternatively, they could be given in the output dataset’s `<methods>` property, or in the `<description>` of the relevant `<proceduralStep>` in a `<protocol>`.

### FAIR4ML

**Version:** 0.1.0\
**Specification:** <https://w3id.org/fair4ml>

FAIR4ML is a Schema.org extension for documenting machine learning models and evaluations thereof. It also borrows from CodeMeta and is compatible with Croissant. Since the focus of the extension is to describe a particular type of computational resource, when providing reproducibility metadata it is perhaps best used in conjunction with `bioschemas:ComputationalWorkflow`, with the latter describing the computation that acted on input and produced output.

Nevertheless, FAIR4ML is particularly useful for documenting the auxiliary or prerequisite data inputs used in the training of the model, and has its own mechanisms for documenting how to perform a given computation.

* The **model** used in the computation would be described by an `MLModel` type.

* The various auxiliary **data inputs** used prior to the computation in question are modelled as instances of `schema:Dataset` or `cr:Dataset`, related to the model as follows:

  * `fair4ml:MLModel` › `fair4ml:trainedOn` › `Dataset`

  * `fair4ml:MLModel` › `fair4ml:testedOn` › `Dataset`

  * `fair4ml:MLModel` › `fair4ml:evaluatedOn` › `Dataset`

  * `fair4ml:MLModel` › `fair4ml:validatedOn` › `Dataset`

* Information on accessing the model can be given using Schema.org properties such as `codeRepository`, `conditionsOfAccess`, and `distribution`.

* **Prerequisites** for running the model can be given under Schema.org properties such as `memoryRequirements`, `operatingSystem`, `processorRequirements`, `softwareRequirements`, and `storageRequirements`.

* **Installation notes** can be referenced by URL under `codemeta:buildInstructions`.

* **Execution notes** can be provided as free text under `fair4ml:usageInstructions`.

### ISO 19115: Geographic information – Metadata

**Version:** 19115-1:2014, 19115-2:2019\
**Specification:** <https://www.iso.org/standard/53798.html>, <https://www.iso.org/standard/67039.html>

ISO 19115 is a set of International Standards for documenting geospatial data. Many regions, countries, and networks have developed their own specialized profiles of this standard, so these comments should apply to those profiles as well, with some possible variation. Metadata in this standard is most often serialized to XML but a JSON serialization has also been developed.

* When using ISO 19115, it is likely that **input** and **output data** will need to be documented in separate records. Discovery metadata is generally recorded in `MD_Identification` and access metadata in `MD_Distribution`.

* The relationship between input and output data can be established by providing `LI_Lineage` information on the output data; a structured citation for the input data can be given under `LI_Source/sourceCitation`, with a structured citation for its metadata under `LI_Source/sourceMetadata` and a description of it under `LI_Source/description` (free text) or `LI_Source/scope` (structured).

* Documentation of the **scripts, software, or services** used to perform the computation should be provided separately and referenced using a structured citation under `LI_ProcessStep/reference` or `LE_Processing/softwareReference`.

* It is possible to provide notes on **executing** the computation, including parameters and tolerances, in free text under `LO_ProcessStep/description`. It is also possible to split the free text information between `LE_Processing/procedureDescription` and `LE_Processing/runTimeParameters`.

* It is possible to document the computation separately, and reference it with a structured citation under `LE_Processing/documentation`.

### OpenAIRE Guidelines

The OpenAIRE Guidelines are a set of application profiles that repository managers implement as an export format, so their metadata records may be harvested by and used in the OpenAIRE infrastructure. Five sets of guidelines are available, each aimed at a different type of repository; they also focus on different output types but only two of the five sets fully specialise in that regard.

#### OpenAIRE Guidelines for Institutional and Thematic Repository Managers

**Version:** 4.1\
**Specification:** <https://openaire-guidelines-for-literature-repository-managers.readthedocs.io/en/latest/>

The application profile for literature repositories doesn’t provide much support for reproducibility metadata within a single work. It can however express a limited amount through relationships if the input data, processing software, and output data are all given individual metadata records:

* **Input** and **output data** can be marked as such by their mutual relationships:

  * In the input data record, the `relationType` `IsSourceOf` can be used with `RelatedIdentifier` to provide the ID of the output data.

  * In the output data record, the `relationType` `IsDerivedFrom` can be used with `RelatedIdentifier` to provide the ID of the input data.

* **Processing software** and **output data** can be marked as such by their mutual relationships:

  * In the software record, the `relationType` `Compiles` can be used with `RelatedIdentifier` to provide the ID of the output data.

  * In the output data record, the `relationType` `IsCompiledBy` can be used with `RelatedIdentifier` to provide the ID of the software.

* The semantics of DataCite’s `Rights` field is changed to mean access rights in particular.

* There is no specific support for specifying **prerequisites** for computation, or providing details on how to **install** the software or **execute** it to generate the output data. Such details could possibly be included in the free-text `Description` of the software or output data.

#### OpenAIRE Guidelines for CRIS Managers

**Version:** 1.2\
**Specification:** <https://openaire-guidelines-for-cris-managers.readthedocs.io/en/v1.2.0/>

The application profile for CRIS managers is a subset of the CERIF standard with some specialist semantic vocabularies and some additional conventions. The same considerations apply to this profile as apply to CERIF.

#### OpenAIRE Guidelines for Data Archives

**Version:** 2.0\
**Specification:** <https://guidelines.openaire.eu/en/latest/data/>

The application profile for Data Archives is closely based on the DataCite Metadata Schema v3.0. The same considerations apply to this profile as apply to the DataCite Metadata Schema v4.7 except that `RelatedItem` is not available, nor is the `descriptionType` `TechnicalInfo` (though `Other` could be used in its place), and `Rights` should include information on access rights.

#### OpenAIRE Guidelines for Software Repository Managers

**Version:** 1.0\
**Specification:** <https://software-guidelines.readthedocs.io/en/latest/>

The application profile for Software Repository Managers is based on the DataCite Metadata Schema v4.0. The profile’s smaller selection of `relationType` values means that `RelatedIdentifier` cannot be used to relate processing software to output (or input) data. Information on **prerequisite** software can be recorded under Tool (`Description` with `descriptionType` `TechnicalInfo`) or implied by the Programming Language (`Format`). The semantics of DataCite’s `Rights` field is changed to mean access rights in particular. Information on the **installation** and **execution** of the software could be linked to the record via the Documentation element (`RelatedIdentifier` with `relationType` `isDocumentedBy`), or recorded in the Description (`Description` with `descriptionType` `Abstract`).

#### OpenAIRE Guidelines for Other Research Products (ORP) Repository Managers

**Version:** 1.0\
**Specification:** <https://guidelines-other-products.readthedocs.io/en/latest/>

The application profile for ORPs Repository Managers is based on the DataCite Metadata Schema v4.0. The same considerations apply to this profile as apply to the OpenAIRE Guidelines for Software Repository Managers, except that Programming Language is not available.

### PROV {#sec:prov-survey}

**Version:** 2013-04-30\
**Specification:** <https://www.w3.org/TR/prov-overview/>

PROV is a suite of W3C Recommendations based around Linked Open Data triples, whose aim is to provide a metadata model for describing the provenance of resources. It maintains a tight focus on that use case so it can be used to provide or supplement provenance information within other standards; DCAT, for example, incorporates terms from PROV.

Probably the most relevant parts of PROV for documenting computations are as follows:

* The computation itself can be modelled as a `prov:Activity`, or as a `prov:Derivation` (the reification of a `prov:wasDerivedFrom` relationship, using `prov:qualifiedDerivation`).

* **Input** and **output data** can be modelled as `prov:Entity` entities. There are two main ways of identifying their roles in a computation:

  * using two relations, `prov:Activity` › `prov:used` › `prov:Entity` (input) and `prov:Entity` (output) › `prov:wasGeneratedBy` › `prov:Activity` (or its inverse `prov:Activity` › `prov:generated` › `prov:Entity`);

  * using a single relation, `prov:Entity` (output) › `prov:wasDerivedFrom` › `prov:Entity` (input).

* **Processing scripts** can be modelled as `prov:Entity` entities used by the computation, and identified in relation either to a `prov:Activity` or `prov:Derivation`:

  * `prov:Activity` › `prov:used` › `prov:Entity`; if this relation is also used for input data, either or both may need to be reified with `prov:qualifiedUsage` to provide clarification.

  * `prov:Derivation` › `prov:hadUsage` › `prov:Usage` › `prov:entity` › `prov:Entity`.

* **Third-party software** can be modelled as a `prov:Agent` in the relation `prov:Activity` › `prov:wasAssociatedWith` › `prov:Agent`. If the software ran or was part of a workflow, the workflow could be modelled as a `prov:Plan` in the relation `prov:Activity` › `prov:qualifiedAssociation` › `prov:Association` › `prov:hadPlan` › `prov:Plan`.

PROV does not have native techniques for communicating how data, scripts, third-party software and Web services may be accessed or obtained, nor the **prerequisites** for computation, **installation** or **execution** instructions. As an RDF-based standard, a profile could be provided that fills these gaps with predicates from other standards.

### ProvONE

**Version:** 2016-05-01 (draft)\
**Specification:** <https://purl.dataone.org/provone-v1-dev>

ProvONE is an extension to PROV developed by DataONE for documenting scientific workflow provenance. The techniques mentioned above for PROV also apply to ProvONE, but the extension provides additional concepts that help to build a clearer representation of a computational workflow.

* The computation itself can be modelled as a `provone:Execution`.

* The **input** and **output data** can be modelled as a `prov:Entity` or one of its subtypes: `provone:Data`, `provone:Document`, `provone:Visualization`. They can be associated directly with the computation as follows:

  * `provone:Execution` › `prov:used` › `prov:Entity` (input).

  * `prov:Entity` (output) › `prov:wasGeneratedBy` › `provone:Execution`.

* Alternatively, an indirect association can be used for input and output data, for greater precision about which software used and generated the data:

  * `provone:Execution` › `prov:qualifiedUsage` › `prov:Usage` › `prov:hadEntity` › `prov:Entity` (input).

  * `provone:Execution` › `prov:qualifiedGeneration` › `prov:Generation` › `provone:hadEntity` › `prov:Entity` (output).

* Regarding **computational resources**, an entire workflow is modelled as a `provone:Workflow`, while an individual processing script, piece of software, or service is modelled as a `provone:Program`. Orchestration scripts, software or services are modelled as a `provone:Controller`.

  * The relationship between workflows or composite programs and their constituent programs is modelled using a `provone:hasSubProgram` predicate.

  * The relationship between orchestration software and the programs orchestrated by it is modelled using either (or both) `provone:controls` or `provone:controlledBy`.

  * Where the outputs of one program feed into another, this is modelled by chains of triples as follows: `provone:Program` › `provone:hasOutPort` or `provone:hasInPort` › `provone:Port` › `provone:connectsTo` › `provone:Channel`; the latter channel should connect to at least one input port and at least one output port.

* Input and output data can be tied explicitly into a processing chain with the following triples:

  * `prov:Usage` › `provone:hadInPort` › `provone:Port`.

  * `provone:Port` (input) › `provone:hasDefaultParam` › `provone:Data` (if the workflow will use that data by default if not otherwise directed).

  * `prov:Generation` › `provone:hadOutPort` › `provone:Port`.

As with PROV, ProvONE does not have native techniques for communicating how data, scripts, third-party software and Web services may be accessed or obtained, nor the **prerequisites** for computation, **installation** or **execution** instructions. As an RDF-based standard, a profile could be provided that fills these gaps with predicates from other standards.

### RDA maDMP: RDA DMP Common Standard for Machine-Actionable Data Management Plans

**Version:** 1.2\
**Specification:** <https://github.com/RDA-DMP-Common/RDA-DMP-Common-Standard>

This application profile provides basic interoperability between systems producing or consuming machine-actionable data management plans. It is a straightforward single-entity scheme focused on the DMP itself, though with structures for creators, contributors, datasets and projects. The example records are serialized as JSON but this is not fundamental to the scheme.

* The **input data**, **computational resources**, and **output data** could all be represented by structures in the `dmp.dataset` list, with the information for accessing them under `dmp.dataset.distribution`.

* The respective roles of these resources in a computation could be communicated either in free text under `dmp.dataset.description` or implied through use of `dmp.dataset.keyword` or `dmp.dataset.type` (e.g., raw data, software, processed data).

* Third-party resources can be marked as such under `dmp.dataset.is_reused`.

* **Prerequisites** for the computation can be provided in the structure for the computational resources under `dmp.dataset.technical_resource`.

* In the current version, **installation** and **execution notes** would have to be omitted or supplied under `dmp.dataset.description` or `dmp.dataset.distribution.description`. (There is a proposal to introduce a `dmp.dataset.methodology` field in a future version; this would be a better match semantically.)

### GCWG-RDA maDMP Standard Metadata specification for machine-actionable Data Management Plans

**Version:** 2.6\
**Specification:** <https://fairerdata.github.io/maDMP-Standard/>

This application profile is an extension to RDA maDMP, produced by the Government of Canada (Environment and Climate Change Canada) as part of the FAIRER Data Management initiative. As such, the comments that apply to the RDA maDMP standard also apply here, with the following modifications:

* The `dmp.dataset.is_reused` field has been renamed `dmp.dataset.dataset_is_reused`.

* The `dmp.dataset.distribution.data_integrity` field provides a structure for providing a checksum

* The `dmp.dataset.distribution.version_history` field allows the date of last revision to be specified (along with a log of changes made).

* The technical **prerequisites** can be given in a more structured fashion under `dmp.dataset.technical_resource.hardware_requirements` and `dmp.dataset.technical_resource.software`.

* Documents that contain information on **installing** or **executing** computational resources can be described in a structured fashion under `dmp.dataset.dataset_documentation`.

### RO-Crate

**Version:** 1.3\
**Specification:** <https://doi.org/10.5281/zenodo.3406497>

RO-Crate is a community-led specification for structured packages for sharing research data. RO-Crate metadata can potentially capture data, methods, protocols, and other outputs and processes surrounding research. A RO-Crate consists of a collection of research data and a JSON file that describes items in the collection.

The schema for the JSON file is an application profile of Schema.org, and includes terms from various Linked Data schemas including the Bioschemas ComputationalWorkflow profile and CodeMeta (see [@sec:codemeta-survey]). Of most relevance to computational reproducibility are the following terms and properties:

* The **input** and **output data** could each be modelled as a `FormalParameter`, related to the computation as follows although, as noted above, that entity is intended to represent a set of possible inputs/outputs rather than specific instances.

  * `ComputationalWorkflow` › `input` › `FormalParameter`

  * `ComputationalWorkflow` › `output` › `FormalParameter`

* Alternatively, computation can be modelled as a `CreateAction` and related to the **input**, **computational resources** and **output** as follows:

  * `CreateAction` › `object` › `Dataset` (input data)

  * `CreateAction` › `instrument` › `SoftwareApplication` with `version` property, or `SoftwareSourceCode`

  * `CreateAction` › `result` › `Dataset` (output data)

* For less straightforward access processes, the `conditionsOfAccess` property can be used with `Dataset`, `SoftwareApplication` and `SoftwareSourceCode`.

* **Prerequisites** for running the software can be given under Schema.org properties such as `memoryRequirements`, `operatingSystem`, `processorRequirements`, `programmingLanguage`, `softwareRequirements`, and `storageRequirements`. Optional dependencies can be given under `softwareSuggestions`, though for the purposes of reproducibility one would have to specify whether those dependencies were used for a given run.

* **Installation** instructions should be given in a separate document referenced by URL under `buildInstructions`.

* There is no dedicated property for **execution** instructions, but these could be included under one of the following properties:

  * `SoftwareSourceCode/SoftwareApplication` › `description` › free text

  * `SoftwareSourceCode/SoftwareApplication` › `softwareHelp` › `CreativeWork`

It is also possible to extend the schema with further terms from any compatible Linked Data scheme.

### Other standards

In addition to those mentioned above, we surveyed several metadata schemes that were suggested to be in scope but turned out not to have enough of the necessary apparatus to express the potential for computational reproducibility:

* **CF Metadata Conventions for NetCDF**\
  **Version:** 1.13\
  **Specification:** <https://cfconventions.org/>

* **Croissant**\
  **Version:** 1.1\
  **Specification:** <http://mlcommons.org/croissant/1.1>\
  **Note:** This standard provides mechanisms for documenting how to extract data from various sources into a database, but with the goal of creating it in memory rather than as a resource that can later be compared to a reproduction attempt. It may be extended using PROV (see [@sec:prov-survey]) and potentially other Schema.org and Linked Data standards.

* **Data Use Ontology (DUO)**\
  **Version:** 2021-02-23\
  **Specification:** <https://ontobee.org/ontology/duo>

* **Open Digital Rights Language (ODRL)**\
  **Version:** 2.0\
  **Specification:** <https://www.w3.org/ns/odrl/2/ODRL20>

* **Protocols.io**\
  **Version:** 16.3\
  **Specification:** <https://apidoc.protocols.io/>\
  **Note:** The API for this service implies a data model for structuring workflows, protocols and methods, but not for documenting an entire research compendium.

## *Verification of computational reproducibility*

There are no standard metadata vocabularies to describe verification of computational reproducibility. A number of current organizations provide services to verify computational reproducibility – some in conjunction with a register of reproduction attempts – and to the extent that they produce associated documentation we list them here. It is important to note that the schemas listed above (describing the potential for computational reproducibility) are often included or implicit in this documentation. For example, without access to (or information on how to access) input data and code, a verification attempt is not possible. However, we focus below on a bona fide attempt to verify computational reproducibility and the elements that signal and document it. They include a description of who verified, when, on what platform, what was verified, what was the result of the verification attempt. In addition, we also record what form the documentation takes (e.g., report, badge, certification) and whether there is a system in place for assigning it a unique ID.

### ACM: Association of Computing Machinery

**Version:** ACM badges Version 1.1 – August 24, 2020\
**Link:** [https\://www\.acm.org/publications/policies/artifact-review-and-badging-current](https://www.acm.org/publications/policies/artifact-review-and-badging-current)

The Association of Computing Machinery (ACM) encourages its conferences and journals to institute a formal process for artifact review. Authors who agree to such additional review, and whose work meets established standards, will be rewarded with appropriate labeling both in the text of the article and in the metadata displayed in the ACM Digital Library. Specific labels, or badges, are listed in published articles, in a special section: see, for example, both the HTML and PDF versions of @lan.etal2026mt and the PDF version of @yu.etal2020rcp. An organization-wide badge is applied to publications, conferences, and similar.

The following structured elements may be identified:

* The **comparison unit** is not precisely specified, but is implied to be the “main results” of the badged work, which may be identified by its bibliographic metadata, such as its title and DOI.

* The **result of the verification** attempt is expressed by up to three of five possible badges:

  * The *Artifacts Evaluated – Functional v1.1* badge expresses that the contents of the research compendium are “found to be documented, consistent, complete, exercisable, and include appropriate evidence of verification and validation.” The *Artifacts Evaluated – Reusable v1.1* badge expresses that, in addition to all the criteria for the *Functional* badge, “they are very carefully documented and well-structured to the extent that reuse and repurposing is facilitated.”

  * The *Artifacts Available v1.1* badge indicates that the research compendium is stored in an archival repository and may be accessed publicly using the DOI, link, or unique identifier provided in the paper.

  * If the main results of the paper have subsequently been obtained by a completely different set of authors, the *Results Reproduced v1.1* badge indicates that the latter authors used the research compendium, at least in part, to obtain the results, while the *Results Replicated v1.1* badge indicates that latter authors did not use any of the research compendium.

* The reproduction attempt does not receive its own **Unique ID**, but may be indirectly identified through its unique association with the badged work, itself identified by a DOI.

The following elements are not specified:

* **Who** verified computational reproducibility is not expressed (ACM is the reviewing organization, the individual reviewer is anonymous)

* **When** the verification took place, the **platform** for reproducing the results, the **comparison method**, and the **reasons** for any limitations, are not expressed

* The **comparison target** must be inferred from the following guidance: “The main results of the paper have been obtained in a subsequent study by a person or team other than the authors, using, in part, artifacts provided by the author.... In each case, exact replication or reproduction of results is not required, or even expected. Instead, the results must be in agreement to within a tolerance deemed acceptable for experiments of the given type. In particular, differences in the results should not change the main claims made in the paper.”

### AEA: American Economic Association {#sec:aea-survey}

**Version:** Commit f076c84 – February 20, 2026\
**Specification:** <https://github.com/AEADataEditor/replication-template>, files `EXTERNAL-REPORT.md` and `REPLICATION.md`

Per the AEA Data and Code Availability Policy [@aea2026dcap], authors of papers that contain empirical work, simulations, or experimental work must provide the data, code, and other details of the computations sufficient to permit replication along with a Data and Code Availability Form and their manuscript native files, and as per guidelines at the specified AEA journal. Data and code are to be deposited in the [AEA Data and Code Repository](https://www.openicpsr.org/openicpsr/aea).

A **replication report** is produced for each submission [@vilhuber.wasser2020rr]. Part A of the report includes generally describes the files and the data and Part B describes the code, computation, and reproducibility evaluation [@vilhuber.etalNDldp, s.v. “A guided walk through the Replication Report”].

Structured elements in the report include the following:

* The **platform** for reproducing the results is expressed as `Computing Environment of the Replicator` (structured checklist)

* The **results of the verification** are summarized as a multiple-choice `Classification`:

  * `full reproduction` indicates exact reproduction, or a small number of apparently insignificant changes in numeric output, or a small number of changes needed to be made to the computational resources.

  * `full reproduction with minor issues` indicates a larger number of changes occurred in numeric output or needed to be made to the computational resources.

  * `partial reproduction` indicates over 25% of numbers in the output or the programs are different.

  * `not able to reproduce most or all of the results` indicates only a small number (or none) of the programs ran successfully, or that less than 25% of the numbers in the output were successfully generated.

* **Reasons** for any limitations are expressed under `Reason for incomplete reproducibility`. The report includes a checklist for describing the reasons for not being able to fully reproduce, as well as items to describe data and code.

Unstructured elements in the report include the following:

* The **comparison units** used in the verification are identified by a combination of the `MC number` (Manuscript Central number, e.g., AEJPol-2017-0097) and `Manuscript Title` in the title of the report, and free text in the `Tables and Figures` and `In-Text Numbers` sections, the latter referring to statistics and other numerical values quoted in the text of the paper.

* The detailed **results of the verification** attempt are given as free text in the `Findings` section.

The following elements are not specified:

* The **comparison target** is assumed to be identical output.

* **Who** verified computational reproducibility; this information may be kept internal to the system or attributed to the journal “Data Editor”.

* **When** the verification took place; this information may be kept internal to the system, or inferred approximately from the date the report was saved.

* **Unique ID**: As previously mentioned, the report title includes the Manuscript Central number of the associated paper, but there is no formal mechanism for publishing/sharing the reports themselves.

* **Comparison method** is not specified.

### Cascad: Certification Agency for Scientific Code & Data

**Version:** Accessed May 5, 2026\
**Link:** <https://www.cascad.tech/>

The Certification Agency for Scientific Code and Data (cascad) is a non-profit certification agency created by academics with the support of the French National Science Foundation (CNRS) and a consortium of French research institutions, with the goal to provide researchers with an innovative tool allowing them to signal the reproducibility of their research. Reproducibility certification from cascad attests that the numerical results (tables and figures) reported in a scientific publication (working paper, published article, and report) can be reproduced using an identifiable set of numerical resources (code and/or data) made available by the authors of that publication. At the time of writing, cascad certification is limited to academic and non-academic studies in economics and management; pre-publication certificates can be mailed to journal editors, shared with funders, and so on.

Certificates may only be downloaded from the dashboard of the user who submitted the publication and research compendium for review. Several relevant elements are structured; these are extracted from the certificate and displayed:

* **When** the verification took place may be approximately inferred from the `Certification date`.

* The **comparison unit** used in the verification is not precisely specified, but is implied to be the tables or figures of the paper uploaded by the user, the title of which is by convention included in the `Title` of the certification.

* The **result of the verification** attempt is expressed as one of five `Reproducibility Rating` values:

  * `RRR` – Perfectly Reproducible: The results match perfectly

  * `RR` – Practically Perfect: The results are very close with negligible differences

  * `R` – Reproducible: Small, non-significant discrepancies are present

  * `D` – Minor Issues: Significant issues were found

  * `DD` – Major Issues: The results could not be reproduced

* Each certification is assigned a **unique ID** in the `cascad#` field.

In addition to the certification, cascad produces a “Verification Report” or “Execution Report” that follows AEA guidelines (see [@sec:aea-survey]) and includes the following unstructured elements:

* The **platform** for reproducing the results is expressed in the “Verification Report” as free text in section 3, “Verification steps.”

* **Reasons** for any limitations are expressed as free text `Verification Steps` and `Findings`; this is also expressed as free text in the Certification as `Major Concerns` and `Minor Concerns`.

* There is no dedicated field for **comparison method** but there are various places in the Report where such information could be included.

The following elements are unspecified:

* The **comparison target**  is implied to be identical output by the following guidance [@cascad2026wrc]:

  > What the certification covers
  >
  > * All identifiable tables and figures in the paper can be reproduced using an identifiable version of the code and data.
  > * The code output matches the published results within a defined software environment (versions and packages documented).
  > * Code and data are checked against the cascad preparation guidelines.

* **Who** verified computational reproducibility is not expressed: cascad is the reviewing and certifying organization, the individual reviewer is anonymous.

### CCSS R^2^: Cornell Center for Social Science Results Reproduction

**Version:** Accessed March 12, 2026\
**Link:** <https://socialsciences.cornell.edu/research-support/R-squared>

Results Reproduction (R-Squared) is a service that computationally reproduces the results of your research to ensure Reproducibility and Transparency – think of it as enhanced proofreading for your Data and Code. After a CCSS R^2^ review, an archive package with all information is created. All replication packages reviewed by R^2^ are listed in a dedicated CCSS-affiliated dataverse, the [CCSS-Supported Reproduction Repository](https://data.socialsciences.cornell.edu/dataverse/reproduction).

Four relevant elements of the report are structured and are linked to the reproducibility package deposit in the CCSS-Supported Reproduction Repository:

* **Who** verified computational reproducibility is expressed as `Depositor` (anonymized, identified as, “CCSS Data Archive Staff”).

* **When** the verification took place is expressed as `Distribution Date` in YYYY-MM-DD format.

* The **comparison unit** used in the verification must be inferred from bibliographic information about the paper:

  * `Title` of the paper

  * `Authors` of the paper, with ORCID if available

  * `Related Publication` including the DOI of Dataverse record

* **Unique ID** is expressed as the `Persistent Identifier` (DOI) of the Dataverse record; this also appears in the data availability/access statement in the associated published article that has its own DOI.

Elements not included in metadata include the following:

* The **platform** for reproducing the results, the **comparison method**, and the **reasons** for any limitations, are not expressed.

* The **comparison target** is identical output, as explained in the following text on the website: “Reproduces output precisely,” and, “we check it for completeness, run the code and compare the results making sure they are identical. Any differences we discuss with the client and fix. Then we archive it in either a journal-specified repository or in the CCSS Data & Reproduction Archive, where people can access it online.”

* The **result of the verification** attempt is implied by virtue of the publication of the replication package (i.e., the replication package is only included in the CCSS R^2^ dataverse once computational reproducibility has been verified). A CCSS R^2^ record is identified with a mix of structured and unstructured fields:

  * `Replication package published in Dataverse`

  * The tag, “`reproducibility package`”

  * “Reproduction Materials” appearing within the `Description` field

The CCSS R^2^ service also provides suggested code edits to facilitate reproduction.

### CERIF

**Version:** 1.6.1\
**Specification:** <https://github.com/EuroCRIS/CERIF-DataModel>

CERIF, as introduced in [@sec:cerif-survey], does not have a specific way of documenting a reproduction attempt, but one could be constructed using certain workarounds.

* The verification itself would be a `cf:Project` with an appropriate set of types.

* **Who** verified computational reproducibility would be expressed by linking the `cf:Project` to contributors modelled as `cf:Person` (if human) or `cf:OrgUnit` (if corporate).

* **When** the verification took place would be expressed as `cfStartDate` and `cfEndDate` on the `cf:Project`.

* The **comparison target**, **comparison method**, and **result** could all be expressed by classifying the `cf:Project` against suitable schemes containing the controlled vocabulary for the various options.

* The **comparison unit** could be identified as a `cf:ResultProduct` or `cf:Medium`.

* The **reasons** for the result would have to be reported in a text document, modelled either as `cf:Medium` or `cf:ResultPublication`.

* The best way to associate a **unique ID** with the verification attempt would be to report it in a `cf:ResultPublication` with a `cf:FederatedIdentifier` relationship.

### CODECHECK

**Version:** 1.0 – Accessed February 23, 2026\
**Configuration specification:** <https://codecheck.org.uk/spec/config/1.0/>\
**Certificate template:** <https://codecheck.org.uk/guide/templates/CODECHECK_report_template.docx>

[CODECHECK](https://codecheck.org.uk/) is a community-led initiative that helps verify the computational reproducibility of scientific research. A volunteer known as a codechecker runs the author’s code to reproduce the results of a publication and issues a CODECHECK Certificate that documents what was checked, who did the checking, and what steps were taken. The certificate is published with a DOI on Zenodo, OSF, or ResearchEquals and is linked to the original publication via metadata relations on Zenodo. Publishers and repositories are encouraged to link to the certificate from the reproduced work as well; for example, from the article landing page or cover page, as can be seen in the online proceedings of the *28th AGILE Conference on Geographic Information Science* [@degbelo2025agile], or from the dataset/code repository with a “Code Works” badge, as implemented by [4TU.ResearchData](https://data.4tu.nl/info/about-your-data/codecheck). The project aims to establish CODECHECK procedures with journals and conferences, but also supports institutional checks; for example, information about the process at TU Delft is provided by @heukelom2025cip.

A CODECHECK Certificate includes the following structured elements.

* **Who** verified computational reproducibility is expressed in the `Codechecker(s)` field as the author of the report with their ORCID.

* **When** the verification took place is expressed as `Date of Check` in YYYY-MM-DD format.

* The **comparison unit** used in the verification is expressed as bibliographic information about the paper:

  * `Title`

  * `Authors`, with ORCID if available

  * `Ref. paper`, containing a reference to the paper, including a DOI or URL.

* **Manifest of files** captures a list of files with a description field to document all files that were recreated as part of the check; in workflows where authors create the initial draft of the codecheck.yml, this list of files informs the codechecker what to consider during the check

* The **result of the verification** attempt is expressed in the `Summary`, indicating full or partial reproduction.

  * More detailed information about the comparison used in the verification can be captured in the notes (unstructured) as verifiers are instructed to list the output files generated by the computation and provide a short descriptive comment.

* The **Unique ID** of the document that certified the verification attempt is expressed as `Ref. certificate`, containing a reference to the certificate including its DOI.

Free-text sections of the certificate allow verifiers to describe which **platform** was used to verify, as well as any **reasons** for any limitations. These elements are expressed in the `CODECHECKER notes`, where verifiers can add notes about `Installation prerequisites and computational environments, Data preparation`, `Running the code`, and `Outputs`. The **comparison method** is not specified but can be added to the notes.

The **comparison target** is not specified in the certificate, but is alluded to in the stated aim of CODECHECK: to ensure “verification of computational results, i.e., checking that code generates the output it claims to create.” [@nuest.eglen2021cos]

The information included in the Certificate PDF is also encoded in machine-readable form in the CODECHECK configuration file, `codecheck.yml`, stored with the reproduction material or the certificate itself. This information is used to populate the [CODECHECK Register](https://codecheck.org.uk/register/). The Register features landing pages and metadata (JSON, Schema.org) for article certificates, such as [Certificate 2026-001](https://codecheck.org.uk/register/certs/2026-001/) [@grguric.quintero2026c001]; collections of certificates related to articles from a specific venue, such as [Lifecycle Journal](https://codecheck.org.uk/register/venues/journals/lifecycle_journal/); and collections of certificates checked by a given contributor, such as [Yasel Quintero](https://codecheck.org.uk/register/persons/0009-0005-9240-7370/).

The CODECHECK team has created an [R package](https://github.com/codecheckers/codecheck) to assist with conducting a CODECHECK by creating the Certificate as a computational notebook using RMarkdown (a report documenting the CODECHECK, with a configuration file containing the CODECHECK metadata including a manifest of the outputs successfully reproduced).

The team has also developed a [Python-based template](https://github.com/codecheckers/codecheck-py) for writing CODECHECK certificates; it is in the alpha testing phase at the time of writing.

### DDI Lifecycle

**Version:** 3.3\
**Specification:** <https://ddialliance.org/ddi-lifecycle>

DDI Lifecycle, as described in [@sec:ddi-survey], has a `<LifeCycleEvent>` element that may be useful for modelling a computational reproduction attempt. The subelements `<Label>` or `<EventType>` could be used to classify it as such, although the DDI’s own controlled vocabulary for event types does not have a suitable term.

* **Who** verified computational reproducibility could be expressed under `<AgentOrganizationReference>`.

* **When** the verification took place could be expressed under `<Date>`.

* The **comparison unit** could be implied by linking to the relevant output data under `<Relationship>`

* A **unique ID** can be given under `<ID>`.

There are no native techniques for expressing the **platform**, **comparison target**, **comparison method**, the **verification result**, or the **reasons** for any limitations though this information could be included as formatted text within the event’s `<Description>` element.

### Ecology and Evolution

**Version:** 1\
**Specification:** <https://doi.org/10.32942/X26S6P>

@hillemann.etal2025crp present a code review methodology, checklist, and app designed specifically for use with ecology and evolutionary research. The review is based on seven key attributes of high-quality reusable scientific code – Reporting, Running, Reliability, Reproducibility, Robustness, Readability, and Release. The checklist for the review is available in PDF form from the preprint's supplementary information; of preprint; the R Shiny app is available from Zenodo [@hilleman2025crc].

The review is designed so it can be performed at multiple stages of the research cycle as a tool for continuous improvement, i.e., it can be performed as code is being developed, shared with collaborators or published (shared openly). There is no formal mechanism for publishing/sharing the reviews (element not specified: **Unique ID**).

The review is composed of structured elements – usually a multiple-choice selection – accompanied by unstructured free text comments. Structured elements include the following:

* **When verified**: `Date of review` in DD/MM/YYYY form.

* **Results of the verification**: Questions, divided into the seven key attributes that guide the code assessment, all have a multiple choice answer – yes, no, unsure, or not applicable – and a free-text field for clarifying comments.

  * **Comparison target**: The section on Reproducibility is documented with the comment, “Code should produce the same output when run with the same input data and computational conditions.” Two different targets are given among the questions: Numerical reproducibility, glossed as “the same function outputs ... with identical input”, and Visual reproducibility, meaning that the code generates consistent figures or other visual outputs.

  * The other questions in the Reproducibility section cover quality issues such as the completeness of data and computational prerequisites.

  * Other sections cover whether the code runs, is well documented, behaves as expected, is well written (remains functional under change, handles unexpected inputs gracefully), is readable (to humans), and is released according to best practice.

Unstructured elements include:

* **Who verified**: `Review by` records the name of the reviewer (without further structure), but is accompanied by a binary choice for indicating whether the reviewer agrees to be named as the code reviewer or prefers to stay anonymous.

* The **platform** used for verification is expressed as `Operating system used`.

* Details of the **comparison unit**  to which verification was applied and the **Reasons** for any limitations would be captured in the unstructured free text box accompanying the questions mentioned above.

### I4R Computational Reproducibility Meta Dataset

**Version:** 2024-08-02\
**Specification:** <https://bit.ly/3XT5fIu>

The [Institute for Replication (I4R)](https://i4replication.org/) [Meta Database Public](https://docs.google.com/spreadsheets/d/1uBzLBu0sws4_uySV98O3-Ga50lYFMAu_DNR6r4g3Z4w) records attempts to reproduce computational results reported in published research papers. The dataset arose from work conducted by @brodeur.etal2024mrr and captures whether a study results can be reproduced using the original code and data with minimal adjustments such as installing packages or modifying file paths. The main outcome of the verification attempt is expressed through structured variables indicating whether computational reproduction was successful and whether the reproduction exactly matches the original results. Additional narrative descriptions document issues during the reproduction attempt/process.

The following elements are encoded in the I4R Meta Database:

- **Results of the verification attempts** are expressed in the following fields:

  - Confirmation of computational reproducibility is expressed as `computational_reproduction` with a binary variable where 1 \= reproducible, 0 \= not reproducible.

  - `perfect_reproduction` is a multiple-choice value (“Yes” or “No”) indicating whether results were reproduced exactly (an expression of **comparison target**, i.e., identical).

  - `not_perfect_reproduction` expresses the same information but as a binary value with the opposite sense, i.e., 1 \= not exact, 0 \= exact.

  - The `why_not_perfect_reproduction` field provides a textual explanation of the issues encountered.

- **Who verified** the computational reproducibility is expressed as `replicator_team` and identifies the team responsible for the reproduction attempt/process. Replicator identities are not captured with persistent identifiers such as ORCID for reasons of anonymity.

- Some information about the **platform** is collected as follows:

  - The variables `o_a_prog_lang_*` and `report_prog_lang_*` record the programming languages used in the original analysis and in the replication attempt/process.

  - The documentation and dataset notes include narrative descriptions of the reproduction process, including the data preparation steps required for the computation, such as data cleaning, extraction, and transcription workflows using tools like Excel or Stata.

  - Some contextual information about the computational setup is implied through the above mentioned programming language variables, but aspects of the computational environment such as the operating system, package version, hardware configuration, or runtime conditions are not captured in structured metadata fields.

- **Reasons** for any limitations, or issues encountered when running the code, including coding errors or discrepancies may be described in narrative fields such as `why_not_perfect_reproduction` or dedicated documentation sections.

- The dataset does not record a structured data indicating **when** each reproduction attempt/process was verified, only a whole-database ‘Last Updated’ timestamp is provided.

- The mechanism for publishing/sharing the reviews is via the Meta Database Public where each reviewed paper is listed (approximating a **Unique ID**).

The element **comparison method** is not included in metadata. The **comparison unit** is alluded to by @brodeur.etal2024mrr: “We focus on the reproducibility and replicability of each hypothesis.”

### PROV

**Version:** 2013-04-30\
**Specification:** <https://www.w3.org/TR/prov-overview/>

PROV, as described in [@sec:prov-survey], contains some concepts that may be useful for modelling a computational reproduction attempt. Assuming the attempt is modelled as a `prov:Activity`, the following predicates would be relevant:

* **Who** verified computational reproducibility could be expressed with `prov:wasAssociatedWith` › `prov:Agent`.

* **When** the verification took place could be expressed with `prov:startedAtTime` and `prov:endedAtTime` (or `prov:startTime` and `prov:endTime`).

* The **comparison unit** could be implied by using `prov:generated` › `prov:Entity` to model the new output data produced by the reproduction attempt.

* A **unique ID** is intrinsic to expressing the attempt as a `prov:Activity`.

There are no native techniques for expressing the **platform**, **comparison target** or the **verification result**, though this information could be included in comments or using elements from other RDF-based schemes.

### ProvONE

**Version:** 2016-05-01 (draft)\
**Specification:** <https://purl.dataone.org/provone-v1-dev>

ProvONE, as an extension to PROV, can be used in exactly the same way to model a computational reproduction attempt, with `provone:Execution` being used as a more specialized version of `prov:Activity`.

### SSRP: Social Science Reproducibility Platform

**Version:** Accessed May 5, 2026\
**Link:** <https://www.socialsciencereproduction.org/>

SSRP is an openly licensed platform that facilitates the sourcing, cataloging, and review of attempts to verify and improve the computational reproducibility of social science research. Reproducers analyze individual claims and their associated display items (and can take concrete steps to improve their reproducibility). The SSRP was developed as part of the [Accelerating Computational Reproducibility in Economics (ACRE)](http://bitss.org/ecosystem/acre/) project led by the [Berkeley Initiative for Transparency in the Social Sciences (BITSS)](https://www.bitss.org/) in collaboration with the [AEA Data Editor](https://aeadataeditor.github.io/) (see [@sec:aea-survey]).

Each computational reproducibility verification attempt is described in a report [@bitss2020acre, chap\. 3]. Reproduction reports (i.e., verification attempts) are listed on the SSRP platform. Reproducibility Scores are assigned to each verification attempt, and overall metrics are available via the “[Reproducibility Dashboard](https://www.socialsciencereproduction.org/metrics).”

Reports are presented on the platform and include the following structured elements.

* **Who** verified computational reproducibility is expressed as `Reproducer`, structured as name and email, though they may remain anonymous.

* **When** the verification took place is expressed as `Date created` and `Date Submitted` in the form Month DD YYYY.

* A **Unique ID** of the verification attempt is expressed as `DOI`.

* The **comparison unit** used in the verification is expressed as `Original reproduction package`, which indicates the URL of the original data and code deposited in a repository. Reproducers select and declare which `claims` (also referred to as “Display items”) they are reproducing (i.e., specific estimate(s) to reproduce)

* The **result of the verification** attempt is expressed in the element describing the `average reproducibility score`. The value must be one of the levels of computational reproducibility (L1–L10): L1 means that, under the current circumstances, reproducers cannot access any reproduction package, while L10 means the reproducer can access all of the necessary materials to faithfully reproduce the target display item from the raw data.

Unstructured elements include the following:

* The **comparison method** is expressed as an open text field in response to the question: “In your subjective view, is the output produced by this process the same as in the display item from the paper?”

* **Reasons** for any limitations are expressed in open text fields in several items under `Assessment` (including, Master script, Assess reproducibility of display items, and Record and/or propose ways to improve the reproducibility of individual display items and/or the overall paper).

The following elements are not included:

* The **comparison target** must be inferred from the following definition found in the [site description](https://www.socialsciencereproduction.org/about): “Computational reproducibility is the ability to reproduce the results, tables, and other figures found in research articles using the data, code, and materials made available by the authors.”

* Description of the **platform** for reproducing the results is not included in the report.

### World Bank

**Version:** Accessed May 5, 2026\
**Specification:** <https://github.com/worldbank/wb-reproducible-research-repository/>, directory `resources/reproducibility_report_template` and file `resources/rrr_metadata_template.json`

The reproducible research initiative at the World Bank builds on foundational work by the World Bank’s Development Impact Department (DIME), which has required internal reproducibility verification since 2019 [@jones2024irr]. Authors submit a reproducibility package to the World Bank's [Reproducible Research Repository (RRR)](https://reproducibility.worldbank.org/) and can request a reproducibility verification from the Policy Research Working Papers (PRWP). Verified packages are published in the World Bank RRR with a “Reproducibility Certificate” available in PDF and a metadata record in JSON format.[^WB1]

[^WB1]: For example, @kraay.etal2023nds have a PDF certificate at <https://reproducibility.worldbank.org/catalog/7/download/101> and JSON metadata at <https://reproducibility.worldbank.org/metadata/export/7/json>

The Reproducibility Report template includes the following elements as free text unless otherwise noted:

* The **unique ID** of the report (e.g., “RR_BRA_2025_508”) is expressed as a `Subtitle`.[^WB2]

* **Who** verified computational reproducibility is expressed as `Your Name`.

* **When** the verification took place is expressed as `Date`.

* The **platform** for reproducing the results is described under `Reproduction Environment`; this should include computation, software, memory, runtime, and storage requirements. The second item under `Main Findings` is a list headed, “The code was successfully executed on a new computer after,” for describing how the environment was prepared.

* The **comparison units** used in the verification and the **results of the verification** are listed in standardized form under `List of Exhibits`. There are separate lists for results relating to the main paper and annexes. Each entry consists of a locator (e.g., “Figure 1.2”), a color-coded multiple-choice reproducibility status (e.g., “Reproduced,” “Does not reproduce”), and a free text comment; the latter may be used to explain the status or note agianst which output file from the verification attempt the original was compared. A further color-coded, restricted syntax status is include as the first item under `Main Findings`, summarizing the granular statuses.

* The **comparison target** is described in the third item under `Main findings`, e.g., “The output demonstrates consistent stability across multiple runs. Specifically, executing the code two times consecutively yielded identical results.”

* The **comparison method** may be included in the free-text section `Verification Process and Data Handling`.

[^WB2]: In the LaTeX template, it syntactically forms part of the `\author` information.

The JSON metadata contains the following elements:

* **Who** verified computational reproducibility is expressed in under `doc_desc.producers`, with free-text subelements for `name`, `abbr` (abbreviation), `affiliation`, and `role`.

* **When** the verification took place is expressed as `doc_desc.prod_date`.

* The parent work for the **comparison units** is described by structured bibliographic information under `project_desc`.

* The **unique ID** of the report is expressed under `title_statement.idno`.

* The **platform** for reproducing the results may be described in free text under `project_desc.scripts.dependencies`, `project_desc.technology_requirements`, and `project_desc.technology_environment`, with instructions for running the validation attempt under `project_desc.scripts.instructions` and `project_desc.reproduction_instructions`.

* A summary of the **result of the verification** is given in free text under `project_desc.reproducibility_status.note`. The `tags` section is folksonomic: the pre-defined tags mainly relate to quality issues, such as the avaiability or otherwise of data and code, and whether the research compendium is complete with respect to generating all necessary outputs, but custom tags may also be used.

In addition to the Reproducibility Report, the team also developed guidance on how to verify computational reproducibility, including a [Reproducibility Package Checklist](https://github.com/worldbank/wb-reproducible-research-repository/blob/main/reproducibility_package_checklist.md) and a [dataset comparison and reproducibility verification tool](https://github.com/worldbank/wb-reproducible-research-repository/tree/main/resources/compare_datasets). A Reviewer Protocol [@wbNDrp] outlines the step-by-step process for verifying the reproducibility of research packages, from submission and completeness checks (including data access and documentation), to running the package in a clean environment, tracking changes via version control, verifying consistency with the manuscript, and ultimately publishing the final reproducibility package.

### YARD: Yale Application for Research Data

**Version:** 0.9\
**Link:** <https://doi.org/10.5281/zenodo.3600615>

The [Yale Application for Research Data (YARD)](https://yard.yale.edu/) is software used internally by the Institution for Social and Policy Studies at Yale University for reviewing data and code [@peer.dull2020yard]; information is logged in the system and some is shared publicly. Results of the verification attempt are inferred when the replication files are published (i.e., it cannot be published unless the attempt is marked as successful) but there is no metadata indicating this. Curators also produce an “Author Report” that provides information on the data and code review and its findings. These reports may be published with the study data and code at the discretion of the authors.[^YARD1]

[^YARD1]: For example, @dickson.gordon2022il provide the report `ISPSDataArchive_AuthorReport_D184.pdf`.

Once the YARD review is complete, curators can push the files and the metadata to Dataverse.

The following elements are encoded in the YARD software:

* **Who** verified computational reproducibility is expressed as `Curator Name` (YARD name stamp on completed task; internal to the system).

* **When** the verification took place is expressed as `Date` (YARD time stamp on completed task; internal to the system).

* The YARD title of the work containing the **comparison units** used in the verification is expressed as `Title`.

* The **result of the verification** attempt is expressed as `Confirm code executes` and `Confirm code replicates reported results` (YARD required tasks, certified as completed by Curators). In addition, the Author Report includes more detailed items in the “Code” category (structured Y/N):

    1. Code is clean and clear.

    2. Code includes comments (e.g., packages required, cleaning vs. analysis procedures).

    3. Code contains relative file paths.

    4. Code runs error free.

    5. Code produces reported results: Article Figures.

    6. Code produces reported results: Article Tables.

    7. Code produces reported results: Appendix Figures.

    8. Code produces reported results: Appendix Tables.

    9. Code produces reported results: In-text findings.

* **Unique ID** is expressed as `Record ID` and, once pushed to Dataverse, as a `DOI`.

The following elements are included in the internal Author Report:

* The **platform** for reproducing the results is expressed as `Curator Session Information` (unstructured)

* The **comparison target**  is implied in the element, `Confirm code replicates reported results`, and also expressed on the ISPS website: “Curators also check that all code executes without error, and returns all results stated in the associated publication,” [@isps2026dad, s.v. “After deposit in YARD”].

* The Author Report also has a `Comments` section for including any **reasons** for limitations and suggestions for debugging.

* **Comparison Method** is not specified in YARD but can be added to the Author Report.

# Analysis

## *Potential for computational reproducibility*

As discussed above, a prerequisite for computational reproducibility is access to a research compendium containing the metadata, data and code necessary to run the computation using the original input data and compare the results against the original outputs.

While a research compendium might be made available as a single intellectual entity, packaging together inputs, code, and outputs, it is perhaps more common for reproducers to assemble the compendium themselves from distinct sources. For example, a published dataset may have acted as input, a particular software release on a code-sharing platform may have been used to perform the computation, and the output data may only exist as a table within a journal article. Given that metadata written to accompany each of these resources will concentrate naturally on that resource, and say potentially very little about the others, it is quite likely that reproducers would have to piece together the information from various sources, instead of getting all they need from a single record.

This being the case, when analyzing support for this flavor of reproducibility metadata, it is worth considering separately the questions of (a) identifying and relating the inputs, outputs, and computational resources, (b) locating and accessing those resources, and (c) recreating the conditions under which the computation was originally performed to the desired extent – this may include installing software into an appropriate system environment along with a particular set of dependencies, configuring it a certain way, and invoking it with particular commands and parameters.

### Relating the components of the research compendium

![Metamodel for metadata documenting a research compendium](figures/legend.png){#fig:legend latex-placement="tb"}

The conceptual model of resources contributing to a research compendium, and which might be described by metadata, includes the following entities ([@fig:legend]):

* A *data file* is a single digital file (or response from an API or query) containing data. A research compendium must include at least one of these acting as *input* and at least one acting as *output*. The data actually used as input or generated as output may only be a subset of the data/information contained in the file.

* A *dataset* is an intellectual entity that packages one or more data files. While in this analysis we distinguish between the *input dataset* and the *output dataset*, it is possible for the same dataset to have both labels if it contains both the input data file(s) and output data file(s).

* A *script* is software source code (one or more files) that is read and executed by an interpreter program.

* An *executable* is software that may be executed directly by an operating system.

* A *service* or *API* is provided by software running on a third-party server, and responds to requests sent by a local client.

* A *workflow definition* is a special kind of script that performs a sequence of steps, where each step is either running an executable or sending a request to a service/API, and the outputs of some steps are used as the inputs of others.

* Metadata records may also refer to logical entities that do not correspond to physical files or running code, such as activities and events. In the survey we paid particular attention to entities that corresponded to the original *computation* that generated the output data.

Among the metadata schemas surveyed in this report, several support documenting a research compendium where all the necessary resources are compiled into a singular intellectual entity (dataset). DDI Lifecycle has the most intricate support for this, allowing for datasets to be documented down to the datum level, and via SDTL for the computation to be expressed entirely through (potentially executable) metadata.

![Entity model in DPV (Data Privacy Vocabulary)](figures/dpv.png){#fig:dpv latex-placement="p"}

![Entity model in CSMD (Core Scientific Metadata Model)](figures/csmd.png){#fig:csmd latex-placement="p"}

The entities in DPV ([@fig:dpv]) are agnostic as to whether the data and technologies they describe are individual files or full intellectual entities, requiring only that they may be uniquely identified. In CSMD ([@fig:csmd]), the `Job` entity (representing the computation) can take either whole datasets or individual files as input and output. Both schemas employ a simple structure, where the roles of the resources are specified by relating them to a single, central abstract entity; DPV can express a much wider set of computational resources than CSMD, but its central Technology entity does not convey semantics specific to a computation, unlike CSMD’s `Job` entity.

![Entity model in RO-Crate](figures/rocrate.png){#fig:rocrate latex-placement="p"}

Schema.org, and in particular the application profile in the RO-Crate specification ([@fig:rocrate]), takes a very similar approach when the computation is modelled as a `CreateAction`; it unambiguously expresses the same information as DPV and CSMD but with less variety in the relations used. Since the `CreateAction` can take any type of `Thing` as the object, instrument and result, these relations can flexibly be used with datasets, data files, and any type of computational resource.

![Entity model in PROV](figures/prov.png){#fig:prov latex-placement="htb"}

The entities and relations in PROV ([@fig:prov]) allow several different approaches to be taken. It is possible to begin with a similar approach to those seen so far, with inputs and outputs identified through simple relationships with the `Activity` representing the computation. The flexibility in PROV also allows the inputs and outputs to be directly related to one another. The role of computational resources requires rather more complexity, however. In the case of scripts, while they can be treated simply as another input to the `Activity`, greater clarity can be achieved through a qualified `Derivation` and associated `Usage` to indicate the script was used to derive the output from the input. A similar approach could be used for other computational resources, but software, especially software running as a service, has a close semantic match in PROV’s `SoftwareAgent`, which would relate to the `Activity` via a qualified `Association` instead. By extension, where workflow software is used, the workflow definition has a close semantic match in that `Association`’s `Plan`. Since PROV aims to be entirely generic, there is no necessity for the entities involved to be full intellectual entities, so long as they can be uniquely identified.

![Entity model in DCAT](figures/dcat.png){#fig:dcat latex-placement="htb"}

The additional concepts from DCAT ([@fig:dcat]) include more specific entities to distinguish datasets from data files and scripts, and the qualified `Relationship`, which provides an option to relate input and output data directly to the computational resources; for a fully robust treatment an ontology may need to be created to provide the SKOS Concepts to use as the `Role`.

![Entity models in ProvONE: One-step computation](figures/provone-single.png){#fig:provone-single latex-placement="p"}

![Entity models in ProvONE: Computational workflow](figures/provone-multiple.png){#fig:provone-multiple latex-placement="p"}

ProvONE ([@fig:provone-single;@fig:provone-multiple]) provides some specialist extensions to PROV that are particularly suited to research compendia. The `Execution` entity refines PROV’s `Activity` in representing the computation. Instead of computational resources being associated directly with the Execution, they are associated with the inputs and outputs by means of qualified `Usage` and `Generation` entities, mediated by `Ports`. This is considerably more verbose than the approaches taken by DPV and CSMD, but more consistent across the various types of computation resource than PROV alone, and unlike DCAT does not require additional semantics to be defined. The main advantage of this approach, though, is that it allows complex workflows to be represented precisely, by chaining processing steps together with `Channel` entities. Where the workflow is controlled by a workflow definition, this can be represented by the `Workflow` and `Controller` entities, though given that the workflow definition itself will specify how the input data should be processed, specifying it again to this degree in the metadata could be considered excessive.

The survey looked at several other schemes that cannot easily be used to document the internal relationships of files within a dataset, but could be used as a manifest of intellectual entities that belong to a virtual research compendium.

CERIF (and by extension the OpenAIRE Guidelines for CRIS Managers) is designed to document networks of scholarly works, activities, people, organizations, and so on in the context of a Current Research Information System. Representing a research compendium requires some adaptation of the semantics, with the `Project` entity being used to represent the computation or steps in a workflow, and no strong distinction being made between input datasets and scripts/software used in the computation. A rigorous treatment would likely require the creation of a new formal vocabulary that could supply values of the type property of various entities.

An EML document is able to collect together metadata records for multiple intellectual entities, and has facilities for documenting datasets, software and workflows (via the `<protocol>` element). Similarly, the RDA maDMP standard and the GCWG extension to it can both document multiple datasets, and interpreted broadly the dataset element can be used to describe scripts (if made citable) and software. Neither EML nor the maDMP schemas have structured ways to specify the relationships between the resources documented, but free text workarounds could be used.

The remaining schemes included in the survey are all designed to focus on a single resource. They would not be able to document an entire research compendium in one record, but several records could be considered alongside each other to build up a complete picture.

The DataCite Metadata Schema is suitable for describing data, packaged scripts, and software. The `RelatedIdentifier` and `RelatedItem` elements can be used to establish mutual links between the input and output datasets (`isSourceOf`/`isDerivedFrom`) and between the output dataset and computational packages (`IsCompiledBy`/`Compiles`). The OpenAIRE Guidelines for Institutional and Thematic Repositories, and for Data Archives, are similar in this regard except that only RelatedIdentifier is available; there is no facility for relating resources by citation. In contrast, the OpenAIRE Guidelines for Software Repository Managers, and for ORP Repository Managers, do not provide terms suitable for establishing connections of this sort.

ISO 19115 metadata is designed for use with geospatial information, and is therefore not a good fit for software. Relationships with other resources within the research compendium can only be documented in the record for the output data: it can cite the input dataset under the `LI_Source` element, within `LI_Lineage`, and cite computational resources under the `LI_ProcessStep` or `LE_Processing elements`.

![Entity model in Bioschemas, CodeMeta, and FAIR4ML](figures/schema-org-ext.png){#fig:schema.org-ext latex-placement="htb"}

The remaining schemas surveyed were profiles of or proposed extensions to Schema.org, discussed above, particularly focusing on computational resources ([@fig:schema.org-ext]). Due to their stricter semantics, the relations provided or highlighted by these schemas have rather more limited utility than those discussed in the context of RO-Crates. Semantically, the input and output properties of BioSchemas’ `ComputationalWorkflow` are meant to identify whole classes of data, and thus are not suited to establishing a chain of provenance from a particular input to a particular output. Similarly, the `supportingData` property for code and software is not a close semantic fit for input data (and the `DataFeed` entity, which is the target of that relation, may not be appropriate), nor is CodeMeta’s `referencePublication` a close fit for output data contained in a scholarly article: it is intended to identify articles that document the software. The relations that add most value are the ones from FAIR4ML; these do not identify input data as understood in the context of computational reproducibility, but rather additional datasets used to train and test the machine learning model used in the computation.

On a practical level, schemes that can only document relationships between entire intellectual entities tend to be less satisfactory than those that can establish relationships at the file level. When a computation is performed, the script or executable reads from and generates particular bitstreams that must, for the purposes and reuse and comparison, be written to files. Therefore, when an entire dataset is identified as input, say, the reproducer must be able to discover which file(s) the computational resources should read; while that may be obvious or hard-coded in simple cases, in others it may need to be inferred from narrative documentation. Metadata schemes that can specify individual files as input or output offer a more robust solution.

### Metadata for locating and accessing resources

Among the surveyed standards, support for documenting where and how to access a given resource is widespread. The most commonly provided information includes identifiers (which may resolve to a landing page or direct download), URLs, and narrative instructions on accessing the resource.

In EML, the dataset, software, and protocol modules all inherit from the resource module. The latter supports the `id` and `alternateIdentifier` properties, as well as a `distribution` property which provides detailed structures supporting online, offline and inline access. The software module allows a checksum to be specified within the Implementation element, and provides a Version element.

The dataset element within the RDA and GCWG maDMP standards similarly supports a dataset ID, alternate identifier, and a detailed `distribution` element that distinguishes access and download URLs and classifies the type of access supported (e.g., open versus restricted). The GCWG extension provides a `data_integrity` element tree within `distribution` where a checksum algorithm and value can be provided; it also provides a `version_history` element tree where the date of last revision can be provided.

In DDI, a downloadable file is represented with a `PhysicalInstance` element, for which a local identifier can be provided (under ID) as well as global ones (under `Citation` \> `InternationalIdentifier`); the location can be given as a URL or in narrative form under `DataFileIdentification`. More complex access information can be given in highly structured form within an `Archive` element, under `Item` \> `Access`.

In ISO 19115, identifiers can be provided in the `MD_Identification` element, and ways of accessing the data can be provided in highly structured form under `MD_Distribution`.

In DCAT, the `Resource` class supports the `identifier`, `version`, `landingPage` (URL), `accessRights` (which could be used to provide narrative access instructions) and `contactPoint` (which could be used if access must be requested); these are inherited by the `Dataset` class. The `Distribution` class supports `accessURL`, `accessService`, `accessRights`, `downloadURL`, and `Checksum`.

In Schema.org, the `Thing` class provides the `identifier` and `url` properties; this is inherited by Bioschema’s `FormalParameter`. The `CreativeWork` class inherits from `Thing` and adds `conditionsOfAccess`, which can be useful for describing in narrative terms other processes for accessing the resource, and `version`; this is the base class for Bioschema’s `ComputationalWorkflow`, FAIR4ML’s `MLModel`, and `Dataset`, `SoftwareSourceCode`, and `SoftwareApplication`. The `MediaObject` class inherits from the `CreativeWork` class and adds the `contentUrl` property for direct download of a file, and `sha256` for providing this particular type of checksum; this is the base class for `DataDownload`.

In the OpenAIRE Guidelines, the schema for Software Repository Managers provides elements for the `Identifier`, `AlternateIdentifier`, `VersionNumber`, `DistributionLocation` (URL), `LandingPage` (URL), `AccessRights`, with `DistributionForm` for distinguishing (say) source code from executables. The schema for Institutional and Thematic Repository Managers similarly provides elements for `ResourceIdentifier`, `AlternateIdentifier`, `ResourceVersion`, `FileLocation` (URL) and `AccessRights`. The schema for Data Archives closely follows the DataCite Metadata Schema, which provides only `Identifier`, `AlternateIdentifier`, `Version`, and more general `Rights`; since DataCite metadata is intended to accompany a DOI, URLs are recorded by the Handle system instead.

In CERIF and its OpenAIRE profile, the `ResultProduct` and `Service` classes can be given identifiers and URIs, while individual files can be represented with the `Medium` class, which can likewise be given an identifier and URI.

In CSMD, both the `Dataset` and `Datafile` classes have a `doi` property and a `location` property, the latter of which could be a URL or some other string; `Datafile` can also record a checksum and time of last modification. The `Application` class only supports a `name` and `version`, so there is no native way of communicating how to access a copy.

Since DPV is a vocabulary, its elements are implemented as SKOS Concepts and the facilities for providing access information are limited. The `Technology` class, the ancestor of `Algorithm`, `API`, `Service`, `Software`, `Application`, and `System`, can be related to a `DeploymentLocation`, but that is typically used to provide a country name or jurisdiction rather than a URL. There is no equivalent for Data.

PROV and ProvONE do not provide properties relevant to accessing the resources described.

### Metadata for preparing and performing the computation

Regarding locally run computational resources – scripts, executable software, and workflow controllers and definitions – our survey looked at facilities for describing the prerequisites for running them, how to install them (if applicable), and how to execute them, both generally and for the particular computation to be reproduced. These facilities varied greatly from standard to standard: in some they did not exist at all, in some the information could be provided in text fields of more or less suitable semantic scope, and in others the information would have to be supplied in separate documents referenced by the metadata. Only one standard, FAIR4ML, provided semantically scoped properties for both installation and execution instructions.

The facilities for enumerating the scripts, software, and services invoked by workflow definitions have been described above (see ‘Relating the components of the research compendium’).

Schema.org’s `SoftwareApplication` has a wide range of properties for describing prerequisite hardware and software dependencies; the values of which may be one or more of text, another Schema.org entity (e.g., `RuntimePlatform`), or a URL. `SoftwareSourceCode` has properties for programming language, runtime platform and target product (`SoftwareApplication` required to run the code). Facilities for providing installation and execution instructions are considerably more generic: `description` (text), or `softwareHelp` (`CreativeWork`). CodeMeta adds `buildInstructions` (URL) with a more focused semantic scope, and also `readme` (URL). BioSchema’s `ComputationalWorkflow` inherits from `SoftwareSourceCode` and adds `documentation` (`CreativeWork`/URL). FAIR4ML’s MLModel adopts most (but not all) of `SoftwareApplication`’s facilities for specifying prerequisites and `buildInstructions` from `ComputationalWorkflow`, and adds its own `usageInstructions`.

In EML, the `implementation` property of `software` provides another good range of elements for describing prerequisites (e.g., operating system, runtime memory usage), most of which take text, but the `dependency` property includes further instances of `software`. Instructions for installation and execution could be given as text under `additionalInformation`. Execution instructions could also be given under the `description` of a procedural step.

DPV’s `Technology` entity, on which the various entities for computational resources are based, has a similar set of relations for specifying prerequisites (e.g., `hasHardware`, `hasPlatform`), where the values are other DPV concepts. Again, the facilities for providing installation and execution instructions are more generic; it is expected they will be given in a separate document, classified as `Documentation`, `Instructions`, a `Guide`, a `Manual`, or a `Plan`.

The dataset element within the RDA and GCWG maDMP standards groups all information regarding prerequisites into a `technical_resource` property. In the main RDA version, this is an enumeration of resources, each one represented by a name, ID and description. In the GCWG extension, a given resource can have its own hardware and software dependencies listed; the record for each dependency has additional structure similar to the properties supported by the standards mentioned previously. Installation and execution instructions could be included as descriptions of either a `dataset` entry or `distribution` (file), though if provided in a separate document, they could be referenced as dataset documentation in the GCWG extension.

In the DataCite Metadata Schema, the closest semantic match for prerequisites and installation instructions is a `Description` of type `TechnicalInfo`, consisting of free text. That element appears the OpenAIRE Guidelines, but not that type, so a less pertinent type would have to be used: in the Guidelines for Data Archives, one would have to use an `Other` description; in the Guidelines for Software Repository Managers, one would have to use the `Abstract` description; in Guidelines for Institutional and Thematic Repository Managers, only an untyped `Description` is available. However, the Guidelines for Software Repository Managers specifically support `ProgrammingLanguage`, and `Documentation` may be used to reference instructions provided in a separate document.

In DDI, DCAT and CERIF, there is no specific support for providing information on prerequisites, installation instructions or execution instructions. As with the OpenAIRE Guidelines, the easiest workaround is to include the information in a generic description of the resources. An alternative approach for CERIF and its OpenAIRE profile would be to supply the information in separate documents, catalog them separately, and associate them with the software record with a suitable relation, but the nature of content would have to be communicated through the description of each document or the type of relation, for which appropriate terms would have to be coined.

PROV, ProvONE and CSMD have no native means of providing this information.

It should be noted that the particularities of a situation will have a strong influence on the most appropriate way to provide execution instructions. Those instructions that are common to any use of a computational resource would naturally belong with the metadata record for that resource, but instructions for running the particular computation that generated a given output from a given input would be out of place in a record documenting the resource as a reusable, standalone intellectual entity. Such instructions might still be associated with the script, software, or service in an “overlay” metadata record covering the whole research compendium, or the record for a single-use script, but would also have a natural home in the record for the output data, documenting the methods used for their creation. Semantically appropriate properties for doing so include the following:

* EML dataset: `Methods`;

* DataCite, OpenAIRE GDA: `Description` of type “Methods”;

* ISO 19115: `LO_ProcessStep` description; `LE_Processing` procedure description, run time parameters, documentation (if in separate document).

Another possibility, if available, would be to include the instructions in a description of the abstract entity representing the computation, such as the following examples:

* Schema.org `CreateAction`: Description;

* a Dublin Core Terms `description` used on a PROV `Activity`, ProvONE `Execution`, or CSMD `Job`.

### Thematic Findings

#### Mapping resources

In terms of mapping out all resources in the research compendium in a single record, there are two main families of options: those based on PROV and those that relate all the resources to a central abstract entity representing the computation. Those based around PROV permit many ways of expressing the same information, but tend to rely on reified relationships and other additional entities. Of the second type in our survey, the scheme that covers the most use cases with the fewest syntactic elements is Schema.org, using the CreateAction entity to represent the computation.

Even though schemes like CERIF, EML, and the maDMP standards can catalogue all resources in the research compendium in a single metadata document, they are less satisfactory since they cannot (currently) express the relationships between them with machine-actionable semantics, and cannot easily be used to express relationships between individual files.

The latter point is also an issue for schemes like DataCite and ISO 19115, where a separate metadata record is required for each resource, and the resources must in effect cite each other.

#### Identifying and accessing resources

Support for identifying and accessing resources is widely available among the surveyed standards. The notable exceptions were DPV, PROV, ProvONE, and CSMD’s handling of computational resources. Support for checksums is rather less common, and even where support exists it tends to be for either data files or software downloads; DCAT and the GCWG maDMP standard support checksums for both only insofar as scripts and executables are modelled as datasets. Support for version numbers is more widespread for software than for datasets but, depending on policy, the exact versions used in a computation may be implicit in a resource’s inclusion in a physical package, its identifier, or the date/time it was last modified.

#### Preparing and performing the computation

Highly structured information about hardware requirements, software dependencies and other prerequisites of the computation can be provided in Schema.org, EML, DPV, and the GCWG maDMP standard. Several other standards allow space for unstructured information on this topic to be provided. Semantically scoped fields for installation and execution instructions are exceedingly rare; on the software side we found only `buildInstructions` (for `ComputationalWorkflow` and `MLModel`) and `usageInstructions` (`MLModel`). This is disappointing from the perspective of machine actionability, and an area where improvements would be welcome.

## *Verification of computational reproducibility*

Various academic and research organizations utilize diverse frameworks and review protocols to document the computational reproducibility of scientific publications. Entities like the ACM and cascad employ standardized badging or rating systems to certify and indicate the degree of success in replicating results, while platforms such as the AEA and SSRP focus on generating detailed reports. While some frameworks like CODECHECK offer machine-readable configuration files, others like DDI Lifecycle and PROV provide more abstract models for tracking research activities. Together, these distinct initiatives contribute to improved research transparency by documenting whether original data and code can accurately regenerate a study's primary findings.

The analysis evaluates each group against a common set of nine questions a future researcher or any downstream user would need answered to evaluate a prior reproduction attempt: *When* it happened, *who* made it, on *what platform*, what *comparison* was used (the comparison *unit*, *method*, and *target*), the comparison *result* and *reasons*, and whether the result receives a *unique ID*.

Each element is further characterized by whether the scheme captures it in a *dedicated* field and in a *structured* (as opposed to free-text) form. These two axes effectively reflect the tension between the two interests the report is weighing: unstructured, non-dedicated capture leaves authors and metadata creators free to record what they like, but offers end users the least reliable and least comparable signal; structured, dedicated capture constrains authors in exchange for reliable information end users can act on (for example, humans and machines can query a field). From a metadata strategy perspective, we also assess how these schemas facilitate or hinder machine-actionability and cross-platform discovery.

Our analysis reveals that organizations set up their own verification methods, reporting protocols, and documentation, with only some aspects shared across them. Therefore, documentation of reproducibility verification attempts is tied to specific platforms and implementations. There is no standard descriptive metadata and information about the reproducibility assessment or verification process (see Appendix [-@sec:analysis-omp]). Our conclusions are supported by a comprehensive analysis of seven “reproducibility initiatives” in [@willis2020tbv].

While this report focuses on metadata describing verification attempts, the analysis also suggests that computational reproducibility depends on the quality of the underlying research artefacts. Data quality (e.g., completeness, consistency, validity) and software quality (e.g., installability, dependency completeness, documentation completeness) are not generally represented in current reproducibility metadata, despite their direct influence on the success or interpretation of verification attempts. These quality dimensions may therefore represent useful complementary descriptors for future metadata models.

We should also emphasize that the artifacts associated with a reproducibility attempt (e.g., data, scripts) by definition relate to a larger context. First, of course, is the associated manuscript describing the research, the descriptive metadata of which is implicitly inherited or explicitly linked. Metadata about the verification of computational reproducibility should complement and be linked bi-directionally with the manuscript. The research context may also include metadata and documentation about a data management plan, ethics approvals, grant approvals, contracts and agreement terms governing access that should be linked to the artifacts associated with a reproducibility attempt.

### Thematic Findings

#### No shared vocabulary underlies reproducibility reporting (or verification documentation)

The organizations included here vary in the type and extent of documentation they produce (and share) about the verification attempt. Documentation is done through bespoke schemes often built for their own workflow or record keeping, but not against a shared standard. Overall, documentation is partial and uneven across the organizations. Verification information is generally made available, but it is largely siloed in organization-specific schemes and textual reports, which limits its value beyond the issuing organization.

Appendix [-@sec:analysis-omp] provides a summary of how the nine questions we identified as key for evaluating a computation reproducibility verification attempt are currently answered across the various schemes examined in the survey.

#### Key technical details can be found in free text, if captured at all

Basic elements describing the computational reproducibility verification attempt such as who verified, when, and where (on what platform or computing environment) are generally poorly captured.

The implementation of persistent identifiers (PIDs) for agent attribution is inconsistent, regardless of who is identified (an individual or a reviewing organization). CODECHECK and SSRP identify verifiers using ORCID, which facilitates credit and attribution. In contrast, ACM, AEA, and cascad utilize “anonymity-by-design” or internal system logs whereby the reviewing organization stands in for the reviewer, and the individual is often anonymous. Anonymized or internal-only attribution might create a “provenance black hole,” preventing the research community from tracking the expertise and impact of the verification workforce across institutions. On the other hand, it could be argued that attribution to a reputable reviewing organization lends the full authority and credibility of the organization to the verification attempt.

The date of the verification attempt is also captured inconsistently. In some cases it is entirely missing (ACM) and in others captured indirectly, as in via certification date used as a proxy (cascad). When recorded, no standardized format is applied. Recording and reporting when the attempt occurred is essential to interpreting it, especially as systems, software, and data versions evolve and additional verification attempts may yield different results.

As mentioned above in the section on potential for reproducibility, metadata describing the computational environment and prerequisites for running, installing, and executing scripts, executable software, and workflow controllers and definitions vary greatly from standard to standard. Environment documentation is currently a primary bottleneck for machine-actionability. While AEA provides a structured checklist, the majority of organizations (e.g., World Bank, cascad, YARD) rely on narrative text. The lack of schema-aligned environment metadata (e.g., structured container definitions or OS versions) hinders the automated orchestration of reproducibility attempts.

Other important elements that document Comparison Methods and Reasons for Limitations also ought to be explicit and structured to enable third parties to (automatically) instantiate execution environments.

#### Results Classification and Comparison Targets and Units

Several of the organizations include a vague definition of the unit and target of the verification attempt – that is, which outputs were compared and what criterion was applied. The comparison target may be indicated via an unstructured policy text (e.g., I4R). In some cases a publication DOI is referenced (e.g., World Bank) or a scientific claim or statistical estimate is stated (e.g., SSRP), indicating the comparison unit.

There is a significant variance in the granularity of results metadata. I4R uses binary success variables (1/0) for meta-analysis, while SSRP provides a highly granular L1–L10 scale. ACM uses a badge-based system (expressing whether an artifact is available or reusable, for example), whereas cascad uses a five-level Reproducibility Rating. Scales do not map to each other, with some focusing on what was evaluated and others on how closely the results matched.

Clarity on what the verification attempt aims to achieve in terms of the unit and the goal is critical. Highly granular scales enable nuanced meta-analysis of “degrees of reproducibility,” whereas binary outcomes are more suited for high-level repository indexing. Ideally, a structured Comparison Method element is required so that a third party can programmatically confirm a “pass” or “fail” result.

Although most initiatives document the outcome of a reproducibility assessment, few explicitly document an assessment of the quality characteristics of the underlying data or software that may explain or predict the outcome. Quality dimensions such as completeness, consistency, installability, and executability may be addressed in narrative commentary accompanying the results of a verification, however positive assessments remain implicit and standardized reporting structures for documenting these dimensions individually are generally lacking. Systematically recording reproducibility-oriented quality dimensions could improve the interpretation of verification outcomes, facilitate comparisons across reproduction attempts, and support machine-actionable reproducibility assessments.

#### Persistent Identifiers (PIDs) and Unique Identifiers

There is variability across organizations in assigning unique IDs to the verification documentation: Some organizations produce certificates and issue DOIs for the certificates themselves (DOI-First Model) for example, CODECHECK, SSRP, and World Bank. Other organizations include the verification metadata as an attribute of the paper rather than an independent object (Parent-Paper Reliance Model), for example, ACM badges are tied to the original article’s DOI. Still other organizations use internal identifiers (Internal System ID Model), for example, AEA (Manuscript Central \#), cascad (cascad\#), and YARD (record ID).

Linking verification events to original research is critical for metadata harvesting and for interpreting reproducibility attempts. Internal IDs represent a major barrier to external metadata harvesting and interoperability. Without a DOI or URI, these verification events remain siloed within their respective platforms.

# Recommendations

## *Potential for computational reproducibility*

The recommendations here are offered with the aim of improving the quality and availability of metadata supporting future computational reproduction attempts, while keeping to a minimum any additional demands this would place on researchers and repository staff.

If researchers are already using metadata standards to document their data and software, the general recommendation is use the structures already provided by those standards to include as much reproducibility metadata as possible. The earlier sections of this report provide some guidance on how to do this.

Otherwise, researchers should consider using the RO-Crate profile of Schema.org to identify the exact resources used and generated by their computation, and provide structured information on how to reproduce it.

### When depositing data and software, ensure that the resource and the metadata describing it perform well on measures of quality.

The section “Reproducibility in evaluations of quality” above enumerates various dimensions of data and software quality that can serve as useful checks when depositing resources, to maximize computational reproducibility:

* Have all the data and software resources necessary to perform the computation been included or specified?

* Where resources exist in several versions, has the correct version been deposited and/or identified?

* Are mechanisms available for verifying the integrity of the files? Checksums should be generated and made available, but this may be something the repository does instead of the depositor.

* Do the data files conform to the expected file format specifications, data standards, and conventions? Are they fully consistent?

* Have the minimum system requirements for software been specified? Have the software dependencies been fully enumerated? Have installation instructions been written, and have they been tested on a fresh system?

* Have all relevant settings or parameters for the computation been documented?

### Unless other solutions are satisfactory, document the computation using the RO-Crate profile of Schema.org. {#sec:combined}

Out of the various standards surveyed, the family of Schema.org standards stand out in terms of efficiency, ease of use, wide applicability, and detailed structure when it comes to enumerating the prerequisites for a computation. The RO-Crate profile includes both Schema.org and the additional entities and properties highlighted above from Bioschemas and CodeMeta, and may be extended to include those from FAIR4ML in applicable cases. Using the profile also opens up the possibility of using the RO-Crate standard for packaging the research compendium; since the format allows for resources to be either included in the payload or referenced externally, it is a flexible solution that should suit almost all circumstances.

![Combined solution](figures/combined.png){#fig:combined latex-placement="tb"}

The recommended approach to take is illustrated in [@fig:combined]. Key points are as follows:

* Instructions on how to perform the computation (or a description of how the computation was performed) should be given in the description of the `CreateAction`, which acts as the central hub for documenting the computation. The `startTime`/`endTime` should be given, at least approximately, so that the interval between the original computation and the reproduction attempt may be taken into account.

* The input and output data should be identified as precisely as possible; in general this should be at the file level. DataDownload is shown in the figure, but if the file does not need to be associated with a full dataset then the more generic `MediaObject` (`File` in RO-Crate) can be used instead; it is recommended to include the SHA256 checksum so that file integrity can be validated and to provide reassurance that the correct version of the file has been included. If the output is a table or figure in an article, say, then Schema.org provides entities such as `Table` and `ImageObject` that can be used as a value of the result property instead of `DataDownload`, and these can be contextualized as part of a `ScholarlyArticle`.

* If a workflow definition is provided that performs the computation, the value of the instrument property should be a `ComputationalWorkflow` record; `targetProduct` should be used to identify the software that runs the workflow and `hasPart` the computational resources that the workflow invokes.

* If a workflow definition is not involved, the computational resources should be associated with the `CreateAction` directly using the `instrument` property.

* Where used, `SoftwareApplication`, `SoftwareSourceCode`, and `MLModel` records should by whatever means identify the precise version used in the computation. The appropriate properties should be used to identify hardware and software environments in which the software is expected to run; although the precise environment that was used is worthwhile information, allowing for alternatives may make reproduction easier.

* If software must be installed or built before use, instructions for doing so should be either given inline as a description in the software record, or within a document described in the value of the `softwareHelp` property of `SoftwareApplication`. CodeMeta properties `hasSourceCode` and `isSourceCodeOf` can be used to supplement the properties of one record type if those of the other are needed.

* If `MLModel` is used, the datasets needed to make the results as reproducible as possible should be specified using the `trainedOn` property and similar.

### If documenting an output dataset or software using existing standards, use the facilities of that standard to provide as much reproducibility metadata as possible.

If a dataset is already being documented using a metadata schema, it is likely to be quicker and easier to use the facilities of that standard to provide reproducibility metadata than to learn a new standard and create a second metadata document as described in [@sec:combined].

While a limited amount of reproducibility metadata can be included in a standalone metadata record for an input dataset, efforts are best concentrated on output datasets and computational resources, where more facilities are available.

When documenting resources as standalone intellectual entities, it is important that, in trying to document how a particular computation was performed, limitations on possible reuse are not thereby introduced:

* When documenting the prerequisites for running the computational resources, features of the original environment may be highlighted, but the metadata should mention all environments in which the resource is expected to run.

* Precise instructions on generating the output data would be better placed in the record for the output data, rather than in the record for the computational resource. Similarly, it would be preferable, if possible, to cite computational resources and input data from the output data record, rather than cite inputs and outputs from the record for the computational resources.

References to separately cataloged resources must be as precise as possible; for example, using the most specific identifier available or specifying an exact version. Where it is not clear which file(s) within a dataset or software package should be used, in the absence of any structured means of specifying the file, the information should be included with the execution instructions.

### Semantically scoped descriptions of how to install and use software should be more widely supported in metadata standards.

Maintainers of metadata standards used to document software should consider adding fields that specifically relate to building/compiling (if source code), installing, and using software, if not already present.

Since it is common for all this information to be compiled into a single manual, the use case could be satisfied by a single field identifying such a document as the manual for the software; but there are also use cases where it would be convenient to be able to provide the information inline in semantically narrower fields. There is also the possibility of mentioning the same document multiple times, once for each of the roles it plays in documenting the software.

## *Verification of computational reproducibility*

The recommendations offered here aim to capture the rigor of verification efforts, facilitate comparison across organizations and verification efforts, and ultimately increase trust in the scholarship. The organizations we analyzed are committed to reproducibility and have invested considerable resources (workflows, infrastructure, labor, etc.) to verification efforts and their documentation. Their commitment to the cause is evident.

The overall recommendation of the task group is a single common approach to metadata for reporting on computational reproduction attempts which involves prioritizing structured, machine-actionable metadata. A shared understanding and implementation of a core set of standardized, dedicated, and structured elements to report on the verification efforts will help transform computational reproducibility verification efforts from an artisanal task into a robust, automated pillar of the modern scientific method.

### Adopt a standard core set of metadata elements in every verification record, organized around the nine key questions.

Using a standardized set of metadata elements to describe a computational reproducibility verification attempt will benefit metadata creators and end users: Organizations engaged in reproducibility verification will be able to draw upon a standard approach. End users will be provided with sufficient information about previous reproduction attempts and be able to predictably assess verification attempts and by implication the reliability, robustness and repeatability of the original computation. The nine key questions proposed will enable others to understand whether a result was reproduced and under what conditions the assessment was conducted. In addition, standard metadata can support automated discovery of these verification attempts, synthesis of the evidence they describe, and analysis of any recurring barriers to reproducibility.

### Use dedicated, structured metadata elements to describe the findings and the mechanics of the verification attempt.

To aid comparison, interpretability, and machine actionability, organizations should limit the use of free text in reporting on verification attempts. Basic metadata such as who performed the verification, when, and how need to be captured in structured elements.

Key information about the results of the verification attempt should be captured in dedicated and structured metadata. For example, to capture the element Reproducibility Results, mapping diverse local rating systems (e.g., cascad’s RRR, SSRP’s L1–L10, and AEA’s Classification) to a standardized scale or a unified vocabulary (perhaps formalized as a specialized PROV-O extension, utilizing classes like provone:Execution) is recommended. This applies to related elements such as Reasons.

In addition, dedicated metadata elements should be introduced to record the results of steps in the verification attempt that relate directly to dimensions of data and software quality. For example, whether all the necessary resources could be accessed, whether an appropriate execution environment could be constructed, and whether software could be installed and executed within that environment.

This applies also to the mechanics of the verification attempt. Ideally, the description of a computational environment used for verification should be specific (e.g., software versions, OS version, type of processor, amount of RAM). The element describing the platform or computational environment can be inherited from the metadata describing the potential for reproducibility (see “prerequisites”), though that might indicate a range of possible environments instead of the exact one used. Using the same, or similarly scoped, metadata elements will allow a direct comparison of the environments used for the original computation and the verification attempt. The Comparison Method metadata element should also be structured to address any technical blind spots. Consider adopting a model similar to the codecheck.yml configuration as a standard for "configuration-as-code" to allow the execution context and the verification logic to be treated as machine-readable artifacts rather than narrative descriptions.

### Assign persistent unique identifiers to the verification attempt, distinct from the publication (comparison unit) DOI.

We propose a separate DOI requirement for the reproduction verification attempt (referencing the SSRP and World Bank models) that will be linked to the original publication DOI to ensure that the reproduction attempt itself is a findable and citable research object. This allows tracking of multiple attempts over time, providing a fuller record and increasing the findability of attempt(s) documentation. Consider, for example, using the [Research Activity Identifier (RAiD)](https://www.raid.org/what-is-raid).

# Future work

The recommendations in this report are intended to establish a reasonable minimum level of reproducibility metadata needed in order to make computational reproduction attempts possible, and the reports of such attempts useful.

While computational reproducibility is an aspect to consider when conducting evaluations of data, software, and research quality, the report does not comment on how it should be factored into such evaluations; this is something that could be tackled in future work. Similarly, these recommendations do not explore additional metadata that could be provided in order to make reproduction attempts more efficient or easier to automate. Future work could explore, for example, documenting the access and usage conditions of the data and computational resources using such schemata as Open Digital Rights Language (ODRL).

An open question is the role of artificial intelligence (AI) in reproducibility verification. Automated routines can enhance and speed up some review steps (e.g., identify figures and in-text results or scan materials to identify which code produces a specific result), but still rely on the availability of all materials, data chief among them, and comprehensive metadata. As @hohenberg2026mss argues, “many of the obstacles that prevent humans from running reproducibility review efficiently will also hamper AI.” This area is changing very quickly, with new tools and platforms that enable more and faster reproducibility verification (e.g., ReproAI, Certify). While more research is needed to understand how and under what conditions AI can be successfully used for computational reproducibility verification, it does have the potential to help facilitate the capture of information about the verification process.

# Statement on the use of artificial intelligence

Artificial Intelligence (AI) assisted with the generation of the Appendices on July 2, 2026, and with the translation of a text that was adapted into [@sec:quality]. All outputs received multiple rounds of human review, concluding August 5, 2026.

# Data availability statement

The spreadsheet used for conducting the survey of schemas, standards, frameworks, and guides may be viewed on Google Docs at <https://bit.ly/rmtg-survey-2026>.

# References

::: {#refs}
:::

\newpage
\appendix

# *Verification of computational reproducibility:* Structured vs. Unstructured Data Distribution

| Organization | Predominant Metadata Format |
| :---- | :-------- |
| ACM | Hybrid |
| AEA | Hybrid |
| Cascad | Hybrid |
| CCSS R2 | Structured |
| CERIF | Structured |
| CODECHECK | Hybrid (Structured Register / Unstructured Notes) |
| DDI Lifecycle | Unstructured (within structured containers) |
| Ecology and Evolution | Structured |
| I4R | Hybrid |
| PROV / ProvONE | Structured |
| SSRP | Hybrid |
| World Bank | Hybrid |
| YARD | Structured |

\newpage

# *Verification of computational reproducibility:* Analysis of Organizational Metadata Practices

## ACM: Association of Computing Machinery

The ACM implementation utilizes a badge-based system that primarily serves as a visual indicator of the type of evaluation quality. While it provides a structured result, the lack of environment and agent metadata creates a significant provenance gap.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Comparison Unit:** Article `Title`; **Results:** Five `Badges` (Functional, Reusable, Available, Reproduced, Replicated); **Unique ID:** Parent paper `DOI`. |
| **Unstructured** | **Comparison Target:** Agreement within acceptable tolerance defined in policy text (rather than a machine-readable threshold). |
| **Not Specified** | **Who:** Anonymous reviewer; **When:** No timestamp; **Platform:** No environment documentation; **Comparison Method**: Not included; **Reasons**: Not recorded.. |

## AEA: American Economic Association

The AEA’s "Replication Report" utilizes a hybrid approach, combining internal system tracking with a highly structured computing environment checklist.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Platform:** `Computing Environment` of the Replicator (structured checklist); **Results:** 4-tier `Classification` (Full, Full with minor issues, Partial, Not able to reproduce); **Reasons for Limitations:** Structured checklist for data/code issues in `Reason for Incomplete`.; **Comparison Unit:** `Manuscript Title` and `internal MC Number`;  |
| **Unstructured** | **Comparison Unit:** Manuscript Title and internal MC Number; **Results:** Narrative description. |
| **Not Specified** | **Comparison Target:**: Implicitly exact; **Who:** Internal "Data Editor" (anonymous reviewer); **When:** Internal system logging only; **Unique ID:** Uses Manuscript Central number (barrier to external harvesting); **Comparison Method**: Not specified. |

## Cascad: Certification Agency for Scientific Code & Data

Cascad operates as a formal certification body, extracting structured elements from its certificates to allow for a 5-point reproducibility rating.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **When:** `Certification date`; **Comparison Unit:** Article `Title`; **Results:** 5-point `Reproducibility Rating` (RRR, RR, R, D, DD); **Unique ID:** Internal `cascad#`. |
| **Unstructured** | **Platform:** Verification steps in narrative report; **Comparison Target:** Policy guarantees of matching; **Reasons:** Limitations are expressed as `Verification Steps, Findings, Major Concerns` or /`Minor Concerns` (text fields). |
| **Not Specified** | **Who:** cascad organization (anonymous reviewer); **Comparison Method:** Could be added to the report. |

## CCSS R2: Cornell Center for Social Science Results Reproduction

CCSS R2 functions as an archival workflow where success is implied by the presence of a record within the CCSS-Supported Reproduction Repository.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Who:** `Depositor` (anonymized "CCSS Data Archive Staff"); **When:** `Distribution Date` (YYYY-MM-DD); **Unique ID:** `Persistent Identifier` (Dataverse Record DOI); **Comparison Unit:** Article `Title, Author, Related Publication`. |
| **Unstructured** | **Results:** Implied by publication; "Reproduction Materials" and "Reproduction package published" used as descriptive tags. |
| **Not Specified** | **Platform**; **Comparison Method**; **Reasons for Limitations. ; Comparison Target** |

## CERIF: Common European Research Information Format

CERIF is typically used in the context of a Current Research Information System rather than for standalone records; it does not have a specific way of documenting a reproduction attempt, but one could be constructed using certain workarounds.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Who:** `cf:Person` (if human) or `cf:OrgUnit` (if corporate) linked to inking a `cf:Project`; **When:**`cf:StartDate` and `cf:EndDate` on the `cf:Project`; **Unique ID:** `cf:ResultPublication` with a `cf:FederatedIdentifier` relationship; **Comparison Unit:** `cf:ResultProduct` or `cf:Medium`. |
| **Unstructured** | N/A |
| **Not Specified** | **Comparison Target**, **Comparison Method**, and **Results** could all be expressed by classifying the `cf:Project` against suitable schemes; **Reasons** could be reported in a text document, modelled either as `cf:Medium` or `cf:ResultPublication`. |

## CODECHECK

CODECHECK represents a high-maturity model for machine-actionability. The workflow involves a "codechecker" generating an initial report, which is then transformed from unstructured notes into a machine-readable `codecheck.yml` file. This configuration file is used to programmatically populate the CODECHECK Register, ensuring the metadata is discoverable via JSON and Schema.org.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Who:** `Codechecker` name and `ORCID` (Agent attribution); **When:** `Date of Check`; **Comparison Unit:** `Title`, `Authors`, `Ref. Paper` (DOI); **Results:** `Summary` (Full/Partial); **Unique ID:** `Ref. Certificate` (DOI); **Manifest:** Machine-readable list of recreated files. |
| **Unstructured** | **Platform:** Installation and environment notes (transitioning from PDF notes to structured YAML); **Reasons**; **Comparison Method.** |
| **Not Specified** | **Comparison Target**: Specified elsewhere |

## DDI Lifecycle (Version 3.3)

As a comprehensive metadata standard, DDI Lifecycle offers the capacity to "wrap" reproducibility events within a broader research lifecycle with `<LifeCycleEvent>` element. However, it currently lacks native, granular tags for results, representing a missed opportunity to utilize specific `<QualityStatement>` or `<Relation>` tags for machine-actionable comparison targets.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Who:** `<AgentOrganizationReference>`; **When:** `<Date>` within a `<LifeCycleEvent>`; **Unique ID:** `<ID>`; **Comparison Unit**: could be expressed under `<Relationship>`.. |
| **Unstructured** | **Platform; Comparison Target, Comparison Method; Results;  Reasons:** All could be nested within a generic `<Description>` element. |
| **Not Specified** | Native RDF predicates or specific schema elements for comparison methods. |

## Ecology and Evolution (Code Review Checklist)

This methodology leverages an R Shiny app to enforce a structured metadata output. By utilizing the app, reviewers generate a data object based on seven key attributes, moving the checklist from a static document to a structured evaluation.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **When:** `Date` of review; **Who:** `Anonymity checkbox`; **Comparison Target**: Section inc. `Reproducibility checkbox`; **Results:** Yes/No/Unsure for 7 attributes (Reporting, Running, Reliability, Reproducibility, Robustness, Readability, Release). |
| **Unstructured** | **Who:** Reviewer name (if non-anonymous); **Platform:** Operating system; **Comparison Unit:** Free-text box for paper details; **Reasons**. |
| **Not Specified** | **Unique ID:** No formal publishing mechanism. |

## I4R: Institute for Replication Meta Dataset

The I4R dataset is highly optimized for meta-analysis, employing specific structured variables that allow for automated processing of replication success rates across large corpuses.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Results:** Binary `computational_reproduction` (1/0) and `perfect_reproduction` (Yes/No); Comparison Target is implied in Results; . **Who:** `Replicator team`; **Platform:** Specific variables for original vs. report programming languages (`o_a_prog_lang_*` and `report_prog_lang_*`). |
| **Unstructured** | **Data Preparation:** Narrative cleaning/extraction workflows; **Reasons:** `why_not_perfect_reproduction` text field. |
| **Not Specified** | **When:** Only document-level timestamp; **Comparison Method**: Not included; **Comparison Unit .**is expressed elsewhere; **Unique ID** is listed in database. |

## PROV and ProvONE

These RDF-based models provide the highest level of schema alignment for agent attribution and activity logging, mapping verification attempts to `prov:Activity` and `provone:AgentExecution`.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Who:** `prov:Agent` (associated via `prov:wasAssociatedWith`); **When:** `prov:startedAtTime`; **Comparison Unit:** `prov:Entity` (`prov:generated`); **Unique ID:** Intrinsic to RDF architecture expressed as `prov:Activity`. |
| **Not Specified** | **Platform; Comparison Target; and Results:** Must be extended via external RDF schemes or generic comments. |

## SSRP: Social Science Reproducibility Platform

SSRP provides the highest granularity for results classification by focusing on specific "Claims" or "Display Items" (e.g., specific tables or figures) as the comparison unit.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Who:** `Reproducer` Name/Email; **When:** `Date Created`/`Date Submitted`; **Unique ID:** `DOI`; **Comparison Unit**: `Original reproduction package`; **Results:** L1–L10 `Reproducibility Scores` (a granular 10-point scale). |
| **Unstructured** | **Comparison Method:** "Subjective Sameness" open text field; **Reasons:** Assessment narrative. |
| **Not Specified** | **Comparison Target**; **Platform** |

## World Bank (Reproducible Research Repository)

The World Bank distinguishes between the public "Reproducibility Certificate," which carries structured status tags, and the internal "Reproducibility Report," which captures more technical, unstructured environment datainformation.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Results:** `Reproducibilityed/Does not reproduce" status` (and "Fully Reproducible" tag); **Unique ID:** DOI and Reference ID. |
| **Unstructured** | **Who:** Name; **When:** Date; **Platform:** Reproduction Environment (found in internal report); **Comparison Unit**: Exhibits in the published paper; **Comparison Target:** Main findings narrative Stability narrative (e.g., "identical results across two runs"); **Reasons**. |
| **Not Specified** | **Comparison Method** |

## YARD: Yale Application for Research Data

YARD serves as an internal curator-led workflow. While it uses internal system stamps for audit trails, it generates a structured 9-item "Code" checklist in the Author Report to ensure rigor.

| Category | Metadata Component |
| :-- | :------------ |
| **Structured** | **Who** and **When**: `Curator name`; **When** and: `Ddate` and `Time`  stamps; **Comparison Unit**: Paper `title`; **Results**: `Confirm code executes` and `Confirm code replicates reported results` 9-item structured Y/N checklist (e.g., "Code runs error free," "Produces Table X"); Unique ID: `Record ID`. |
| **Unstructured** | **Platform:** Curator Session Information; **Comparison Target:** Implied "precise" matching; **Reasons:** Comments section for debugging. |
| **Not Specified** | **Comparison Method** |

\newpage

# *Verification of computational reproducibility:* Analysis of Organizational Metadata Practices {#sec:analysis-omp}

\bgroup\footnotesize

: Metadata standards and organizational implementation (part 1). Legend: \[S\] Structured; \[U\] Unstructured; \[--\] Not specified

| Organization/Standard | When | Who | Platform | Comparison Unit | Comparison Target | Comparison Method | Results | Reasons for Limitations | Unique ID |
| :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- | :---- |
| **ACM** | \[--\] | \[--\] | \[--\] | \[S\] `Title` | \[U\] "agreement within a tolerance" | \[--\] | \[S\] `Badges` (e.g., `Results Reproduced v1.1`) | \[--\] | \[S\] `DOI` |
| **AEA** | \[--\] | \[--\] | \[S\] `Computing Environment of the Replicator` | \[U\] `MC number`, `Manuscript Title` | \[S\] `Classification` | \[--\] | \[S\] `Classification` (e.g., `full replication`) | \[S\] `Reason for incomplete reproducibility` | \[U\] `Manuscript Central number` |
| **cascad** | \[S\] `Certification date` | \[--\] | \[U\] `Verification steps` | \[S\] `Title` | \[U\] "matching observed" | \[--\] | \[S\] `Reproducibility Rating` (e.g., `RRR`) | \[U\] `Major Concerns` | \[S\] `cascad#` |
| **CCSS R2** | \[S\] `Distribution Date` | \[S\] `Depositor` (`CCSS Data Archive Staff`) | \[--\] | \[S\] `Title`, `Authors`, `Related Publication` | \[U\] "Reproduces output precisely" | \[--\] | \[S\] {Replication package published} | \[--\] | \[S\] `Persistent Identifier` (`DOI`) |
| **CERIF** | \[S\] `cfStartDate` and `cfEndDate` on the `cf:Project` | \[S\] `cf:Person` or `cf:OrgUnit` | \[--\] | \[S\] `cf:ResultProduct` or `cf:Medium`.  | \[S\] Classify  `cf:Project` against suitable schemes | \[S\] Classify  `cf:Project` against suitable schemes | \[S\] Classify  `cf:Project` against suitable schemes | \[U\] Related text document modelled as `cf:Medium` or `cf:ResultPublication` | `[S] cf:ResultPublication` with a `cf:FederatedIdentifier` relationship |
| **CODECHECK** | \[S\] `Date of Check` | \[S\] `Codechecker(s)` (with `ORCID`) | \[U\] `Installation prerequisites` | \[S\] `Title`, `Ref. paper` | \[U\] "generates the output it claims" | \[U\] "notes" | \[S\] `Summary` (full/partial) | \[U\] `CODECHECKER notes` | \[S\] `Ref. certificate` (`DOI`) |
| **DDI Lifecycle** | \[S\] `<Date>` | \[S\] `<AgentOrganizationReference>` | \[U\] `<Description>` | \[S\] `<Relationship>` | \[U\] `<Description>` | \[U\] `<Description>` | \[U\] `<Description>` | \[U\] `<Description>` | \[S\] `<ID>` |
| **Ecology and Evolution** | \[S\] `Date of review` | \[S\] Anonymous checkbox | \[U\] `Operating system used` | \[U\] "unstructured free text box" | \[S\] "Reproducibility" checklist | \[--\] | \[S\] 7 attribute checkboxes | \[U\] `Comment` | \[--\] |
| **I4R** | \[--\] | \[S\] `replicator_team` | \[S\] `o_a_prog_lang_*` | \[U\] "hypothesis" | \[S\] `perfect_reproduction` | \[--\] | \[S\] `computational_reproduction` | \[U\] `why_not_perfect_reproduction` | \[S\] {Meta Database listing} |
| **PROV / ProvONE** | \[S\] `prov:startedAtTime` | \[S\] `prov:wasAssociatedWith` | \[--\] | \[S\] `prov:generated` | \[--\] | \[--\] | \[S\] `provone:Execution` | \[--\] | \[S\] `prov:Activity` |
| **SSRP** | \[S\] `Date Submitted` | \[S\] `Reproducer` | \[--\] | \[S\] `Display items` | \[U\] "ability to reproduce" | \[U\] "subjective view" | \[S\] Average score (`L1–L10`) | \[U\] `Assessment` open text | \[S\] `DOI` |
| **World Bank** | \[U\] `Date` | \[U\] `Your Name` | \[U\] `Reproduction Environment` | \[U\] `Exhibits in published paper` | \[U\] `Main findings` options | \[--\] | \[S\] `Reproducibility status` | \[U\] "report notes" | \[S\] `DOI`, `Reference ID` |
| **YARD** | \[S\] `Date` | \[S\] `Curator Name` | \[U\] `Curator Session Information` | \[S\] `Title` | \[U\] `Confirm code replicates` | \[U\] "Author Report" | \[S\] `Confirm code executes` | \[U\] `Comments` | \[S\] `Record ID` |

Legend:
\[S\] Structured ; \[U\] Unstructured ; \[--\] Not specified

# 4\. Spreadsheet

[Link](https://docs.google.com/spreadsheets/d/1WKKfsjiGb1NwEJ1K6flDxzOb8AMVZdHK11yvsVEovxs/edit?gid=234617536#gid=234617536) or copy & paste?

# 5\. Additional Evaluations

Additional schemas, standards, frameworks, and guides evaluated:

## Dataverse Repository

**Version:** v6.9
**Specification:** <https://guides.dataverse.org/en/latest/versions.html>

The [Dataverse Project](https://dataverse.org/best-practices/replication-dataset) helps researchers fulfill the requirement to share data and code in a public repository by supporting the deposit of replication datasets, making this special type of data easily discoverable for other researchers to reuse and verify that a study can be replicated without having to contact the study's authors.

Dataverse does not provide dedicated metadata elements or a formal mechanism for publishing/sharing the results of computational reproducibility verification attempts. However, some journals using Dataverse for data and code associated with published manuscripts have used the `Note` element to indicate verification. For example, [this record](https://dataverse.harvard.edu/dataset.xhtml?persistentId=doi:10.7910/DVN/PZCXQZ) in the American Political Science Review Dataverse, which uses `Notes` to express the **Results of the verification** attempt and the **comparison target**. Each deposit is linked to a `Related Publication` and receives a `DOI` which, if a verification attempt was conducted, might stand in as a **Unique ID** of and **comparison unit** for the verification. Unspecified elements include **When**, **Who**, **Platform**, **Comparison method** and **Reasons**.

Note that some journals require that replication packages be deposited in dedicated dataverses. Journal policies vary as to the extent of review and verification of these materials. For a number of years, the Odum Institute provided third party verifying services to two journals and deposited the replication packages in the journal dataverse as part of the publication process. Odum included a README file to the replication package with additional information about the data, code, computational environment and other requirements in (see [example](https://doi.org/10.7910/DVN/SZ9YXZ)). The Odum institute also produced an internal report (see [example](https://www.dropbox.com/scl/fi/21os81sd08qm948gc2gxh/Manuscript-_Verification_Report_Template.docx)) that provided additional information about the verification attempt.

## TOP: Transparency and Openness Promotion Guidelines

**Version:** v.2
**Specification:** [https\://doi.org/10.31222/osf.io/nmfs6\_v2](https://doi.org/10.31222/osf.io/nmfs6_v2)

The Transparency and Openness Promotion Guidelines ([TOP](https://www.cos.io/initiatives/top-guidelines)) Guidelines is a policy framework for advancing open science practices developed by the Center for Open Science (COS). [Journals](https://osf.io/kgnva/files/y2rr6) subscribing to TOP guidance express their support for these practices that are intended to increase the verifiability of empirical research claims.

Specifically, the TOP guidelines include a relevant “Verification Practice”: `Computational Transparency`, defined as “A party independent from the researchers verified that reported results reproduce using the same data and following the same computational procedures. To verify, the independent party can check that they obtain the same results using data and code deposited in a trusted repository.” This guideline indirectly indicates the **Results of the verification** attempt and the **comparison target**.

Since COS does not provide a systematic or formal mechanism for publishing/sharing the assessment of journal enforcement of these guidelines, it is up to the journals to implement and signal compliance. It might be assumed that papers published in a TOP signatory journal have passed some level of reproducibility check, in which case the element **comparison unit** used in the verification is expressed as the publication of the paper. This is highly dependent on journal policy and any protocol and expression or description of the verification result needs to be checked per journal.

Unspecified elements include, **When**, **Who**, **Platform**, **Comparison method**, **Reasons**, and **Unique ID**.
