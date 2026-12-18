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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HashMap}

if {[info object isa class ::ABHashMap]} {
    oo::define ::ABHashMap superclass ::HashMap
} else {
oo::class create ::ABHashMap {
    superclass ::HashMap
}
}

oo::define ::ABHashMap {
    method initDefaults_ABHashMap {} {
    }
    method initFields_ABHashMap {} {
        return
    }

    constructor {} {
        my initDefaults_ABHashMap
        next
        my initFields_ABHashMap
    }
}
jregisterclass {org.allbinary.util.ABHashMap} ::ABHashMap

namespace eval ::ABHashMap {
}


