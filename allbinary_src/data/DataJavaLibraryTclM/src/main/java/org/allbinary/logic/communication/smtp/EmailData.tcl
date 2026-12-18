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
# package org.allbinary.logic.communication.smtp

if {[info object isa class ::EmailData]} {
    oo::define ::EmailData superclass ::JObject
} else {
oo::class create ::EmailData {
    superclass ::JObject
}
}

oo::define ::EmailData {
    method initDefaults_EmailData {} {
    }
    method initFields_EmailData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.EmailData} ::EmailData

namespace eval ::EmailData {
    variable SERVERValue {}
    variable SERVERSet 0
    proc staticGet_SERVER {} {
        variable SERVERValue
        variable SERVERSet
        if {!$SERVERSet} {
            set SERVERSet 1
            set SERVERValue "EMAIL_SERVER"
        }
        return $SERVERValue
    }
    proc staticSet_SERVER {value} {
        variable SERVERValue
        variable SERVERSet
        set SERVERSet 1
        set SERVERValue $value
    }
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "EMAIL_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable FROMValue {}
    variable FROMSet 0
    proc staticGet_FROM {} {
        variable FROMValue
        variable FROMSet
        if {!$FROMSet} {
            set FROMSet 1
            set FROMValue "EMAIL_FROM"
        }
        return $FROMValue
    }
    proc staticSet_FROM {value} {
        variable FROMValue
        variable FROMSet
        set FROMSet 1
        set FROMValue $value
    }
    variable TOValue {}
    variable TOSet 0
    proc staticGet_TO {} {
        variable TOValue
        variable TOSet
        if {!$TOSet} {
            set TOSet 1
            set TOValue "EMAIL_TO"
        }
        return $TOValue
    }
    proc staticSet_TO {value} {
        variable TOValue
        variable TOSet
        set TOSet 1
        set TOValue $value
    }
    variable CCValue {}
    variable CCSet 0
    proc staticGet_CC {} {
        variable CCValue
        variable CCSet
        if {!$CCSet} {
            set CCSet 1
            set CCValue "EMAIL_CC"
        }
        return $CCValue
    }
    proc staticSet_CC {value} {
        variable CCValue
        variable CCSet
        set CCSet 1
        set CCValue $value
    }
    variable BCCValue {}
    variable BCCSet 0
    proc staticGet_BCC {} {
        variable BCCValue
        variable BCCSet
        if {!$BCCSet} {
            set BCCSet 1
            set BCCValue "EMAIL_BCC"
        }
        return $BCCValue
    }
    proc staticSet_BCC {value} {
        variable BCCValue
        variable BCCSet
        set BCCSet 1
        set BCCValue $value
    }
    variable SUBJECTValue {}
    variable SUBJECTSet 0
    proc staticGet_SUBJECT {} {
        variable SUBJECTValue
        variable SUBJECTSet
        if {!$SUBJECTSet} {
            set SUBJECTSet 1
            set SUBJECTValue "EMAIL_SUBJECT"
        }
        return $SUBJECTValue
    }
    proc staticSet_SUBJECT {value} {
        variable SUBJECTValue
        variable SUBJECTSet
        set SUBJECTSet 1
        set SUBJECTValue $value
    }
    variable CONTENTValue {}
    variable CONTENTSet 0
    proc staticGet_CONTENT {} {
        variable CONTENTValue
        variable CONTENTSet
        if {!$CONTENTSet} {
            set CONTENTSet 1
            set CONTENTValue "EMAIL_CONTENT"
        }
        return $CONTENTValue
    }
    proc staticSet_CONTENT {value} {
        variable CONTENTValue
        variable CONTENTSet
        set CONTENTSet 1
        set CONTENTValue $value
    }
}


