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

if {[info object isa class ::MirrorSpriteImageJPanel]} {
    oo::define ::MirrorSpriteImageJPanel superclass ::JPanel
} else {
oo::class create ::MirrorSpriteImageJPanel {
    superclass ::JPanel
}
}

oo::define ::MirrorSpriteImageJPanel {
    method initDefaults_MirrorSpriteImageJPanel {} {
        my variable logUtil commonStrings imageStrings imageProcessorInput result generateJButton horizontalJCheckBox imageHeightIsFrameSizeJCheckBox jLabel2 jLayeredPane1 jPanel1 jPanel2 jPanel3 verticleJCheckBox writeOverOriginalJCheckBox
        set logUtil {}
        set commonStrings {}
        set imageStrings {}
        set imageProcessorInput {}
        set result {}
        set generateJButton {}
        set horizontalJCheckBox {}
        set imageHeightIsFrameSizeJCheckBox {}
        set jLabel2 {}
        set jLayeredPane1 {}
        set jPanel1 {}
        set jPanel2 {}
        set jPanel3 {}
        set verticleJCheckBox {}
        set writeOverOriginalJCheckBox {}
    }
    method initFields_MirrorSpriteImageJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset imageStrings [::ImageStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {imageProcessorInput} {
        my initDefaults_MirrorSpriteImageJPanel
        next
        my initFields_MirrorSpriteImageJPanel
        [my jget logUtil] putF "Starting" [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my initComponents
        my jset imageProcessorInput $imageProcessorInput
    }
    

    method process {} {
        [::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 new [self]] start
    }
    

    method initComponents {} {
        my variable generateJButton horizontalJCheckBox imageHeightIsFrameSizeJCheckBox jLabel2 jPanel1 jPanel2 jPanel3 verticleJCheckBox writeOverOriginalJCheckBox
        my jset jLayeredPane1 [::JLayeredPane new]
        my jset jPanel1 [::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 new [self]]
        my jset jPanel2 [::JPanel new]
        my jset imageHeightIsFrameSizeJCheckBox [::JCheckBox new]
        my jset horizontalJCheckBox [::JCheckBox new]
        my jset verticleJCheckBox [::JCheckBox new]
        my jset writeOverOriginalJCheckBox [::JCheckBox new]
        my jset generateJButton [::JButton new]
        my jset jPanel3 [::JPanel new]
        my jset jLabel2 [::JLabel new]
        set jPanel1Layout [::GroupLayout new $jPanel1]
        $jPanel1 setLayout $jPanel1Layout
        $jPanel1Layout setHorizontalGroup [[$jPanel1Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add 0 507 [::Short::staticGet_MAX_VALUE]]
        $jPanel1Layout setVerticalGroup [[$jPanel1Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add 0 230 [::Short::staticGet_MAX_VALUE]]
        $imageHeightIsFrameSizeJCheckBox setSelected true
        $imageHeightIsFrameSizeJCheckBox setText "Image Height Is Frame Size"
        $imageHeightIsFrameSizeJCheckBox setEnabled false
        $imageHeightIsFrameSizeJCheckBox addActionListener [::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 new [self]]
        $horizontalJCheckBox setSelected true
        $horizontalJCheckBox setText "Horizontal"
        $horizontalJCheckBox setEnabled false
        $verticleJCheckBox setText "Verticle"
        $verticleJCheckBox setEnabled false
        $writeOverOriginalJCheckBox setText "Write Over Original"
        $generateJButton setText "Generate"
        $generateJButton addActionListener [::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 new [self]]
        set jPanel2Layout [::GroupLayout new $jPanel2]
        $jPanel2 setLayout $jPanel2Layout
        $jPanel2Layout setHorizontalGroup [[$jPanel2Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[[[[[[[[$jPanel2Layout createSequentialGroup] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] add $verticleJCheckBox] addPreferredGap [::LayoutStyle::staticGet_UNRELATED]] add $horizontalJCheckBox] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $imageHeightIsFrameSizeJCheckBox] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $writeOverOriginalJCheckBox] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $generateJButton]]
        $jPanel2Layout setVerticalGroup [[$jPanel2Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[$jPanel2Layout createSequentialGroup] add [[[[[[$jPanel2Layout createParallelGroup [::GroupLayout::staticGet_BASELINE]] add $imageHeightIsFrameSizeJCheckBox [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] add $horizontalJCheckBox] add $verticleJCheckBox] add $writeOverOriginalJCheckBox] add $generateJButton [::GroupLayout::staticGet_PREFERRED_SIZE] 25 [::GroupLayout::staticGet_PREFERRED_SIZE]]] addContainerGap]]
        $jLabel2 setText "Results:"
        set jPanel3Layout [::GroupLayout new $jPanel3]
        $jPanel3 setLayout $jPanel3Layout
        $jPanel3Layout setHorizontalGroup [[$jPanel3Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[$jPanel3Layout createSequentialGroup] add $jLabel2] addContainerGap 448 [::Short::staticGet_MAX_VALUE]]]
        $jPanel3Layout setVerticalGroup [[$jPanel3Layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add $jLabel2]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[[[$layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [::GroupLayout::staticGet_TRAILING] [[[[$layout createSequentialGroup] addContainerGap] add $jPanel3 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addContainerGap]] add $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] add [[[$layout createSequentialGroup] add $jPanel2 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        $layout setVerticalGroup [[$layout createParallelGroup [::GroupLayout::staticGet_LEADING]] add [[[[[[$layout createSequentialGroup] add $jPanel2 [::GroupLayout::staticGet_PREFERRED_SIZE] 25 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $jPanel3 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [::LayoutStyle::staticGet_RELATED]] add $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
    }
    

    method generateJButtonActionPerformed {evt} {
        my process
    }
    

    method imageHeightIsFrameSizeJCheckBoxActionPerformed {evt} {
    }
    

    method getImageProcessorInput {} {
        return [my jget imageProcessorInput]
    }
    

    method setImageProcessorInput {imageProcessorInput} {
        my jset imageProcessorInput $imageProcessorInput
    }
}
jregisterclass {org.allbinary.image.gui.MirrorSpriteImageJPanel} ::MirrorSpriteImageJPanel {::ImageProcessorInputCompositeInterface}

namespace eval ::MirrorSpriteImageJPanel {
}

if {[info object isa class ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1]} {
    oo::define ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 superclass ::Thread
} else {
oo::class create ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 {
    superclass ::Thread
}
}

oo::define ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 {
    method initDefaults_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1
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
                    set generatedBufferedImageArray [[::MirrorImageUtil::getInstance] getImages [$bufferedImageArray get $index] [[$jouter jget verticleJCheckBox] isSelected] [[$jouter jget horizontalJCheckBox] isSelected]]
                    $jouter jset result [[::BufferedImageUtil2::getInstance] createSpriteImage $generatedBufferedImageArray]
                    [$jouter getParent] repaint
                    set file [[$imageProcessorInput getFiles] get $index]
                    if {[expr {![[$jouter jget writeOverOriginalJCheckBox] isSelected]}]} {
                        set filePath [$file getAbsolutePath]
                        set extensionIndex [jstringfind $filePath [[$jouter jget imageStrings] jget PNG_EXTENSION] first]
                        set filePath [string cat [string cat [jsubstring $filePath 0 $extensionIndex] "_mirror"] [[$jouter jget imageStrings] jget PNG_EXTENSION]]
                        $logUtil putF [string cat "Renamed File: " $filePath] [self] [[$jouter jget commonStrings] jget RUN]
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
jregisterclass {org.allbinary.image.gui.MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1} ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1

namespace eval ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 {
}

if {[info object isa class ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1]} {
    oo::define ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 superclass ::JPanel
} else {
oo::class create ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 {
    superclass ::JPanel
}
}

oo::define ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 {
    method initDefaults_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1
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
jregisterclass {org.allbinary.image.gui.MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1} ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1

namespace eval ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2]} {
    oo::define ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 {
    method initDefaults_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] imageHeightIsFrameSizeJCheckBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2} ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3]} {
    oo::define ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 {
    method initDefaults_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] generateJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3} ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 {
}


