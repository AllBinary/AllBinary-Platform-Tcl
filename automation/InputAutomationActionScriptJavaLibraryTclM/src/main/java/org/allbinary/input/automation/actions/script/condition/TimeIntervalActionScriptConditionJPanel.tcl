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
# package org.allbinary.input.automation.actions.script.condition
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::TimeIntervalActionScriptConditionJPanel]} {
    oo::define ::TimeIntervalActionScriptConditionJPanel superclass ::JPanel
} else {
oo::class create ::TimeIntervalActionScriptConditionJPanel {
    superclass ::JPanel
}
}

oo::define ::TimeIntervalActionScriptConditionJPanel {
    method initDefaults_TimeIntervalActionScriptConditionJPanel {} {
        my variable logUtil commonStrings timeIntervalActionScriptConditionInterface jLabel1 jLabel2 okJButton timeIntervalActionJButton timeIntervalActionJDialog timeIntervalJTextField titleJLabel
        set logUtil {}
        set commonStrings {}
        set timeIntervalActionScriptConditionInterface {}
        set jLabel1 {}
        set jLabel2 {}
        set okJButton {}
        set timeIntervalActionJButton {}
        set timeIntervalActionJDialog {}
        set timeIntervalJTextField {}
        set titleJLabel {}
    }
    method initFields_TimeIntervalActionScriptConditionJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {timeIntervalActionScriptConditionInterface} {
        my initDefaults_TimeIntervalActionScriptConditionJPanel
        next
        my initFields_TimeIntervalActionScriptConditionJPanel
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my initComponents
        my jset timeIntervalActionScriptConditionInterface $timeIntervalActionScriptConditionInterface
        my set
    }
    

    method set {} {
        my variable timeIntervalActionScriptConditionInterface
        [my getTimeIntervalJTextField] setText [jstr [[$timeIntervalActionScriptConditionInterface getTimeDelayHelper] jget delay]]
        $timeIntervalActionScriptConditionInterface log
    }
    

    method update {} {
        my variable timeIntervalActionScriptConditionInterface
        [$timeIntervalActionScriptConditionInterface getTimeDelayHelper] jset delay [jstr [[my getTimeIntervalJTextField] getText]]
        $timeIntervalActionScriptConditionInterface log
    }
    

    method getTimeIntervalJTextField {} {
        return [my jget timeIntervalJTextField]
    }
    

    method setTimeIntervalJTextField {timeIntervalJTextField} {
        my jset timeIntervalJTextField $timeIntervalJTextField
    }
    

    method getTimeIntervalActionJDialog {} {
        return [my jget timeIntervalActionJDialog]
    }
    

    method setTimeIntervalActionJDialog {timeIntervalActionJDialog} {
        my jset timeIntervalActionJDialog $timeIntervalActionJDialog
    }
    

    method initComponents {} {
        my variable jLabel1 jLabel2 okJButton timeIntervalActionJButton timeIntervalActionJDialog timeIntervalJTextField titleJLabel
        my jset timeIntervalActionJDialog [::JDialog new]
        my jset titleJLabel [::JLabel new]
        my jset okJButton [::JButton new]
        my jset jLabel2 [::JLabel new]
        my jset timeIntervalJTextField [::JTextField new]
        my jset timeIntervalActionJButton [::JButton new]
        my jset jLabel1 [::JLabel new]
        $timeIntervalActionJDialog setMinimumSize [::Dimension new 250 150]
        $titleJLabel setText "Time Interval Condition Options"
        $okJButton setText "OK"
        $okJButton addActionListener [::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 new [self]]
        $jLabel2 setText "Time (ms):"
        set timeIntervalActionJDialogLayout [::GroupLayout new [$timeIntervalActionJDialog getContentPane]]
        [$timeIntervalActionJDialog getContentPane] setLayout $timeIntervalActionJDialogLayout
        $timeIntervalActionJDialogLayout setHorizontalGroup [[$timeIntervalActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$timeIntervalActionJDialogLayout createSequentialGroup] addGroup [[[$timeIntervalActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING]] addGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] [[[$timeIntervalActionJDialogLayout createSequentialGroup] addGap 82 82 82] addComponent $okJButton]] addGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] [[[$timeIntervalActionJDialogLayout createSequentialGroup] addGap 32 32 32] addGroup [[[$timeIntervalActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$timeIntervalActionJDialogLayout createSequentialGroup] addComponent $jLabel2] addGap 16 16 16] addComponent $timeIntervalJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 85 [::Short::staticGet_MAX_VALUE]]] addComponent $titleJLabel]]]] addContainerGap 36 [::Short::staticGet_MAX_VALUE]]]
        $timeIntervalActionJDialogLayout setVerticalGroup [[$timeIntervalActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[$timeIntervalActionJDialogLayout createSequentialGroup] addContainerGap] addComponent $titleJLabel] addGap 20 20 20] addGroup [[[$timeIntervalActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel2] addComponent $timeIntervalJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addGap 15 15 15] addComponent $okJButton] addContainerGap]]
        my setMinimumSize [::Dimension new 100 0]
        $timeIntervalActionJButton setText "Edit"
        $timeIntervalActionJButton addActionListener [::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 new [self]]
        $jLabel1 setText "Time Interval:"
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addComponent $jLabel1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addComponent $timeIntervalActionJButton]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $timeIntervalActionJButton]]
    }
    

    method okJButtonActionPerformed {evt} {
        my update
        [my getTimeIntervalActionJDialog] setVisible false
    }
    

    method timeIntervalActionJButtonActionPerformed {evt} {
        [my getTimeIntervalActionJDialog] setVisible true
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel} ::TimeIntervalActionScriptConditionJPanel

namespace eval ::TimeIntervalActionScriptConditionJPanel {
}

if {[info object isa class ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1]} {
    oo::define ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 {
    method initDefaults_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] okJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1} ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2]} {
    oo::define ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 {
    method initDefaults_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] timeIntervalActionJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2} ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 {
}


