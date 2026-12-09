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
# package org.allbinary.image

if {[info object isa class ::PreResourceImageUtil]} {
    oo::define ::PreResourceImageUtil superclass ::JObject
} else {
oo::class create ::PreResourceImageUtil {
    superclass ::JObject
}
}

oo::define ::PreResourceImageUtil {
    method initDefaults_PreResourceImageUtil {} {
    }
    method initFields_PreResourceImageUtil {} {
        return
    }

    constructor {} {
        my initDefaults_PreResourceImageUtil
        next
        my initFields_PreResourceImageUtil
    }
    
    

    method encapsulate {image} {
        return $image
    }
    

    method updateGL {gl image} {
    }
    

    method update {graphics image} {
    }
}
jregisterclass {org.allbinary.image.PreResourceImageUtil} ::PreResourceImageUtil

namespace eval ::PreResourceImageUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::PreResourceImageUtil new]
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
        return [::PreResourceImageUtil::staticGet_instance]
    }
}


