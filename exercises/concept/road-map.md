# Road map to implement bash concept exercises

Ref: [Syllabus][syllabus]

| Concept | Exercise | branch or PR | Prereq |
| ------- | -------- | ------------ | ------ |
| [commands-and-arguments][commands-and-arguments] | shopping | [980][980] | - |
| [variables][variables] | [lasagna][lasagna] | [985][985] | cmds-args    |
| [quoting][quoting] | messy-downloads (OC) | [987][987] | variables |
| [conditionals][conditionals] | [vehicle-purchase][vehicle-purchase] | | quoting |
| [arithmetic][arithmetic] | cars-assemble | | conditionals |
| [looping][looping] | | | conditionals |
| [arrays][arrays] | elyses-enchantments | | looping |
| [more-arrays][more-arrays] | card-games | | arrays |
| [associative-arrays][associative-arrays] | inventory-management | | arrays |
| [pipelines][pipelines] | log-analyzer | | quoting |
| [functions][functions] | | | pipelines |
| [redirection][redirection] | | | pipelines |
| [heredocs][heredocs] | | | redirection  |

[syllabus]: https://exercism.org/docs/tracks/bash/syllabus
[commands-and-arguments]: https://github.com/exercism/bash/tree/main/concepts/commands-and-arguments
[980]: https://github.com/exercism/bash/pull/980
[variables]: https://exercism.org/docs/building/tracks/stories/basics-lasagna
[lasagna]: https://github.com/glennj/exercism-bash/tree/concept-exercise-lasagna
[985]: https://github.com/exercism/bash/pull/985
[quoting]: https://github.com/exercism/bash/tree/main/concepts/quoting
[987]: https://github.com/exercism/bash/pull/987
[conditionals]: https://github.com/exercism/bash/tree/main/concepts/conditionals
[vehicle-purchase]: https://exercism.org/docs/building/tracks/stories/conditionals-vehicle-purchase
[arithmetic]: https://github.com/exercism/bash/tree/main/concepts/arithmetic
[looping]: https://github.com/exercism/bash/tree/main/concepts/looping
[arrays]: https://github.com/exercism/bash/tree/main/concepts/arrays
[more-arrays]: https://github.com/exercism/bash/tree/main/concepts/more-arrays
[associative-arrays]: https://github.com/exercism/bash/tree/main/concepts/associative-arrays
[pipelines]: https://github.com/exercism/bash/tree/main/concepts/pipelines
[functions]: https://github.com/exercism/bash/tree/main/concepts/functions
[redirection]: https://github.com/exercism/bash/tree/main/concepts/redirection
[heredocs]: https://github.com/exercism/bash/tree/main/concepts/heredocs
