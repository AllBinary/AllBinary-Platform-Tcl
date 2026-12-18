# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

if {[info object isa class ::SpriteSplitterImageJPanel]} {
    oo::define ::SpriteSplitterImageJPanel superclass ::JPanel
} else {
oo::class create ::SpriteSplitterImageJPanel {
    superclass ::JPanel
}
}

oo::define ::SpriteSplitterImageJPanel {
    method initDefaults_SpriteSplitterImageJPanel {} {
        my variable logUtil commonStrings commonSeps imageStrings imageProcessorInput result generateJButton heightReductionTextField increaseHeightTextField increaseWidthTextField jLabel1 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 jLabel7 jLabel8 jPanel1 jPanel2 spriteTypeJComboBox totalAnimationsJComboBox totalFramesJComboBox widthReductionTextField writeOverOriginalJCheckBox
        set logUtil {}
        set commonStrings {}
        set commonSeps {}
        set imageStrings {}
        set imageProcessorInput {}
        set result {}
        set generateJButton {}
        set heightReductionTextField {}
        set increaseHeightTextField {}
        set increaseWidthTextField {}
        set jLabel1 {}
        set jLabel2 {}
        set jLabel3 {}
        set jLabel4 {}
        set jLabel5 {}
        set jLabel6 {}
        set jLabel7 {}
        set jLabel8 {}
        set jPanel1 {}
        set jPanel2 {}
        set spriteTypeJComboBox {}
        set totalAnimationsJComboBox {}
        set totalFramesJComboBox {}
        set widthReductionTextField {}
        set writeOverOriginalJCheckBox {}
    }
    method initFields_SpriteSplitterImageJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset imageStrings [::ImageStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {imageProcessorInput} {
        my initDefaults_SpriteSplitterImageJPanel
        next
        my initFields_SpriteSplitterImageJPanel
        my initComponents
        my jset imageProcessorInput $imageProcessorInput
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 new [self]] start
            return
        }
        return [next {*}$args]
    }
    

    method initComponents {} {
        my variable generateJButton heightReductionTextField increaseHeightTextField increaseWidthTextField jLabel1 jLabel2 jLabel3 jLabel4 jLabel5 jLabel6 jLabel7 jLabel8 jPanel1 jPanel2 spriteTypeJComboBox totalAnimationsJComboBox totalFramesJComboBox widthReductionTextField writeOverOriginalJCheckBox
        my jset writeOverOriginalJCheckBox [::JCheckBox new]
        my jset widthReductionTextField [::JTextField new]
        my jset jLabel5 [::JLabel new]
        my jset jPanel1 [::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 new [self]]
        my jset jLabel4 [::JLabel new]
        my jset jLabel6 [::JLabel new]
        my jset heightReductionTextField [::JTextField new]
        my jset generateJButton [::JButton new]
        my jset jPanel2 [::JPanel new]
        my jset jLabel1 [::JLabel new]
        my jset totalFramesJComboBox [::JComboBox new]
        set size 70
        set animationStringArray2 [jarray [jint [expr {$size - 1}]] {} {ClassOrInterfaceType}]
        for {set index 1} {[expr {$index < $size}]} {jpostincr index 1} {
            $animationStringArray2 set [jint [expr {$index - 1}]] [jstr $index]
        }
        $totalFramesJComboBox setModel [::DefaultComboBoxModel new $animationStringArray2]
        my jset jLabel2 [::JLabel new]
        my jset totalAnimationsJComboBox [::JComboBox new]
        set animationStringArray [jarray [jint [expr {$size - 1}]] {} {ClassOrInterfaceType}]
        for {set index 1} {[expr {$index < $size}]} {jpostincr index 1} {
            $animationStringArray set [jint [expr {$index - 1}]] [jstr $index]
        }
        $totalAnimationsJComboBox setModel [::DefaultComboBoxModel new $animationStringArray]
        my jset jLabel3 [::JLabel new]
        my jset spriteTypeJComboBox [::JComboBox new]
        $spriteTypeJComboBox setModel [::DefaultComboBoxModel new [jarrayfrom [list [[::SpriteSplitterUtil::getInstance] jget DIRECTIONAL_ANIMATIONS] [[::SpriteSplitterUtil::getInstance] jget HORIZONTAL_ANIMATIONS] [[::SpriteSplitterUtil::getInstance] jget HORIZONTAL_SPRITE]] {ClassOrInterfaceType}]]
        my jset jLabel7 [::JLabel new]
        my jset increaseWidthTextField [::JTextField new]
        my jset jLabel8 [::JLabel new]
        my jset increaseHeightTextField [::JTextField new]
        $writeOverOriginalJCheckBox setText "Write Over Original"
        $writeOverOriginalJCheckBox addActionListener [::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 new [self]]
        $widthReductionTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $widthReductionTextField addActionListener [::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 new [self]]
        $jLabel5 setText "Less Width:"
        $jLabel4 setText "Results:"
        set jPanel1Layout [::GroupLayout new $jPanel1]
        $jPanel1 setLayout $jPanel1Layout
        $jPanel1Layout setHorizontalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$jPanel1Layout createSequentialGroup] addComponent $jLabel4] addGap 0 0 [::Short::staticGet_MAX_VALUE]]]
        $jPanel1Layout setVerticalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$jPanel1Layout createSequentialGroup] addComponent $jLabel4] addGap 0 184 [::Short::staticGet_MAX_VALUE]]]
        $jLabel6 setText "Less Height:"
        $heightReductionTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $generateJButton setText "Generate"
        $generateJButton addActionListener [::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 new [self]]
        $jLabel1 setText "Row Total:"
        $totalFramesJComboBox setSelectedIndex 1
        $totalFramesJComboBox addActionListener [::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 new [self]]
        $jLabel2 setText "Column Total :"
        $totalAnimationsJComboBox setSelectedIndex 3
        $totalAnimationsJComboBox addActionListener [::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 new [self]]
        $jLabel3 setText "Type:"
        $spriteTypeJComboBox addActionListener [::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 new [self]]
        set jPanel2Layout [::GroupLayout new $jPanel2]
        $jPanel2 setLayout $jPanel2Layout
        $jPanel2Layout setHorizontalGroup [[$jPanel2Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[[[[[[[[[[[[$jPanel2Layout createSequentialGroup] addContainerGap] addComponent $jLabel1] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $totalFramesJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] 48 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel2] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $totalAnimationsJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] 39 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel3] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $spriteTypeJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] 172 [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
        $jPanel2Layout setVerticalGroup [[$jPanel2Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$jPanel2Layout createSequentialGroup] addContainerGap [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addGroup [[[[[[[$jPanel2Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel1] addComponent $totalFramesJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel2] addComponent $totalAnimationsJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel3] addComponent $spriteTypeJComboBox [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]]]
        $jLabel7 setText "More Width:"
        $increaseWidthTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $increaseWidthTextField addActionListener [::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 new [self]]
        $jLabel8 setText "More Height:"
        $increaseHeightTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createSequentialGroup] addComponent $jPanel2 [::GroupLayout::staticGet_PREFERRED_SIZE] 415 [::Short::staticGet_MAX_VALUE]] addGap 78 78 78]] addGroup [[[[$layout createSequentialGroup] addContainerGap] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addGroup [[[$layout createSequentialGroup] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[$layout createSequentialGroup] addComponent $writeOverOriginalJCheckBox] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $generateJButton]] addGroup [[[[[[[[[[[[[[[[$layout createSequentialGroup] addComponent $jLabel5] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $widthReductionTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 41 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel6] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $heightReductionTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 46 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel7] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $increaseWidthTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 41 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel8] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $increaseHeightTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 46 [::GroupLayout::staticGet_PREFERRED_SIZE]]]] addGap 0 0 [::Short::staticGet_MAX_VALUE]]]] addContainerGap]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[$layout createSequentialGroup] addComponent $jPanel2 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel7] addComponent $increaseWidthTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 22 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel8] addComponent $increaseHeightTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addGroup [[[[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel5] addComponent $widthReductionTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 22 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel6] addComponent $heightReductionTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $writeOverOriginalJCheckBox] addComponent $generateJButton]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
    }
    

    method writeOverOriginalJCheckBoxActionPerformed {evt} {
    }
    

    method generateJButtonActionPerformed {evt} {
        my process
    }
    

    method spriteTypeJComboBoxActionPerformed {evt} {
        my variable spriteTypeJComboBox
        set spriteSplitterUtil [::SpriteSplitterUtil::getInstance]
        [my jget jLabel1] setText [[$spriteSplitterUtil jget ANIMATIONS_LABELS] get [$spriteTypeJComboBox getSelectedIndex]]
        [my jget jLabel2] setText [[$spriteSplitterUtil jget ANIMATIONS_LABELS] get [jint [expr {[$spriteTypeJComboBox getSelectedIndex] + 1}]]]
    }
    

    method totalAnimationsJComboBoxActionPerformed {evt} {
    }
    

    method totalFramesJComboBoxActionPerformed {evt} {
    }
    

    method widthReductionTextFieldActionPerformed {evt} {
    }
    

    method increaseWidthTextFieldActionPerformed {evt} {
    }
    

    method getImageProcessorInput {} {
        return [my jget imageProcessorInput]
    }
    

    method setImageProcessorInput {imageProcessorInput} {
        my jset imageProcessorInput $imageProcessorInput
    }
    

    method visit {generatedBufferedImage name index} {
        my variable logUtil commonStrings imageStrings result
        $logUtil putF [$commonStrings jget VISIT] [self] [$commonStrings jget VISIT]
        my jset result $generatedBufferedImage
        [my getParent] repaint
        set file [[[my jget imageProcessorInput] getFiles] get $index]
        if {[expr {![[my jget writeOverOriginalJCheckBox] isSelected]}]} {
            set filePath [$file getAbsolutePath]
            set extensionIndex [jstringfind $filePath [$imageStrings jget PNG_EXTENSION] first]
            set filePath [jstr [[[[[::StringMaker new] append [jsubstring $filePath 0 $extensionIndex]] append [[my jget commonSeps] jget UNDERSCORE]] append $name] append [$imageStrings jget PNG_EXTENSION]]]
            set file [::File new $filePath]
        }
        set isWritten [::ImageIO::write $result [$imageStrings jget PNG] $file]
        $logUtil putF [jstr [[[[[::StringMaker new] append "File: "] append [[::StringUtil::getInstance] toString1 $file]] append " Wrote: "] appendboolean $isWritten]] [self] [$commonStrings jget RUN]
    }
}
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel} ::SpriteSplitterImageJPanel {::ImageProcessedVisitor}

namespace eval ::SpriteSplitterImageJPanel {
}

if {[info object isa class ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1]} {
    oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 superclass ::Thread
} else {
oo::class create ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 {
    superclass ::Thread
}
}

oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 {
    method initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1
            next
            my jset jouter $jouter
        }
        

        method run {} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            try {
                set spriteSplitterUtil [::SpriteSplitterUtil::getInstance]
                set spriteType [[$jouter jget spriteTypeJComboBox] getSelectedItem]
                set totalFrames [jstr [[$jouter jget totalFramesJComboBox] getSelectedItem]]
                set totalAnimations [jstr [[$jouter jget totalAnimationsJComboBox] getSelectedItem]]
                set widthReduction [jstr [[$jouter jget widthReductionTextField] getText]]
                set heightReduction [jstr [[$jouter jget heightReductionTextField] getText]]
                set increaseWidth [jstr [[$jouter jget increaseWidthTextField] getText]]
                set increaseHeight [jstr [[$jouter jget increaseHeightTextField] getText]]
                $spriteSplitterUtil process [$jouter getImageProcessorInput] $totalFrames $totalAnimations $widthReduction $heightReduction $increaseWidth $increaseHeight $spriteType $jouter
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[$jouter jget commonStrings] jget EXCEPTION] [self] [[$jouter jget commonStrings] jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1} ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1

namespace eval ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 {
}

if {[info object isa class ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1]} {
    oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 superclass ::JPanel
} else {
oo::class create ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 {
    superclass ::JPanel
}
}

oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 {
    method initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1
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
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1} ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1

namespace eval ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2]} {
    oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 {
    method initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] writeOverOriginalJCheckBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2} ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3]} {
    oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 {
    method initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] widthReductionTextFieldActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3} ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4]} {
    oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 {
    method initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] generateJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4} ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 {::ActionListener}

namespace eval ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 {
}

if {[info object isa class ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5]} {
    oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 superclass ::JObject
} else {
oo::class create ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 {
    superclass ::JObject
}
}

oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 {
    method initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] totalFramesJComboBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5} ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 {::ActionListener}

namespace eval ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 {
}

if {[info object isa class ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6]} {
    oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 superclass ::JObject
} else {
oo::class create ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 {
    superclass ::JObject
}
}

oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 {
    method initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] totalAnimationsJComboBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6} ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 {::ActionListener}

namespace eval ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 {
}

if {[info object isa class ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7]} {
    oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 superclass ::JObject
} else {
oo::class create ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 {
    superclass ::JObject
}
}

oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 {
    method initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] spriteTypeJComboBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7} ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 {::ActionListener}

namespace eval ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 {
}

if {[info object isa class ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8]} {
    oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 superclass ::JObject
} else {
oo::class create ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 {
    superclass ::JObject
}
}

oo::define ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 {
    method initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] increaseWidthTextFieldActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8} ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 {::ActionListener}

namespace eval ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 {
}


