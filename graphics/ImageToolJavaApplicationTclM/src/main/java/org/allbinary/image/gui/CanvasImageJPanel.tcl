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

if {[info object isa class ::CanvasImageJPanel]} {
    oo::define ::CanvasImageJPanel superclass ::JPanel
} else {
oo::class create ::CanvasImageJPanel {
    superclass ::JPanel
}
}

oo::define ::CanvasImageJPanel {
    method initDefaults_CanvasImageJPanel {} {
        my variable logUtil commonStrings commonSeps imageStrings imageProcessorInput result generateJButton heightReductionTextField heightReductionTextField1 jLabel4 jLabel5 jLabel6 jLabel7 jLabel8 jPanel1 jPanel2 widthReductionTextField widthReductionTextField1 writeOverOriginalJCheckBox
        set logUtil {}
        set commonStrings {}
        set commonSeps {}
        set imageStrings {}
        set imageProcessorInput {}
        set result {}
        set generateJButton {}
        set heightReductionTextField {}
        set heightReductionTextField1 {}
        set jLabel4 {}
        set jLabel5 {}
        set jLabel6 {}
        set jLabel7 {}
        set jLabel8 {}
        set jPanel1 {}
        set jPanel2 {}
        set widthReductionTextField {}
        set widthReductionTextField1 {}
        set writeOverOriginalJCheckBox {}
    }
    method initFields_CanvasImageJPanel {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset commonSeps [::CommonSeps::getInstance]
        my jset imageStrings [::ImageStrings::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {imageProcessorInput} {
        my initDefaults_CanvasImageJPanel
        next
        my initFields_CanvasImageJPanel
        my initComponents
        my jset imageProcessorInput $imageProcessorInput
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [::CanvasImageJPanel_CanvasImageJPanel_Anon_process_1 new [self]] start
            return
        }
        return [next {*}$args]
    }
    

    method initComponents {} {
        my variable generateJButton heightReductionTextField heightReductionTextField1 jLabel4 jLabel5 jLabel6 jLabel7 jLabel8 jPanel1 jPanel2 widthReductionTextField widthReductionTextField1 writeOverOriginalJCheckBox
        my jset writeOverOriginalJCheckBox [::JCheckBox new]
        my jset jPanel1 [::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1 new [self]]
        my jset generateJButton [::JButton new]
        my jset jLabel4 [::JLabel new]
        my jset jPanel2 [::JPanel new]
        my jset jLabel5 [::JLabel new]
        my jset widthReductionTextField [::JTextField new]
        my jset jLabel6 [::JLabel new]
        my jset heightReductionTextField [::JTextField new]
        my jset widthReductionTextField1 [::JTextField new]
        my jset jLabel7 [::JLabel new]
        my jset jLabel8 [::JLabel new]
        my jset heightReductionTextField1 [::JTextField new]
        $writeOverOriginalJCheckBox setSelected true
        $writeOverOriginalJCheckBox setText "Write Over Original"
        $writeOverOriginalJCheckBox addActionListener [::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2 new [self]]
        set jPanel1Layout [::GroupLayout new $jPanel1]
        $jPanel1 setLayout $jPanel1Layout
        $jPanel1Layout setHorizontalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 0 [::Short::staticGet_MAX_VALUE]]
        $jPanel1Layout setVerticalGroup [[$jPanel1Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGap 0 196 [::Short::staticGet_MAX_VALUE]]
        $generateJButton setText "Generate"
        $generateJButton addActionListener [::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3 new [self]]
        $jLabel4 setText "Results:"
        $jLabel5 setText "Right:"
        $widthReductionTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $widthReductionTextField addActionListener [::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4 new [self]]
        $jLabel6 setText "Bottom"
        $heightReductionTextField setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $widthReductionTextField1 setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        $widthReductionTextField1 addActionListener [::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5 new [self]]
        $jLabel7 setText "Top"
        $jLabel8 setText "Left:"
        $heightReductionTextField1 setText [[::CommonPhoneStrings::getInstance] jget ZERO]
        set jPanel2Layout [::GroupLayout new $jPanel2]
        $jPanel2 setLayout $jPanel2Layout
        $jPanel2Layout setHorizontalGroup [[$jPanel2Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[[[[[[[[[[[$jPanel2Layout createSequentialGroup] addContainerGap] addComponent $jLabel8] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $widthReductionTextField1 [::GroupLayout::staticGet_PREFERRED_SIZE] 41 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel5] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $widthReductionTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 41 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel7] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $heightReductionTextField1 [::GroupLayout::staticGet_PREFERRED_SIZE] 46 [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel6] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $heightReductionTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 46 [::GroupLayout::staticGet_PREFERRED_SIZE]] addContainerGap 140 [::Short::staticGet_MAX_VALUE]]]
        $jPanel2Layout setVerticalGroup [[$jPanel2Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[::GroupLayout::staticGet_Alignment] jget TRAILING] [[[$jPanel2Layout createSequentialGroup] addGap 0 16 [::Short::staticGet_MAX_VALUE]] addGroup [[[[$jPanel2Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$jPanel2Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel6] addComponent $heightReductionTextField [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addGroup [[[[[$jPanel2Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel8] addComponent $widthReductionTextField1 [::GroupLayout::staticGet_PREFERRED_SIZE] 22 [::GroupLayout::staticGet_PREFERRED_SIZE]] addComponent $jLabel7] addComponent $heightReductionTextField1 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]]] addGroup [[[$jPanel2Layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget BASELINE]] addComponent $jLabel5] addComponent $widthReductionTextField [::GroupLayout::staticGet_PREFERRED_SIZE] 22 [::GroupLayout::staticGet_PREFERRED_SIZE]]]]]
        set layout [::GroupLayout new [self]]
        my setLayout $layout
        $layout setHorizontalGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createSequentialGroup] addComponent $jPanel2 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]] addGap 78 78 78]] addGroup [[[$layout createSequentialGroup] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[$layout createSequentialGroup] addContainerGap] addComponent $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]] addGroup [[[$layout createSequentialGroup] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $jLabel4] addGroup [[[[$layout createSequentialGroup] addComponent $writeOverOriginalJCheckBox] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $generateJButton]]] addGap 0 0 [::Short::staticGet_MAX_VALUE]]]] addContainerGap]]
        $layout setVerticalGroup [[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addGroup [[[[[[[[$layout createSequentialGroup] addComponent $jPanel2 [::GroupLayout::staticGet_PREFERRED_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_PREFERRED_SIZE]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addGroup [[[$layout createParallelGroup [[::GroupLayout::staticGet_Alignment] jget LEADING]] addComponent $generateJButton] addComponent $writeOverOriginalJCheckBox]] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jLabel4] addPreferredGap [[::LayoutStyle::staticGet_ComponentPlacement] jget RELATED]] addComponent $jPanel1 [::GroupLayout::staticGet_DEFAULT_SIZE] [::GroupLayout::staticGet_DEFAULT_SIZE] [::Short::staticGet_MAX_VALUE]]]
    }
    

    method writeOverOriginalJCheckBoxActionPerformed {evt} {
    }
    

    method generateJButtonActionPerformed {evt} {
        my process
    }
    

    method widthReductionTextFieldActionPerformed {evt} {
    }
    

    method widthReductionTextField1ActionPerformed {evt} {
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
jregisterclass {org.allbinary.image.gui.CanvasImageJPanel} ::CanvasImageJPanel {::ImageProcessedVisitor}

namespace eval ::CanvasImageJPanel {
}

if {[info object isa class ::CanvasImageJPanel_CanvasImageJPanel_Anon_process_1]} {
    oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_process_1 superclass ::Thread
} else {
oo::class create ::CanvasImageJPanel_CanvasImageJPanel_Anon_process_1 {
    superclass ::Thread
}
}

oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_process_1 {
    method initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_process_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_process_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_process_1
            next
            my jset jouter $jouter
        }
        

        method run {} {
        my variable jouter
            set logUtil [::LogUtil::getInstance]
            try {
                set canvasTrimUtil [::CanvasTrimUtil::getInstance]
                set canvasExpandUtil [::CanvasExpandUtil::getInstance]
                set leftReduction [jstr [[$jouter jget widthReductionTextField1] getText]]
                set topReduction [jstr [[$jouter jget heightReductionTextField1] getText]]
                set widthReduction [jstr [[$jouter jget widthReductionTextField] getText]]
                set heightReduction [jstr [[$jouter jget heightReductionTextField] getText]]
                if {[expr {[expr {[expr {[expr {$leftReduction <= 0}] || [expr {$topReduction <= 0}]}] || [expr {$widthReduction <= 0}]}] || [expr {$heightReduction <= 0}]}]} {
                    $canvasTrimUtil process [$jouter getImageProcessorInput] [expr {-$leftReduction}] [expr {-$topReduction}] [expr {-$widthReduction}] [expr {-$heightReduction}] $jouter
                } else {
                    $canvasExpandUtil process [$jouter getImageProcessorInput] $leftReduction $topReduction $jouter
                }
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [[$jouter jget commonStrings] jget EXCEPTION] [self] [[$jouter jget commonStrings] jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.image.gui.CanvasImageJPanel_CanvasImageJPanel_Anon_process_1} ::CanvasImageJPanel_CanvasImageJPanel_Anon_process_1

namespace eval ::CanvasImageJPanel_CanvasImageJPanel_Anon_process_1 {
}

if {[info object isa class ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1]} {
    oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1 superclass ::JPanel
} else {
oo::class create ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1 {
    superclass ::JPanel
}
}

oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1 {
    method initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1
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
jregisterclass {org.allbinary.image.gui.CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1} ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1

namespace eval ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1 {
}

if {[info object isa class ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2]} {
    oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2 {
    method initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] writeOverOriginalJCheckBoxActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2} ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2 {::ActionListener}

namespace eval ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2 {
}

if {[info object isa class ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3]} {
    oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3 {
    method initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] generateJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3} ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3 {::ActionListener}

namespace eval ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3 {
}

if {[info object isa class ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4]} {
    oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4 {
    method initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] widthReductionTextFieldActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4} ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4 {::ActionListener}

namespace eval ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4 {
}

if {[info object isa class ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5]} {
    oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5 superclass ::JObject
} else {
oo::class create ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5 {
    superclass ::JObject
}
}

oo::define ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5 {
    method initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] widthReductionTextField1ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.image.gui.CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5} ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5 {::ActionListener}

namespace eval ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5 {
}


