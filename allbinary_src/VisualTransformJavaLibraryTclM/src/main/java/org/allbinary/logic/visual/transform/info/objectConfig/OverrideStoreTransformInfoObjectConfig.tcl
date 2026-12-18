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
# package org.allbinary.logic.visual.transform.info.objectConfig
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GenericStoreTransformInfoObjectConfig}

if {[info object isa class ::OverrideStoreTransformInfoObjectConfig]} {
    oo::define ::OverrideStoreTransformInfoObjectConfig superclass ::GenericStoreTransformInfoObjectConfig
} else {
oo::class create ::OverrideStoreTransformInfoObjectConfig {
    superclass ::GenericStoreTransformInfoObjectConfig
}
}

oo::define ::OverrideStoreTransformInfoObjectConfig {
    method initDefaults_OverrideStoreTransformInfoObjectConfig {} {
    }
    method initFields_OverrideStoreTransformInfoObjectConfig {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs abeClientInformation transformInfoInterface
                lappend jctorCalls [list jctor_OverrideStoreTransformInfoObjectConfig_1 {*}$jctorArgs]
                next $abeClientInformation $transformInfoInterface
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs abeClientInformation transformInfoInterface document
                lappend jctorCalls [list jctor_OverrideStoreTransformInfoObjectConfig_2 {*}$jctorArgs]
                next $abeClientInformation $transformInfoInterface $document
                break
            }
            if {[llength $jctorArgs] == 4} {
                lassign $jctorArgs abeClientInformation transformInfoInterface name type
                lappend jctorCalls [list jctor_OverrideStoreTransformInfoObjectConfig_3 {*}$jctorArgs]
                next $abeClientInformation $transformInfoInterface $name $type
                break
            }
            ::error "No matching OverrideStoreTransformInfoObjectConfig constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_OverrideStoreTransformInfoObjectConfig_1 {abeClientInformation transformInfoInterface} {
        
    }
    
    method jctor_OverrideStoreTransformInfoObjectConfig_2 {abeClientInformation transformInfoInterface document} {
        
        my setDocument [my generate [my toXmlDoc]]
    }
    
    method jctor_OverrideStoreTransformInfoObjectConfig_3 {abeClientInformation transformInfoInterface name type} {
        
        my setDocument [my generate [my toXmlDoc]]
    }
    
    method generate {args} {
        if {[llength $args] == 1} {
            lassign $args objectConfigDocument
        set newObjectConfigDocument [my [jsupermethod [self class] generate] $objectConfigDocument]
        return $newObjectConfigDocument
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.OverrideStoreTransformInfoObjectConfig} ::OverrideStoreTransformInfoObjectConfig

namespace eval ::OverrideStoreTransformInfoObjectConfig {
}


