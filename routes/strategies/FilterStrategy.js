class FilterStrategy {

  apply(where, params, value) {
    throw new Error(
      'apply() must be implemented'
    );
  }
}

module.exports = FilterStrategy;