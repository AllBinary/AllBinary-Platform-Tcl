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
# package org.allbinary.graphics.j2me.workarea.tools

if {[info object isa class ::Points]} {
    oo::define ::Points superclass ::JObject
} else {
oo::class create ::Points {
    superclass ::JObject
}
}

oo::define ::Points {
    method initDefaults_Points {} {
        my variable pointVector
        set pointVector {}
    }
    method initFields_Points {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_Points
        next
        my jset pointVector [::BasicArrayListD new]
    }
    

    method init {} {
        [my jget pointVector] clear
    }
    

    method getPoints {} {
        return [my jget pointVector]
    }
    

    method addPoints {vector} {
        [my jget pointVector] addAll2 $vector
    }
    

    method isValid {} {
        if {[expr {[[my jget pointVector] size] > 1}]} {
            return true
        } else {
            return false
        }
    }
    

    method getSize {} {
        return [[my jget pointVector] size]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.tools.Points} ::Points {::PointsInterface}

namespace eval ::Points {
}


