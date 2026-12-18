#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

if {[info object isa class ::AbSqlData]} {
    oo::define ::AbSqlData superclass ::JObject
} else {
oo::class create ::AbSqlData {
    superclass ::JObject
}
}

oo::define ::AbSqlData {
    method initDefaults_AbSqlData {} {
    }
    method initFields_AbSqlData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.sql.AbSqlData} ::AbSqlData

namespace eval ::AbSqlData {
    variable ANYSINGLECHARACTERMATCHValue {}
    variable ANYSINGLECHARACTERMATCHSet 0
    proc staticGet_ANYSINGLECHARACTERMATCH {} {
        variable ANYSINGLECHARACTERMATCHValue
        variable ANYSINGLECHARACTERMATCHSet
        if {!$ANYSINGLECHARACTERMATCHSet} {
            set ANYSINGLECHARACTERMATCHSet 1
            set ANYSINGLECHARACTERMATCHValue "_"
        }
        return $ANYSINGLECHARACTERMATCHValue
    }
    proc staticSet_ANYSINGLECHARACTERMATCH {value} {
        variable ANYSINGLECHARACTERMATCHValue
        variable ANYSINGLECHARACTERMATCHSet
        set ANYSINGLECHARACTERMATCHSet 1
        set ANYSINGLECHARACTERMATCHValue $value
    }
    variable ANYMULTICHARACTERMATCHValue {}
    variable ANYMULTICHARACTERMATCHSet 0
    proc staticGet_ANYMULTICHARACTERMATCH {} {
        variable ANYMULTICHARACTERMATCHValue
        variable ANYMULTICHARACTERMATCHSet
        if {!$ANYMULTICHARACTERMATCHSet} {
            set ANYMULTICHARACTERMATCHSet 1
            set ANYMULTICHARACTERMATCHValue "%"
        }
        return $ANYMULTICHARACTERMATCHValue
    }
    proc staticSet_ANYMULTICHARACTERMATCH {value} {
        variable ANYMULTICHARACTERMATCHValue
        variable ANYMULTICHARACTERMATCHSet
        set ANYMULTICHARACTERMATCHSet 1
        set ANYMULTICHARACTERMATCHValue $value
    }
    variable MAXNUMValue {}
    variable MAXNUMSet 0
    proc staticGet_MAXNUM {} {
        variable MAXNUMValue
        variable MAXNUMSet
        if {!$MAXNUMSet} {
            set MAXNUMSet 1
            set MAXNUMValue 19
        }
        return $MAXNUMValue
    }
    proc staticSet_MAXNUM {value} {
        variable MAXNUMValue
        variable MAXNUMSet
        set MAXNUMSet 1
        set MAXNUMValue $value
    }
    variable MINSTRINGValue {}
    variable MINSTRINGSet 0
    proc staticGet_MINSTRING {} {
        variable MINSTRINGValue
        variable MINSTRINGSet
        if {!$MINSTRINGSet} {
            set MINSTRINGSet 1
            set MINSTRINGValue 1
        }
        return $MINSTRINGValue
    }
    proc staticSet_MINSTRING {value} {
        variable MINSTRINGValue
        variable MINSTRINGSet
        set MINSTRINGSet 1
        set MINSTRINGValue $value
    }
    variable MAXSTRINGValue {}
    variable MAXSTRINGSet 0
    proc staticGet_MAXSTRING {} {
        variable MAXSTRINGValue
        variable MAXSTRINGSet
        if {!$MAXSTRINGSet} {
            set MAXSTRINGSet 1
            set MAXSTRINGValue 255
        }
        return $MAXSTRINGValue
    }
    proc staticSet_MAXSTRING {value} {
        variable MAXSTRINGValue
        variable MAXSTRINGSet
        set MAXSTRINGSet 1
        set MAXSTRINGValue $value
    }
    variable MAXBLOBValue {}
    variable MAXBLOBSet 0
    proc staticGet_MAXBLOB {} {
        variable MAXBLOBValue
        variable MAXBLOBSet
        if {!$MAXBLOBSet} {
            set MAXBLOBSet 1
            set MAXBLOBValue 32000
        }
        return $MAXBLOBValue
    }
    proc staticSet_MAXBLOB {value} {
        variable MAXBLOBValue
        variable MAXBLOBSet
        set MAXBLOBSet 1
        set MAXBLOBValue $value
    }
}


