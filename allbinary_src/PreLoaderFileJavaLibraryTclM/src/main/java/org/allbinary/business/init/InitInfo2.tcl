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
# package org.allbinary.business.init

if {[info object isa class ::InitInfo2]} {
    oo::define ::InitInfo2 superclass ::JObject
} else {
oo::class create ::InitInfo2 {
    superclass ::JObject
}
}

oo::define ::InitInfo2 {
    method initDefaults_InitInfo2 {} {
        my variable directory
        set directory {}
    }
    method initFields_InitInfo2 {} {
        my jset directory [::Directory::getInstance]
        return
    }

    constructor {} {
        my initDefaults_InitInfo2
        next
        my initFields_InitInfo2
    }
    
    

    method isTestHtmlPathValid {value} {
        return [[my jget directory] create $value]
    }
    

    method isMainPathValid {value} {
        return [[my jget directory] create $value]
    }
}
jregisterclass {org.allbinary.business.init.InitInfo2} ::InitInfo2

namespace eval ::InitInfo2 {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InitInfo2 new]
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
        return [::InitInfo2::staticGet_instance]
    }
}


