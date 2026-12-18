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
# package org.allbinary.logic.communication.http.request

if {[info object isa class ::RequestData]} {
    oo::define ::RequestData superclass ::JObject
} else {
oo::class create ::RequestData {
    superclass ::JObject
}
}

oo::define ::RequestData {
    method initDefaults_RequestData {} {
    }
    method initFields_RequestData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.RequestData} ::RequestData

namespace eval ::RequestData {
    variable REQUESTValue {}
    variable REQUESTSet 0
    proc staticGet_REQUEST {} {
        variable REQUESTValue
        variable REQUESTSet
        if {!$REQUESTSet} {
            set REQUESTSet 1
            set REQUESTValue "REQUESTDATA_REQUEST"
        }
        return $REQUESTValue
    }
    proc staticSet_REQUEST {value} {
        variable REQUESTValue
        variable REQUESTSet
        set REQUESTSet 1
        set REQUESTValue $value
    }
    variable PARAMETERValue {}
    variable PARAMETERSet 0
    proc staticGet_PARAMETER {} {
        variable PARAMETERValue
        variable PARAMETERSet
        if {!$PARAMETERSet} {
            set PARAMETERSet 1
            set PARAMETERValue "REQUESTDATA_PARAMETER"
        }
        return $PARAMETERValue
    }
    proc staticSet_PARAMETER {value} {
        variable PARAMETERValue
        variable PARAMETERSet
        set PARAMETERSet 1
        set PARAMETERValue $value
    }
    variable VIEWSValue {}
    variable VIEWSSet 0
    proc staticGet_VIEWS {} {
        variable VIEWSValue
        variable VIEWSSet
        if {!$VIEWSSet} {
            set VIEWSSet 1
            set VIEWSValue "REQUESTDATA_VIEWS"
        }
        return $VIEWSValue
    }
    proc staticSet_VIEWS {value} {
        variable VIEWSValue
        variable VIEWSSet
        set VIEWSSet 1
        set VIEWSValue $value
    }
    variable VISITORSValue {}
    variable VISITORSSet 0
    proc staticGet_VISITORS {} {
        variable VISITORSValue
        variable VISITORSSet
        if {!$VISITORSSet} {
            set VISITORSSet 1
            set VISITORSValue "REQUESTDATA_VISITORS"
        }
        return $VISITORSValue
    }
    proc staticSet_VISITORS {value} {
        variable VISITORSValue
        variable VISITORSSet
        set VISITORSSet 1
        set VISITORSValue $value
    }
}


