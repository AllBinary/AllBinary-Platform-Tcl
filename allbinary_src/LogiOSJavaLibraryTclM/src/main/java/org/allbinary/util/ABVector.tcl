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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Vector}

if {[info object isa class ::ABVector]} {
    oo::define ::ABVector superclass ::Vector
} else {
oo::class create ::ABVector {
    superclass ::Vector
}
}

oo::define ::ABVector {
    method initDefaults_ABVector {} {
    }
    method initFields_ABVector {} {
        return
    }

    constructor {} {
        my initDefaults_ABVector
        next
        my initFields_ABVector
    }
}
jregisterclass {org.allbinary.util.ABVector} ::ABVector

namespace eval ::ABVector {
}


