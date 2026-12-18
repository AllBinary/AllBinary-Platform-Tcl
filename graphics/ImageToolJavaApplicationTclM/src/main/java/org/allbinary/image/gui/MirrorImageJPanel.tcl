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
# package org.allbinary.image.gui
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JPanel ::Thread ::JPanel}

if {[info object isa class ::MirrorImageJPanel]} {
    oo::define ::MirrorImageJPanel superclass ::JPanel
} else {
oo::class create ::MirrorImageJPanel {
    superclass ::JPanel
}
}

oo::define ::MirrorImageJPanel {
    method initDefaults_MirrorImageJPanel {} {
        my variable logUtil commonStrings imageStrings imageProcessorInput result buttonGroup generateJButton horizontalJCheckBox jLabel2 jLayeredPane1 jPanel1 jPanel2 jPanel3 renameJRadioButton verticleJCheckBox writeOverOriginalJRadioButton
        set logUtil {}
        set commonStrings {}
        set imageStrings {}
        set imageProcessorInput {}
        set result {}
        set buttonGroup {}
        set generateJButton {}
        set horizontalJCheckBox {}
        set jLabel2 {}
        set jLayeredPane1 {}
        set jPanel1 {}
        set jPanel2 {}
        set jPanel3 {}
        set renameJRadioButton {}
        set verticleJCheckBox {}
        set writeOverOriginalJRadioButton {}
    }
    method initFields_MirrorImageJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset imageStrings [::ImageStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {imageProcessorInput} {
        my initDefaults_MirrorImageJPanel
        next
        my initFields_MirrorImageJPanel
        [my jget logUtil] putF "Starting" [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my initComponents
        my jset imageProcessorInput $imageProcessorInput
    }
    

    method process {} {
        [::MirrorImageJPanel_MirrorImageJPanel_Anon_process_1 new [self]] start
    }
    

    method initComponents {} {
        my variable generateJButton horizontalJCheckBox jLabel2 jPanel1 jPanel2 jPanel3 renameJRadioButton verticleJCheckBox writeOverOriginalJRadioButton
        my jset jLayeredPane1 [::JLayeredPane new]
        my jset buttonGroup [::ButtonGroup new]
        my jset jPanel1 [::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1 new [self]]
        my jset jPanel2 [::JPanel new]
        my jset horizontalJCheckBox [::JCheckBox new]
        my jset verticleJCheckBox [::JCheckBox new]
        my jset generateJButton [::JButton new]
        my jset renameJRadioButton [::JRadioButton new]
        my jset writeOverOriginalJRadioButton [::JRadioButton new]
        my jset jPanel3 [::JPanel new]
        my jset jLabel2 [::JLabel new]
        set jPanel1Layout [::GroupLayout new $jPanel1]
        $jPanel1 setLayout $jPanel1Layout
        $jPanel1Layout setHorizontalGroup [[$jPanel1Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add 0 522 [::Short::staticGet_MAX_VALUE]]
        $jPanel1Layout setVerticalGroup [[$jPanel1Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add 0 230 [::Short::staticGet_MAX_VALUE]]
        $horizontalJCheckBox setSelected true
        $horizontalJCheckBox setText "Horizontal"
        $horizontalJCheckBox setEnabled false
        $verticleJCheckBox setText "Verticle"
        $verticleJCheckBox setEnabled false
        $generateJButton setText "Generate"
        $generateJButton addActionListener [::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2 new [self]]
        $renameJRadioButton setText "Save As filename_mirror"
        $renameJRadioButton addActionListener [::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3 new [self]]
        $writeOverOriginalJRadioButton setText "Write Over Original"
        set jPanel2Layout [::GroupLayout new $jPanel2]
        $jPanel2 setLayout $jPanel2Layout
        $jPanel2Layout setHorizontalGroup [[$jPanel2Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[[[[[[[[[$jPanel2Layout createSequentialGroup] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] add $verticleJCheckBox] addPreferredGap [::LayoutStyle::staticGet_UNRELATED]] add $horizontalJCheckBox] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $writeOverOriginalJRadioButton] addPreferredGap [::LayoutStyle::staticGet_UNRELATED]] add $renameJRadioButton] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $generateJButton] add 37 37 37]]
        $jPanel2Layout setVerticalGroup [[$jPanel2Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[$jPanel2Layout createSequentialGroup] add [[[[[[$jPanel2Layout createParallelGroup [::GroupLayout::staticGet_BASELINE]] add $horizontalJCheckBox] add $verticleJCheckBox] add $writeOverOriginalJRadioButton] add $renameJRadioButton] add $generateJButton]] addContainerGap]]
        $jLabel2 setText "Results:"
        set jPanel3Layout [::GroupLayout new $jPanel3]
        $jPanel3 setLayout $jPanel3Layout
        $jPanel3Layout setHorizontalGroup [[$jPanel3Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[$jPanel3Layout createSequentialGroup] add $jLabel2] addContainerGap 433 [::Short::staticGet_MAX_VALUE]]]
        $jPanel3Layout setVerticalGroup [[$jPanel3Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add $jLabel2]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[[[$layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [::GroupLayout::staticGet_TRAILING] [[[[$layout createSequentialGroup] addContainerGap] add $jPanel3 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addContainerGap]] add $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] add [[[$layout createSequentialGroup] add $jPanel2 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        $layout setVerticalGroup [[$layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[[[$layout createSequentialGroup] add $jPanel2 [::GroupLayout::staticGet_PREFERRED_SIZE] 25 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $jPanel3 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
    }
    

    method generateJButtonActionPerformed {evt} {
        my process
    }
    

    method renameJRadioButtonActionPerformed {evt} {
    }
    

    method getImageProcessorInput {} {
        return [my jget imageProcessorInput]
    }
    

    method setImageProcessorInput {imageProcessorInput} {
        my jset imageProcessorInput $imageProcessorInput
    }
}
jregisterclass {org.allbinary.image.gui.MirrorImageJPanel} ::MirrorImageJPanel {::ImageProcessorInputCompositeInterface}

namespace eval ::MirrorImageJPanel {
}

if {[info object isa class ::MirrorImageJPanel_MirrorImageJPanel_Anon_process_1]} {
    oo::define ::MirrorImageJPanel_MirrorImageJPanel_Anon_process_1 superclass ::Thread
} else {
oo::class create ::MirrorImageJPanel_MirrorImageJPanel_Anon_process_1 {
    superclass ::Thread
}
}

oo::define ::MirrorImageJPanel_MirrorImageJPanel_Anon_process_1 {
    method initDefaults_MirrorImageJPanel_MirrorImageJPanel_Anon_process_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_process_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MirrorImageJPanel_MirrorImageJPanel_Anon_process_1
            next
            my jset jouter $jouter
        }
        

        method run {} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            try {
                set imageProcessorInput [$jouter getImageProcessorInput]
                set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
                for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
                    $jouter jset result [[::MirrorImageUtil::getInstance] getImage [$bufferedImageArray get $index] [[$jouter jget verticleJCheckBox] isSelected] [[$jouter jget horizontalJCheckBox] isSelected]]
                    set file [[$imageProcessorInput getFiles] get $index]
                    if {[[$jouter jget writeOverOriginalJRadioButton] isSelected]} {
                    } elseif {[[$jouter jget renameJRadioButton] isSelected]} {
                        set filePath [$file getAbsolutePath]
                        set extensionIndex [jstringfind $filePath [[$jouter jget imageStrings] jget PNG_EXTENSION] first]
                        set filePath [string cat [string cat [jsubstring $filePath 0 $extensionIndex] "_mirror"] [[$jouter jget imageStrings] jget PNG_EXTENSION]]
                        $logUtil putF [string cat "Renamed File: " $filePath] [self] [[$jouter jget commonStrings] jget RUN]
                        set file [::File new $filePath]
                    }
                    set isWritten [::ImageIO::write [$jouter jget result] [[$jouter jget imageStrings] jget PNG] $file]
                    $logUtil putF [string cat [string cat [string cat "File: " [jstr $file]] " Wrote: "] [jstr $isWritten]] [self] [[$jouter jget commonStrings] jget RUN]
                    [$jouter getParent] repaint
                }
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[$jouter jget commonStrings] jget EXCEPTION] [self] [[$jouter jget commonStrings] jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.gui.MirrorImageJPanel_MirrorImageJPanel_Anon_process_1} ::MirrorImageJPanel_MirrorImageJPanel_Anon_process_1

namespace eval ::MirrorImageJPanel_MirrorImageJPanel_Anon_process_1 {
}

if {[info object isa class ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1]} {
    oo::define ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1 superclass ::JPanel
} else {
oo::class create ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1 {
    superclass ::JPanel
}
}

oo::define ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1 {
    method initDefaults_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1
            next
            my jset jouter $jouter
        }
        

        method paint {graphics} {
        my variable jouter
            if {[expr {[$jouter jget result] ne {}}]} {
                $graphics drawImage [$jouter jget result] 0 0 [[$jouter jget result] getWidth {}] [[$jouter jget result] getHeight {}] {}
            }
        }
}
jregisterclass {org.allbinary.image.gui.MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1} ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1

namespace eval ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2]} {
    oo::define ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2 {
    method initDefaults_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] generateJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2} ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3]} {
    oo::define ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3 {
    method initDefaults_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] renameJRadioButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3} ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::MirrorImageJPanel_MirrorImageJPanel_Anon_initComponents_3 {
}


