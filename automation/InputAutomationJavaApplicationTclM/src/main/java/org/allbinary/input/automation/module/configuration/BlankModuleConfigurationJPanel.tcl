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
# package org.allbinary.input.automation.module.configuration
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::BlankModuleConfigurationJPanel]} {
    oo::define ::BlankModuleConfigurationJPanel superclass ::JPanel
} else {
oo::class create ::BlankModuleConfigurationJPanel {
    superclass ::JPanel
}
}

oo::define ::BlankModuleConfigurationJPanel {
    method initDefaults_BlankModuleConfigurationJPanel {} {
        my variable jLabel1
        set jLabel1 {}
    }
    method initFields_BlankModuleConfigurationJPanel {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_BlankModuleConfigurationJPanel
        next
        my initComponents
    }
    

    method initComponents {} {
        my variable jLabel1
        my jset jLabel1 [::JLabel new]
        $jLabel1 setText "No Configuration Available"
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[[$layout createSequentialGroup] addContainerGap 231 [::Short::staticGet_MAX_VALUE]] addComponent $jLabel1] addGap 225 225 225]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addContainerGap] addComponent $jLabel1] addContainerGap 362 [::Short::staticGet_MAX_VALUE]]]
    }
}
jregisterclass {org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel} ::BlankModuleConfigurationJPanel

namespace eval ::BlankModuleConfigurationJPanel {
}


