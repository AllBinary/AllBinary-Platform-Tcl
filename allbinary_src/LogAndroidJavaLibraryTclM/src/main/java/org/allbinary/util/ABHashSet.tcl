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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HashSet}

if {[info object isa class ::ABHashSet]} {
    oo::define ::ABHashSet superclass ::HashSet
} else {
oo::class create ::ABHashSet {
    superclass ::HashSet
}
}

oo::define ::ABHashSet {
    method initDefaults_ABHashSet {} {
    }
    method initFields_ABHashSet {} {
        return
    }

    constructor {} {
        my initDefaults_ABHashSet
        next
        my initFields_ABHashSet
    }
}
jregisterclass {org.allbinary.util.ABHashSet} ::ABHashSet

namespace eval ::ABHashSet {
}


