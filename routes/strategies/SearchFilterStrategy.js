const FilterStrategy =
  require('./FilterStrategy');

class SearchFilterStrategy
  extends FilterStrategy {

  apply(where, params, search) {

    where += `
      AND (
        p.name LIKE ?
        OR p.address LIKE ?
      )`;

    params.push(
      `%${search}%`,
      `%${search}%`
    );

    return {
      where,
      params
    };
  }
}

module.exports =
  SearchFilterStrategy;