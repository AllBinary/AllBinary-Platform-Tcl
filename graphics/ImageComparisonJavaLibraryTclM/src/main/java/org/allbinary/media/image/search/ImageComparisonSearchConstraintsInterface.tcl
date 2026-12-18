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
# package org.allbinary.media.image.search

if {[info object isa class ::ImageComparisonSearchConstraintsInterface]} {
    oo::define ::ImageComparisonSearchConstraintsInterface superclass ::JObject
} else {
oo::class create ::ImageComparisonSearchConstraintsInterface {
    superclass ::JObject
}
}

oo::define ::ImageComparisonSearchConstraintsInterface {
    method initDefaults_ImageComparisonSearchConstraintsInterface {} {
    }
    method initFields_ImageComparisonSearchConstraintsInterface {} {
        return
    }
    

    method getStatisticalMatchConstraintsVector {} {
        ::error [jexception AbstractMethodError getStatisticalMatchConstraintsVector]
    }
}
jregisterclass {org.allbinary.media.image.search.ImageComparisonSearchConstraintsInterface} ::ImageComparisonSearchConstraintsInterface

namespace eval ::ImageComparisonSearchConstraintsInterface {
}


