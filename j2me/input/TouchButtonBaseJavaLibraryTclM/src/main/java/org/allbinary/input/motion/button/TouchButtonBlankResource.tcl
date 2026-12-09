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
# package org.allbinary.input.motion.button
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TouchButtonResource}

if {[info object isa class ::TouchButtonBlankResource]} {
    oo::define ::TouchButtonBlankResource superclass ::TouchButtonResource
} else {
oo::class create ::TouchButtonBlankResource {
    superclass ::TouchButtonResource
}
}

oo::define ::TouchButtonBlankResource {
    method initDefaults_TouchButtonBlankResource {} {
    }
    method initFields_TouchButtonBlankResource {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_TouchButtonBlankResource
        next "/touch_button_64_by_64.png" "/touch_button_hint_64_by_64.png"
        my initFields_TouchButtonBlankResource
    }
}
jregisterclass {org.allbinary.input.motion.button.TouchButtonBlankResource} ::TouchButtonBlankResource

namespace eval ::TouchButtonBlankResource {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TouchButtonBlankResource new]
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
        return [::TouchButtonBlankResource::staticGet_instance]
    }
}


