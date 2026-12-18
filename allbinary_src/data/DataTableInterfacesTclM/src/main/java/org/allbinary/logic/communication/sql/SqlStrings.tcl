# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

if {[info object isa class ::SqlStrings]} {
    oo::define ::SqlStrings superclass ::JObject
} else {
oo::class create ::SqlStrings {
    superclass ::JObject
}
}

oo::define ::SqlStrings {
    method initDefaults_SqlStrings {} {
        my variable CREATE_DATABASE DROP_TABLE CREATE_TABLE START SELECT FROM SELECT_ALL WHERE AND UPDATE SET SELECT_ALL_FROM DELETE LIKE_QUOTE INSERT_INTO VALUES ORDER_BY COUNT ASC DESC PRIMARY_KEY END EQUAL_QUOTE CLOSE_QUOTE EQUAL_QUOTE_NO_SPACE ESCAPE DOUBLE_ESCAPE MORE_THAN_QUOTE LESS_THAN_QUOTE SINGLE_QUOTE_COMMA_SEP ID SQL_STATEMENT_LABEL COLUMN_VALUE CREATE_RETURN FIELD_VALUE
        set CREATE_DATABASE {}
        set DROP_TABLE {}
        set CREATE_TABLE {}
        set START {}
        set SELECT {}
        set FROM {}
        set SELECT_ALL {}
        set WHERE {}
        set AND {}
        set UPDATE {}
        set SET {}
        set SELECT_ALL_FROM {}
        set DELETE {}
        set LIKE_QUOTE {}
        set INSERT_INTO {}
        set VALUES {}
        set ORDER_BY {}
        set COUNT {}
        set ASC {}
        set DESC {}
        set PRIMARY_KEY {}
        set END {}
        set EQUAL_QUOTE {}
        set CLOSE_QUOTE {}
        set EQUAL_QUOTE_NO_SPACE {}
        set ESCAPE {}
        set DOUBLE_ESCAPE {}
        set MORE_THAN_QUOTE {}
        set LESS_THAN_QUOTE {}
        set SINGLE_QUOTE_COMMA_SEP {}
        set ID {}
        set SQL_STATEMENT_LABEL {}
        set COLUMN_VALUE {}
        set CREATE_RETURN {}
        set FIELD_VALUE {}
    }
    method initFields_SqlStrings {} {
        my jset CREATE_DATABASE "CREATE DATABASE "
        my jset DROP_TABLE "DROP TABLE "
        my jset CREATE_TABLE "CREATE TABLE "
        my jset START " ("
        my jset SELECT "SELECT "
        my jset FROM " FROM "
        my jset SELECT_ALL "SELECT *"
        my jset WHERE " WHERE "
        my jset AND " AND "
        my jset UPDATE "UPDATE "
        my jset SET " SET "
        my jset SELECT_ALL_FROM [string cat [my jget SELECT_ALL] [my jget FROM]]
        my jset DELETE "DELETE"
        my jset LIKE_QUOTE " LIKE \""
        my jset INSERT_INTO "INSERT INTO "
        my jset VALUES " VALUES ('"
        my jset ORDER_BY "ORDER BY"
        my jset COUNT "COUNT("
        my jset ASC "ASC"
        my jset DESC "DESC"
        my jset PRIMARY_KEY "PRIMARY KEY("
        my jset END ") )"
        my jset EQUAL_QUOTE " = \""
        my jset CLOSE_QUOTE [[::CommonSeps::getInstance] jget QUOTE]
        my jset EQUAL_QUOTE_NO_SPACE "=\""
        my jset ESCAPE "\\"
        my jset DOUBLE_ESCAPE "\\\\"
        my jset MORE_THAN_QUOTE " > \""
        my jset LESS_THAN_QUOTE " < \""
        my jset SINGLE_QUOTE_COMMA_SEP "','"
        my jset ID "ID"
        my jset SQL_STATEMENT_LABEL "SQL Statement: "
        my jset COLUMN_VALUE "\nColumn Value: "
        my jset CREATE_RETURN " Created Successfully"
        my jset FIELD_VALUE "\nField Value: "
        return
    }

    constructor {} {
        my initDefaults_SqlStrings
        next
        my initFields_SqlStrings
    }
    
}
jregisterclass {org.allbinary.logic.communication.sql.SqlStrings} ::SqlStrings

namespace eval ::SqlStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SqlStrings new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::SqlStrings::staticGet_instance]
    }
}


