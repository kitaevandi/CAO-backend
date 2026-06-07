const FilterStrategy =
  require('./FilterStrategy');

class CategoryFilterStrategy
  extends FilterStrategy {

  apply(where, params, category) {

    where += `
      AND EXISTS (
        SELECT 1
        FROM place_categories pc
        JOIN categories c
        ON c.id = pc.categoryId
        WHERE pc.placeId = p.id
        AND c.slug = ?
      )`;

    params.push(category);

    return {
      where,
      params
    };
  }
}

module.exports =
  CategoryFilterStrategy;