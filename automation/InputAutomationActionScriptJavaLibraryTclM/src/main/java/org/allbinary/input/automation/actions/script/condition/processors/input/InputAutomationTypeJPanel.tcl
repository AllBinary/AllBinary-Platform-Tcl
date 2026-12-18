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
# package org.allbinary.input.automation.actions.script.condition.processors.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::InputAutomationTypeJPanel]} {
    oo::define ::InputAutomationTypeJPanel superclass ::JPanel
} else {
oo::class create ::InputAutomationTypeJPanel {
    superclass ::JPanel
}
}

oo::define ::InputAutomationTypeJPanel {
    method initDefaults_InputAutomationTypeJPanel {} {
        my variable inputAutomationTypeJComboBox jLabel1
        set inputAutomationTypeJComboBox {}
        set jLabel1 {}
    }
    method initFields_InputAutomationTypeJPanel {} {
        
        
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationTypeJPanel
        next
        my initComponents
    }
    

    method getInputAutomationTypeJComboBox {} {
        return [my jget inputAutomationTypeJComboBox]
    }
    

    method setInputAutomationTypeJComboBox {inputAutomationTypeJComboBox} {
        my jset inputAutomationTypeJComboBox $inputAutomationTypeJComboBox
    }
    

    method initComponents {} {
        my variable inputAutomationTypeJComboBox jLabel1
        my jset inputAutomationTypeJComboBox [::JComboBox new]
        my jset jLabel1 [::JLabel new]
        $inputAutomationTypeJComboBox setModel [::DefaultComboBoxModel new [jarrayfrom [list "DirectX" "DirectX 8" "Low Level" "Java Robot"] {ClassOrInterfaceType}]]
        $jLabel1 setText "Input Type:"
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addComponent $jLabel1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $inputAutomationTypeJComboBox 0 98 [::Short::staticGet_MAX_VALUE]]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $inputAutomationTypeJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeJPanel} ::InputAutomationTypeJPanel

namespace eval ::InputAutomationTypeJPanel {
}


