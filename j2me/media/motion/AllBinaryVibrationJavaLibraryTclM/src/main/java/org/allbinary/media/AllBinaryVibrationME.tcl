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
# package org.allbinary.media

if {[info object isa class ::AllBinaryVibrationME]} {
    oo::define ::AllBinaryVibrationME superclass ::JObject
} else {
oo::class create ::AllBinaryVibrationME {
    superclass ::JObject
}
}

oo::define ::AllBinaryVibrationME {
    method initDefaults_AllBinaryVibrationME {} {
    }
    method initFields_AllBinaryVibrationME {} {
        return
    }

    constructor {} {
        my initDefaults_AllBinaryVibrationME
        next
        my initFields_AllBinaryVibrationME
    }
    

    method vibrate {duration type volume} {
    }
}
jregisterclass {org.allbinary.media.AllBinaryVibrationME} ::AllBinaryVibrationME

namespace eval ::AllBinaryVibrationME {
}


