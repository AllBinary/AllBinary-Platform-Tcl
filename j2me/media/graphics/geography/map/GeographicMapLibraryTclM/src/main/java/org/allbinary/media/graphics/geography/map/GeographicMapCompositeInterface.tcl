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
# package org.allbinary.media.graphics.geography.map

if {[info object isa class ::GeographicMapCompositeInterface]} {
    oo::define ::GeographicMapCompositeInterface superclass ::JObject
} else {
oo::class create ::GeographicMapCompositeInterface {
    superclass ::JObject
}
}

oo::define ::GeographicMapCompositeInterface {
    method initDefaults_GeographicMapCompositeInterface {} {
    }
    method initFields_GeographicMapCompositeInterface {} {
        return
    }
    

    method geographicMapCellTypeArray {} {
        ::error [jexception AbstractMethodError geographicMapCellTypeArray]
    }
    

    method getGeographicMapInterface {} {
        ::error [jexception AbstractMethodError getGeographicMapInterface]
    }
    

    method setGeographicMapInterface {geographicMapInterface} {
        ::error [jexception AbstractMethodError setGeographicMapInterface]
    }
}
jregisterclass {org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface} ::GeographicMapCompositeInterface

namespace eval ::GeographicMapCompositeInterface {
}


