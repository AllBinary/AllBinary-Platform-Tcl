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

if {[info object isa class ::StoreTagWorkFlowHelperFactory]} {
    oo::define ::StoreTagWorkFlowHelperFactory superclass ::JObject
} else {
oo::class create ::StoreTagWorkFlowHelperFactory {
    superclass ::JObject
}
}

oo::define ::StoreTagWorkFlowHelperFactory {
    method initDefaults_StoreTagWorkFlowHelperFactory {} {
    }
    method initFields_StoreTagWorkFlowHelperFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstance {propertiesHashMap pageContext} {
        return [::HelperFactory::getInstance [::StoreTagWorkFlowHelperFactory::staticGet_FACTORYNAME] [::StoreTagWorkFlowHelperFactory::staticGet_CLASSNAME] $propertiesHashMap $pageContext]
    }
}
jregisterclass {taghelpers.StoreTagWorkFlowHelperFactory} ::StoreTagWorkFlowHelperFactory {::TagHelperFactoryInterface}

namespace eval ::StoreTagWorkFlowHelperFactory {
    variable CLASSNAMEValue {}
    variable CLASSNAMESet 0
    proc staticGet_CLASSNAME {} {
        variable CLASSNAMEValue
        variable CLASSNAMESet
        if {!$CLASSNAMESet} {
            set CLASSNAMESet 1
            set CLASSNAMEValue "taghelpers.StoreTagWorkFlowHelper"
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
            set FACTORYNAMEValue "taghelpers.StoreTagWorkFlowHelperFactory"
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


