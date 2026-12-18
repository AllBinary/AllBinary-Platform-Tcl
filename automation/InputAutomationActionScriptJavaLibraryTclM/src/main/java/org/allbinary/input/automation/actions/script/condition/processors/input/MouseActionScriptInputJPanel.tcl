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

if {[info object isa class ::MouseActionScriptInputJPanel]} {
    oo::define ::MouseActionScriptInputJPanel superclass ::JPanel
} else {
oo::class create ::MouseActionScriptInputJPanel {
    superclass ::JPanel
}
}

oo::define ::MouseActionScriptInputJPanel {
    method initDefaults_MouseActionScriptInputJPanel {} {
        my variable logUtil commonStrings mouseActionScriptInputInterface button1JCheckBox button2JCheckBox inputAutomationTypeJComboBox inputTypeJLabel jLabel1 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 mouseActionJButton mouseActionJDialog mouseDelayJTextField mouseXJTextField mouseYJTextField okJButton titleJLabel
        set logUtil {}
        set commonStrings {}
        set mouseActionScriptInputInterface {}
        set button1JCheckBox {}
        set button2JCheckBox {}
        set inputAutomationTypeJComboBox {}
        set inputTypeJLabel {}
        set jLabel1 {}
        set jLabel2 {}
        set jLabel3 {}
        set jLabel4 {}
        set jLabel5 {}
        set jLabel6 {}
        set mouseActionJButton {}
        set mouseActionJDialog {}
        set mouseDelayJTextField {}
        set mouseXJTextField {}
        set mouseYJTextField {}
        set okJButton {}
        set titleJLabel {}
    }
    method initFields_MouseActionScriptInputJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {mouseActionScriptInputInterface} {
        my initDefaults_MouseActionScriptInputJPanel
        next
        my initFields_MouseActionScriptInputJPanel
        [my jget logUtil] putF [string cat [[::CommonLabels::getInstance] jget START] [jstr $mouseActionScriptInputInterface]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my initComponents
        my jset mouseActionScriptInputInterface $mouseActionScriptInputInterface
        set defaultComboBoxModel [::DefaultComboBoxModel new]
        $defaultComboBoxModel addElement [::TempInputRobotNames::staticGet_LOW_NAME]
        $defaultComboBoxModel addElement [::TempInputRobotNames::staticGet_SYS_NAME]
        $defaultComboBoxModel addElement [::InputRobot::staticGet_NAME]
        [my jget inputAutomationTypeJComboBox] setModel $defaultComboBoxModel
        my set
    }
    

    method set {} {
        my variable mouseActionScriptInputInterface button1JCheckBox button2JCheckBox
        set inputTypeComboBoxModel [[my jget inputAutomationTypeJComboBox] getModel]
        $inputTypeComboBoxModel setSelectedItem [[$mouseActionScriptInputInterface getInputRobotInterface] getName]
        if {[expr {[expr {[$mouseActionScriptInputInterface getButtonClicks] & [::InputEvent::staticGet_BUTTON1_MASK]}] != 0}]} {
            $button1JCheckBox setSelected true
        } else {
            $button1JCheckBox setSelected false
        }
        if {[expr {[expr {[$mouseActionScriptInputInterface getButtonClicks] & [::InputEvent::staticGet_BUTTON2_MASK]}] != 0}]} {
            $button2JCheckBox setSelected true
        } else {
            $button2JCheckBox setSelected false
        }
        [my jget mouseDelayJTextField] setText [jstr [$mouseActionScriptInputInterface getTime]]
        [my jget mouseXJTextField] setText [jstr [[$mouseActionScriptInputInterface getPoint] jget x]]
        [my jget mouseYJTextField] setText [jstr [[$mouseActionScriptInputInterface getPoint] jget y]]
        $mouseActionScriptInputInterface log
    }
    

    method updateInputType {} {
        set comboBoxModel [[my jget inputAutomationTypeJComboBox] getModel]
        set selectedItem [$comboBoxModel getSelectedItem]
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $selectedItem]}]} {
            [my jget mouseActionScriptInputInterface] setInputRobotInterface [[::InputRobotFactory::getInstance] get $selectedItem]
        }
    }
    

    method update {} {
        my variable logUtil mouseActionScriptInputInterface
        my updateInputType
        $mouseActionScriptInputInterface setTime [jstr [[my jget mouseDelayJTextField] getText]]
        $logUtil putF [string cat "Button State: " [jstr [$mouseActionScriptInputInterface getButtonClicks]]] [self] "update"
        if {[[my jget button1JCheckBox] isSelected]} {
            if {[expr {[expr {[$mouseActionScriptInputInterface getButtonClicks] & [::InputEvent::staticGet_BUTTON1_MASK]}] == 0}]} {
                $mouseActionScriptInputInterface setButtonClicks [expr {[$mouseActionScriptInputInterface getButtonClicks] | [::InputEvent::staticGet_BUTTON1_MASK]}]
                $logUtil putF [string cat "Button 1 Selected: " [jstr [$mouseActionScriptInputInterface getButtonClicks]]] [self] "update"
            }
        } else {
            if {[expr {[expr {[$mouseActionScriptInputInterface getButtonClicks] & [::InputEvent::staticGet_BUTTON1_MASK]}] != 0}]} {
                $mouseActionScriptInputInterface setButtonClicks [expr {[$mouseActionScriptInputInterface getButtonClicks] ^ [::InputEvent::staticGet_BUTTON1_MASK]}]
                $logUtil putF [string cat "Button 1 Deselected: " [jstr [$mouseActionScriptInputInterface getButtonClicks]]] [self] "update"
            }
        }
        if {[[my jget button2JCheckBox] isSelected]} {
            if {[expr {[expr {[$mouseActionScriptInputInterface getButtonClicks] & [::InputEvent::staticGet_BUTTON2_MASK]}] == 0}]} {
                $mouseActionScriptInputInterface setButtonClicks [expr {[$mouseActionScriptInputInterface getButtonClicks] | [::InputEvent::staticGet_BUTTON2_MASK]}]
                $logUtil putF [string cat "Button 2 Selected: " [jstr [$mouseActionScriptInputInterface getButtonClicks]]] [self] "update"
            }
        } else {
            if {[expr {[expr {[$mouseActionScriptInputInterface getButtonClicks] & [::InputEvent::staticGet_BUTTON2_MASK]}] != 0}]} {
                $mouseActionScriptInputInterface setButtonClicks [expr {[$mouseActionScriptInputInterface getButtonClicks] ^ [::InputEvent::staticGet_BUTTON2_MASK]}]
                $logUtil putF [string cat "Button 2 Deselected: " [jstr [$mouseActionScriptInputInterface getButtonClicks]]] [self] "update"
            }
        }
        set mouseXString [[my jget mouseXJTextField] getText]
        if {[expr {[expr {![[::StringValidationUtil::getInstance] isEmpty $mouseXString]}] && [[::StringValidationUtil::getInstance] isNumber $mouseXString]}]} {
            [$mouseActionScriptInputInterface getPoint] jset x [string trim $mouseXString]
        }
        set mouseYString [[my jget mouseYJTextField] getText]
        if {[expr {[expr {![[::StringValidationUtil::getInstance] isEmpty $mouseYString]}] && [[::StringValidationUtil::getInstance] isNumber $mouseYString]}]} {
            [$mouseActionScriptInputInterface getPoint] jset y [string trim $mouseYString]
        }
        $mouseActionScriptInputInterface log
    }
    

    method getMouseActionJDialog {} {
        return [my jget mouseActionJDialog]
    }
    

    method setMouseActionJDialog {mouseActionJDialog} {
        my jset mouseActionJDialog $mouseActionJDialog
    }
    

    method initComponents {} {
        my variable button1JCheckBox button2JCheckBox inputAutomationTypeJComboBox inputTypeJLabel jLabel1 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 mouseActionJButton mouseActionJDialog mouseDelayJTextField mouseXJTextField mouseYJTextField okJButton titleJLabel
        my jset mouseActionJDialog [::JDialog new]
        my jset titleJLabel [::JLabel new]
        my jset okJButton [::JButton new]
        my jset jLabel2 [::JLabel new]
        my jset jLabel3 [::JLabel new]
        my jset button1JCheckBox [::JCheckBox new]
        my jset button2JCheckBox [::JCheckBox new]
        my jset jLabel4 [::JLabel new]
        my jset mouseXJTextField [::JTextField new]
        my jset jLabel5 [::JLabel new]
        my jset mouseYJTextField [::JTextField new]
        my jset inputTypeJLabel [::JLabel new]
        my jset inputAutomationTypeJComboBox [::JComboBox new]
        my jset jLabel6 [::JLabel new]
        my jset mouseDelayJTextField [::JTextField new]
        my jset mouseActionJButton [::JButton new]
        my jset jLabel1 [::JLabel new]
        $mouseActionJDialog setMinimumSize [::Dimension new 275 185]
        $titleJLabel setText "Mouse Input Options"
        $okJButton setText "OK"
        $okJButton addActionListener [::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 new [self]]
        $jLabel2 setText "Buttons:"
        $jLabel3 setText "Move To:"
        $button1JCheckBox setText [[::CommonPhoneStrings::getInstance] jget ONE]
        $button1JCheckBox setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $button1JCheckBox setMargin [::Insets new 0 0 0 0]
        $button2JCheckBox setText [[::CommonPhoneStrings::getInstance] jget TWO]
        $button2JCheckBox setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $button2JCheckBox setMargin [::Insets new 0 0 0 0]
        $button2JCheckBox addActionListener [::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 new [self]]
        $jLabel4 setText "x:"
        $mouseXJTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $jLabel5 setText "y:"
        $mouseYJTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $inputTypeJLabel setText "Input Type:"
        $jLabel6 setText "Delay:"
        $mouseDelayJTextField setText "100"
        set mouseActionJDialogLayout [::GroupLayout new [$mouseActionJDialog getContentPane]]
        [$mouseActionJDialog getContentPane] setLayout $mouseActionJDialogLayout
        $mouseActionJDialogLayout setHorizontalGroup [[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$mouseActionJDialogLayout createSequentialGroup] addContainerGap] addGroup [[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $inputTypeJLabel] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[$mouseActionJDialogLayout createSequentialGroup] addGroup [[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[$mouseActionJDialogLayout createSequentialGroup] addComponent $jLabel2] addGap 25 25 25]] addGroup [[[$mouseActionJDialogLayout createSequentialGroup] addGroup [[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jLabel3] addComponent $jLabel6]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]]]] addGroup [[[[[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $mouseDelayJTextField [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] 154 [::Short::staticGet_MAX_VALUE]] addGroup [[[$mouseActionJDialogLayout createSequentialGroup] addComponent $titleJLabel] addGap 45 45 45]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[$mouseActionJDialogLayout createSequentialGroup] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $inputAutomationTypeJComboBox 0 154 [::Short::staticGet_MAX_VALUE]]] addGroup [[[[$mouseActionJDialogLayout createSequentialGroup] addComponent $button1JCheckBox] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $button2JCheckBox]] addGroup [[[[[[$mouseActionJDialogLayout createSequentialGroup] addGroup [[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING]] addGroup [[[$mouseActionJDialogLayout createSequentialGroup] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $okJButton]] addGroup [[[[$mouseActionJDialogLayout createSequentialGroup] addComponent $jLabel4] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 5 [::Short::staticGet_MAX_VALUE]] addComponent $mouseXJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 59 [::GroupLayout::staticGet_PREFERRED_SIZE]]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel5] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $mouseYJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 62 [::Short::staticGet_MAX_VALUE]]]]]] addContainerGap]]
        $mouseActionJDialogLayout setVerticalGroup [[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[[[[$mouseActionJDialogLayout createSequentialGroup] addComponent $titleJLabel] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $inputTypeJLabel] addComponent $inputAutomationTypeJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jLabel2 [::GroupLayout::staticGet_PREFERRED_SIZE] 15 [::GroupLayout::staticGet_PREFERRED_SIZE]] addGroup [[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $button1JCheckBox] addComponent $button2JCheckBox]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel6] addComponent $mouseDelayJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[[[$mouseActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel3] addComponent $jLabel4] addComponent $jLabel5] addComponent $mouseYJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $mouseXJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addComponent $okJButton] addContainerGap]]
        my setMinimumSize [::Dimension new 100 0]
        $mouseActionJButton setText "Edit"
        $mouseActionJButton addActionListener [::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 new [self]]
        $jLabel1 setText "Mouse:"
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addComponent $jLabel1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 36 [::Short::staticGet_MAX_VALUE]] addComponent $mouseActionJButton]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $mouseActionJButton]]
    }
    

    method button2JCheckBoxActionPerformed {evt} {
    }
    

    method okJButtonActionPerformed {evt} {
        try {
            my update
            [my getMouseActionJDialog] setVisible false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "okButtonActionPerformed" $e
        }
    }
    

    method mouseActionJButtonActionPerformed {evt} {
        [my getMouseActionJDialog] setVisible true
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel} ::MouseActionScriptInputJPanel

namespace eval ::MouseActionScriptInputJPanel {
}

if {[info object isa class ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1]} {
    oo::define ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 {
    method initDefaults_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] okJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1} ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2]} {
    oo::define ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 {
    method initDefaults_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] button2JCheckBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2} ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3]} {
    oo::define ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 {
    method initDefaults_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] mouseActionJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3} ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 {
}


