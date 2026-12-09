# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicArrayListS}

if {[info object isa class ::BasicArrayListD]} {
    oo::define ::BasicArrayListD superclass ::BasicArrayListS
} else {
oo::class create ::BasicArrayListD {
    superclass ::BasicArrayListS
}
}

oo::define ::BasicArrayListD {
    method initDefaults_BasicArrayListD {} {
    }
    method initFields_BasicArrayListD {} {
        return
    }
    
    constructor {} {
        my initDefaults_BasicArrayListD
        next 7
        my initFields_BasicArrayListD
    }
}
jregisterclass {org.allbinary.util.BasicArrayListD} ::BasicArrayListD

namespace eval ::BasicArrayListD {
}


