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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Panel}

if {[info object isa class ::RemoveActionScriptItemJPanel]} {
    oo::define ::RemoveActionScriptItemJPanel superclass ::Panel
} else {
oo::class create ::RemoveActionScriptItemJPanel {
    superclass ::Panel
}
}

oo::define ::RemoveActionScriptItemJPanel {
    method initDefaults_RemoveActionScriptItemJPanel {} {
        my variable logUtil genericProfileActionJPanel profileActionScriptConditionInterface removeJButton
        set logUtil {}
        set genericProfileActionJPanel {}
        set profileActionScriptConditionInterface {}
        set removeJButton {}
    }
    method initFields_RemoveActionScriptItemJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {genericProfileActionJPanel profileActionScriptConditionInterface} {
        my initDefaults_RemoveActionScriptItemJPanel
        next
        my initFields_RemoveActionScriptItemJPanel
        my initComponents
        my jset genericProfileActionJPanel $genericProfileActionJPanel
        my jset profileActionScriptConditionInterface $profileActionScriptConditionInterface
    }
    

    method initComponents {} {
        my variable removeJButton
        my jset removeJButton [::JButton new]
        my setLayout [::GridLayout new]
        $removeJButton setText "Remove"
        $removeJButton addActionListener [::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 new [self]]
        my add $removeJButton
    }
    

    method removeJButtonActionPerformed {evt} {
        my variable genericProfileActionJPanel
        set genericProfileAction [$genericProfileActionJPanel getGenericProfileAction]
        if {[expr {$genericProfileAction eq {}}]} {
            [my jget logUtil] putF "GenericProfileAction was null" [self] "removeJButtonActionPerformed"
            return
        }
        [$genericProfileAction getGenericProfileActionScript] removeCondition [my jget profileActionScriptConditionInterface]
        $genericProfileActionJPanel updateProfileActionUI
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel} ::RemoveActionScriptItemJPanel

namespace eval ::RemoveActionScriptItemJPanel {
}

if {[info object isa class ::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1]} {
    oo::define ::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 {
    method initDefaults_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] removeJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1} ::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 {
}


