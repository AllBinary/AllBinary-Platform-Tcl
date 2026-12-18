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
# package org.allbinary.media.image.analysis

if {[info object isa class ::ColorRangeInterface]} {
    oo::define ::ColorRangeInterface superclass ::JObject
} else {
oo::class create ::ColorRangeInterface {
    superclass ::JObject
}
}

oo::define ::ColorRangeInterface {
    method initDefaults_ColorRangeInterface {} {
    }
    method initFields_ColorRangeInterface {} {
        return
    }
    

    method getMinRed {} {
        ::error [jexception AbstractMethodError getMinRed]
    }
    

    method setMinRed {minRed} {
        ::error [jexception AbstractMethodError setMinRed]
    }
    

    method getMaxRed {} {
        ::error [jexception AbstractMethodError getMaxRed]
    }
    

    method setMaxRed {maxRed} {
        ::error [jexception AbstractMethodError setMaxRed]
    }
    

    method getMinGreen {} {
        ::error [jexception AbstractMethodError getMinGreen]
    }
    

    method setMinGreen {minGreen} {
        ::error [jexception AbstractMethodError setMinGreen]
    }
    

    method getMaxGreen {} {
        ::error [jexception AbstractMethodError getMaxGreen]
    }
    

    method setMaxGreen {maxGreen} {
        ::error [jexception AbstractMethodError setMaxGreen]
    }
    

    method getMinBlue {} {
        ::error [jexception AbstractMethodError getMinBlue]
    }
    

    method setMinBlue {minBlue} {
        ::error [jexception AbstractMethodError setMinBlue]
    }
    

    method getMaxBlue {} {
        ::error [jexception AbstractMethodError getMaxBlue]
    }
    

    method setMaxBlue {maxBlue} {
        ::error [jexception AbstractMethodError setMaxBlue]
    }
    

    method isInRange {color} {
        ::error [jexception AbstractMethodError isInRange]
    }
}
jregisterclass {org.allbinary.media.image.analysis.ColorRangeInterface} ::ColorRangeInterface

namespace eval ::ColorRangeInterface {
}


