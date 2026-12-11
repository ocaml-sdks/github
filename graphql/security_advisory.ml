(** The object type [SecurityAdvisory].

A GitHub Security Advisory *)

open Graphql_select

type t = Types.security_advisory

(** The classification of the advisory *)
let classification : (Types.security_advisory_classification, t) Selection.t =
  Field.scalar "classification" "SecurityAdvisoryClassification"
    Field.(non_null named)
    Security_advisory_classification.jsont

(** The Common Vulnerabilities and Exposures ID *)
let cve_id : (string option, t) Selection.t =
  Field.scalar "cveId" "String" Field.named Jsont.string

include (
  struct
    let cvss (sel : ('a, Types.cvss) Selection.t) : ('a, t) Selection.t =
      Field.obj "cvss" "CVSS" Field.(non_null named) sel
  end :
    sig
      val cvss : ('a, Types.cvss) Selection.t -> ('a, t) Selection.t
      [@@ocaml.deprecated
        "`cvss` will be removed. New `cvss_severities` field will now contain \
         both `cvss_v3` and `cvss_v4` properties. Removal on 2025-10-01 UTC."]
      (** The CVSS associated with this advisory *)
    end)

(** The CVSS associated with this advisory *)
let cvss_severities (sel : ('a, Types.cvss_severities) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "cvssSeverities" "CvssSeverities" Field.(non_null named) sel

(** CWEs associated with this Advisory

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let cwes ?after ?before ?first ?last
    (sel : ('a, Types.cwe_connection) Selection.t) : ('a, t) Selection.t =
  Field.obj "cwes" "CWEConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** Identifies the primary key from the database. *)
let database_id : (int64 option, t) Selection.t =
  Field.scalar "databaseId" "Int" Field.named Scalar.int

(** This is a long plaintext description of the advisory *)
let description : (string, t) Selection.t =
  Field.scalar "description" "String" Field.(non_null named) Jsont.string

(** The Exploit Prediction Scoring System *)
let epss (sel : ('a, Types.epss) Selection.t) : ('a option, t) Selection.t =
  Field.obj "epss" "EPSS" Field.named sel

(** The GitHub Security Advisory ID *)
let ghsa_id : (string, t) Selection.t =
  Field.scalar "ghsaId" "String" Field.(non_null named) Jsont.string

(** When the GitHub Security team reviewed this advisory, which may differ from when GitHub published it *)
let github_reviewed_at : (Ptime.t option, t) Selection.t =
  Field.scalar "githubReviewedAt" "DateTime" Field.named Scalar.date_time

(** The Node ID of the SecurityAdvisory object *)
let id : (t Id.t, t) Selection.t =
  Field.scalar "id" "ID" Field.(non_null named) Id.jsont

(** A list of identifiers for this advisory *)
let identifiers (sel : ('a, Types.security_advisory_identifier) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "identifiers" "SecurityAdvisoryIdentifier"
    Field.(non_null (list (non_null named)))
    sel

(** The permalink for the advisory's dependabot alerts page *)
let notifications_permalink : (Types.uri option, t) Selection.t =
  Field.scalar "notificationsPermalink" "URI" Field.named Uri.jsont

(** When NVD published its advisory record, independent of GitHub's publishing timeline *)
let nvd_published_at : (Ptime.t option, t) Selection.t =
  Field.scalar "nvdPublishedAt" "DateTime" Field.named Scalar.date_time

(** The organization that originated the advisory *)
let origin : (string, t) Selection.t =
  Field.scalar "origin" "String" Field.(non_null named) Jsont.string

(** The permalink for the advisory *)
let permalink : (Types.uri option, t) Selection.t =
  Field.scalar "permalink" "URI" Field.named Uri.jsont

(** When GitHub published this advisory *)
let published_at : (Ptime.t, t) Selection.t =
  Field.scalar "publishedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** A list of references for this advisory *)
let references (sel : ('a, Types.security_advisory_reference) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "references" "SecurityAdvisoryReference"
    Field.(non_null (list (non_null named)))
    sel

(** The URL for the associated repository security advisory, if this global advisory is linked to a repository-level advisory. *)
let repository_advisory_url : (Types.uri option, t) Selection.t =
  Field.scalar "repositoryAdvisoryUrl" "URI" Field.named Uri.jsont

(** The severity of the advisory *)
let severity : (Types.security_advisory_severity, t) Selection.t =
  Field.scalar "severity" "SecurityAdvisorySeverity"
    Field.(non_null named)
    Security_advisory_severity.jsont

(** URL to the upstream source code relevant to the advisory *)
let source_code_location : (Types.uri option, t) Selection.t =
  Field.scalar "sourceCodeLocation" "URI" Field.named Uri.jsont

(** A short plaintext summary of the advisory *)
let summary : (string, t) Selection.t =
  Field.scalar "summary" "String" Field.(non_null named) Jsont.string

(** When the advisory was last updated *)
let updated_at : (Ptime.t, t) Selection.t =
  Field.scalar "updatedAt" "DateTime" Field.(non_null named) Scalar.date_time

(** Vulnerabilities associated with this Advisory

{ul
 {- [order_by]: Ordering options for the returned topics.}
 {- [ecosystem]: An ecosystem to filter vulnerabilities by.}
 {- [package]: A package name to filter vulnerabilities by.}
 {- [severities]: A list of severities to filter vulnerabilities by.}
 {- [classifications]: A list of advisory classifications to filter vulnerabilities by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [before]: Returns the elements in the list that come before the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}
 {- [last]: Returns the last {e n} elements from the list.}} *)
let vulnerabilities ?order_by ?ecosystem ?package ?severities ?classifications
    ?after ?before ?first ?last
    (sel : ('a, Types.security_vulnerability_connection) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "vulnerabilities" "SecurityVulnerabilityConnection"
    Field.(non_null named)
    ~args:
      [
        Field.opt "orderBy" "SecurityVulnerabilityOrder" Input.jsont
          (order_by : Types.security_vulnerability_order option);
        Field.opt "ecosystem" "SecurityAdvisoryEcosystem"
          Security_advisory_ecosystem.jsont ecosystem;
        Field.opt "package" "String" Jsont.string package;
        Field.opt "severities" "[SecurityAdvisorySeverity!]"
          (Jsont.list Security_advisory_severity.jsont)
          severities;
        Field.opt "classifications" "[SecurityAdvisoryClassification!]"
          (Jsont.list Security_advisory_classification.jsont)
          classifications;
        Field.opt "after" "String" Jsont.string after;
        Field.opt "before" "String" Jsont.string before;
        Field.opt "first" "Int" Scalar.small_int first;
        Field.opt "last" "Int" Scalar.small_int last;
      ]
    sel

(** When the advisory was withdrawn, if it has been withdrawn *)
let withdrawn_at : (Ptime.t option, t) Selection.t =
  Field.scalar "withdrawnAt" "DateTime" Field.named Scalar.date_time

(** [cwes] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let cwes_paged ?after ?first (sel : ('a, Types.cwe) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"SecurityAdvisory"
    (fun after -> cwes ?after ?first (Connection.page sel))
    after

(** [vulnerabilities] page by page: the page after the cursor [after], with the query that gets the next one. See {!Page}.

{ul
 {- [order_by]: Ordering options for the returned topics.}
 {- [ecosystem]: An ecosystem to filter vulnerabilities by.}
 {- [package]: A package name to filter vulnerabilities by.}
 {- [severities]: A list of severities to filter vulnerabilities by.}
 {- [classifications]: A list of advisory classifications to filter vulnerabilities by.}
 {- [after]: Returns the elements in the list that come after the specified cursor.}
 {- [first]: Returns the first {e n} elements from the list.}} *)
let vulnerabilities_paged ?order_by ?ecosystem ?package ?severities
    ?classifications ?after ?first
    (sel : ('a, Types.security_vulnerability) Selection.t) :
    ('a Page.t, t) Selection.t =
  Page.field ~typename:"SecurityAdvisory"
    (fun after ->
      vulnerabilities ?order_by ?ecosystem ?package ?severities ?classifications
        ?after ?first (Connection.page sel))
    after

(** [lookup sel ids] is [sel] on the objects of type [SecurityAdvisory] whose IDs are [ids], through the root field [nodes], with a result for each ID, in order: [Ok None] for an ID that [nodes] gives [null] for without an error. It is graphql-select's [Lookup.nodes]. *)
let lookup (sel : ('a, t) Selection.t) (ids : t Id.t list) :
    (('a option, Error.t) result list, Types.query) Selection.t =
  Lookup.nodes ~typename:"SecurityAdvisory" sel ids
