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
# package org.allbinary.globals

if {[info object isa class ::UrlGlobalsData]} {
    oo::define ::UrlGlobalsData superclass ::JObject
} else {
oo::class create ::UrlGlobalsData {
    superclass ::JObject
}
}

oo::define ::UrlGlobalsData {
    method initDefaults_UrlGlobalsData {} {
    }
    method initFields_UrlGlobalsData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.globals.UrlGlobalsData} ::UrlGlobalsData

namespace eval ::UrlGlobalsData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "URLGLOBALS_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable WEBAPPPATHValue {}
    variable WEBAPPPATHSet 0
    proc staticGet_WEBAPPPATH {} {
        variable WEBAPPPATHValue
        variable WEBAPPPATHSet
        if {!$WEBAPPPATHSet} {
            set WEBAPPPATHSet 1
            set WEBAPPPATHValue "URLGLOBALS_WEBAPPPATH"
        }
        return $WEBAPPPATHValue
    }
    proc staticSet_WEBAPPPATH {value} {
        variable WEBAPPPATHValue
        variable WEBAPPPATHSet
        set WEBAPPPATHSet 1
        set WEBAPPPATHValue $value
    }
    variable TESTINGMODEValue {}
    variable TESTINGMODESet 0
    proc staticGet_TESTINGMODE {} {
        variable TESTINGMODEValue
        variable TESTINGMODESet
        if {!$TESTINGMODESet} {
            set TESTINGMODESet 1
            set TESTINGMODEValue "URLGLOBALS_TESTINGMODE"
        }
        return $TESTINGMODEValue
    }
    proc staticSet_TESTINGMODE {value} {
        variable TESTINGMODEValue
        variable TESTINGMODESet
        set TESTINGMODESet 1
        set TESTINGMODEValue $value
    }
    variable TESTINGHTMLPATHValue {}
    variable TESTINGHTMLPATHSet 0
    proc staticGet_TESTINGHTMLPATH {} {
        variable TESTINGHTMLPATHValue
        variable TESTINGHTMLPATHSet
        if {!$TESTINGHTMLPATHSet} {
            set TESTINGHTMLPATHSet 1
            set TESTINGHTMLPATHValue "URLGLOBALS_TESTINGHTMLPATH"
        }
        return $TESTINGHTMLPATHValue
    }
    proc staticSet_TESTINGHTMLPATH {value} {
        variable TESTINGHTMLPATHValue
        variable TESTINGHTMLPATHSet
        set TESTINGHTMLPATHSet 1
        set TESTINGHTMLPATHValue $value
    }
    variable MAINPATHValue {}
    variable MAINPATHSet 0
    proc staticGet_MAINPATH {} {
        variable MAINPATHValue
        variable MAINPATHSet
        if {!$MAINPATHSet} {
            set MAINPATHSet 1
            set MAINPATHValue "URLGLOBALS_MAINPATH"
        }
        return $MAINPATHValue
    }
    proc staticSet_MAINPATH {value} {
        variable MAINPATHValue
        variable MAINPATHSet
        set MAINPATHSet 1
        set MAINPATHValue $value
    }
}


