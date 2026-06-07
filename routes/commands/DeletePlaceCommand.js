const pool = require('../db');

class DeletePlaceCommand {

    constructor(placeId) {
        this.placeId = placeId;
    }

    async execute() {

        await pool.query(
            'DELETE FROM places WHERE id = ?',
            [this.placeId]
        );
    }
}

module.exports =
    DeletePlaceCommand;