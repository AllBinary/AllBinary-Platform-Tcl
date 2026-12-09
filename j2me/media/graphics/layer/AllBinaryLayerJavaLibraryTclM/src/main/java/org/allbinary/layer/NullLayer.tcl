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
# package org.allbinary.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Layer}

if {[info object isa class ::NullLayer]} {
    oo::define ::NullLayer superclass ::Layer
} else {
oo::class create ::NullLayer {
    superclass ::Layer
}
}

oo::define ::NullLayer {
    method initDefaults_NullLayer {} {
    }
    method initFields_NullLayer {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_NullLayer
        next 0 0
        my initFields_NullLayer
    }
    

    method paint {graphics} {
    }
}
jregisterclass {org.allbinary.layer.NullLayer} ::NullLayer

namespace eval ::NullLayer {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NullLayer new]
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
        return [::NullLayer::staticGet_instance]
    }
}


