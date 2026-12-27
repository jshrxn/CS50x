# Week 7 — SQL

Declarative data access: relational schemas, joins, subqueries, aggregation, and structured investigation of a multi-table database using SQL.

---

## Songs

Eight queries against a SQLite database of songs and artists, each described by audio features (`energy`, `valence`, `danceability`, `tempo`, `duration_ms`). The set progresses from single-table reads to aggregation across related tables:

- **Selection, ordering, and limiting:** listing songs, sorting by `tempo`, and retrieving the five longest tracks with `ORDER BY ... DESC LIMIT 5`.
- **Compound filtering:** isolating songs that exceed 0.75 on danceability, energy, and valence simultaneously.
- **Aggregation:** `AVG(energy)` across the full table, and again restricted to a single artist.
- **Subquery and join:** resolving an artist's songs by looking up the artist's `id` in a nested query, and computing the same artist-level average with a `JOIN` on `songs.artist_id = artists.id`.
- **Pattern matching:** finding collaborations with `LIKE '%feat.%'`.

The accompanying written analysis proposes characterizing a listener's "audio aura" by averaging energy, valence, and danceability across their top songs, then critiques the method on three grounds: an unweighted mean treats every song equally and ignores play counts, a single average collapses the variety of moods in a listening history, and audio features do not necessarily reflect a listener's actual emotions. The proposed refinement is to weight by listening frequency, track change over time, and cluster songs into mood categories instead of reducing them to three global means.

**Concepts:** `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, aggregate functions, pattern matching, subqueries versus `JOIN`, and the limits of summary statistics.

---

## Movies

Thirteen queries against a normalized IMDb-style database in which `movies`, `people`, and `ratings` are linked through the junction tables `stars` and `directors`. Because the relationships are many-to-many, answering a question about people and films means traversing foreign keys across several tables.

> **Note:** The `movies.db` database file is not included in this repository because of its size. The queries here (`1.sql` through `13.sql`) are written against the standard CS50 Movies database and can be run against it with `sqlite3 movies.db < N.sql`.

- **Single-table queries (1–5):** filtering by year, retrieving a birth year, counting rows with `COUNT(*)`, ordering results, and matching titles with `LIKE`.
- **Aggregation across tables (6–7):** averaging ratings for a given year by selecting movie IDs in a subquery, and listing a year's movies with their ratings by joining `movies` to `ratings`, ordered by rating and then alphabetically as a tiebreaker.
- **Multi-table joins (8):** retrieving a film's cast by chaining `people` to `stars` to `movies`.
- **Nested subqueries (9–11):** finding actors in a given year's films, directors of highly rated films with `DISTINCT` to remove duplicates, and an actor's five highest-rated films, ordered by a correlated subquery on `ratings`.
- **Set intersection (12):** identifying films shared by two actors by requiring a movie's `id` to appear in both actors' filmographies with two `IN` conditions.
- **Disambiguation and exclusion (13):** finding everyone who has co-starred with Kevin Bacon. Two people share the name, so the query pins down the intended one by birth year (1958) and then excludes him from the result.

**Concepts:** relational schemas and keys, junction tables for many-to-many relationships, inner joins, nested and correlated subqueries, `DISTINCT`, set-style filtering with `IN`, and disambiguating records that share an attribute.

---

## Fiftyville

A forensic investigation conducted entirely in SQL. The CS50 Duck was stolen on July 28, 2025, on Humphrey Street in the town of Fiftyville, and the town's records are spread across tables for crime scene reports, interviews, bakery security logs, ATM transactions, bank accounts, phone calls, flights, airports, passengers, and people. The task was to identify the thief, the city they escaped to, and their accomplice, and to leave a log of the queries that led there.

The approach was incremental. The crime scene report and the interviews yielded three independent leads about the thief: they left the bakery by car shortly after the theft, they withdrew money from an ATM on Leggett Street on the day of the theft, and they made a short phone call and took the earliest flight out of Fiftyville the next day. Each lead became its own query against the table that could confirm it, and the investigation turned on the fact that only one name appeared in all of the resulting lists. That candidate was **Bruce**. Two follow-up queries finished the case: the thief's short phone call identified the person on the other end, the accomplice **Robin**, and the flight's destination airport resolved to the escape city, **New York City**.

`log.sql` records the process, with a comment above each step explaining why the query was run and what it established.

**Concepts:** exploratory analysis of an unfamiliar schema, decomposing a problem into independent constraints, intersecting result sets to isolate a single record, chaining lookups across foreign keys, and documenting reasoning alongside the queries that support it.

---

## Reflections

Week 7 changed the shape of the code. In C and Python, a program is a sequence of instructions describing how to produce a result. In SQL, a query describes the result and leaves the execution plan to the database. That shift changes the thinking more than the syntax: problems become questions about sets, filtered, joined, and intersected, and a correct answer depends on understanding how the tables relate and not only on knowing the keywords.

Movies made that concrete, since the same question can be written as nested subqueries or as joins, and choosing between them is a judgment about clarity and structure. Fiftyville was the most realistic exercise of the week: an unfamiliar schema, an ambiguous problem, and no single query that solves it. The method that worked is the same one used throughout the course, which is to break the problem into small, verifiable pieces and let each result narrow the next question. The Songs analysis was a useful reminder that a clean query result is not the same thing as a meaningful conclusion.
