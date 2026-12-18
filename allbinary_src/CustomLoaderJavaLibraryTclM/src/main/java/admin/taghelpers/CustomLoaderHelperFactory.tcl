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

if {[info object isa class ::CustomLoaderHelperFactory]} {
    oo::define ::CustomLoaderHelperFactory superclass ::JObject
} else {
oo::class create ::CustomLoaderHelperFactory {
    superclass ::JObject
}
}

oo::define ::CustomLoaderHelperFactory {
    method initDefaults_CustomLoaderHelperFactory {} {
    }
    method initFields_CustomLoaderHelperFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 2} {
            lassign $args hashMap pageContext
        set abeClientInformation [::ServiceClientInformationInterfaceFactory::getInstance]
        return [::HelperFactory::getInstance $abeClientInformation [::CustomLoaderHelperFactory::staticGet_FACTORYNAME] [::CustomLoaderHelperFactory::staticGet_CLASSNAME] $hashMap $pageContext]
            return
        }
        if {[llength $args] == 1} {
            lassign $args abeClientInformation
        return [::HelperFactory::getInstance $abeClientInformation [::CustomLoaderHelperFactory::staticGet_FACTORYNAME] [::CustomLoaderHelperFactory::staticGet_CLASSNAME]]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {admin.taghelpers.CustomLoaderHelperFactory} ::CustomLoaderHelperFactory {::TagHelperFactoryInterface}

namespace eval ::CustomLoaderHelperFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "admin.taghelpers.CustomLoaderHelper"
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
            set FACTORYNAMEValue "CustomLoaderHelperFactory"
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


