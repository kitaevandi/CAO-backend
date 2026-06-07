const pool = require('../db');

class ApprovePlaceCommand {

    constructor(placeId) {
        this.placeId = placeId;
    }

    async execute() {

        await pool.query(
            'UPDATE places SET status = "approved" WHERE id = ?',
            [this.placeId]
        );
    }
}

module.exports =
    ApprovePlaceCommand;