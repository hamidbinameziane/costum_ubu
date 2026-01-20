#!/bin/bash

set -eux

DOTS_DIR="dots"
SCRIPTS_DIR="scripts"
ADMIN_SCRIPTS_DIR="postinst/admin/"

ADMIN_USER="admin"
ADMIN_PASSWORD='$1$JTzMw3tq$32y9a3slgav84SUj9r4Pq0'
# encrypted with $(openssl passwd -1 PLAINTEXTPASSWORD)

TEAM_USER="contestant"
TEAM_PASSWORD='$1$6x6hvhGy$XjsByq2y3wBXSrjmHULIo/'
# encrypted with $(openssl passwd -1 PLAINTEXTPASSWORD)

MOCK_USER="mock"
MOCK_PASSWORD='$1$6x6hvhGy$XjsByq2y3wBXSrjmHULIo/'
# encrypted with $(openssl passwd -1 'PLAINTEXTPASSWORD')
