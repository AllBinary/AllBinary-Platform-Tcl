# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.game.input.resource
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TouchButtonResource}

if {[info object isa class ::TouchButtonDowngradeResource]} {
    oo::define ::TouchButtonDowngradeResource superclass ::TouchButtonResource
} else {
oo::class create ::TouchButtonDowngradeResource {
    superclass ::TouchButtonResource
}
}

oo::define ::TouchButtonDowngradeResource {
    method initDefaults_TouchButtonDowngradeResource {} {
    }
    method initFields_TouchButtonDowngradeResource {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_TouchButtonDowngradeResource
        next "/touch_button_downgrade_64_by_64.png" "/touch_button_downgrade_hint_64_by_64.png"
        my initFields_TouchButtonDowngradeResource
    }
}
jregisterclass {org.allbinary.game.input.resource.TouchButtonDowngradeResource} ::TouchButtonDowngradeResource

namespace eval ::TouchButtonDowngradeResource {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TouchButtonDowngradeResource new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::TouchButtonDowngradeResource::staticGet_instance]
    }
}


