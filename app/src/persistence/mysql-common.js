const awsCaBundle = require('aws-ssl-profiles');

// MYSQL_SSL turns on TLS. "Amazon RDS" is the only value: it checks the
// certificate of the server with the certificates that AWS publishes for RDS.
function getSsl() {
    const value = process.env.MYSQL_SSL;
    if (!value) return undefined;
    if (value !== 'Amazon RDS')
        throw new Error(`Unknown value for MYSQL_SSL: ${value}`);
    return { ca: awsCaBundle.ca };
}

const CREATE_TABLE =
    'CREATE TABLE IF NOT EXISTS todo_items (id varchar(36), name varchar(255), completed boolean) DEFAULT CHARSET utf8mb4';

module.exports = { getSsl, CREATE_TABLE };
