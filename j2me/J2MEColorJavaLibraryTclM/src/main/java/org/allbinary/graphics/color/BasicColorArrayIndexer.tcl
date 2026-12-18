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
# package org.allbinary.graphics.color

if {[info object isa class ::BasicColorArrayIndexer]} {
    oo::define ::BasicColorArrayIndexer superclass ::JObject
} else {
oo::class create ::BasicColorArrayIndexer {
    superclass ::JObject
}
}

oo::define ::BasicColorArrayIndexer {
    method initDefaults_BasicColorArrayIndexer {} {
        my variable basicColorArray circularIndexUtil
        set basicColorArray {}
        set circularIndexUtil {}
    }
    method initFields_BasicColorArrayIndexer {} {
        
        
        return
    }
    
    constructor {basicColorArray} {
        my initDefaults_BasicColorArrayIndexer
        next
        my jset basicColorArray $basicColorArray
        my jset circularIndexUtil [::CircularIndexUtil::createInstance [[my jget basicColorArray] length]]
    }
    

    method next {} {
        [my jget circularIndexUtil] next
    }
    

    method get {} {
        return [[my jget basicColorArray] get [[my jget circularIndexUtil] getIndex]]
    }
    

    method getBasicColorArray {} {
        return [my jget basicColorArray]
    }
}
jregisterclass {org.allbinary.graphics.color.BasicColorArrayIndexer} ::BasicColorArrayIndexer

namespace eval ::BasicColorArrayIndexer {
}


