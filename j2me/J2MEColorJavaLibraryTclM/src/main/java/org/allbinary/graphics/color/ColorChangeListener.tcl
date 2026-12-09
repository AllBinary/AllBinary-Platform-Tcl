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

if {[info object isa class ::ColorChangeListener]} {
    oo::define ::ColorChangeListener superclass ::JObject
} else {
oo::class create ::ColorChangeListener {
    superclass ::JObject
}
}

oo::define ::ColorChangeListener {
    method initDefaults_ColorChangeListener {} {
    }
    method initFields_ColorChangeListener {} {
        return
    }
}
jregisterclass {org.allbinary.graphics.color.ColorChangeListener} ::ColorChangeListener {::EventListenerInterface}

namespace eval ::ColorChangeListener {
}


