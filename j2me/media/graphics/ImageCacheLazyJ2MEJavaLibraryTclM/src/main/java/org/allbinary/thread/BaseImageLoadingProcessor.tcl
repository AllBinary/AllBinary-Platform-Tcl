# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.thread

if {[info object isa class ::BaseImageLoadingProcessor]} {
    oo::define ::BaseImageLoadingProcessor superclass ::JObject
} else {
oo::class create ::BaseImageLoadingProcessor {
    superclass ::JObject
}
}

oo::define ::BaseImageLoadingProcessor {
    method initDefaults_BaseImageLoadingProcessor {} {
    }
    method initFields_BaseImageLoadingProcessor {} {
        return
    }

    constructor {} {
        my initDefaults_BaseImageLoadingProcessor
        next
        my initFields_BaseImageLoadingProcessor
    }
    
    

    method runTask {} {
    }
}
jregisterclass {org.allbinary.thread.BaseImageLoadingProcessor} ::BaseImageLoadingProcessor

namespace eval ::BaseImageLoadingProcessor {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::BaseImageLoadingProcessor new]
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
        return [::BaseImageLoadingProcessor::staticGet_instance]
    }
}


