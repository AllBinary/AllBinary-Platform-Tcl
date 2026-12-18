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
# package org.allbinary.graphics.j2me.workarea.properties
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::PropertiesJPanel]} {
    oo::define ::PropertiesJPanel superclass ::JPanel
} else {
oo::class create ::PropertiesJPanel {
    superclass ::JPanel
}
}

oo::define ::PropertiesJPanel {
    method initDefaults_PropertiesJPanel {} {
        my variable rotateJButton copyVerticalJButton leftJButton rotateJPanel angleJTextField workAreaPropertiesJPanel modifierJPanel upJButton jPanel8 downJButton jPanel7 rightJButton copyHorizontalJButton
        set rotateJButton {}
        set copyVerticalJButton {}
        set leftJButton {}
        set rotateJPanel {}
        set angleJTextField {}
        set workAreaPropertiesJPanel {}
        set modifierJPanel {}
        set upJButton {}
        set jPanel8 {}
        set downJButton {}
        set jPanel7 {}
        set rightJButton {}
        set copyHorizontalJButton {}
    }
    method initFields_PropertiesJPanel {} {
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_PropertiesJPanel
        next
        my initComponents
    }
    

    method set {panel} {
        [my jget workAreaPropertiesJPanel] add $panel
        my repaint
    }
    

    method initComponents {} {
        my variable rotateJButton copyVerticalJButton leftJButton rotateJPanel angleJTextField workAreaPropertiesJPanel modifierJPanel upJButton jPanel8 downJButton jPanel7 rightJButton copyHorizontalJButton
        my jset workAreaPropertiesJPanel [::JPanel new]
        my jset modifierJPanel [::JPanel new]
        my jset copyVerticalJButton [::JButton new]
        my jset copyHorizontalJButton [::JButton new]
        my jset rotateJPanel [::JPanel new]
        my jset rotateJButton [::JButton new]
        my jset angleJTextField [::JTextField new]
        my jset jPanel7 [::JPanel new]
        my jset upJButton [::JButton new]
        my jset downJButton [::JButton new]
        my jset jPanel8 [::JPanel new]
        my jset leftJButton [::JButton new]
        my jset rightJButton [::JButton new]
        my setLayout [::GridLayout new 2 1]
        $workAreaPropertiesJPanel setLayout [::GridLayout new]
        my add $workAreaPropertiesJPanel
        $modifierJPanel setLayout [::GridLayout new 6 0]
        $copyVerticalJButton setFont [::Font new "Dialog" 0 10]
        $copyVerticalJButton setText "Copy Vertical"
        $modifierJPanel add $copyVerticalJButton
        $copyHorizontalJButton setFont [::Font new "Dialog" 0 10]
        $copyHorizontalJButton setText "Copy Horizontal"
        $modifierJPanel add $copyHorizontalJButton
        $rotateJPanel setLayout [::GridLayout new 1 2]
        $rotateJButton setFont [::Font new "Dialog" 0 10]
        $rotateJButton setText "Rotate"
        $rotateJPanel add $rotateJButton
        $angleJTextField setText "Angle"
        $rotateJPanel add $angleJTextField
        $modifierJPanel add $rotateJPanel
        $jPanel7 setLayout [::GridLayout new 1 2]
        $upJButton setFont [::Font new "Dialog" 0 10]
        $upJButton setText "Up"
        $jPanel7 add $upJButton
        $downJButton setFont [::Font new "Dialog" 0 10]
        $downJButton setText "Down"
        $jPanel7 add $downJButton
        $modifierJPanel add $jPanel7
        $jPanel8 setLayout [::GridLayout new 1 2]
        $leftJButton setFont [::Font new "Dialog" 0 10]
        $leftJButton setText "Left"
        $jPanel8 add $leftJButton
        $rightJButton setFont [::Font new "Dialog" 0 10]
        $rightJButton setText "Right"
        $jPanel8 add $rightJButton
        $modifierJPanel add $jPanel8
        my add $modifierJPanel
    }
}
jregisterclass {org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel} ::PropertiesJPanel

namespace eval ::PropertiesJPanel {
}


