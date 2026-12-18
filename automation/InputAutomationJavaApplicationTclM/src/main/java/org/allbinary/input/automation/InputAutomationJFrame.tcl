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
# package org.allbinary.input.automation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JFrame ::FocusAdapter ::ARunnable}

if {[info object isa class ::InputAutomationJFrame]} {
    oo::define ::InputAutomationJFrame superclass ::JFrame
} else {
oo::class create ::InputAutomationJFrame {
    superclass ::JFrame
}
}

oo::define ::InputAutomationJFrame {
    method initDefaults_InputAutomationJFrame {} {
        my variable logUtil commonStrings inputAutomationModuleConfigurations inputAutomationModuleFactory inputAutomationModuleInterface runnableInterface thread helpSet uri aboutJMenuItem automationModuleConfigurationJPanel gameRobotJTabbedPane helpJMenuItem inputAutomationModuleJList inputAutomationModuleJPanel jScrollPane1 mainJMenuBar modulesJMenuItem noModuleSelectedJDialog noModuleSelectedJLabel optionsJMenu processingJMenu startJMenuItem stopJMenuItem stopOnFocusJCheckBoxMenuItem subscriptionJMenuItem toolsJMenu updatesJMenuItem
        set logUtil {}
        set commonStrings {}
        set inputAutomationModuleConfigurations {}
        set inputAutomationModuleFactory {}
        set inputAutomationModuleInterface {}
        set runnableInterface {}
        set thread {}
        set helpSet {}
        set uri {}
        set aboutJMenuItem {}
        set automationModuleConfigurationJPanel {}
        set gameRobotJTabbedPane {}
        set helpJMenuItem {}
        set inputAutomationModuleJList {}
        set inputAutomationModuleJPanel {}
        set jScrollPane1 {}
        set mainJMenuBar {}
        set modulesJMenuItem {}
        set noModuleSelectedJDialog {}
        set noModuleSelectedJLabel {}
        set optionsJMenu {}
        set processingJMenu {}
        set startJMenuItem {}
        set stopJMenuItem {}
        set stopOnFocusJCheckBoxMenuItem {}
        set subscriptionJMenuItem {}
        set toolsJMenu {}
        set updatesJMenuItem {}
    }
    method initFields_InputAutomationJFrame {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset inputAutomationModuleConfigurations [::InputAutomationModuleConfigurations new]
        
        
        
        
        
        my jset uri [::URI new "http://geocities.com/allbinary/"]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_InputAutomationJFrame
        next
        my initFields_InputAutomationJFrame
        my initComponents
        set url [[jclassname [self]] getResource "/help/Help.hs"]
        [my jget logUtil] putF [string cat "URL: " [jstr $url]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my jset helpSet [[::JavaHelpUtil::getInstance] getHelpSet $url]
        set url [[jclassname [self]] getResource "/resources/allbinaryicon8bit.jpg"]
        set imageIcon [::ImageIcon new $url]
        my setIconImage [$imageIcon getImage]
        my init
    }
    

    method helpSetAdded {helpSetEvent} {
        [my jget helpSet] add [$helpSetEvent getHelpSet]
    }
    

    method helpSetRemoved {helpSetEvent} {
        [my jget helpSet] remove [$helpSetEvent getHelpSet]
    }
    
    method init {args} {
        if {[llength $args] == 0} {
        my variable inputAutomationModuleConfigurations inputAutomationModuleFactory gameRobotJTabbedPane
        set inputAutomationConfigurationFactory [::InputAutomationConfigurationFactory::getInstance]
        $inputAutomationConfigurationFactory init [::InputAutomationClientInformationFactory::getInstance]
        set inputAutomationModuleConfigurationList [[$inputAutomationConfigurationFactory jget inputAutomationConfiguration] getInputAutomationModuleConfigurationList]
        if {[expr {$inputAutomationModuleConfigurationList eq {}}]} {
        } else {
            my jset inputAutomationModuleConfigurations [::InputAutomationModuleConfigurations new $inputAutomationModuleConfigurationList]
        }
        my jset inputAutomationModuleFactory [::InputAutomationModuleFactoryFactory new $inputAutomationModuleConfigurations [self]]
        [::JListSwingWorker new [my jget inputAutomationModuleJList] [$inputAutomationModuleFactory getListModel]] execute
        $gameRobotJTabbedPane setEnabledAt 1 false
        $gameRobotJTabbedPane setSelectedIndex 0
            return
        }
        return [next {*}$args]
    }
    

    method initComponents {} {
        my variable aboutJMenuItem automationModuleConfigurationJPanel gameRobotJTabbedPane helpJMenuItem inputAutomationModuleJList inputAutomationModuleJPanel jScrollPane1 mainJMenuBar modulesJMenuItem noModuleSelectedJDialog noModuleSelectedJLabel optionsJMenu processingJMenu startJMenuItem stopJMenuItem stopOnFocusJCheckBoxMenuItem subscriptionJMenuItem toolsJMenu updatesJMenuItem
        my jset noModuleSelectedJDialog [::JDialog new]
        my jset noModuleSelectedJLabel [::JLabel new]
        my jset gameRobotJTabbedPane [::JTabbedPane new]
        my jset inputAutomationModuleJPanel [::JPanel new]
        my jset jScrollPane1 [::JScrollPane new]
        my jset inputAutomationModuleJList [::JList new]
        my jset automationModuleConfigurationJPanel [::JPanel new]
        my jset mainJMenuBar [::JMenuBar new]
        my jset processingJMenu [::JMenu new]
        my jset startJMenuItem [::JMenuItem new]
        my jset stopJMenuItem [::JMenuItem new]
        my jset optionsJMenu [::JMenu new]
        my jset stopOnFocusJCheckBoxMenuItem [::JCheckBoxMenuItem new]
        my jset toolsJMenu [::JMenu new]
        my jset helpJMenuItem [::JMenuItem new]
        my jset updatesJMenuItem [::JMenuItem new]
        my jset subscriptionJMenuItem [::JMenuItem new]
        my jset modulesJMenuItem [::JMenuItem new]
        my jset aboutJMenuItem [::JMenuItem new]
        $noModuleSelectedJDialog setMinimumSize [::Dimension new 200 100]
        $noModuleSelectedJLabel setText "Please Select A Module"
        set noModuleSelectedJDialogLayout [::GroupLayout new [$noModuleSelectedJDialog getContentPane]]
        [$noModuleSelectedJDialog getContentPane] setLayout $noModuleSelectedJDialogLayout
        $noModuleSelectedJDialogLayout setHorizontalGroup [[$noModuleSelectedJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$noModuleSelectedJDialogLayout createSequentialGroup] addContainerGap] addComponent $noModuleSelectedJLabel] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        $noModuleSelectedJDialogLayout setVerticalGroup [[$noModuleSelectedJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $noModuleSelectedJLabel [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] 48 [::Short::staticGet_MAX_VALUE]]
        my setDefaultCloseOperation [::WindowConstants::staticGet_EXIT_ON_CLOSE]
        my setMinimumSize [::Dimension new 325 215]
        my setResizable false
        my addWindowFocusListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 new [self]]
        my addFocusListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 new [self]]
        $gameRobotJTabbedPane setMinimumSize [::Dimension new 320 200]
        $inputAutomationModuleJList setMinimumSize [::Dimension new 200 0]
        $inputAutomationModuleJList addListSelectionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 new [self]]
        $jScrollPane1 setViewportView $inputAutomationModuleJList
        set inputAutomationModuleJPanelLayout [::GroupLayout new $inputAutomationModuleJPanel]
        $inputAutomationModuleJPanel setLayout $inputAutomationModuleJPanelLayout
        $inputAutomationModuleJPanelLayout setHorizontalGroup [[$inputAutomationModuleJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$inputAutomationModuleJPanelLayout createSequentialGroup] addComponent $jScrollPane1 [::GroupLayout::staticGet_PREFERRED_SIZE] 199 [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap 367 [::Short::staticGet_MAX_VALUE]]]
        $inputAutomationModuleJPanelLayout setVerticalGroup [[$inputAutomationModuleJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$inputAutomationModuleJPanelLayout createSequentialGroup] addComponent $jScrollPane1 [::GroupLayout::staticGet_PREFERRED_SIZE] 330 [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        $gameRobotJTabbedPane addTab "Modules" $inputAutomationModuleJPanel
        set automationModuleConfigurationJPanelLayout [::GroupLayout new $automationModuleConfigurationJPanel]
        $automationModuleConfigurationJPanel setLayout $automationModuleConfigurationJPanelLayout
        $automationModuleConfigurationJPanelLayout setHorizontalGroup [[$automationModuleConfigurationJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 566 [::Short::staticGet_MAX_VALUE]]
        $automationModuleConfigurationJPanelLayout setVerticalGroup [[$automationModuleConfigurationJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 334 [::Short::staticGet_MAX_VALUE]]
        $gameRobotJTabbedPane addTab "Configuration" $automationModuleConfigurationJPanel
        $processingJMenu setText "Processing"
        $processingJMenu setToolTipText "Set module processing state"
        $startJMenuItem setText [[my jget commonStrings] jget START]
        $startJMenuItem addActionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 new [self]]
        $processingJMenu add $startJMenuItem
        $stopJMenuItem setText "Stop"
        $stopJMenuItem addActionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 new [self]]
        $processingJMenu add $stopJMenuItem
        $mainJMenuBar add $processingJMenu
        $optionsJMenu setText "Options"
        $optionsJMenu addActionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 new [self]]
        $stopOnFocusJCheckBoxMenuItem setSelected true
        $stopOnFocusJCheckBoxMenuItem setEnabled false
        $stopOnFocusJCheckBoxMenuItem setLabel "Stop Module On Focus"
        $stopOnFocusJCheckBoxMenuItem addActionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 new [self]]
        $optionsJMenu add $stopOnFocusJCheckBoxMenuItem
        $mainJMenuBar add $optionsJMenu
        $toolsJMenu setText "Help"
        $helpJMenuItem setText "Help"
        $helpJMenuItem addActionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 new [self]]
        $toolsJMenu add $helpJMenuItem
        $updatesJMenuItem setText "Updates"
        $updatesJMenuItem addActionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 new [self]]
        $toolsJMenu add $updatesJMenuItem
        $subscriptionJMenuItem setText "Subscription"
        $subscriptionJMenuItem addActionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 new [self]]
        $toolsJMenu add $subscriptionJMenuItem
        $modulesJMenuItem setText "Module Manager"
        $modulesJMenuItem addActionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 new [self]]
        $toolsJMenu add $modulesJMenuItem
        $aboutJMenuItem setText "About"
        $aboutJMenuItem addActionListener [::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 new [self]]
        $toolsJMenu add $aboutJMenuItem
        $mainJMenuBar add $toolsJMenu
        my setJMenuBar $mainJMenuBar
        set layout [::GroupLayout new [my getContentPane]]
        [my getContentPane] setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $gameRobotJTabbedPane [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] 571 [::Short::staticGet_MAX_VALUE]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $gameRobotJTabbedPane [[::GroupLayout::staticGet_Alignment] jget TRAILING] [::GroupLayout::staticGet_DEFAULT_SIZE] 359 [::Short::staticGet_MAX_VALUE]]
        my pack
    }
    

    method subscriptionJMenuItemActionPerformed {evt} {
        try {
            [::Desktop::getDesktop] browse [my jget uri]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "subscriptionJMenuItemActionPerformed" $e
        }
    }
    

    method updatesJMenuItemActionPerformed {evt} {
        try {
            [::Desktop::getDesktop] browse [my jget uri]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "updatesJMenuItemActionPerformed" $e
        }
    }
    

    method aboutJMenuItemActionPerformed {evt} {
        set textJDialog [::BasicTextJDialog new "Copyright (c) 2002-2007 AllBinary"]
        $textJDialog setVisible true
        $textJDialog setLocationRelativeTo [self]
    }
    

    method modulesJMenuItemActionPerformed {evt} {
        try {
            [::DesktopBundle new] start
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "modulesJMenuItemActionPerformed" $e
        }
    }
    

    method helpJMenuItemActionPerformed {evt} {
        [::JavaHelpUtil::getInstance] show [my jget helpSet]
    }
    

    method stopOnFocusJCheckBoxMenuItemActionPerformed {evt} {
    }
    

    method optionsJMenuActionPerformed {evt} {
    }
    

    method formWindowLostFocus {evt} {
        [my jget logUtil] putF "Nothing" [self] "focusLost"
    }
    

    method formWindowGainedFocus {evt} {
        my variable runnableInterface
        if {[[my jget stopOnFocusJCheckBoxMenuItem] isSelected]} {
            [my jget logUtil] putF "Stopping" [self] "focusGained"
            if {[expr {$runnableInterface ne {}}]} {
                $runnableInterface setRunning false
            }
        }
    }
    

    method formFocusLost {evt} {
    }
    

    method formFocusGained {evt} {
    }
    

    method inputAutomationModuleJListValueChanged {evt} {
        my variable logUtil inputAutomationModuleInterface gameRobotJTabbedPane
        try {
            set gameAutomationRobotModuleNameString [[my jget inputAutomationModuleJList] getSelectedValue]
            if {[expr {$gameAutomationRobotModuleNameString ne {}}]} {
                my jset inputAutomationModuleInterface [[my jget inputAutomationModuleFactory] getInstance $gameAutomationRobotModuleNameString]
                [my getAutomationModuleConfigurationJPanel] removeAll
                set layout [[my getAutomationModuleConfigurationJPanel] getLayout]
                $layout setHorizontalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 395 [::Short::staticGet_MAX_VALUE]] addComponent [$inputAutomationModuleInterface getConfigurationJPanel] [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]
                $layout setVerticalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 256 [::Short::staticGet_MAX_VALUE]] addComponent [$inputAutomationModuleInterface getConfigurationJPanel] [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]
                $gameRobotJTabbedPane setEnabledAt 1 true
                $logUtil putF [string cat [string cat "Setting Module: " $gameAutomationRobotModuleNameString] " and Configuration JPanel"] [self] "gameAutomationRobotModuleJListValueChanged"
            } else {
                $logUtil putF "Module name was null" [self] "gameAutomationRobotModuleJListValueChanged"
                $gameRobotJTabbedPane setEnabledAt 1 false
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "gameAutomationRobotModuleJListValueChanged" $e
        }
    }
    

    method stopJMenuItemActionPerformed {evt} {
        my variable runnableInterface noModuleSelectedJDialog
        if {[expr {$runnableInterface ne {}}]} {
            $runnableInterface setRunning false
        } else {
            $noModuleSelectedJDialog setVisible true
            $noModuleSelectedJDialog setLocationRelativeTo [self]
        }
    }
    

    method startJMenuItemActionPerformed {evt} {
        my variable logUtil inputAutomationModuleInterface runnableInterface thread noModuleSelectedJDialog
        try {
            $logUtil putF "Starting" [self] "startJMenuItemActionPerformed"
            if {[expr {$inputAutomationModuleInterface ne {}}]} {
                my jset runnableInterface [$inputAutomationModuleInterface getInstance]
                if {[expr {$runnableInterface ne {}}]} {
                    my jset thread [::Thread new $runnableInterface]
                    $thread setPriority [jint [expr {[::Thread::staticGet_MIN_PRIORITY] + 1}]]
                    $thread start
                } else {
                    $logUtil putF "Runnnable was null" [self] "startJMenuItemActionPerformed"
                    $noModuleSelectedJDialog setVisible true
                    $noModuleSelectedJDialog setLocationRelativeTo [self]
                }
            } else {
                $logUtil putF "InputAutomationModuleInterface was null" [self] "startJMenuItemActionPerformed"
                $noModuleSelectedJDialog setVisible true
                $noModuleSelectedJDialog setLocationRelativeTo [self]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "startJMenuItemActionPerformed" $e
        }
    }
    
    
    
    
    

    method getAutomationModuleConfigurationJPanel {} {
        return [my jget automationModuleConfigurationJPanel]
    }
    

    method setAutomationModuleConfigurationJPanel {automationModuleConfigurationJPanel} {
        my jset automationModuleConfigurationJPanel $automationModuleConfigurationJPanel
    }
    
    method onAdd {args} {
        if {[llength $args] == 1 && [joverload $args {InputAutomationRobotChangeEvent}]} {
            lassign $args inputAutomationRobotChangeEvent
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "onAdd"
            [::InputRobotFactory::getInstance] add [[$inputAutomationRobotChangeEvent getInputAutomationRobotInterfaceWrapper] getInputRobotInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "onAdd" $e
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {InputAutomationConfigurationModuleChangeEvent}]} {
            lassign $args inputAutomationConfigurationChangeEvent
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "onAdd"
            [my jget inputAutomationModuleConfigurations] add [$inputAutomationConfigurationChangeEvent getInputAutomationModuleConfiguration]
            my init
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "onAdd" $e
        }
            return
        }
        return [next {*}$args]
    }
    
    method onRemove {args} {
        if {[llength $args] == 1 && [joverload $args {InputAutomationRobotChangeEvent}]} {
            lassign $args inputAutomationRobotChangeEvent
        my variable logUtil commonStrings
        try {
            $logUtil putF [$commonStrings jget START] [self] "onRemove"
            [::InputRobotFactory::getInstance] add [[$inputAutomationRobotChangeEvent getInputAutomationRobotInterfaceWrapper] getInputRobotInterface]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] "onRemove" $e
        }
            return
        }
        if {[llength $args] == 1 && [joverload $args {InputAutomationConfigurationModuleChangeEvent}]} {
            lassign $args inputAutomationConfigurationChangeEvent
        try {
            [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "onRemove"
            set inputAutomationConfiguration [[::InputAutomationConfigurationFactory::getInstance] jget inputAutomationConfiguration]
            set inputAutomationModuleConfigurationList [$inputAutomationConfiguration getInputAutomationModuleConfigurationList]
            if {[expr {$inputAutomationModuleConfigurationList eq {}}]} {
                set logUtil [::LogUtil::getInstance]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil putF [string cat "inputAutomationModuleConfigurationList: " [jstr $inputAutomationModuleConfigurationList]] [self] [$commonStrings jget INIT]
                ::error [jexception Exception {}]
            }
            set inputAutomationModuleConfigurations [::InputAutomationModuleConfigurations new [$inputAutomationConfiguration getInputAutomationModuleConfigurationList]]
            $inputAutomationModuleConfigurations remove [$inputAutomationConfigurationChangeEvent getInputAutomationModuleConfiguration]
            my init
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "onRemove" $e
        }
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame} ::InputAutomationJFrame {::InputAutomationConfigurationModuleChangeListener ::InputAutomationRobotChangeListener ::HelpSetListener}

namespace eval ::InputAutomationJFrame {
    variable INPUTAUTOMATION_JFRAMEValue {}
    variable INPUTAUTOMATION_JFRAMESet 0
    proc staticGet_INPUTAUTOMATION_JFRAME {} {
        variable INPUTAUTOMATION_JFRAMEValue
        variable INPUTAUTOMATION_JFRAMESet
        if {!$INPUTAUTOMATION_JFRAMESet} {
            set INPUTAUTOMATION_JFRAMESet 1
            set INPUTAUTOMATION_JFRAMEValue {}
        }
        return $INPUTAUTOMATION_JFRAMEValue
    }
    proc staticSet_INPUTAUTOMATION_JFRAME {value} {
        variable INPUTAUTOMATION_JFRAMEValue
        variable INPUTAUTOMATION_JFRAMESet
        set INPUTAUTOMATION_JFRAMESet 1
        set INPUTAUTOMATION_JFRAMEValue $value
    }
    proc getInstance {} {
        return [::InputAutomationJFrame::staticGet_INPUTAUTOMATION_JFRAME]
    }
    proc destroy {} {
        [::InputAutomationJFrame::staticGet_INPUTAUTOMATION_JFRAME] setVisible false
    }
    proc create {inputAutomationBundleActivatorListenerInterface} {
        ::LogConfigTypeFactory::getInstance
        set appUrlGlobals [::AppUrlGlobals new]
        $appUrlGlobals setWebappPath "G:/mnt/bc/mydev/work_automation/automation/run/"
        ::URLGLOBALS::init $appUrlGlobals
        ::WebappClassLoaderInfo::setLoader [::ClassLoader::getSystemClassLoader]
        ::EventQueue::invokeLater [::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 new $inputAutomationBundleActivatorListenerInterface]
    }
    proc main {args} {
        ::InputAutomationJFrame::create {}
    }
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method windowGainedFocus {evt} {
            [my jget jouter] formWindowGainedFocus $evt
        }
        

        method windowLostFocus {evt} {
            [my jget jouter] formWindowLostFocus $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 {::WindowFocusListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 superclass ::FocusAdapter
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 {
    superclass ::FocusAdapter
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2
            next
            my jset jouter $jouter
        }
        

        method focusGained {evt} {
            [my jget jouter] formFocusGained $evt
        }
        

        method focusLost {evt} {
            [my jget jouter] formFocusLost $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method valueChanged {evt} {
            [my jget jouter] inputAutomationModuleJListValueChanged $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 {::ListSelectionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] startJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 {::ActionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] stopJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 {::ActionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] optionsJMenuActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 {::ActionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] stopOnFocusJCheckBoxMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 {::ActionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] helpJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 {::ActionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] updatesJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 {::ActionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] subscriptionJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 {::ActionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] modulesJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 {::ActionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 superclass ::JObject
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 {
    superclass ::JObject
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] aboutJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12} ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 {::ActionListener}

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 {
}

if {[info object isa class ::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1]} {
    oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 superclass ::ARunnable
} else {
oo::class create ::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 {
    superclass ::ARunnable
}
}

oo::define ::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 {
    method initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 {} {
        my variable inputAutomationBundleActivatorListenerInterface
        set inputAutomationBundleActivatorListenerInterface {}
    }
    method initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 {} {
            
        return
    }
        
    constructor {inputAutomationBundleActivatorListenerInterface} {
        my initDefaults_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1
            next
            my jset inputAutomationBundleActivatorListenerInterface $inputAutomationBundleActivatorListenerInterface
        }
        

        method run {} {
        my variable inputAutomationBundleActivatorListenerInterface
            set logUtil [::LogUtil::getInstance]
            set commonStrings [::CommonStrings::getInstance]
            try {
                $logUtil putF "Running" [self] [$commonStrings jget RUN]
                ::InputAutomationJFrame::staticSet_INPUTAUTOMATION_JFRAME [::InputAutomationJFrame new]
                [::InputRobotFactory::getInstance] addListener [::InputAutomationJFrame::getInstance]
                if {[expr {$inputAutomationBundleActivatorListenerInterface ne {}}]} {
                    $inputAutomationBundleActivatorListenerInterface registerAsService
                    $inputAutomationBundleActivatorListenerInterface useServices
                }
                [::InputAutomationJFrame::staticGet_INPUTAUTOMATION_JFRAME] setVisible true
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.input.automation.InputAutomationJFrame_InputAutomationJFrame_Anon_create_1} ::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1

namespace eval ::InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 {
}


