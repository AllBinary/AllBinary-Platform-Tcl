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
# package org.allbinary.game.tracking

if {[info object isa class ::Tracking]} {
    oo::define ::Tracking superclass ::JObject
} else {
oo::class create ::Tracking {
    superclass ::JObject
}
}

oo::define ::Tracking {
    method initDefaults_Tracking {} {
    }
    method initFields_Tracking {} {
        return
    }
    
    constructor {} {
        my initDefaults_Tracking
        next
        my initFields_Tracking
    }
    

    method paint {graphics} {
    }
}
jregisterclass {org.allbinary.game.tracking.Tracking} ::Tracking

namespace eval ::Tracking {
}


