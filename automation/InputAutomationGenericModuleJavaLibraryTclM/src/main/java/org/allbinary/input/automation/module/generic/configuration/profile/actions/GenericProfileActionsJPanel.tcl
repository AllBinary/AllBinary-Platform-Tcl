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

if {[info object isa class ::GenericProfileActionsJPanel]} {
    oo::define ::GenericProfileActionsJPanel superclass ::JPanel
} else {
oo::class create ::GenericProfileActionsJPanel {
    superclass ::JPanel
}
}

oo::define ::GenericProfileActionsJPanel {
    method initDefaults_GenericProfileActionsJPanel {} {
        my variable logUtil commonStrings genericProfileActions genericProfileActionJPanel blankGenericProfileActionJPanel deleteActionJButton genericProfileActionsJList genericProfileActionsJPanel genericProfileActionsJScrollPane newActionJButton newProfileActionJDialog newProfileActionJLabel newProfileActionJTextField okNewProfileActionJButton saveJButton
        set logUtil {}
        set commonStrings {}
        set genericProfileActions {}
        set genericProfileActionJPanel {}
        set blankGenericProfileActionJPanel {}
        set deleteActionJButton {}
        set genericProfileActionsJList {}
        set genericProfileActionsJPanel {}
        set genericProfileActionsJScrollPane {}
        set newActionJButton {}
        set newProfileActionJDialog {}
        set newProfileActionJLabel {}
        set newProfileActionJTextField {}
        set okNewProfileActionJButton {}
        set saveJButton {}
    }
    method initFields_GenericProfileActionsJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_GenericProfileActionsJPanel
        next
        my initFields_GenericProfileActionsJPanel
        my initComponents
    }
    

    method initComponents {} {
        my variable blankGenericProfileActionJPanel deleteActionJButton genericProfileActionsJList genericProfileActionsJPanel genericProfileActionsJScrollPane newActionJButton newProfileActionJDialog newProfileActionJLabel newProfileActionJTextField okNewProfileActionJButton saveJButton
        my jset newProfileActionJDialog [::JDialog new]
        my jset newProfileActionJLabel [::JLabel new]
        my jset okNewProfileActionJButton [::JButton new]
        my jset newProfileActionJTextField [::JTextField new]
        my jset genericProfileActionsJPanel [::JPanel new]
        my jset genericProfileActionsJScrollPane [::JScrollPane new]
        my jset genericProfileActionsJList [::JList new]
        my jset newActionJButton [::JButton new]
        my jset deleteActionJButton [::JButton new]
        my jset saveJButton [::JButton new]
        my jset blankGenericProfileActionJPanel [::JPanel new]
        $newProfileActionJDialog setMinimumSize [::Dimension new 250 150]
        $newProfileActionJDialog setResizable false
        $newProfileActionJLabel setText "New Action Name"
        $okNewProfileActionJButton setText "Ok"
        $okNewProfileActionJButton addActionListener [::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 new [self]]
        set newProfileActionJDialogLayout [::GroupLayout new [$newProfileActionJDialog getContentPane]]
        [$newProfileActionJDialog getContentPane] setLayout $newProfileActionJDialogLayout
        $newProfileActionJDialogLayout setHorizontalGroup [[$newProfileActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$newProfileActionJDialogLayout createSequentialGroup] addGroup [[[[$newProfileActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$newProfileActionJDialogLayout createSequentialGroup] addGap 93 93 93] addComponent $okNewProfileActionJButton]] addGroup [[[$newProfileActionJDialogLayout createSequentialGroup] addGap 75 75 75] addComponent $newProfileActionJLabel]] addGroup [[[$newProfileActionJDialogLayout createSequentialGroup] addGap 29 29 29] addComponent $newProfileActionJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 178 [::GroupLayout::staticGet_PREFERRED_SIZE]]]] addContainerGap 34 [::Short::staticGet_MAX_VALUE]]]
        $newProfileActionJDialogLayout setVerticalGroup [[$newProfileActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[[[[[[$newProfileActionJDialogLayout createSequentialGroup] addContainerGap] addComponent $newProfileActionJLabel] addGap 21 21 21] addComponent $newProfileActionJTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] 20 [::Short::staticGet_MAX_VALUE]] addComponent $okNewProfileActionJButton] addContainerGap]]
        $genericProfileActionsJPanel setPreferredSize [::Dimension new 10000 10000]
        $genericProfileActionsJList addListSelectionListener [::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 new [self]]
        $genericProfileActionsJScrollPane setViewportView $genericProfileActionsJList
        $newActionJButton setText "New"
        $newActionJButton addActionListener [::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 new [self]]
        $deleteActionJButton setText "Delete"
        $deleteActionJButton addActionListener [::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 new [self]]
        $saveJButton setText "Save"
        $saveJButton addActionListener [::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 new [self]]
        $blankGenericProfileActionJPanel setMinimumSize [::Dimension new 500 300]
        set blankGenericProfileActionJPanelLayout [::GroupLayout new $blankGenericProfileActionJPanel]
        $blankGenericProfileActionJPanel setLayout $blankGenericProfileActionJPanelLayout
        $blankGenericProfileActionJPanelLayout setHorizontalGroup [[$blankGenericProfileActionJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 500 [::Short::staticGet_MAX_VALUE]]
        $blankGenericProfileActionJPanelLayout setVerticalGroup [[$blankGenericProfileActionJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 296 [::Short::staticGet_MAX_VALUE]]
        set genericProfileActionsJPanelLayout [::GroupLayout new $genericProfileActionsJPanel]
        $genericProfileActionsJPanel setLayout $genericProfileActionsJPanelLayout
        $genericProfileActionsJPanelLayout setHorizontalGroup [[[$genericProfileActionsJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$genericProfileActionsJPanelLayout createSequentialGroup] addComponent $genericProfileActionsJScrollPane [::GroupLayout::staticGet_PREFERRED_SIZE] 95 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $blankGenericProfileActionJPanel [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]] addGroup [[[[[[[$genericProfileActionsJPanelLayout createSequentialGroup] addComponent $newActionJButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $deleteActionJButton] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $saveJButton] addContainerGap]]
        $genericProfileActionsJPanelLayout setVerticalGroup [[$genericProfileActionsJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[$genericProfileActionsJPanelLayout createSequentialGroup] addGroup [[[[$genericProfileActionsJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $newActionJButton] addComponent $deleteActionJButton] addComponent $saveJButton]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$genericProfileActionsJPanelLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING] false] addComponent $blankGenericProfileActionJPanel 0 296 [::Short::staticGet_MAX_VALUE]] addComponent $genericProfileActionsJScrollPane [::GroupLayout::staticGet_DEFAULT_SIZE] 296 [::Short::staticGet_MAX_VALUE]]] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createSequentialGroup] addComponent $genericProfileActionsJPanel [::GroupLayout::staticGet_PREFERRED_SIZE] 596 [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $genericProfileActionsJPanel [::GroupLayout::staticGet_PREFERRED_SIZE] 336 [::GroupLayout::staticGet_PREFERRED_SIZE]]
    }
    

    method setModel {} {
        set defaultListModelHelper [[my getGenericProfileActions] getDefaultListModelHelper]
        if {[expr {[[$defaultListModelHelper getListModel] getSize] > 0}]} {
            [my jget genericProfileActionsJList] setModel [$defaultListModelHelper getListModel]
        }
    }
    

    method saveJButtonActionPerformed {evt} {
        try {
            [my getGenericProfileActions] save
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "saveJButtonActionPerformed" $e
        }
    }
    
    method updateProfileActionUI {args} {
        if {[llength $args] == 1} {
            lassign $args profileActionNameString
        my variable blankGenericProfileActionJPanel
        $blankGenericProfileActionJPanel removeAll
        if {[expr {$profileActionNameString ne {}}]} {
            set genericProfileAction [[my getGenericProfileActions] getAction $profileActionNameString]
            my setGenericProfileActionJPanel [::GenericProfileActionJPanel new]
            [my getGenericProfileActionJPanel] setGenericProfileAction $genericProfileAction
            [my getGenericProfileActionJPanel] updateProfileActionUI
            set layout [$blankGenericProfileActionJPanel getLayout]
            $layout setHorizontalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 395 [::Short::staticGet_MAX_VALUE]] addComponent [my getGenericProfileActionJPanel] [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]
            $layout setVerticalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 256 [::Short::staticGet_MAX_VALUE]] addComponent [my getGenericProfileActionJPanel] [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]
            [my jget logUtil] putF "Setting Configuration Profile Actions JPanel" [self] "genericProfileActionsJListValueChanged"
        }
            return
        }
        return [next {*}$args]
    }
    

    method genericProfileActionsJListValueChanged {evt} {
        try {
            set profileActionNameString [[my jget genericProfileActionsJList] getSelectedValue]
            my updateProfileActionUI $profileActionNameString
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "genericProfileActionsJListValueChanged" $e
        }
    }
    

    method okNewProfileActionJButtonActionPerformed {evt} {
        try {
            set newActionName [[my jget newProfileActionJTextField] getText]
            [my getGenericProfileActions] add $newActionName
            my setModel
            [my jget genericProfileActionsJList] setSelectedValue $newActionName true
            [my jget newProfileActionJDialog] setVisible false
            my updateProfileActionUI $newActionName
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "okNewProfileActionJButtonActionPerformed" $e
        }
    }
    

    method deleteActionJButtonActionPerformed {evt} {
        try {
            set anyType [[my jget genericProfileActionsJList] getSelectedValues]
            for {set index 0} {[expr {$index < [$anyType length]}]} {jpostincr index 1} {
                set nextSelectedValueString [$anyType get $index]
                [my getGenericProfileActions] remove $nextSelectedValueString
            }
            my selectFirstElement
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "deleteActionJButtonActionPerformed" $e
        }
    }
    

    method selectFirstElement {} {
        my variable blankGenericProfileActionJPanel genericProfileActionsJList
        my setModel
        if {[expr {[[$genericProfileActionsJList getModel] getSize] > 0}]} {
            $genericProfileActionsJList setSelectedValue [[$genericProfileActionsJList getModel] getElementAt 0] true
            my updateProfileActionUI [[$genericProfileActionsJList getModel] getElementAt 0]
        } else {
            $blankGenericProfileActionJPanel removeAll
            $blankGenericProfileActionJPanel repaint
        }
    }
    

    method getGenericProfileActionJPanel {} {
        return [my jget genericProfileActionJPanel]
    }
    

    method setGenericProfileActionJPanel {genericProfileActionJPanel} {
        my jset genericProfileActionJPanel $genericProfileActionJPanel
    }
    

    method getGenericProfileActions {} {
        return [my jget genericProfileActions]
    }
    

    method setGenericProfileActions {genericProfileActions} {
        my jset genericProfileActions $genericProfileActions
    }
    

    method newActionJButtonActionPerformed {evt} {
        [my jget newProfileActionJDialog] setVisible true
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel} ::GenericProfileActionsJPanel

namespace eval ::GenericProfileActionsJPanel {
}

if {[info object isa class ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1]} {
    oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 {
    method initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] okNewProfileActionJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1} ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2]} {
    oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 {
    method initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method valueChanged {evt} {
            [my jget jouter] genericProfileActionsJListValueChanged $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2} ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 {::ListSelectionListener}

namespace eval ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3]} {
    oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 {
    method initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] newActionJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3} ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4]} {
    oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 {
    method initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] deleteActionJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4} ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 {::ActionListener}

namespace eval ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_4 {
}

if {[info object isa class ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5]} {
    oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 superclass ::JObject
} else {
oo::class create ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 {
    superclass ::JObject
}
}

oo::define ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 {
    method initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] saveJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5} ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 {::ActionListener}

namespace eval ::GenericProfileActionsJPanel_GenericProfileActionsJPanel_Anon_initComponents_5 {
}


