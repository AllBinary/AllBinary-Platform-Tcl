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

if {[info object isa class ::AlwaysActionScriptConditionJPanel]} {
    oo::define ::AlwaysActionScriptConditionJPanel superclass ::JPanel
} else {
oo::class create ::AlwaysActionScriptConditionJPanel {
    superclass ::JPanel
}
}

oo::define ::AlwaysActionScriptConditionJPanel {
    method initDefaults_AlwaysActionScriptConditionJPanel {} {
        my variable logUtil commonStrings alwaysActionScriptConditionInterface alwaysActionJButton alwaysActionJDialog alwaysJComboBox jLabel1 jLabel2 okJButton titleJLabel
        set logUtil {}
        set commonStrings {}
        set alwaysActionScriptConditionInterface {}
        set alwaysActionJButton {}
        set alwaysActionJDialog {}
        set alwaysJComboBox {}
        set jLabel1 {}
        set jLabel2 {}
        set okJButton {}
        set titleJLabel {}
    }
    method initFields_AlwaysActionScriptConditionJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {alwaysActionScriptConditionInterface} {
        my initDefaults_AlwaysActionScriptConditionJPanel
        next
        my initFields_AlwaysActionScriptConditionJPanel
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my initComponents
        my jset alwaysActionScriptConditionInterface $alwaysActionScriptConditionInterface
        my set
    }
    

    method set {} {
        my variable alwaysActionScriptConditionInterface alwaysJComboBox
        if {[$alwaysActionScriptConditionInterface isIsOn]} {
            $alwaysJComboBox setSelectedIndex 0
        } else {
            $alwaysJComboBox setSelectedIndex 1
        }
        $alwaysActionScriptConditionInterface log
    }
    

    method update {} {
        my variable alwaysActionScriptConditionInterface
        if {[expr {[[my jget alwaysJComboBox] getSelectedIndex] == 0}]} {
            $alwaysActionScriptConditionInterface setIsOn true
        } else {
            $alwaysActionScriptConditionInterface setIsOn false
        }
        $alwaysActionScriptConditionInterface log
    }
    

    method getAlwaysActionJDialog {} {
        return [my jget alwaysActionJDialog]
    }
    

    method setAlwaysActionJDialog {alwaysActionJDialog} {
        my jset alwaysActionJDialog $alwaysActionJDialog
    }
    

    method initComponents {} {
        my variable alwaysActionJButton alwaysActionJDialog alwaysJComboBox jLabel1 jLabel2 okJButton titleJLabel
        my jset alwaysActionJDialog [::JDialog new]
        my jset titleJLabel [::JLabel new]
        my jset okJButton [::JButton new]
        my jset jLabel2 [::JLabel new]
        my jset alwaysJComboBox [::JComboBox new]
        my jset alwaysActionJButton [::JButton new]
        my jset jLabel1 [::JLabel new]
        $alwaysActionJDialog setMinimumSize [::Dimension new 250 150]
        $titleJLabel setText "Always Condition Options"
        $okJButton setText "OK"
        $okJButton addActionListener [::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 new [self]]
        $jLabel2 setText "On:"
        $alwaysJComboBox setModel [::DefaultComboBoxModel new [jarrayfrom [list "true" "false"] {ClassOrInterfaceType}]]
        set alwaysActionJDialogLayout [::GroupLayout new [$alwaysActionJDialog getContentPane]]
        [$alwaysActionJDialog getContentPane] setLayout $alwaysActionJDialogLayout
        $alwaysActionJDialogLayout setHorizontalGroup [[$alwaysActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$alwaysActionJDialogLayout createSequentialGroup] addGroup [[[$alwaysActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$alwaysActionJDialogLayout createSequentialGroup] addGap 47 47 47] addGroup [[[$alwaysActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] false] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[[$alwaysActionJDialogLayout createSequentialGroup] addComponent $jLabel2] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addComponent $alwaysJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addComponent $titleJLabel]]] addGroup [[[$alwaysActionJDialogLayout createSequentialGroup] addGap 79 79 79] addComponent $okJButton]]] addContainerGap 45 [::Short::staticGet_MAX_VALUE]]]
        $alwaysActionJDialogLayout setVerticalGroup [[$alwaysActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[$alwaysActionJDialogLayout createSequentialGroup] addContainerGap] addComponent $titleJLabel] addGap 20 20 20] addGroup [[[$alwaysActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $alwaysJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel2]] addGap 15 15 15] addComponent $okJButton] addContainerGap]]
        my setMinimumSize [::Dimension new 100 0]
        $alwaysActionJButton setText "Edit"
        $alwaysActionJButton addActionListener [::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 new [self]]
        $jLabel1 setText "Always:"
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addComponent $jLabel1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 33 [::Short::staticGet_MAX_VALUE]] addComponent $alwaysActionJButton]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $alwaysActionJButton]]
    }
    

    method okJButtonActionPerformed {evt} {
        my update
        [my getAlwaysActionJDialog] setVisible false
    }
    

    method alwaysActionJButtonActionPerformed {evt} {
        [my getAlwaysActionJDialog] setVisible true
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel} ::AlwaysActionScriptConditionJPanel

namespace eval ::AlwaysActionScriptConditionJPanel {
}

if {[info object isa class ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1]} {
    oo::define ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 {
    method initDefaults_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] okJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1} ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2]} {
    oo::define ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 {
    method initDefaults_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] alwaysActionJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2} ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 {
}


