#import "@preview/touying:0.6.1": *
#import "@local/cea-slides:0.2.1": *

#show: cea-theme.with(
  config-info(
    // First author is considered the main author/point of contact.
    // Affiliations are automatically annotated accordingly.
    authors: (
      (
        name: "Françoise Martin",
        email: "francoise.martin@cea.fr",
        affiliations: ("CEA/DRF, Saclay, France", ),
      ),
    ),
    title: [An Engaging Presentation Title],
    subtitle: [With an intriguing subtitle],
    short-title: [A catchy short title],
    conference: [CEA workshop],
    date: datetime.today(),
    // Add here images andtext to be displayed next to the CEA logo
    // in the title and end slides
    extra-logos: none,
  ),
)

#title-slide()

#outline-slide()

= Section

== Slide

+ Pose the question that the presentation will aim to answer.
+ Determining what problem is to be solved.
+ Investigate potential ways to solve the problem.
+ Develop enough of a concrete artifact to evaluate ideas.
+ Making a decision as to a technical direction.
+ Actively build!
+ Confirm that the built artifact is functional.
+ Operate the built artifact at sufficient load to break it.
+ Ship and deploy the built artifact.

#end-slide()
