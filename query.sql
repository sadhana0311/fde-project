SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';
SELECT COUNT(*) FROM recipes;
SELECT COUNT(*) FROM ingredients;

SELECT COUNT(*) FROM recipe_ingredients;

--Query 1: Most frequently used ingredients

SELECT
    i.ingredient_name,
    COUNT(ri.recipe_id) AS usage_count
FROM ingredients i
JOIN recipe_ingredients ri
    ON i.ingredient_id = ri.ingredient_id
GROUP BY i.ingredient_name
ORDER BY usage_count DESC
LIMIT 10;

--Query 2: Number of dessert recipes by cuisine.
SELECT
    cuisine,
    COUNT(*) AS recipe_count
FROM recipes
GROUP BY cuisine
ORDER BY recipe_count DESC;

--Query 3: Recipes containing chocolate next.
SELECT
    r.recipe_name,
    i.ingredient_name
FROM recipes r
JOIN recipe_ingredients ri
    ON r.recipe_id = ri.recipe_id
JOIN ingredients i
    ON ri.ingredient_id = i.ingredient_id
WHERE LOWER(i.ingredient_name) LIKE '%chocolate%'
ORDER BY r.recipe_name;


--Query 4: Recipes with the highest number of ingredients
SELECT
    r.recipe_name,
    COUNT(ri.ingredient_id) AS ingredient_count
FROM recipes r
JOIN recipe_ingredients ri
    ON r.recipe_id = ri.recipe_id
GROUP BY r.recipe_id, r.recipe_name
ORDER BY ingredient_count DESC
LIMIT 10;


--Query 5: Rank ingredients by usage
SELECT
    ingredient_name,
    usage_count,
    RANK() OVER (ORDER BY usage_count DESC) AS ingredient_rank
FROM (
    SELECT
        i.ingredient_name,
        COUNT(ri.recipe_id) AS usage_count
    FROM ingredients i
    JOIN recipe_ingredients ri
        ON i.ingredient_id = ri.ingredient_id
    GROUP BY i.ingredient_name
) AS ingredient_usage
ORDER BY ingredient_rank
LIMIT 10;
--Query 6: Recipes with more than 5 ingredients
SELECT
    r.recipe_name,
    COUNT(ri.ingredient_id) AS ingredient_count
FROM recipes r
JOIN recipe_ingredients ri
    ON r.recipe_id = ri.recipe_id
GROUP BY r.recipe_id, r.recipe_name
HAVING COUNT(ri.ingredient_id) > 5
ORDER BY ingredient_count DESC;


--Query 7: Ingredients shared across multiple recipes

SELECT
    i.ingredient_name,
    COUNT(DISTINCT ri.recipe_id) AS recipe_count
FROM ingredients i
JOIN recipe_ingredients ri
    ON i.ingredient_id = ri.ingredient_id
GROUP BY i.ingredient_name
HAVING COUNT(DISTINCT ri.recipe_id) > 1
ORDER BY recipe_count DESC;