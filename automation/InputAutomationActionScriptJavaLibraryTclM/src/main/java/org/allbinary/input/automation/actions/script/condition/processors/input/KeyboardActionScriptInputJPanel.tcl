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

if {[info object isa class ::KeyboardActionScriptInputJPanel]} {
    oo::define ::KeyboardActionScriptInputJPanel superclass ::JPanel
} else {
oo::class create ::KeyboardActionScriptInputJPanel {
    superclass ::JPanel
}
}

oo::define ::KeyboardActionScriptInputJPanel {
    method initDefaults_KeyboardActionScriptInputJPanel {} {
        my variable logUtil commonStrings keyActionScriptInputInterface addKeyJLabel delayBetweenJLabel delayJTextField holdTimeJLabel inputAutomationTypeJComboBox inputTypeJLabel jLabel1 jPanel1 keyActionJButton keyActionJDialog keyIntegerJComboBox keyNameJComboBox normalJRadioButton okJButton pressJRadioButton releaseJRadioButton sequenceJRadioButton simultaneousJRadioButton testJLabel textJTextField timeJTextField titleJLabel
        set logUtil {}
        set commonStrings {}
        set keyActionScriptInputInterface {}
        set addKeyJLabel {}
        set delayBetweenJLabel {}
        set delayJTextField {}
        set holdTimeJLabel {}
        set inputAutomationTypeJComboBox {}
        set inputTypeJLabel {}
        set jLabel1 {}
        set jPanel1 {}
        set keyActionJButton {}
        set keyActionJDialog {}
        set keyIntegerJComboBox {}
        set keyNameJComboBox {}
        set normalJRadioButton {}
        set okJButton {}
        set pressJRadioButton {}
        set releaseJRadioButton {}
        set sequenceJRadioButton {}
        set simultaneousJRadioButton {}
        set testJLabel {}
        set textJTextField {}
        set timeJTextField {}
        set titleJLabel {}
    }
    method initFields_KeyboardActionScriptInputJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {keyActionScriptInputInterface} {
        my initDefaults_KeyboardActionScriptInputJPanel
        next
        my initFields_KeyboardActionScriptInputJPanel
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my initComponents
        my jset keyActionScriptInputInterface $keyActionScriptInputInterface
        set defaultComboBoxModel [::DefaultComboBoxModel new]
        $defaultComboBoxModel addElement [::TempInputRobotNames::staticGet_DX_NAME]
        $defaultComboBoxModel addElement [::InputRobot::staticGet_NAME]
        [my jget inputAutomationTypeJComboBox] setModel $defaultComboBoxModel
        [my jget keyNameJComboBox] setModel [::KeyNameDefaultComboBoxModelFactory::getInstance]
        [my jget keyIntegerJComboBox] setModel [::KeyCharDefaultComboBoxModelFactory::getInstance]
        if {[[my jget keyActionScriptInputInterface] isNormal]} {
            [my jget normalJRadioButton] setSelected true
            [my jget pressJRadioButton] setSelected false
            [my jget releaseJRadioButton] setSelected false
        } elseif {[[my jget keyActionScriptInputInterface] isPress]} {
            [my jget normalJRadioButton] setSelected false
            [my jget pressJRadioButton] setSelected true
            [my jget releaseJRadioButton] setSelected false
        } elseif {[[my jget keyActionScriptInputInterface] isRelease]} {
            [my jget normalJRadioButton] setSelected false
            [my jget pressJRadioButton] setSelected false
            [my jget releaseJRadioButton] setSelected true
        }
        my set
    }
    

    method set {} {
        my variable keyActionScriptInputInterface
        set inputTypeComboBoxModel [[my jget inputAutomationTypeJComboBox] getModel]
        $inputTypeComboBoxModel setSelectedItem [[$keyActionScriptInputInterface getInputRobotInterface] getName]
        [my jget textJTextField] setText [$keyActionScriptInputInterface getText]
        [my jget delayJTextField] setText [jstr [$keyActionScriptInputInterface getDelayBetweenKeys]]
        [my jget timeJTextField] setText [jstr [$keyActionScriptInputInterface getTime]]
        $keyActionScriptInputInterface log
    }
    

    method updateInputType {} {
        set comboBoxModel [[my jget inputAutomationTypeJComboBox] getModel]
        set selectedItem [$comboBoxModel getSelectedItem]
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $selectedItem]}]} {
            [my jget keyActionScriptInputInterface] setInputRobotInterface [[::InputRobotFactory::getInstance] get $selectedItem]
        }
    }
    

    method getSelectedKey {} {
        set comboBoxModel [[my jget keyNameJComboBox] getModel]
        set selectedItem [$comboBoxModel getSelectedItem]
        if {[expr {![[::StringValidationUtil::getInstance] isEmpty $selectedItem]}]} {
            return [[::KeySingletonFactory::getHashtable] get $selectedItem]
        }
        return {}
    }
    

    method updateKeys {} {
        set text [[my jget textJTextField] getText]
        [my jget keyActionScriptInputInterface] setText $text
    }
    

    method update {} {
        my variable keyActionScriptInputInterface
        my updateInputType
        my updateKeys
        $keyActionScriptInputInterface setTime [junbox [jstr [[my jget timeJTextField] getText]] intValue]
        $keyActionScriptInputInterface log
    }
    

    method getKeyActionJDialog {} {
        return [my jget keyActionJDialog]
    }
    

    method setKeyActionJDialog {keyActionJDialog} {
        my jset keyActionJDialog $keyActionJDialog
    }
    

    method initComponents {} {
        my variable addKeyJLabel delayBetweenJLabel delayJTextField holdTimeJLabel inputAutomationTypeJComboBox inputTypeJLabel jLabel1 jPanel1 keyActionJButton keyActionJDialog keyIntegerJComboBox keyNameJComboBox normalJRadioButton okJButton pressJRadioButton releaseJRadioButton sequenceJRadioButton simultaneousJRadioButton testJLabel textJTextField timeJTextField titleJLabel
        my jset keyActionJDialog [::JDialog new]
        my jset titleJLabel [::JLabel new]
        my jset addKeyJLabel [::JLabel new]
        my jset keyNameJComboBox [::JComboBox new]
        my jset timeJTextField [::JTextField new]
        my jset holdTimeJLabel [::JLabel new]
        my jset inputAutomationTypeJComboBox [::JComboBox new]
        my jset inputTypeJLabel [::JLabel new]
        my jset delayJTextField [::JTextField new]
        my jset delayBetweenJLabel [::JLabel new]
        my jset testJLabel [::JLabel new]
        my jset textJTextField [::JTextField new]
        my jset pressJRadioButton [::JRadioButton new]
        my jset releaseJRadioButton [::JRadioButton new]
        my jset normalJRadioButton [::JRadioButton new]
        my jset simultaneousJRadioButton [::JRadioButton new]
        my jset sequenceJRadioButton [::JRadioButton new]
        my jset jPanel1 [::JPanel new]
        my jset okJButton [::JButton new]
        my jset keyIntegerJComboBox [::JComboBox new]
        my jset keyActionJButton [::JButton new]
        my jset jLabel1 [::JLabel new]
        $keyActionJDialog setMinimumSize [::Dimension new 255 280]
        $titleJLabel setHorizontalAlignment [::SwingConstants::staticGet_CENTER]
        $titleJLabel setText "Keyboard Input Options"
        $addKeyJLabel setText "Add Key:"
        $keyNameJComboBox addActionListener [::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 new [self]]
        $timeJTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $holdTimeJLabel setText "Hold Time (ms):"
        $inputTypeJLabel setText "Input Type:"
        $delayJTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $delayBetweenJLabel setText "Delay Between Keys (ms):"
        $testJLabel setText "Text:"
        $textJTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $pressJRadioButton setText "Press"
        $pressJRadioButton setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $pressJRadioButton setMargin [::Insets new 0 0 0 0]
        $pressJRadioButton addActionListener [::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 new [self]]
        $releaseJRadioButton setText "Release"
        $releaseJRadioButton setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $releaseJRadioButton setMargin [::Insets new 0 0 0 0]
        $releaseJRadioButton addActionListener [::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 new [self]]
        $normalJRadioButton setSelected true
        $normalJRadioButton setText "Normal"
        $normalJRadioButton setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $normalJRadioButton setMargin [::Insets new 0 0 0 0]
        $normalJRadioButton addActionListener [::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 new [self]]
        $simultaneousJRadioButton setSelected true
        $simultaneousJRadioButton setText "Simultaneous"
        $simultaneousJRadioButton setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $simultaneousJRadioButton setMargin [::Insets new 0 0 0 0]
        $simultaneousJRadioButton addActionListener [::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 new [self]]
        $sequenceJRadioButton setText "Sequence"
        $sequenceJRadioButton setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $sequenceJRadioButton setMargin [::Insets new 0 0 0 0]
        $sequenceJRadioButton addActionListener [::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 new [self]]
        $okJButton setText "OK"
        $okJButton setHorizontalTextPosition [::SwingConstants::staticGet_CENTER]
        $okJButton addActionListener [::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 new [self]]
        $jPanel1 add $okJButton
        $keyIntegerJComboBox addActionListener [::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 new [self]]
        set keyActionJDialogLayout [::GroupLayout new [$keyActionJDialog getContentPane]]
        [$keyActionJDialog getContentPane] setLayout $keyActionJDialogLayout
        $keyActionJDialogLayout setHorizontalGroup [[[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$keyActionJDialogLayout createSequentialGroup] addContainerGap] addGroup [[[[[[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$keyActionJDialogLayout createSequentialGroup] addGroup [[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] false] addComponent $addKeyJLabel [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addComponent $inputTypeJLabel [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING]] addComponent $inputAutomationTypeJComboBox 0 148 [::Short::staticGet_MAX_VALUE]] addComponent $textJTextField [[::GroupLayout::staticGet_Alignment] jget LEADING] [::GroupLayout::staticGet_DEFAULT_SIZE] 148 [::Short::staticGet_MAX_VALUE]] addGroup [[[[$keyActionJDialogLayout createSequentialGroup] addComponent $keyNameJComboBox 0 101 [::Short::staticGet_MAX_VALUE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $keyIntegerJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] 41 [::GroupLayout::staticGet_PREFERRED_SIZE]]]]] addComponent $testJLabel [::GroupLayout::staticGet_PREFERRED_SIZE] 60 [::GroupLayout::staticGet_PREFERRED_SIZE]] addGroup [[[[[[[$keyActionJDialogLayout createSequentialGroup] addComponent $normalJRadioButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $pressJRadioButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $releaseJRadioButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 48 [::GroupLayout::staticGet_PREFERRED_SIZE]]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[[$keyActionJDialogLayout createSequentialGroup] addComponent $holdTimeJLabel] addGap 22 22 22] addComponent $timeJTextField [::GroupLayout::staticGet_DEFAULT_SIZE] 113 [::Short::staticGet_MAX_VALUE]]] addGroup [[[[$keyActionJDialogLayout createSequentialGroup] addComponent $delayBetweenJLabel] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 15 [::Short::staticGet_MAX_VALUE]] addComponent $delayJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 68 [::GroupLayout::staticGet_PREFERRED_SIZE]]] addGroup [[[[$keyActionJDialogLayout createSequentialGroup] addComponent $simultaneousJRadioButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $sequenceJRadioButton]]] addContainerGap]] addComponent $titleJLabel [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] 229 [::Short::staticGet_MAX_VALUE]] addComponent $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] 229 [::Short::staticGet_MAX_VALUE]]
        $keyActionJDialogLayout setVerticalGroup [[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[[[[[[[[[[$keyActionJDialogLayout createSequentialGroup] addComponent $titleJLabel] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $inputTypeJLabel] addComponent $inputAutomationTypeJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $addKeyJLabel] addComponent $keyIntegerJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $keyNameJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $testJLabel] addComponent $textJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $pressJRadioButton] addComponent $normalJRadioButton] addComponent $releaseJRadioButton]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $holdTimeJLabel] addComponent $timeJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $delayBetweenJLabel] addComponent $delayJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$keyActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $simultaneousJRadioButton] addComponent $sequenceJRadioButton]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jPanel1 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap]]
        my setMinimumSize [::Dimension new 100 0]
        $keyActionJButton setText "Edit"
        $keyActionJButton addActionListener [::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 new [self]]
        $jLabel1 setText "Key:"
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addComponent $jLabel1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 49 [::Short::staticGet_MAX_VALUE]] addComponent $keyActionJButton]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $keyActionJButton]]
    }
    

    method prependText {integer} {
        my variable textJTextField
        if {[expr {$integer ne {}}]} {
            set newKey [string cat [string cat "&#" [jstr $integer]] ";"]
            $textJTextField setText [string cat $newKey [$textJTextField getText]]
        }
    }
    

    method keyIntegerJComboBoxActionPerformed {evt} {
        my variable keyIntegerJComboBox
        $keyIntegerJComboBox getSelectedIndex
        [my jget keyNameJComboBox] setSelectedIndex [$keyIntegerJComboBox getSelectedIndex]
    }
    

    method sequenceJRadioButtonActionPerformed {evt} {
        if {[[my jget sequenceJRadioButton] isSelected]} {
            [my jget delayJTextField] setText [[::CommonPhoneStrings::getInstance] jget ONE]
            [my jget simultaneousJRadioButton] setSelected false
        }
    }
    

    method simultaneousJRadioButtonActionPerformed {evt} {
        if {[[my jget simultaneousJRadioButton] isSelected]} {
            [my jget delayJTextField] setText [[::CommonPhoneStrings::getInstance] jget ZERO]
            [my jget sequenceJRadioButton] setSelected false
        }
    }
    

    method keyNameJComboBoxActionPerformed {evt} {
        set integer [my getSelectedKey]
        my prependText $integer
        [my jget keyIntegerJComboBox] setSelectedIndex [[my jget keyNameJComboBox] getSelectedIndex]
    }
    

    method okJButtonActionPerformed {evt} {
        try {
            my update
            [my getKeyActionJDialog] setVisible false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "okButtonActionPerformed" $e
        }
    }
    

    method keyActionJButtonActionPerformed {evt} {
        [my getKeyActionJDialog] setVisible true
    }
    

    method normalJRadioButtonActionPerformed {evt} {
        if {[[my jget normalJRadioButton] isSelected]} {
            [my jget keyActionScriptInputInterface] setNormal
            [my jget pressJRadioButton] setSelected false
            [my jget releaseJRadioButton] setSelected false
        }
    }
    

    method releaseJRadioButtonActionPerformed {evt} {
        my variable keyActionScriptInputInterface
        if {[[my jget releaseJRadioButton] isSelected]} {
            $keyActionScriptInputInterface setRelease true
            $keyActionScriptInputInterface setPress false
            [my jget pressJRadioButton] setSelected false
            [my jget normalJRadioButton] setSelected false
        }
    }
    

    method pressJRadioButtonActionPerformed {evt} {
        my variable keyActionScriptInputInterface
        if {[[my jget pressJRadioButton] isSelected]} {
            $keyActionScriptInputInterface setPress true
            $keyActionScriptInputInterface setRelease false
            [my jget releaseJRadioButton] setSelected false
            [my jget normalJRadioButton] setSelected false
        }
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel} ::KeyboardActionScriptInputJPanel

namespace eval ::KeyboardActionScriptInputJPanel {
}

if {[info object isa class ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1]} {
    oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 {
    method initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] keyNameJComboBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1} ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2]} {
    oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 {
    method initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] pressJRadioButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2} ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3]} {
    oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 {
    method initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] releaseJRadioButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3} ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4]} {
    oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 {
    method initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] normalJRadioButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4} ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 {::ActionListener}

namespace eval ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 {
}

if {[info object isa class ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5]} {
    oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 {
    method initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] simultaneousJRadioButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5} ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 {::ActionListener}

namespace eval ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 {
}

if {[info object isa class ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6]} {
    oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 {
    method initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] sequenceJRadioButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6} ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 {::ActionListener}

namespace eval ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 {
}

if {[info object isa class ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7]} {
    oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 {
    method initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] okJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7} ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 {::ActionListener}

namespace eval ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 {
}

if {[info object isa class ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8]} {
    oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 {
    method initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] keyIntegerJComboBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8} ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 {::ActionListener}

namespace eval ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 {
}

if {[info object isa class ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9]} {
    oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 superclass ::JObject
} else {
oo::class create ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 {
    superclass ::JObject
}
}

oo::define ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 {
    method initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] keyActionJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9} ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 {::ActionListener}

namespace eval ::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 {
}


