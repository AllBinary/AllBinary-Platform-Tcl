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
# package workflows.template.data
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicWorkFlow}

if {[info object isa class ::BasicStoreWorkFlow]} {
    oo::define ::BasicStoreWorkFlow superclass ::BasicWorkFlow
} else {
oo::class create ::BasicStoreWorkFlow {
    superclass ::BasicWorkFlow
}
}

oo::define ::BasicStoreWorkFlow {
    method initDefaults_BasicStoreWorkFlow {} {
    }
    method initFields_BasicStoreWorkFlow {} {
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        next $propertiesHashMap $pageContext
    }
    

    method getStoreName {} {
        return [[my getPropertiesHashMap] get [[::StoreFrontData::getInstance] jget NAME]]
    }
}
jregisterclass {workflows.template.data.BasicStoreWorkFlow} ::BasicStoreWorkFlow {::StoreWorkFlowInterface}

namespace eval ::BasicStoreWorkFlow {
}


