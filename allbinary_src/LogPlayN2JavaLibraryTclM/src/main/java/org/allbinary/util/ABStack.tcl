# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.util
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Stack}

if {[info object isa class ::ABStack]} {
    oo::define ::ABStack superclass ::Stack
} else {
oo::class create ::ABStack {
    superclass ::Stack
}
}

oo::define ::ABStack {
    method initDefaults_ABStack {} {
    }
    method initFields_ABStack {} {
        return
    }

    constructor {} {
        next
    }
    

    method push {item} {
        return [my [jsupermethod [self class] push] $item]
    }
    

    method pop {} {
        return [my [jsupermethod [self class] pop]]
    }
    

    method peek {} {
        return [my [jsupermethod [self class] peek]]
    }
    

    method empty {} {
        return [my [jsupermethod [self class] empty]]
    }
    

    method search {obj} {
        return [my [jsupermethod [self class] search] $obj]
    }
    

    method removeElement {obj} {
        return [my [jsupermethod [self class] removeElement] $obj]
    }
}
jregisterclass {org.allbinary.util.ABStack} ::ABStack

namespace eval ::ABStack {
}


