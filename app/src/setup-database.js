// Creates the table and the database user of the application.
// Appendix E runs this once, as a task of its own. You can run it again: it keeps
// the table and its rows, and sets the password and the permissions again.
const mysql = require('mysql2/promise');
const { getSsl, CREATE_TABLE } = require('./persistence/mysql-common');

const {
    MYSQL_HOST,
    MYSQL_DB,
    MYSQL_USER,
    MYSQL_PASSWORD,
    APP_USER,
    APP_PASSWORD,
} = process.env;

async function main() {
    if (!APP_USER || !APP_PASSWORD)
        throw new Error('APP_USER and APP_PASSWORD are required');

    const db = await mysql.createConnection({
        host: MYSQL_HOST,
        user: MYSQL_USER,
        password: MYSQL_PASSWORD,
        database: MYSQL_DB,
        ssl: getSsl(),
    });

    try {
        await db.query(CREATE_TABLE);
        // The new user has a password from the start. ALTER USER is for a user that
        // already exists, for example after a change of the password.
        await db.query(
            "CREATE USER IF NOT EXISTS ?@'%' IDENTIFIED BY ? REQUIRE SSL",
            [APP_USER, APP_PASSWORD],
        );
        await db.query("ALTER USER ?@'%' IDENTIFIED BY ? REQUIRE SSL", [
            APP_USER,
            APP_PASSWORD,
        ]);
        await db.query(
            "GRANT SELECT, INSERT, UPDATE, DELETE ON ??.todo_items TO ?@'%'",
            [MYSQL_DB, APP_USER],
        );

        const [rows] = await db.query("SHOW GRANTS FOR ?@'%'", [APP_USER]);
        rows.forEach(row => console.log(Object.values(row)[0]));
        console.log('The database is ready');
    } finally {
        await db.end();
    }
}

main().catch(err => {
    console.error(err.message);
    process.exit(1);
});
