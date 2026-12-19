-- 10. Names of all directors who have directed a movie that got a rating of at least 9.0

SELECT DISTINCT(name)
FROM people
WHERE id IN
        (SELECT directors.person_id
         FROM directors
         WHERE movie_id IN
                 (SELECT movies.id
                  FROM movies
                  WHERE id IN
                          (SELECT ratings.movie_id
                           FROM ratings
                           WHERE rating >= 9.0)));
