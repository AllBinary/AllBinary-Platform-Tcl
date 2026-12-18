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
# package admin.taghelpers

if {[info object isa class ::QuoteRequestHelperFactory]} {
    oo::define ::QuoteRequestHelperFactory superclass ::JObject
} else {
oo::class create ::QuoteRequestHelperFactory {
    superclass ::JObject
}
}

oo::define ::QuoteRequestHelperFactory {
    method initDefaults_QuoteRequestHelperFactory {} {
    }
    method initFields_QuoteRequestHelperFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstance {hashMap pageContext} {
        return [::HelperFactory::getInstance [::QuoteRequestHelperFactory::staticGet_FACTORYNAME] [::QuoteRequestHelperFactory::staticGet_CLASSNAME] $hashMap $pageContext]
    }
}
jregisterclass {admin.taghelpers.QuoteRequestHelperFactory} ::QuoteRequestHelperFactory {::TagHelperFactoryInterface}

namespace eval ::QuoteRequestHelperFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "admin.taghelpers.QuoteRequestHelper"
        }
        return $CLASSNAMEValue
    }
    proc staticSet_CLASSNAME {value} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        set CLASSNAMESet 1
        set CLASSNAMEValue $value
    }
    variable FACTORYNAMEValue {}
    variable FACTORYNAMESet 0
    proc staticGet_FACTORYNAME {} {
        variable FACTORYNAMEValue
        variable FACTORYNAMESet
        if {!$FACTORYNAMESet} {
            set FACTORYNAMESet 1
            set FACTORYNAMEValue "QuodeRequestHelperFactory"
        }
        return $FACTORYNAMEValue
    }
    proc staticSet_FACTORYNAME {value} {
        variable FACTORYNAMEValue
        variable FACTORYNAMESet
        set FACTORYNAMESet 1
        set FACTORYNAMEValue $value
    }
}


