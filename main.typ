#import "template.typ": *

#show: assignment.with(
  title: [Your Assignment Title],
  authors: ("Your Name",),
  logo: image("kuet-logo.png", width: 5cm, alt: "University logo"),
  course: [Your Course Name],
  course-code: [COURSE 101],
  instructor: [Instructor Name],
  student-id: [Your Student ID],
  department: [Department of EEE],
  institution: [Khulna University of Engineering & Technology (KUET)],
  date: datetime(year: 2026, month: 12, day: 5), // set your submission date
  abstract: [#lorem(120)],
  show-outline: true,
  bib: read("refs.bib"),
)

= Introduction <sec:intro>

#lorem(50)

== Mathematical model <sec:model>

The objective function is given in @eq:loss.

$
  cal(L)(theta) = sum_(u in cal(U)) sum_(g=1)^K
    P(g mid(|) D^((u)); theta_((i-1))) dot.c
    (log P(g mid(|) pi) + sum_(d in D_u) log P(b_d mid(|) s_d; rho^((g))))
$ <eq:loss>

Here is an example citation: #citet("example-paper").

=== A sub-subsection

#lorem(40)

==== A paragraph

#lorem(40)

= Results <sec:results>

@tab:results summarises the values, and @fig:diagram shows the setup.

#figure(
  table(
    columns: 3,
    table.header[Case][Input][Output],
    [A], [1.0], [2.0],
    [B], [2.0], [4.0],
  ),
  caption: [Example results (replace with your data).],
) <tab:results>

#figure(
  rect(width: 60%, height: 3cm, stroke: 0.6pt)[
    #align(center + horizon)[Your diagram here]
  ],
  caption: [Example figure.],
) <fig:diagram>

#lorem(60)

= Conclusion

The model was introduced in @sec:model. #lorem(40) #cite("example-article")
