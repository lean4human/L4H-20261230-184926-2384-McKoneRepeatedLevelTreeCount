# Can a count above two recur for rooted trees with equally large nonroot levels?

## Original statement

For $n\ge1$, let $a(n)$ count rooted trees on $n$ vertices up to isomorphism preserving the root. Count a tree only if all its nonempty levels at positive distances from the root have equal size. The size of level $i$ counts every vertex at distance $i$, including leaves.

Are there positive integers $m<n$ for which $a(m)=a(n)>2$?

## Source or original work

Robert P. P. McKone asked about repetitions in revision eighteen. Sean A. Irvine edited the wording in revision twenty three to specify values greater than two.

## Definitions and assumptions

Trees are finite simple undirected trees with no order on the children. Distance counts edges. Level zero consists of the root and is omitted from the comparison. With fewer than two occupied positive levels the condition holds automatically.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Robert P. P. McKone on rooted trees with equally large nonroot levels

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A393/A393518.seq

Paper 6b2eedbd261a73f3bc59dd39 / 7 / root

SHA-256: c20925cc63405aa7e1f747eb13281b2722d0129ade16415d501299baf4fd261c

Robert P. P. McKone, OEIS A393518, revision twenty nine, lines five through eight, definitions and the question about a repeated count above two.

%N A393518 Number of unlabeled rooted trees with n nodes whose level sizes are equal, excluding the root level.
%C A393518 Level size is the number of nodes (terminal or nonterminal) at a given distance from the root.
%C A393518 a(n) = 2 where n-1 is prime.
%C A393518 Open question: Does the sequence contain any value greater than 2 more than once?
