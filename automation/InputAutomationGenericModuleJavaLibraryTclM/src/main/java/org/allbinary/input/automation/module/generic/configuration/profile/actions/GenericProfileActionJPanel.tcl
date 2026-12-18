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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::GenericProfileActionJPanel]} {
    oo::define ::GenericProfileActionJPanel superclass ::JPanel
} else {
oo::class create ::GenericProfileActionJPanel {
    superclass ::JPanel
}
}

oo::define ::GenericProfileActionJPanel {
    method initDefaults_GenericProfileActionJPanel {} {
        my variable logUtil genericProfileAction genericProfileActionScriptJPanel blankProfileActionScriptJPanel genericProfileActionScriptJScrollPane ifJLabel newAlwaysJButton newColorAtJButton newTimeIntervalJButton
        set logUtil {}
        set genericProfileAction {}
        set genericProfileActionScriptJPanel {}
        set blankProfileActionScriptJPanel {}
        set genericProfileActionScriptJScrollPane {}
        set ifJLabel {}
        set newAlwaysJButton {}
        set newColorAtJButton {}
        set newTimeIntervalJButton {}
    }
    method initFields_GenericProfileActionJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_GenericProfileActionJPanel
        next
        my initFields_GenericProfileActionJPanel
        my initComponents
    }
    

    method updateProfileActionUI {} {
        my variable blankProfileActionScriptJPanel
        $blankProfileActionScriptJPanel removeAll
        set genericProfileActionScriptJPanel [::GenericProfileActionScriptJPanel new]
        [::JTreeInterfaceFactory::getInstance] set $genericProfileActionScriptJPanel
        my setGenericProfileActionScriptJPanel $genericProfileActionScriptJPanel
        [my getGenericProfileActionScriptJPanel] setGenericProfileActionScript [[my getGenericProfileAction] getGenericProfileActionScript]
        [my getGenericProfileActionScriptJPanel] updateJTree
        set layout [$blankProfileActionScriptJPanel getLayout]
        $layout setHorizontalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 395 [::Short::staticGet_MAX_VALUE]] addComponent [my getGenericProfileActionScriptJPanel] [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]
        $layout setVerticalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 256 [::Short::staticGet_MAX_VALUE]] addComponent [my getGenericProfileActionScriptJPanel] [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]
        [my jget logUtil] putF "Updated UI" [self] "updateUI"
    }
    

    method getGenericProfileAction {} {
        return [my jget genericProfileAction]
    }
    

    method setGenericProfileAction {genericProfileAction} {
        my jset genericProfileAction $genericProfileAction
    }
    

    method getGenericProfileActionScriptJPanel {} {
        return [my jget genericProfileActionScriptJPanel]
    }
    

    method setGenericProfileActionScriptJPanel {genericProfileActionScriptJPanel} {
        my jset genericProfileActionScriptJPanel $genericProfileActionScriptJPanel
    }
    

    method initComponents {} {
        my variable blankProfileActionScriptJPanel genericProfileActionScriptJScrollPane ifJLabel newAlwaysJButton newColorAtJButton newTimeIntervalJButton
        my jset genericProfileActionScriptJScrollPane [::JScrollPane new]
        my jset blankProfileActionScriptJPanel [::JPanel new]
        my jset ifJLabel [::JLabel new]
        my jset newColorAtJButton [::JButton new]
        my jset newTimeIntervalJButton [::JButton new]
        my jset newAlwaysJButton [::JButton new]
        my setMinimumSize [::Dimension new 440 275]
        my setPreferredSize [::Dimension new 440 275]
        $genericProfileActionScriptJScrollPane setPreferredSize [::Dimension new 474 270]
        $blankProfileActionScriptJPanel setMinimumSize [::Dimension new 400 200]
        set blankProfileActionScriptJPanelLayout [::GroupLayout new $blankProfileActionScriptJPanel]
        $blankProfileActionScriptJPanel setLayout $blankProfileActionScriptJPanelLayout
        $blankProfileActionScriptJPanelLayout setHorizontalGroup [[$blankProfileActionScriptJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 9996 [::Short::staticGet_MAX_VALUE]]
        $blankProfileActionScriptJPanelLayout setVerticalGroup [[$blankProfileActionScriptJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 9967 [::Short::staticGet_MAX_VALUE]]
        $genericProfileActionScriptJScrollPane setViewportView $blankProfileActionScriptJPanel
        $ifJLabel setText "Conditions:"
        $newColorAtJButton setText "Color Range At"
        $newColorAtJButton addActionListener [::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 new [self]]
        $newTimeIntervalJButton setText "Time Interval"
        $newTimeIntervalJButton addActionListener [::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 new [self]]
        $newAlwaysJButton setText "Always On/Off"
        $newAlwaysJButton addActionListener [::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 new [self]]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[$layout createSequentialGroup] addComponent $ifJLabel] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $newColorAtJButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $newTimeIntervalJButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $newAlwaysJButton] addContainerGap 61 [::Short::staticGet_MAX_VALUE]]] addComponent $genericProfileActionScriptJScrollPane [::GroupLayout::staticGet_DEFAULT_SIZE] 440 [::Short::staticGet_MAX_VALUE]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $ifJLabel [::GroupLayout::staticGet_PREFERRED_SIZE] 14 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $newColorAtJButton] addComponent $newTimeIntervalJButton] addComponent $newAlwaysJButton]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $genericProfileActionScriptJScrollPane [::GroupLayout::staticGet_DEFAULT_SIZE] 246 [::Short::staticGet_MAX_VALUE]]]
    }
    

    method newTimeIntervalJButtonActionPerformed {evt} {
        [my jget logUtil] putF "New Time Interval Action Condition" [self] "newTimeIntervalJButtonActionPerformed"
        [[my getGenericProfileAction] getGenericProfileActionScript] addCondition [::TimeIntervalActionScriptCondition new]
        my updateProfileActionUI
    }
    

    method newAlwaysJButtonActionPerformed {evt} {
        [my jget logUtil] putF "New EveryTime Action Condition" [self] "newEveryTimeJButtonActionPerformed"
        [[my getGenericProfileAction] getGenericProfileActionScript] addCondition [::AlwaysActionScriptCondition new]
        my updateProfileActionUI
    }
    

    method newColorAtJButtonActionPerformed {evt} {
        [my jget logUtil] putF "New Color At Action Condition" [self] "newColorAtJButtonActionPerformed"
        [[my getGenericProfileAction] getGenericProfileActionScript] addCondition [::ColorAtActionScriptCondition new]
        my updateProfileActionUI
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel} ::GenericProfileActionJPanel

namespace eval ::GenericProfileActionJPanel {
}

if {[info object isa class ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1]} {
    oo::define ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 {
    method initDefaults_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] newColorAtJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1} ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2]} {
    oo::define ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 {
    method initDefaults_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] newTimeIntervalJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2} ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3]} {
    oo::define ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 {
    method initDefaults_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] newAlwaysJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3} ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 {
}


