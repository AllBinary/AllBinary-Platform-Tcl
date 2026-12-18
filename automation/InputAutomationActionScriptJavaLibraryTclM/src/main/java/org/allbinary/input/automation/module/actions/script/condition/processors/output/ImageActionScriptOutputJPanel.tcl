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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel ::AbstractListModel}

if {[info object isa class ::ImageActionScriptOutputJPanel]} {
    oo::define ::ImageActionScriptOutputJPanel superclass ::JPanel
} else {
oo::class create ::ImageActionScriptOutputJPanel {
    superclass ::JPanel
}
}

oo::define ::ImageActionScriptOutputJPanel {
    method initDefaults_ImageActionScriptOutputJPanel {} {
        my variable logUtil commonStrings capturedImageActionScriptOutputInterface capturedImageActionJButton capturedImageActionJDialog displayJCheckBox itemTypesJList jLabel1 jScrollPane1 okJButton saveJCheckBox titleJLabel
        set logUtil {}
        set commonStrings {}
        set capturedImageActionScriptOutputInterface {}
        set capturedImageActionJButton {}
        set capturedImageActionJDialog {}
        set displayJCheckBox {}
        set itemTypesJList {}
        set jLabel1 {}
        set jScrollPane1 {}
        set okJButton {}
        set saveJCheckBox {}
        set titleJLabel {}
    }
    method initFields_ImageActionScriptOutputJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {capturedImageActionScriptOutputInterface} {
        my initDefaults_ImageActionScriptOutputJPanel
        next
        my initFields_ImageActionScriptOutputJPanel
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my initComponents
        my jset capturedImageActionScriptOutputInterface $capturedImageActionScriptOutputInterface
        my set
    }
    
    method set {args} {
        if {[llength $args] == 0} {
        my variable capturedImageActionScriptOutputInterface
        my setImageTypeJlistModel
        set imageTypes [$capturedImageActionScriptOutputInterface getImageTypes]
        set vector [$imageTypes getVector]
        set selectedArray [jarray [$vector size] 0 {INT}]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set imageType [$vector get $index]
            $selectedArray set [jpostincr index 1] [$imageType getIndex]
        }
        [my jget itemTypesJList] setSelectedIndices $selectedArray
        if {[$capturedImageActionScriptOutputInterface isSaved]} {
            [my jget saveJCheckBox] setSelected true
        }
        if {[$capturedImageActionScriptOutputInterface isSaved]} {
            [my jget displayJCheckBox] setSelected true
        }
        $capturedImageActionScriptOutputInterface log
            return
        }
        return [next {*}$args]
    }
    

    method update {} {
        my variable capturedImageActionScriptOutputInterface
        set anyType [[my jget itemTypesJList] getSelectedValues]
        set imageTypes [::ImageTypes::valueOf $anyType]
        $capturedImageActionScriptOutputInterface setImageTypes $imageTypes
        if {[[my jget saveJCheckBox] isSelected]} {
            $capturedImageActionScriptOutputInterface setSaved true
        } else {
            $capturedImageActionScriptOutputInterface setSaved false
        }
        if {[[my jget displayJCheckBox] isSelected]} {
            $capturedImageActionScriptOutputInterface setDisplay true
        } else {
            $capturedImageActionScriptOutputInterface setDisplay false
        }
        $capturedImageActionScriptOutputInterface log
    }
    

    method setImageTypeJlistModel {} {
        set defaultListModel [::DefaultListModel new]
        set vector [::InputImageType::getAllAsVector]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set imageType [$vector get $index]
            $defaultListModel addElement [$imageType getName]
        }
        [my jget itemTypesJList] setModel $defaultListModel
    }
    

    method getCapturedImageActionJDialog {} {
        return [my jget capturedImageActionJDialog]
    }
    

    method setCapturedImageActionJDialog {capturedImageActionJDialog} {
        my jset capturedImageActionJDialog $capturedImageActionJDialog
    }
    

    method initComponents {} {
        my variable capturedImageActionJButton capturedImageActionJDialog displayJCheckBox itemTypesJList jLabel1 jScrollPane1 okJButton saveJCheckBox titleJLabel
        my jset capturedImageActionJDialog [::JDialog new]
        my jset titleJLabel [::JLabel new]
        my jset okJButton [::JButton new]
        my jset saveJCheckBox [::JCheckBox new]
        my jset displayJCheckBox [::JCheckBox new]
        my jset jScrollPane1 [::JScrollPane new]
        my jset itemTypesJList [::JList new]
        my jset capturedImageActionJButton [::JButton new]
        my jset jLabel1 [::JLabel new]
        $capturedImageActionJDialog setMinimumSize [::Dimension new 250 250]
        $titleJLabel setText "Image Output Options"
        $okJButton setText "OK"
        $okJButton addActionListener [::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 new [self]]
        $saveJCheckBox setText "Save To File"
        $saveJCheckBox setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $saveJCheckBox setMargin [::Insets new 0 0 0 0]
        $displayJCheckBox setText "Display"
        $displayJCheckBox setBorder [::BorderFactory::createEmptyBorder 0 0 0 0]
        $displayJCheckBox setMargin [::Insets new 0 0 0 0]
        $displayJCheckBox addActionListener [::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 new [self]]
        $itemTypesJList setModel [::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 new]
        $jScrollPane1 setViewportView $itemTypesJList
        set capturedImageActionJDialogLayout [::GroupLayout new [$capturedImageActionJDialog getContentPane]]
        [$capturedImageActionJDialog getContentPane] setLayout $capturedImageActionJDialogLayout
        $capturedImageActionJDialogLayout setHorizontalGroup [[$capturedImageActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$capturedImageActionJDialogLayout createSequentialGroup] addGroup [[[[$capturedImageActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$capturedImageActionJDialogLayout createSequentialGroup] addGap 61 61 61] addComponent $titleJLabel]] addGroup [[[$capturedImageActionJDialogLayout createSequentialGroup] addContainerGap] addGroup [[[$capturedImageActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$capturedImageActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $displayJCheckBox] addComponent $saveJCheckBox [[::GroupLayout::staticGet_Alignment] jget TRAILING]]] addGroup [[[$capturedImageActionJDialogLayout createSequentialGroup] addGap 84 84 84] addComponent $okJButton]]]] addGroup [[[$capturedImageActionJDialogLayout createSequentialGroup] addContainerGap] addComponent $jScrollPane1 [::GroupLayout::staticGet_DEFAULT_SIZE] 216 [::Short::staticGet_MAX_VALUE]]]] addContainerGap]]
        $capturedImageActionJDialogLayout setVerticalGroup [[$capturedImageActionJDialogLayout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[[$capturedImageActionJDialogLayout createSequentialGroup] addComponent $titleJLabel] addGap 5 5 5] addComponent $jScrollPane1 [::GroupLayout::staticGet_DEFAULT_SIZE] 105 [::Short::staticGet_MAX_VALUE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $saveJCheckBox] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $displayJCheckBox] addGap 9 9 9] addComponent $okJButton] addContainerGap]]
        my setMinimumSize [::Dimension new 100 0]
        $capturedImageActionJButton setText "Edit"
        $capturedImageActionJButton addActionListener [::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 new [self]]
        $jLabel1 setText "Capture Image:"
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addComponent $jLabel1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addComponent $capturedImageActionJButton]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $capturedImageActionJButton]]
    }
    

    method displayJCheckBoxActionPerformed {evt} {
    }
    

    method okJButtonActionPerformed {evt} {
        my update
        [my getCapturedImageActionJDialog] setVisible false
    }
    

    method capturedImageActionJButtonActionPerformed {evt} {
        [my getCapturedImageActionJDialog] setVisible true
    }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel} ::ImageActionScriptOutputJPanel

namespace eval ::ImageActionScriptOutputJPanel {
}

if {[info object isa class ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1]} {
    oo::define ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 superclass ::JObject
} else {
oo::class create ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 {
    superclass ::JObject
}
}

oo::define ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 {
    method initDefaults_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] okJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1} ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 {::ActionListener}

namespace eval ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2]} {
    oo::define ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 {
    method initDefaults_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] displayJCheckBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2} ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3]} {
    oo::define ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 superclass ::AbstractListModel
} else {
oo::class create ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 {
    superclass ::AbstractListModel
}
}

oo::define ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 {
    method initDefaults_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 {} {
        my variable strings
        set strings {}
    }
    method initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {} {
        my initDefaults_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3
            next
            my jset strings [jarrayfrom [list "Item 1" "Item 2" "Item 3" "Item 4" "Item 5"] {}]
        }
        

        method getSize {} {
            return [[my jget strings] length]
        }
        

        method getElementAt {i} {
            return [[my jget strings] get $i]
        }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3} ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3

namespace eval ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4]} {
    oo::define ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 {
    method initDefaults_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] capturedImageActionJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4} ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 {::ActionListener}

namespace eval ::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 {
}


