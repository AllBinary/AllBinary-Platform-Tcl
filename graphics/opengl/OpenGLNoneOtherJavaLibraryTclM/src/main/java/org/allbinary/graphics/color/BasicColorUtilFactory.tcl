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

if {[info object isa class ::BasicColorUtilFactory]} {
    oo::define ::BasicColorUtilFactory superclass ::JObject
} else {
oo::class create ::BasicColorUtilFactory {
    superclass ::JObject
}
}

oo::define ::BasicColorUtilFactory {
    method initDefaults_BasicColorUtilFactory {} {
    }
    method initFields_BasicColorUtilFactory {} {
        return
    }

    constructor {} {
        my initDefaults_BasicColorUtilFactory
        next
        my initFields_BasicColorUtilFactory
    }
    
}
jregisterclass {org.allbinary.graphics.color.BasicColorUtilFactory} ::BasicColorUtilFactory

namespace eval ::BasicColorUtilFactory {
    proc getInstance {} {
        return [::BasicColorUtil::getInstance]
    }
}


