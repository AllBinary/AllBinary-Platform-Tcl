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
# package org.allbinary.util
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicArrayListS}

if {[info object isa class ::ImmutableBasicArrayList]} {
    oo::define ::ImmutableBasicArrayList superclass ::BasicArrayListS
} else {
oo::class create ::ImmutableBasicArrayList {
    superclass ::BasicArrayListS
}
}

oo::define ::ImmutableBasicArrayList {
    method initDefaults_ImmutableBasicArrayList {} {
        my jset name {}
    }
    method initFields_ImmutableBasicArrayList {} {
        
        return
    }
    
    constructor {name size} {
        my initDefaults_ImmutableBasicArrayList
        next $size
        my initFields_ImmutableBasicArrayList
        my jset name $name
    }
    

    method add {e} {
        ::ForcedLogUtil::log [my jget name] [self]
        return true
    }
    

    method addAt {index element} {
        ::ForcedLogUtil::log [my jget name] [self]
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.util.ImmutableBasicArrayList} ::ImmutableBasicArrayList

namespace eval ::ImmutableBasicArrayList {
}


