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

if {[info object isa class ::RotationSpriteImageJPanel]} {
    oo::define ::RotationSpriteImageJPanel superclass ::JPanel
} else {
oo::class create ::RotationSpriteImageJPanel {
    superclass ::JPanel
}
}

oo::define ::RotationSpriteImageJPanel {
    method initDefaults_RotationSpriteImageJPanel {} {
        my variable logUtil commonStrings imageStrings imageProcessorInput result generateJButton jLabel1 jLabel2 jLabel3 jPanel1 jPanel2 jPanel3 totalAngleJComboBox totalFramesJComboBox writeOverOriginalJCheckBox
        set logUtil {}
        set commonStrings {}
        set imageStrings {}
        set imageProcessorInput {}
        set result {}
        set generateJButton {}
        set jLabel1 {}
        set jLabel2 {}
        set jLabel3 {}
        set jPanel1 {}
        set jPanel2 {}
        set jPanel3 {}
        set totalAngleJComboBox {}
        set totalFramesJComboBox {}
        set writeOverOriginalJCheckBox {}
    }
    method initFields_RotationSpriteImageJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset imageStrings [::ImageStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {imageProcessorInput} {
        my initDefaults_RotationSpriteImageJPanel
        next
        my initFields_RotationSpriteImageJPanel
        my initComponents
        my jset imageProcessorInput $imageProcessorInput
    }
    

    method process {} {
        [::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1 new [self]] start
    }
    

    method initComponents {} {
        my variable generateJButton jLabel1 jLabel2 jLabel3 jPanel1 jPanel2 jPanel3 totalAngleJComboBox totalFramesJComboBox writeOverOriginalJCheckBox
        my jset jPanel1 [::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1 new [self]]
        my jset jPanel2 [::JPanel new]
        my jset totalFramesJComboBox [::JComboBox new]
        my jset jLabel1 [::JLabel new]
        my jset generateJButton [::JButton new]
        my jset totalAngleJComboBox [::JComboBox new]
        my jset jLabel3 [::JLabel new]
        my jset writeOverOriginalJCheckBox [::JCheckBox new]
        my jset jPanel3 [::JPanel new]
        my jset jLabel2 [::JLabel new]
        set jPanel1Layout [::GroupLayout new $jPanel1]
        $jPanel1 setLayout $jPanel1Layout
        $jPanel1Layout setHorizontalGroup [[$jPanel1Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add 0 436 [::Short::staticGet_MAX_VALUE]]
        $jPanel1Layout setVerticalGroup [[$jPanel1Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add 0 227 [::Short::staticGet_MAX_VALUE]]
        $totalFramesJComboBox setModel [::DefaultComboBoxModel new [jarrayfrom [list [[::CommonPhoneStrings::getInstance] jget FOUR] [[::CommonPhoneStrings::getInstance] jget NINE] "18" "20" "36"] {ClassOrInterfaceType}]]
        $jLabel1 setText "Total Frames:"
        $generateJButton setText "Generate"
        $generateJButton addActionListener [::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 new [self]]
        $totalAngleJComboBox setModel [::DefaultComboBoxModel new [jarrayfrom [list "360" "90"] {ClassOrInterfaceType}]]
        $totalAngleJComboBox addActionListener [::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 new [self]]
        $jLabel3 setText "Total Angle:"
        $writeOverOriginalJCheckBox setText "Write Over Original"
        set jPanel2Layout [::GroupLayout new $jPanel2]
        $jPanel2 setLayout $jPanel2Layout
        $jPanel2Layout setHorizontalGroup [[$jPanel2Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[[[[[[[[[[[$jPanel2Layout createSequentialGroup] add 8 8 8] add $jLabel1] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $totalFramesJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $jLabel3] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $totalAngleJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $writeOverOriginalJCheckBox] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $generateJButton] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        $jPanel2Layout setVerticalGroup [[$jPanel2Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[[[[$jPanel2Layout createParallelGroup [::GroupLayout::staticGet_BASELINE]] add $jLabel1] add $totalFramesJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] add $generateJButton] add $totalAngleJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] add $jLabel3] add $writeOverOriginalJCheckBox]]
        $jLabel2 setText "Results:"
        set jPanel3Layout [::GroupLayout new $jPanel3]
        $jPanel3 setLayout $jPanel3Layout
        $jPanel3Layout setHorizontalGroup [[$jPanel3Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[$jPanel3Layout createSequentialGroup] add $jLabel2] addContainerGap 377 [::Short::staticGet_MAX_VALUE]]]
        $jPanel3Layout setVerticalGroup [[$jPanel3Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add $jLabel2]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[[[$layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [::GroupLayout::staticGet_TRAILING] $jPanel2 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] add [[[[$layout createSequentialGroup] addContainerGap] add $jPanel3 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addContainerGap]] add $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]
        $layout setVerticalGroup [[$layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[[[$layout createSequentialGroup] add $jPanel2 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [::LayoutStyle::staticGet_UNRELATED]] add $jPanel3 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
    }
    

    method generateJButtonActionPerformed {evt} {
        my process
    }
    

    method totalAngleJComboBoxActionPerformed {evt} {
    }
    

    method getImageProcessorInput {} {
        return [my jget imageProcessorInput]
    }
    

    method setImageProcessorInput {imageProcessorInput} {
        my jset imageProcessorInput $imageProcessorInput
    }
}
jregisterclass {org.allbinary.image.gui.RotationSpriteImageJPanel} ::RotationSpriteImageJPanel {::ImageProcessorInputCompositeInterface}

namespace eval ::RotationSpriteImageJPanel {
}

if {[info object isa class ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1]} {
    oo::define ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1 superclass ::Thread
} else {
oo::class create ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1 {
    superclass ::Thread
}
}

oo::define ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1 {
    method initDefaults_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1
            next
            my jset jouter $jouter
        }
        

        method run {} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            try {
                set generatedBufferedImageArray {}
                set imageProcessorInput [$jouter getImageProcessorInput]
                set bufferedImageArray [$imageProcessorInput getBufferedImageArray]
                for {set index 0} {[expr {$index < [$bufferedImageArray length]}]} {jpostincr index 1} {
                    set totalFrames [jstr [[$jouter jget totalFramesJComboBox] getSelectedItem]]
                    set totalAngle [jstr [[$jouter jget totalAngleJComboBox] getSelectedItem]]
                    set generatedBufferedImageArray [[::ImageJ2SERotationUtil::getInstance] getRotatedImages [$bufferedImageArray get $index] $totalFrames $totalAngle]
                    $jouter jset result [[::ImageJ2SERotationUtil::getInstance] createSpriteImage $generatedBufferedImageArray]
                    [$jouter getParent] repaint
                    set file [[$imageProcessorInput getFiles] get $index]
                    if {[expr {![[$jouter jget writeOverOriginalJCheckBox] isSelected]}]} {
                        set filePath [$file getAbsolutePath]
                        set extensionIndex [jstringfind $filePath [[$jouter jget imageStrings] jget PNG_EXTENSION] first]
                        set filePath [jstr [[[[[::StringMaker new] append [jsubstring $filePath 0 $extensionIndex]] append [[::CommonSeps::getInstance] jget UNDERSCORE]] append "sprite"] append [[$jouter jget imageStrings] jget PNG_EXTENSION]]]
                        $logUtil putF [string cat "New File Path: " $filePath] [self] [[$jouter jget commonStrings] jget RUN]
                        set file [::File new $filePath]
                    }
                    set isWritten [::ImageIO::write [$jouter jget result] [[$jouter jget imageStrings] jget PNG] $file]
                    $logUtil putF [string cat [string cat [string cat "File: " [jstr $file]] " Wrote: "] [jstr $isWritten]] [self] [[$jouter jget commonStrings] jget RUN]
                }
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[$jouter jget commonStrings] jget EXCEPTION] [self] [[$jouter jget commonStrings] jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.gui.RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1} ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1

namespace eval ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_process_1 {
}

if {[info object isa class ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1]} {
    oo::define ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1 superclass ::JPanel
} else {
oo::class create ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1 {
    superclass ::JPanel
}
}

oo::define ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1 {
    method initDefaults_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1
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
jregisterclass {org.allbinary.image.gui.RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1} ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1

namespace eval ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2]} {
    oo::define ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 {
    method initDefaults_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] generateJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2} ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3]} {
    oo::define ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 {
    method initDefaults_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] totalAngleJComboBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3} ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::RotationSpriteImageJPanel_RotationSpriteImageJPanel_Anon_initComponents_3 {
}


