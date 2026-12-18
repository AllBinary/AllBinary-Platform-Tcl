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
# package org.allbinary.graphics.j2me.workarea.color
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::ColorChooser]} {
    oo::define ::ColorChooser superclass ::JPanel
} else {
oo::class create ::ColorChooser {
    superclass ::JPanel
}
}

oo::define ::ColorChooser {
    method initDefaults_ColorChooser {} {
        my variable jColorChooser1
        set jColorChooser1 {}
    }
    method initFields_ColorChooser {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_ColorChooser
        next
        my initComponents
    }
    

    method initComponents {} {
        my variable jColorChooser1
        my jset jColorChooser1 [::JColorChooser new]
        my setLayout [::BorderLayout new]
        my add $jColorChooser1 [::BorderLayout::staticGet_CENTER]
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.color.ColorChooser} ::ColorChooser

namespace eval ::ColorChooser {
}


