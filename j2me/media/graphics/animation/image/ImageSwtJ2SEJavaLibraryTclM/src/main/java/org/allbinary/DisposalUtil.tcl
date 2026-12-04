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
# package org.allbinary

if {[info object isa class ::DisposalUtil]} {
    oo::define ::DisposalUtil superclass ::JObject
} else {
oo::class create ::DisposalUtil {
    superclass ::JObject
}
}

oo::define ::DisposalUtil {
    method initFields_DisposalUtil {} {
        my jset commonStrings {}
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }

    constructor {} {
        next
        my initFields_DisposalUtil
    }
    
    

    method disposeImage {image} {
        if {[expr {$image eq {}}]} {
            return
        }
        if {[$image isMutable]} {
            set mutableImage $image
            my disposeResource [$mutableImage getImage]
        } else {
        }
    }
    

    method disposeResource {resource} {
        if {[expr {![$resource isDisposed]}]} {
            puts [jstr [[my jget commonStrings] jget CLOSE]]
            $resource dispose
        }
    }
}

namespace eval ::DisposalUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::DisposalUtil new]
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
        return [::DisposalUtil::staticGet_instance]
    }
}


