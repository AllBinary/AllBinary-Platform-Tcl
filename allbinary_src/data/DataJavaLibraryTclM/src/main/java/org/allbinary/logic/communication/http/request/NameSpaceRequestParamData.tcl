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

if {[info object isa class ::NameSpaceRequestParamData]} {
    oo::define ::NameSpaceRequestParamData superclass ::JObject
} else {
oo::class create ::NameSpaceRequestParamData {
    superclass ::JObject
}
}

oo::define ::NameSpaceRequestParamData {
    method initDefaults_NameSpaceRequestParamData {} {
    }
    method initFields_NameSpaceRequestParamData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.communication.http.request.NameSpaceRequestParamData} ::NameSpaceRequestParamData

namespace eval ::NameSpaceRequestParamData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "NAMESPACE_REQUESTDATA_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable VALUEValue {}
    variable VALUESet 0
    proc staticGet_VALUE {} {
        variable VALUEValue
        variable VALUESet
        if {!$VALUESet} {
            set VALUESet 1
            set VALUEValue "INPUT_VALUE"
        }
        return $VALUEValue
    }
    proc staticSet_VALUE {value} {
        variable VALUEValue
        variable VALUESet
        set VALUESet 1
        set VALUEValue $value
    }
    variable PROPERTIESValue {}
    variable PROPERTIESSet 0
    proc staticGet_PROPERTIES {} {
        variable PROPERTIESValue
        variable PROPERTIESSet
        if {!$PROPERTIESSet} {
            set PROPERTIESSet 1
            set PROPERTIESValue "_PROPERTIES_"
        }
        return $PROPERTIESValue
    }
    proc staticSet_PROPERTIES {value} {
        variable PROPERTIESValue
        variable PROPERTIESSet
        set PROPERTIESSet 1
        set PROPERTIESValue $value
    }
    variable SEPValue {}
    variable SEPSet 0
    proc staticGet_SEP {} {
        variable SEPValue
        variable SEPSet
        if {!$SEPSet} {
            set SEPSet 1
            set SEPValue "_DOT_"
        }
        return $SEPValue
    }
    proc staticSet_SEP {value} {
        variable SEPValue
        variable SEPSet
        set SEPSet 1
        set SEPValue $value
    }
    variable PROPERTIESSEPARATORValue {}
    variable PROPERTIESSEPARATORSet 0
    proc staticGet_PROPERTIESSEPARATOR {} {
        variable PROPERTIESSEPARATORValue
        variable PROPERTIESSEPARATORSet
        if {!$PROPERTIESSEPARATORSet} {
            set PROPERTIESSEPARATORSet 1
            set PROPERTIESSEPARATORValue "_PROPDOT_"
        }
        return $PROPERTIESSEPARATORValue
    }
    proc staticSet_PROPERTIESSEPARATOR {value} {
        variable PROPERTIESSEPARATORValue
        variable PROPERTIESSEPARATORSet
        set PROPERTIESSEPARATORSet 1
        set PROPERTIESSEPARATORValue $value
    }
    variable DOCUMENTValue {}
    variable DOCUMENTSet 0
    proc staticGet_DOCUMENT {} {
        variable DOCUMENTValue
        variable DOCUMENTSet
        if {!$DOCUMENTSet} {
            set DOCUMENTSet 1
            set DOCUMENTValue "NAMESPACE_REQUESTDATA_DOCUMENT"
        }
        return $DOCUMENTValue
    }
    proc staticSet_DOCUMENT {value} {
        variable DOCUMENTValue
        variable DOCUMENTSet
        set DOCUMENTSet 1
        set DOCUMENTValue $value
    }
}


