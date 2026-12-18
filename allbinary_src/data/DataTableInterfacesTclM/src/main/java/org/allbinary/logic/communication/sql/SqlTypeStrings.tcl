# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

if {[info object isa class ::SqlTypeStrings]} {
    oo::define ::SqlTypeStrings superclass ::JObject
} else {
oo::class create ::SqlTypeStrings {
    superclass ::JObject
}
}

oo::define ::SqlTypeStrings {
    method initDefaults_SqlTypeStrings {} {
        my variable CHAR_COLUMN INT_COLUMN MAX_SIZE SIXTY_SIZE NOT_NULL ONE_SIZE TWO_SIZE THREE_SIZE SIX_SIZE ELEVEN_SIZE TWELVE_SIZE ONE_KB_CHAR_COLUMN MAX_CHAR_COLUMN MAX_CHAR_COLUMN_NOT_NULL SIXTY_CHAR_COLUMN_NOT_NULL ONE_CHAR_COLUMN_NOT_NULL SIX_CHAR_COLUMN_NOT_NULL TWELVE_CHAR_COLUMN_NOT_NULL TWO_INT_NOT_NULL THREE_INT_NOT_NULL FOUR_INT_NOT_NULL MAX_INT_NOT_NULL MAX_INT_UNSIGNED MAX_INT_UNSIGNED_NOT_NULL MAX_BIG_INT_NOT_NULL MAX_BIG_INT_UNSIGNED MAX_BIG_INT_UNSIGNED_NOT_NULL MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL LONG_BLOB BLOB BLOB_NOT_NULL
        set CHAR_COLUMN {}
        set INT_COLUMN {}
        set MAX_SIZE {}
        set SIXTY_SIZE {}
        set NOT_NULL {}
        set ONE_SIZE {}
        set TWO_SIZE {}
        set THREE_SIZE {}
        set SIX_SIZE {}
        set ELEVEN_SIZE {}
        set TWELVE_SIZE {}
        set ONE_KB_CHAR_COLUMN {}
        set MAX_CHAR_COLUMN {}
        set MAX_CHAR_COLUMN_NOT_NULL {}
        set SIXTY_CHAR_COLUMN_NOT_NULL {}
        set ONE_CHAR_COLUMN_NOT_NULL {}
        set SIX_CHAR_COLUMN_NOT_NULL {}
        set TWELVE_CHAR_COLUMN_NOT_NULL {}
        set TWO_INT_NOT_NULL {}
        set THREE_INT_NOT_NULL {}
        set FOUR_INT_NOT_NULL {}
        set MAX_INT_NOT_NULL {}
        set MAX_INT_UNSIGNED {}
        set MAX_INT_UNSIGNED_NOT_NULL {}
        set MAX_BIG_INT_NOT_NULL {}
        set MAX_BIG_INT_UNSIGNED {}
        set MAX_BIG_INT_UNSIGNED_NOT_NULL {}
        set MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL {}
        set LONG_BLOB {}
        set BLOB {}
        set BLOB_NOT_NULL {}
    }
    method initFields_SqlTypeStrings {} {
        my jset CHAR_COLUMN "VARCHAR"
        my jset INT_COLUMN "VARCHAR"
        my jset MAX_SIZE "(255)"
        my jset SIXTY_SIZE "(60)"
        my jset NOT_NULL "NOT NULL"
        my jset ONE_SIZE "(1)"
        my jset TWO_SIZE "(2)"
        my jset THREE_SIZE "(3)"
        my jset SIX_SIZE "(6)"
        my jset ELEVEN_SIZE "(11)"
        my jset TWELVE_SIZE "(12)"
        my jset ONE_KB_CHAR_COLUMN [jstr [[[[[::StringMaker new] append [[::CommonSeps::getInstance] jget SPACE]] append [my jget CHAR_COLUMN]] append "(1024)"] append [[::CommonSeps::getInstance] jget COMMA_SEP]]]
        my jset MAX_CHAR_COLUMN [jstr [[[[[::StringMaker new] append [[::CommonSeps::getInstance] jget SPACE]] append [my jget CHAR_COLUMN]] append [my jget MAX_SIZE]] append [[::CommonSeps::getInstance] jget COMMA_SEP]]]
        my jset MAX_CHAR_COLUMN_NOT_NULL [jstr [[[[[[[::StringMaker new] append [[::CommonSeps::getInstance] jget SPACE]] append [my jget CHAR_COLUMN]] append [my jget MAX_SIZE]] append [[::CommonSeps::getInstance] jget SPACE]] append [my jget NOT_NULL]] append [[::CommonSeps::getInstance] jget COMMA_SEP]]]
        my jset SIXTY_CHAR_COLUMN_NOT_NULL [jstr [[[[[[::StringMaker new] append [[::CommonSeps::getInstance] jget SPACE]] append [my jget CHAR_COLUMN]] append [my jget SIXTY_SIZE]] append [my jget NOT_NULL]] append [[::CommonSeps::getInstance] jget COMMA_SEP]]]
        my jset ONE_CHAR_COLUMN_NOT_NULL [jstr [[[[[[::StringMaker new] append [[::CommonSeps::getInstance] jget SPACE]] append [my jget CHAR_COLUMN]] append [my jget ONE_SIZE]] append [my jget NOT_NULL]] append [[::CommonSeps::getInstance] jget COMMA_SEP]]]
        my jset SIX_CHAR_COLUMN_NOT_NULL [jstr [[[[[[::StringMaker new] append [[::CommonSeps::getInstance] jget SPACE]] append [my jget CHAR_COLUMN]] append [my jget SIX_SIZE]] append [my jget NOT_NULL]] append [[::CommonSeps::getInstance] jget COMMA_SEP]]]
        my jset TWELVE_CHAR_COLUMN_NOT_NULL [jstr [[[[[[::StringMaker new] append [[::CommonSeps::getInstance] jget SPACE]] append [my jget CHAR_COLUMN]] append [my jget TWELVE_SIZE]] append [my jget NOT_NULL]] append [[::CommonSeps::getInstance] jget COMMA_SEP]]]
        my jset TWO_INT_NOT_NULL " INT(2) NOT NULL, "
        my jset THREE_INT_NOT_NULL " INT(3) NOT NULL, "
        my jset FOUR_INT_NOT_NULL " INT(4) NOT NULL, "
        my jset MAX_INT_NOT_NULL " INT(11) NOT NULL, "
        my jset MAX_INT_UNSIGNED " INT(11) UNSIGNED, "
        my jset MAX_INT_UNSIGNED_NOT_NULL " INT(11) UNSIGNED NOT NULL, "
        my jset MAX_BIG_INT_NOT_NULL " BIGINT(19) NOT NULL, "
        my jset MAX_BIG_INT_UNSIGNED " BIGINT(19) UNSIGNED, "
        my jset MAX_BIG_INT_UNSIGNED_NOT_NULL " BIGINT(19) UNSIGNED NOT NULL, "
        my jset MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,"
        my jset LONG_BLOB " LONGBLOB, "
        my jset BLOB " BLOB, "
        my jset BLOB_NOT_NULL " BLOB NOT NULL, "
        return
    }

    constructor {} {
        my initDefaults_SqlTypeStrings
        next
        my initFields_SqlTypeStrings
    }
    
}
jregisterclass {org.allbinary.logic.communication.sql.SqlTypeStrings} ::SqlTypeStrings

namespace eval ::SqlTypeStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SqlTypeStrings new]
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
        return [::SqlTypeStrings::staticGet_instance]
    }
}


