#import "@preview/touying:0.8.1": *
#import "@local/cea-slides:0.2.3": *

#show: cea-theme.with(
  config-info(
    // The corresponding author index starts at zero and defaults to the first author.
    // corresponding-author-idx: 0,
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
    // Place images or text next to the CEA logo on the title and closing slides.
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
