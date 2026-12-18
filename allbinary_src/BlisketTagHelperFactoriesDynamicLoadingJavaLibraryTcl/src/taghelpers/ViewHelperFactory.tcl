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
# package taghelpers

if {[info object isa class ::ViewHelperFactory]} {
    oo::define ::ViewHelperFactory superclass ::JObject
} else {
oo::class create ::ViewHelperFactory {
    superclass ::JObject
}
}

oo::define ::ViewHelperFactory {
    method initDefaults_ViewHelperFactory {} {
    }
    method initFields_ViewHelperFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstance {propertiesHashMap pageContext} {
        return [::HelperFactory::getInstance [::ViewHelperFactory::staticGet_FACTORYNAME] [::ViewHelperFactory::staticGet_CLASSNAME] $propertiesHashMap $pageContext]
    }
}
jregisterclass {taghelpers.ViewHelperFactory} ::ViewHelperFactory {::TagHelperFactoryInterface}

namespace eval ::ViewHelperFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "taghelpers.ViewHelper"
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
            set FACTORYNAMEValue "taghelpers.ViewHelperFactory"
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


