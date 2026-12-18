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
# package org.allbinary.input.automation.module.generic.configuration
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel}

if {[info object isa class ::GenericModuleConfigurationJPanel]} {
    oo::define ::GenericModuleConfigurationJPanel superclass ::JPanel
} else {
oo::class create ::GenericModuleConfigurationJPanel {
    superclass ::JPanel
}
}

oo::define ::GenericModuleConfigurationJPanel {
    method initDefaults_GenericModuleConfigurationJPanel {} {
        my variable logUtil stringUtil commonStrings genericProfiles selectedGenericProfile blankGenericProfileActionsJPanel buttonGroup2 captureComparisonJCheckBox captureMotionAnalysisJCheckBox deleteProfileJButton genericJTabbedPane genericProfilesJList genericProfilesJPanel genericProfilesJScrollPane jLabel1 jLabel2 jLabel3 jPanel1 newProfileJButton newProfileJDialog newProfileNameJLabel newProfileNameJTextField okNewProfileJButton savedCaptureJRadioButton screenCaptureJRadioButton
        set logUtil {}
        set stringUtil {}
        set commonStrings {}
        set genericProfiles {}
        set selectedGenericProfile {}
        set blankGenericProfileActionsJPanel {}
        set buttonGroup2 {}
        set captureComparisonJCheckBox {}
        set captureMotionAnalysisJCheckBox {}
        set deleteProfileJButton {}
        set genericJTabbedPane {}
        set genericProfilesJList {}
        set genericProfilesJPanel {}
        set genericProfilesJScrollPane {}
        set jLabel1 {}
        set jLabel2 {}
        set jLabel3 {}
        set jPanel1 {}
        set newProfileJButton {}
        set newProfileJDialog {}
        set newProfileNameJLabel {}
        set newProfileNameJTextField {}
        set okNewProfileJButton {}
        set savedCaptureJRadioButton {}
        set screenCaptureJRadioButton {}
    }
    method initFields_GenericModuleConfigurationJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset stringUtil [::StringUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_GenericModuleConfigurationJPanel
        next
        my initFields_GenericModuleConfigurationJPanel
        my initComponents
        my setGenericProfiles [::GenericProfiles new [::GenericProfiles::staticGet_DEFAULT_FILE]]
        my selectFirstElement
    }
    

    method initComponents {} {
        my variable blankGenericProfileActionsJPanel captureComparisonJCheckBox captureMotionAnalysisJCheckBox deleteProfileJButton genericJTabbedPane genericProfilesJList genericProfilesJPanel genericProfilesJScrollPane jLabel1 jLabel2 jLabel3 jPanel1 newProfileJButton newProfileJDialog newProfileNameJLabel newProfileNameJTextField okNewProfileJButton savedCaptureJRadioButton screenCaptureJRadioButton
        my jset newProfileJDialog [::JDialog new]
        my jset okNewProfileJButton [::JButton new]
        my jset newProfileNameJLabel [::JLabel new]
        my jset newProfileNameJTextField [::JTextField new]
        my jset buttonGroup2 [::ButtonGroup new]
        my jset genericJTabbedPane [::JTabbedPane new]
        my jset genericProfilesJPanel [::JPanel new]
        my jset genericProfilesJScrollPane [::JScrollPane new]
        my jset genericProfilesJList [::JList new]
        my jset newProfileJButton [::JButton new]
        my jset deleteProfileJButton [::JButton new]
        my jset jPanel1 [::JPanel new]
        my jset screenCaptureJRadioButton [::JRadioButton new]
        my jset jLabel1 [::JLabel new]
        my jset jLabel2 [::JLabel new]
        my jset savedCaptureJRadioButton [::JRadioButton new]
        my jset captureMotionAnalysisJCheckBox [::JCheckBox new]
        my jset captureComparisonJCheckBox [::JCheckBox new]
        my jset jLabel3 [::JLabel new]
        my jset blankGenericProfileActionsJPanel [::JPanel new]
        $newProfileJDialog setMinimumSize [::Dimension new 250 150]
        $newProfileJDialog setResizable false
        $okNewProfileJButton setText "Ok"
        $okNewProfileJButton addActionListener [::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 new [self]]
        $newProfileNameJLabel setText "New Profile Name"
        set newProfileJDialogLayout [::GroupLayout new [$newProfileJDialog getContentPane]]
        [$newProfileJDialog getContentPane] setLayout $newProfileJDialogLayout
        $newProfileJDialogLayout setHorizontalGroup [[$newProfileJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$newProfileJDialogLayout createSequentialGroup] addGroup [[[[$newProfileJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$newProfileJDialogLayout createSequentialGroup] addGap 80 80 80] addComponent $newProfileNameJLabel]] addGroup [[[$newProfileJDialogLayout createSequentialGroup] addGap 30 30 30] addComponent $newProfileNameJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 180 [::GroupLayout::staticGet_PREFERRED_SIZE]]] addGroup [[[$newProfileJDialogLayout createSequentialGroup] addGap 100 100 100] addComponent $okNewProfileJButton]]] addContainerGap 35 [::Short::staticGet_MAX_VALUE]]]
        $newProfileJDialogLayout setVerticalGroup [[$newProfileJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[$newProfileJDialogLayout createSequentialGroup] addGap 10 10 10] addComponent $newProfileNameJLabel] addGap 16 16 16] addComponent $newProfileNameJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addGap 20 20 20] addComponent $okNewProfileJButton]]
        my setLayout [::GridLayout new 1 0]
        my setMinimumSize [::Dimension new 400 300]
        my setPreferredSize [::Dimension new 700 700]
        $genericJTabbedPane setToolTipText [[my jget stringUtil] jget EMPTY_STRING]
        $genericJTabbedPane setMinimumSize [::Dimension new 800 600]
        $genericProfilesJPanel setMinimumSize [::Dimension new 400 300]
        $genericProfilesJPanel setPreferredSize [::Dimension new 0 0]
        $genericProfilesJList addListSelectionListener [::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 new [self]]
        $genericProfilesJScrollPane setViewportView $genericProfilesJList
        $newProfileJButton setText "New"
        $newProfileJButton setToolTipText "Creates a new profile"
        $newProfileJButton addActionListener [::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 new [self]]
        $deleteProfileJButton setText "Delete"
        $deleteProfileJButton setToolTipText "Deletes the selected profile"
        $deleteProfileJButton addActionListener [::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 new [self]]
        $jPanel1 setPreferredSize [::Dimension new 1000 100]
        $screenCaptureJRadioButton setText "Screen Captures"
        $screenCaptureJRadioButton setToolTipText "Records the screen into memory for logical processing"
        $screenCaptureJRadioButton setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $screenCaptureJRadioButton setMargin [::Insets new 0 0 0 0]
        $screenCaptureJRadioButton addActionListener [::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 new [self]]
        $jLabel1 setText "Profile Options"
        $jLabel2 setText "Process From:"
        $savedCaptureJRadioButton setText "Saved Images"
        $savedCaptureJRadioButton setToolTipText "Loads images from files for logical processing.  Usually for debugging your profile actions"
        $savedCaptureJRadioButton setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $savedCaptureJRadioButton setMargin [::Insets new 0 0 0 0]
        $savedCaptureJRadioButton addActionListener [::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 new [self]]
        $captureMotionAnalysisJCheckBox setText "Motion Analysis"
        $captureMotionAnalysisJCheckBox setToolTipText "Uses image comparison and contraints to locate moving objects"
        $captureMotionAnalysisJCheckBox setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $captureMotionAnalysisJCheckBox setMargin [::Insets new 0 0 0 0]
        $captureMotionAnalysisJCheckBox addActionListener [::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 new [self]]
        $captureComparisonJCheckBox setText "Comparison"
        $captureComparisonJCheckBox setToolTipText "Compares the last two input images for multi image logic"
        $captureComparisonJCheckBox setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $captureComparisonJCheckBox setMargin [::Insets new 0 0 0 0]
        $captureComparisonJCheckBox addActionListener [::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 new [self]]
        $jLabel3 setText "Image Processing:"
        $jLabel3 setToolTipText "Turns on/off various extended image processing"
        set jPanel1Layout [::GroupLayout new $jPanel1]
        $jPanel1 setLayout $jPanel1Layout
        $jPanel1Layout setHorizontalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$jPanel1Layout createSequentialGroup] addGroup [[[[[[[[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $screenCaptureJRadioButton] addComponent $jLabel1] addComponent $jLabel2] addComponent $savedCaptureJRadioButton] addComponent $captureMotionAnalysisJCheckBox] addComponent $captureComparisonJCheckBox] addComponent $jLabel3]] addContainerGap 22 [::Short::staticGet_MAX_VALUE]]]
        $jPanel1Layout setVerticalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[[[[[[$jPanel1Layout createSequentialGroup] addComponent $jLabel1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel2] addGap 7 7 7] addComponent $screenCaptureJRadioButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $savedCaptureJRadioButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel3] addGap 7 7 7] addComponent $captureComparisonJCheckBox] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $captureMotionAnalysisJCheckBox] addContainerGap 106 [::Short::staticGet_MAX_VALUE]]]
        set genericProfilesJPanelLayout [::GroupLayout new $genericProfilesJPanel]
        $genericProfilesJPanel setLayout $genericProfilesJPanelLayout
        $genericProfilesJPanelLayout setHorizontalGroup [[$genericProfilesJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$genericProfilesJPanelLayout createSequentialGroup] addGroup [[[$genericProfilesJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$genericProfilesJPanelLayout createSequentialGroup] addComponent $newProfileJButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $deleteProfileJButton]] addGroup [[[[$genericProfilesJPanelLayout createSequentialGroup] addComponent $genericProfilesJScrollPane [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] 119 [::Short::staticGet_MAX_VALUE]]]] addContainerGap]]
        $genericProfilesJPanelLayout setVerticalGroup [[$genericProfilesJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$genericProfilesJPanelLayout createSequentialGroup] addGroup [[[$genericProfilesJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $newProfileJButton] addComponent $deleteProfileJButton]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$genericProfilesJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] 246 [::Short::staticGet_MAX_VALUE]] addComponent $genericProfilesJScrollPane [::GroupLayout::staticGet_DEFAULT_SIZE] 246 [::Short::staticGet_MAX_VALUE]]]]
        $genericJTabbedPane addTab "Profiles" $genericProfilesJPanel
        set blankGenericProfileActionsJPanelLayout [::GroupLayout new $blankGenericProfileActionsJPanel]
        $blankGenericProfileActionsJPanel setLayout $blankGenericProfileActionsJPanelLayout
        $blankGenericProfileActionsJPanelLayout setHorizontalGroup [[$blankGenericProfileActionsJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 395 [::Short::staticGet_MAX_VALUE]]
        $blankGenericProfileActionsJPanelLayout setVerticalGroup [[$blankGenericProfileActionsJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 275 [::Short::staticGet_MAX_VALUE]]
        $genericJTabbedPane addTab "Actions" $blankGenericProfileActionsJPanel
        my add $genericJTabbedPane
    }
    

    method savedCaptureJRadioButtonActionPerformed {evt} {
        my variable logUtil
        try {
            if {[[my jget savedCaptureJRadioButton] isSelected]} {
                $logUtil putF "Selected" [self] "savedCaptureJRadioButtonActionPerformed"
                [my getSelectedGenericProfile] add [::GenericProfileDataWorkerType::staticGet_SAVED_CAPTURE]
                [my getSelectedGenericProfile] remove [::GenericProfileDataWorkerType::staticGet_SCREEN_CAPTURE]
                [my jget screenCaptureJRadioButton] setSelected false
                [my getGenericProfiles] save
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "savedCaptureJRadioButtonActionPerformed" $e
        }
    }
    

    method screenCaptureJRadioButtonActionPerformed {evt} {
        my variable logUtil
        try {
            if {[[my jget screenCaptureJRadioButton] isSelected]} {
                $logUtil putF "Selected" [self] "screenCaptureJRadioButtonActionPerformed"
                [my getSelectedGenericProfile] add [::GenericProfileDataWorkerType::staticGet_SCREEN_CAPTURE]
                [my getSelectedGenericProfile] remove [::GenericProfileDataWorkerType::staticGet_SAVED_CAPTURE]
                [my jget savedCaptureJRadioButton] setSelected false
                [my getGenericProfiles] save
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "screenCaptureJRadioButtonActionPerformed" $e
        }
    }
    

    method captureMotionAnalysisJCheckBoxActionPerformed {evt} {
        try {
            if {[[my jget captureMotionAnalysisJCheckBox] isSelected]} {
                [my getSelectedGenericProfile] add [::GenericProfileDataWorkerType::staticGet_MOTION]
            } else {
                [my getSelectedGenericProfile] remove [::GenericProfileDataWorkerType::staticGet_MOTION]
            }
            [my getGenericProfiles] save
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "captureComparisonJCheckBoxActionPerformed" $e
        }
    }
    

    method captureComparisonJCheckBoxActionPerformed {evt} {
        try {
            if {[[my jget captureComparisonJCheckBox] isSelected]} {
                [my getSelectedGenericProfile] add [::GenericProfileDataWorkerType::staticGet_COMPARISON]
            } else {
                [my getSelectedGenericProfile] remove [::GenericProfileDataWorkerType::staticGet_COMPARISON]
            }
            [my getGenericProfiles] save
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "captureComparisonJCheckBoxActionPerformed" $e
        }
    }
    

    method updateProfileUI {profileNameString} {
        my variable logUtil
        [my getBlankGenericProfileActionsJPanel] removeAll
        if {[expr {$profileNameString ne {}}]} {
            set genericProfileActionsJPanel [::GenericProfileActionsJPanel new]
            my setSelectedGenericProfile [[my getGenericProfiles] get $profileNameString]
            [my getSelectedGenericProfile] setGenericProfileActions [::GenericProfileActions new $genericProfileActionsJPanel $profileNameString]
            $genericProfileActionsJPanel setGenericProfileActions [[my getSelectedGenericProfile] getGenericProfileActions]
            $genericProfileActionsJPanel selectFirstElement
            set layout [[my getBlankGenericProfileActionsJPanel] getLayout]
            $layout setHorizontalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 395 [::Short::staticGet_MAX_VALUE]] addComponent $genericProfileActionsJPanel [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]
            $layout setVerticalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 256 [::Short::staticGet_MAX_VALUE]] addComponent $genericProfileActionsJPanel [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]
            my updateProfileOptions
            $logUtil putF "Setting Configuration Profile JPanel" [self] "updateProfileUI"
        } else {
            $logUtil putF "Null Configuration Profile" [self] "updateProfileUI"
        }
    }
    

    method selectFirstElement {} {
        my variable genericProfilesJList
        $genericProfilesJList setModel [[[my getGenericProfiles] getDefaultListModelHelper] getListModel]
        if {[expr {[[$genericProfilesJList getModel] getSize] > 0}]} {
            $genericProfilesJList setSelectedValue [[$genericProfilesJList getModel] getElementAt 0] true
            my updateProfileUI [[$genericProfilesJList getModel] getElementAt 0]
        }
    }
    

    method updateProfileOptions {} {
        my variable logUtil commonStrings captureComparisonJCheckBox captureMotionAnalysisJCheckBox savedCaptureJRadioButton screenCaptureJRadioButton
        $logUtil putF [$commonStrings jget START] [self] "updateProfileOptions"
        set genericProfile [my getSelectedGenericProfile]
        set vector [$genericProfile getGenericProfileDataWorkerTypeVector]
        $screenCaptureJRadioButton setSelected false
        $savedCaptureJRadioButton setSelected false
        $captureComparisonJCheckBox setSelected false
        $captureMotionAnalysisJCheckBox setSelected false
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set genericProfileDataWorkerType [$vector get $index]
            $logUtil putF [string cat [string cat [$genericProfile getName] " has GenericProfileDataWorkerType: "] [jstr $genericProfileDataWorkerType]] [self] "updateProfileOptions"
            if {[expr {$genericProfileDataWorkerType eq [::GenericProfileDataWorkerType::staticGet_SCREEN_CAPTURE]}]} {
                $logUtil putF "Screen Capture Selected" [self] "updateProfileOptions"
                $screenCaptureJRadioButton setSelected true
            } elseif {[expr {$genericProfileDataWorkerType eq [::GenericProfileDataWorkerType::staticGet_SAVED_CAPTURE]}]} {
                $logUtil putF "Saved Capture Selected" [self] "updateProfileOptions"
                $savedCaptureJRadioButton setSelected true
            } elseif {[expr {$genericProfileDataWorkerType eq [::GenericProfileDataWorkerType::staticGet_COMPARISON]}]} {
                $logUtil putF "Checking Comparison Box" [self] "updateProfileOptions"
                $captureComparisonJCheckBox setSelected true
            } elseif {[expr {$genericProfileDataWorkerType eq [::GenericProfileDataWorkerType::staticGet_MOTION]}]} {
                $logUtil putF "Checking Motion Box" [self] "updateProfileOptions"
                $captureMotionAnalysisJCheckBox setSelected true
            }
        }
        if {[expr {[expr {![$screenCaptureJRadioButton isSelected]}] && [expr {![$savedCaptureJRadioButton isSelected]}]}]} {
            $screenCaptureJRadioButton setSelected true
            [my getSelectedGenericProfile] add [::GenericProfileDataWorkerType::staticGet_SCREEN_CAPTURE]
        }
        $logUtil putF [$commonStrings jget END] [self] "updateProfileOptions"
    }
    

    method getBlankGenericProfileActionsJPanel {} {
        return [my jget blankGenericProfileActionsJPanel]
    }
    

    method setBlankGenericProfileActionsJPanel {blankGenericProfileActionsJPanel} {
        my jset blankGenericProfileActionsJPanel $blankGenericProfileActionsJPanel
    }
    

    method getGenericProfiles {} {
        return [my jget genericProfiles]
    }
    

    method setGenericProfiles {genericProfiles} {
        my jset genericProfiles $genericProfiles
    }
    

    method getSelectedGenericProfile {} {
        return [my jget selectedGenericProfile]
    }
    

    method setSelectedGenericProfile {selectedGenericProfile} {
        my jset selectedGenericProfile $selectedGenericProfile
    }
    

    method genericProfilesJListValueChanged {evt} {
        try {
            set profileNameString [[my jget genericProfilesJList] getSelectedValue]
            my updateProfileUI $profileNameString
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "genericProfilesJListValueChanged" $e
        }
    }
    

    method deleteProfileJButtonActionPerformed {evt} {
        try {
            set anyType [[my jget genericProfilesJList] getSelectedValues]
            for {set index 0} {[expr {$index < [$anyType length]}]} {jpostincr index 1} {
                set nextSelectedValueString [$anyType get $index]
                [my getGenericProfiles] remove $nextSelectedValueString
            }
            my selectFirstElement
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "deleteProfileJButtonActionPerformed" $e
        }
    }
    

    method okNewProfileJButtonActionPerformed {evt} {
        my variable genericProfilesJList
        try {
            set newProfileName [[my jget newProfileNameJTextField] getText]
            [my getGenericProfiles] add $newProfileName
            $genericProfilesJList setModel [[[my getGenericProfiles] getDefaultListModelHelper] getListModel]
            $genericProfilesJList setSelectedValue $newProfileName true
            [my jget newProfileJDialog] setVisible false
            my updateProfileUI $newProfileName
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "okNewProfileJButtonActionPerformed" $e
        }
    }
    

    method newProfileJButtonActionPerformed {evt} {
        [my jget newProfileJDialog] setVisible true
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel} ::GenericModuleConfigurationJPanel {::GenericModuleConfigurationInterface}

namespace eval ::GenericModuleConfigurationJPanel {
}

if {[info object isa class ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1]} {
    oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 {
    method initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] okNewProfileJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1} ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2]} {
    oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 {
    method initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method valueChanged {evt} {
            [my jget jouter] genericProfilesJListValueChanged $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2} ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 {::ListSelectionListener}

namespace eval ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3]} {
    oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 {
    method initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] newProfileJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3} ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4]} {
    oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 {
    method initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] deleteProfileJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4} ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 {::ActionListener}

namespace eval ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_4 {
}

if {[info object isa class ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5]} {
    oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 superclass ::JObject
} else {
oo::class create ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 {
    superclass ::JObject
}
}

oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 {
    method initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] screenCaptureJRadioButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5} ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 {::ActionListener}

namespace eval ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_5 {
}

if {[info object isa class ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6]} {
    oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 superclass ::JObject
} else {
oo::class create ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 {
    superclass ::JObject
}
}

oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 {
    method initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] savedCaptureJRadioButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6} ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 {::ActionListener}

namespace eval ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_6 {
}

if {[info object isa class ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7]} {
    oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 superclass ::JObject
} else {
oo::class create ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 {
    superclass ::JObject
}
}

oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 {
    method initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] captureMotionAnalysisJCheckBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7} ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 {::ActionListener}

namespace eval ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_7 {
}

if {[info object isa class ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8]} {
    oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 superclass ::JObject
} else {
oo::class create ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 {
    superclass ::JObject
}
}

oo::define ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 {
    method initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] captureComparisonJCheckBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8} ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 {::ActionListener}

namespace eval ::GenericModuleConfigurationJPanel_GenericModuleConfigurationJPanel_Anon_initComponents_8 {
}


