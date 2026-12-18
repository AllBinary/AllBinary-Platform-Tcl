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
# package org.allbinary.graphics.j2me
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JFrame ::WindowAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter ::MouseAdapter}

if {[info object isa class ::MyFrame]} {
    oo::define ::MyFrame superclass ::JFrame
} else {
oo::class create ::MyFrame {
    superclass ::JFrame
}
}

oo::define ::MyFrame {
    method initDefaults_MyFrame {} {
        my variable logUtil commonStrings guiLog xslHelper JAVA_TEMPLATE SAVEEXTENSION JAVAEXTENSION fileJDialog rotateJDialog animateJButton autoDamageJMenuItem autoExplodeJMenuItem autoGrowJMenuItem autoRotateGenerationJMenuItem autoSheildMenuItem autoShrinkJMenuItem centerJMenuItem copyJMenuItem1 exitJMenuItem explodeAllJMenuItem exportJMenuItem1 fileJMenu frameJMenu generateJMenu insertAfterJMenuItem insertBeforeJMenuItem jButton1 jButton2 jButton3 jButton4 jButton41 jButton5 jMenu1 jMenuItem1 jPanel1 jTabbedPane jToolBar1 mainJPanel menuJMenuBar newJMenuItem nextFrameJMenuItem objectJMenu openJButton openJMenuItem playJButton previousFrameJMenuItem removeJMenuItem saveAsJMenuItem saveJButton saveJMenuItem statusJPanel stopJjButton viewJMenu zoomInJMenuItem zoomOutJMenuItem
        set logUtil {}
        set commonStrings {}
        set guiLog {}
        set xslHelper {}
        set JAVA_TEMPLATE {}
        set SAVEEXTENSION {}
        set JAVAEXTENSION {}
        set fileJDialog {}
        set rotateJDialog {}
        set animateJButton {}
        set autoDamageJMenuItem {}
        set autoExplodeJMenuItem {}
        set autoGrowJMenuItem {}
        set autoRotateGenerationJMenuItem {}
        set autoSheildMenuItem {}
        set autoShrinkJMenuItem {}
        set centerJMenuItem {}
        set copyJMenuItem1 {}
        set exitJMenuItem {}
        set explodeAllJMenuItem {}
        set exportJMenuItem1 {}
        set fileJMenu {}
        set frameJMenu {}
        set generateJMenu {}
        set insertAfterJMenuItem {}
        set insertBeforeJMenuItem {}
        set jButton1 {}
        set jButton2 {}
        set jButton3 {}
        set jButton4 {}
        set jButton41 {}
        set jButton5 {}
        set jMenu1 {}
        set jMenuItem1 {}
        set jPanel1 {}
        set jTabbedPane {}
        set jToolBar1 {}
        set mainJPanel {}
        set menuJMenuBar {}
        set newJMenuItem {}
        set nextFrameJMenuItem {}
        set objectJMenu {}
        set openJButton {}
        set openJMenuItem {}
        set playJButton {}
        set previousFrameJMenuItem {}
        set removeJMenuItem {}
        set saveAsJMenuItem {}
        set saveJButton {}
        set saveJMenuItem {}
        set statusJPanel {}
        set stopJjButton {}
        set viewJMenu {}
        set zoomInJMenuItem {}
        set zoomOutJMenuItem {}
    }
    method initFields_MyFrame {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset guiLog [::GuiLog::getInstance]
        my jset xslHelper [::XslHelper::getInstance]
        my jset JAVA_TEMPLATE "svgExport.xsl"
        my jset SAVEEXTENSION ".gxml"
        my jset JAVAEXTENSION ".javax"
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_MyFrame
        next
        my initFields_MyFrame
        my initComponents
        my setSize [::Dimension new 550 400]
        [my jget mainJPanel] setSize [::Dimension new 550 400]
        [my jget jTabbedPane] setSize [::Dimension new 550 400]
        my jset fileJDialog [::FileJDialog new]
        [my jget fileJDialog] addFinishedListener [self]
        my jset rotateJDialog [::RotateJDialog new [self] false]
    }
    

    method initComponents {} {
        my variable animateJButton autoDamageJMenuItem autoExplodeJMenuItem autoGrowJMenuItem autoRotateGenerationJMenuItem autoSheildMenuItem autoShrinkJMenuItem centerJMenuItem copyJMenuItem1 exitJMenuItem explodeAllJMenuItem exportJMenuItem1 fileJMenu frameJMenu generateJMenu insertAfterJMenuItem insertBeforeJMenuItem jButton1 jButton2 jButton3 jButton4 jButton41 jButton5 jMenu1 jMenuItem1 jPanel1 jTabbedPane jToolBar1 mainJPanel menuJMenuBar newJMenuItem nextFrameJMenuItem objectJMenu openJButton openJMenuItem playJButton previousFrameJMenuItem removeJMenuItem saveAsJMenuItem saveJButton saveJMenuItem statusJPanel stopJjButton viewJMenu zoomInJMenuItem zoomOutJMenuItem
        my jset jToolBar1 [::JToolBar new]
        my jset jButton2 [::JButton new]
        my jset saveJButton [::JButton new]
        my jset jButton1 [::JButton new]
        my jset openJButton [::JButton new]
        my jset jButton3 [::JButton new]
        my jset jButton4 [::JButton new]
        my jset jButton41 [::JButton new]
        my jset jButton5 [::JButton new]
        my jset animateJButton [::JButton new]
        my jset playJButton [::JButton new]
        my jset stopJjButton [::JButton new]
        my jset jPanel1 [::JPanel new]
        my jset mainJPanel [::JPanel new]
        my jset jTabbedPane [::JTabbedPane new]
        my jset statusJPanel [::JPanel new]
        ::MyFrame::staticSet_statusJLabel [::JLabel new]
        my jset menuJMenuBar [::JMenuBar new]
        my jset fileJMenu [::JMenu new]
        my jset newJMenuItem [::JMenuItem new]
        my jset openJMenuItem [::JMenuItem new]
        my jset saveJMenuItem [::JMenuItem new]
        my jset saveAsJMenuItem [::JMenuItem new]
        my jset exportJMenuItem1 [::JMenuItem new]
        my jset exitJMenuItem [::JMenuItem new]
        my jset viewJMenu [::JMenu new]
        my jset zoomInJMenuItem [::JMenuItem new]
        my jset zoomOutJMenuItem [::JMenuItem new]
        my jset objectJMenu [::JMenu new]
        my jset explodeAllJMenuItem [::JMenuItem new]
        my jset frameJMenu [::JMenu new]
        my jset previousFrameJMenuItem [::JMenuItem new]
        my jset nextFrameJMenuItem [::JMenuItem new]
        my jset removeJMenuItem [::JMenuItem new]
        my jset copyJMenuItem1 [::JMenuItem new]
        my jset insertAfterJMenuItem [::JMenuItem new]
        my jset insertBeforeJMenuItem [::JMenuItem new]
        my jset generateJMenu [::JMenu new]
        my jset centerJMenuItem [::JMenuItem new]
        my jset autoDamageJMenuItem [::JMenuItem new]
        my jset autoExplodeJMenuItem [::JMenuItem new]
        my jset autoGrowJMenuItem [::JMenuItem new]
        my jset jMenuItem1 [::JMenuItem new]
        my jset autoRotateGenerationJMenuItem [::JMenuItem new]
        my jset autoSheildMenuItem [::JMenuItem new]
        my jset autoShrinkJMenuItem [::JMenuItem new]
        my jset jMenu1 [::JMenu new]
        my addWindowListener [::MyFrame_MyFrame_Anon_initComponents_1 new [self]]
        $jButton2 setText "New"
        $jButton2 addActionListener [::MyFrame_MyFrame_Anon_initComponents_2 new [self]]
        $jToolBar1 add $jButton2
        $saveJButton setText "Save"
        $saveJButton addActionListener [::MyFrame_MyFrame_Anon_initComponents_3 new [self]]
        $jToolBar1 add $saveJButton
        $jButton1 setText "Export"
        $jButton1 addActionListener [::MyFrame_MyFrame_Anon_initComponents_4 new [self]]
        $jToolBar1 add $jButton1
        $openJButton setText "Open"
        $openJButton addActionListener [::MyFrame_MyFrame_Anon_initComponents_5 new [self]]
        $jToolBar1 add $openJButton
        $jButton3 setText "Copy"
        $jToolBar1 add $jButton3
        $jButton4 setText "Insert Before"
        $jToolBar1 add $jButton4
        $jButton41 setText "Insert After"
        $jToolBar1 add $jButton41
        $jButton5 setText "Delete"
        $jToolBar1 add $jButton5
        $animateJButton setText "AnimateEdit"
        $jToolBar1 add $animateJButton
        $playJButton setText "Play"
        $playJButton addMouseListener [::MyFrame_MyFrame_Anon_initComponents_6 new [self]]
        $jToolBar1 add $playJButton
        $stopJjButton setText "Stop"
        $stopJjButton addMouseListener [::MyFrame_MyFrame_Anon_initComponents_7 new [self]]
        $jToolBar1 add $stopJjButton
        [my getContentPane] add $jToolBar1 [::BorderLayout::staticGet_NORTH]
        $jPanel1 setLayout [::GridLayout new 1 0]
        $mainJPanel setLayout [::GridLayout new 1 0]
        $jTabbedPane setMinimumSize [::Dimension new 550 400]
        $jTabbedPane addChangeListener [::MyFrame_MyFrame_Anon_initComponents_8 new [self]]
        $mainJPanel add $jTabbedPane
        $jPanel1 add $mainJPanel
        [my getContentPane] add $jPanel1 [::BorderLayout::staticGet_CENTER]
        $statusJPanel setLayout [::GridLayout new 1 0]
        [::MyFrame::staticGet_statusJLabel] setText "Status Bar"
        $statusJPanel add [::MyFrame::staticGet_statusJLabel]
        [my getContentPane] add $statusJPanel [::BorderLayout::staticGet_SOUTH]
        $fileJMenu setText "File"
        $fileJMenu addActionListener [::MyFrame_MyFrame_Anon_initComponents_9 new [self]]
        $newJMenuItem setText "New"
        $newJMenuItem addActionListener [::MyFrame_MyFrame_Anon_initComponents_10 new [self]]
        $fileJMenu add $newJMenuItem
        $openJMenuItem setText "Open"
        $openJMenuItem addActionListener [::MyFrame_MyFrame_Anon_initComponents_11 new [self]]
        $fileJMenu add $openJMenuItem
        $saveJMenuItem setText "Save"
        $saveJMenuItem addMouseListener [::MyFrame_MyFrame_Anon_initComponents_12 new [self]]
        $fileJMenu add $saveJMenuItem
        $saveAsJMenuItem setText "SaveAs"
        $fileJMenu add $saveAsJMenuItem
        $exportJMenuItem1 setText "Export"
        $exportJMenuItem1 addActionListener [::MyFrame_MyFrame_Anon_initComponents_13 new [self]]
        $fileJMenu add $exportJMenuItem1
        $exitJMenuItem setText "Exit"
        $exitJMenuItem addActionListener [::MyFrame_MyFrame_Anon_initComponents_14 new [self]]
        $fileJMenu add $exitJMenuItem
        $menuJMenuBar add $fileJMenu
        $viewJMenu setText "View"
        $zoomInJMenuItem setText "Zoom In"
        $zoomInJMenuItem addMouseListener [::MyFrame_MyFrame_Anon_initComponents_15 new [self]]
        $viewJMenu add $zoomInJMenuItem
        $zoomOutJMenuItem setText "Zoom Out"
        $zoomOutJMenuItem addMouseListener [::MyFrame_MyFrame_Anon_initComponents_16 new [self]]
        $viewJMenu add $zoomOutJMenuItem
        $menuJMenuBar add $viewJMenu
        $objectJMenu setText "Objects"
        $explodeAllJMenuItem setText "Explode All"
        $explodeAllJMenuItem addMouseListener [::MyFrame_MyFrame_Anon_initComponents_17 new [self]]
        $objectJMenu add $explodeAllJMenuItem
        $menuJMenuBar add $objectJMenu
        $frameJMenu setText "Frame"
        $frameJMenu addActionListener [::MyFrame_MyFrame_Anon_initComponents_18 new [self]]
        $previousFrameJMenuItem setText "Previous"
        $frameJMenu add $previousFrameJMenuItem
        $nextFrameJMenuItem setText [[::CommonLabels::getInstance] jget NEXT]
        $frameJMenu add $nextFrameJMenuItem
        $removeJMenuItem setText "Remove"
        $frameJMenu add $removeJMenuItem
        $copyJMenuItem1 setText "Copy"
        $frameJMenu add $copyJMenuItem1
        $insertAfterJMenuItem setText "Ins After"
        $frameJMenu add $insertAfterJMenuItem
        $insertBeforeJMenuItem setText "Ins Before"
        $frameJMenu add $insertBeforeJMenuItem
        $menuJMenuBar add $frameJMenu
        $generateJMenu setText "Generate"
        $centerJMenuItem setText "Center"
        $centerJMenuItem addActionListener [::MyFrame_MyFrame_Anon_initComponents_19 new [self]]
        $generateJMenu add $centerJMenuItem
        $autoDamageJMenuItem setText "Damage"
        $generateJMenu add $autoDamageJMenuItem
        $autoExplodeJMenuItem setText "Explode"
        $autoExplodeJMenuItem addMouseListener [::MyFrame_MyFrame_Anon_initComponents_20 new [self]]
        $generateJMenu add $autoExplodeJMenuItem
        $autoGrowJMenuItem setText "Grow"
        $generateJMenu add $autoGrowJMenuItem
        $jMenuItem1 setText "Mirror"
        $jMenuItem1 addActionListener [::MyFrame_MyFrame_Anon_initComponents_21 new [self]]
        $generateJMenu add $jMenuItem1
        $autoRotateGenerationJMenuItem setText "Rotate"
        $autoRotateGenerationJMenuItem addMouseListener [::MyFrame_MyFrame_Anon_initComponents_22 new [self]]
        $generateJMenu add $autoRotateGenerationJMenuItem
        $autoSheildMenuItem setText "Shield"
        $generateJMenu add $autoSheildMenuItem
        $autoShrinkJMenuItem setText "Shrink"
        $generateJMenu add $autoShrinkJMenuItem
        $menuJMenuBar add $generateJMenu
        $jMenu1 setText "Help"
        $menuJMenuBar add $jMenu1
        my setJMenuBar $menuJMenuBar
        my pack
    }
    

    method explodeAllJMenuItemMousePressed {evt} {
        try {
            ::MyCanvasEventService::fire [::MyCanvasEvent new [::MyCanvasEventSource new [::MyCanvasEventService::staticGet_EXPLODE] {}]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "explodeAllJMenuItemMousePressed" $e
        }
    }
    

    method autoExplodeJMenuItemMousePressed {evt} {
        try {
            ::MyCanvasEventService::fire [::MyCanvasEvent new [::MyCanvasEventSource new [::MyCanvasEventService::staticGet_AUTOEXPLODE] {}]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "autoExplodeJMenuItemMousePressed" $e
        }
    }
    

    method stopJjButtonMousePressed {evt} {
        [my getSelectedWorkArea] stop
    }
    

    method playJButtonMousePressed {evt} {
        [my getSelectedWorkArea] play
    }
    

    method autoRotateGenerationJMenuItemMousePressed {evt} {
        [my jget rotateJDialog] setVisible true
    }
    

    method zoomOutJMenuItemMousePressed {evt} {
        [my getSelectedWorkArea] changeZoom [expr {-1}]
    }
    

    method zoomInJMenuItemMousePressed {evt} {
        [my getSelectedWorkArea] changeZoom 1
    }
    

    method openJMenuItemActionPerformed {evt} {
        my openGraphics
    }
    

    method exportJMenuItem1ActionPerformed {evt} {
        my export
    }
    

    method saveJMenuItemMousePressed {evt} {
        my save
    }
    

    method jTabbedPaneStateChanged {evt} {
        my updateSelectedWorkArea
    }
    

    method frameJMenuActionPerformed {evt} {
    }
    

    method exitJMenuItemActionPerformed {evt} {
        ::System::exit 0
    }
    

    method newJMenuItemActionPerformed {evt} {
        my newGraphics
    }
    

    method fileJMenuActionPerformed {evt} {
    }
    

    method exitForm {evt} {
        ::System::exit 0
    }
    

    method openJButtonActionPerformed {evt} {
        my openGraphics
    }
    

    method jButton2ActionPerformed {evt} {
        my newGraphics
    }
    

    method centerJMenuItemActionPerformed {evt} {
        try {
            ::MyCanvasEventService::fire [::MyCanvasEvent new [::MyCanvasEventSource new [::MyCanvasEventService::staticGet_CENTER] {}]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "centerJMenuItemActionPerformed" $e
        }
    }
    

    method saveJButtonActionPerformed {evt} {
        my save
    }
    

    method jButton1ActionPerformed {evt} {
        my export
    }
    

    method jMenuItem1ActionPerformed {evt} {
        try {
            [my getSelectedWorkArea] autoMirror
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "centerJMenuItemActionPerformed" $e
        }
    }
    

    method onFiles {files} {
        my variable logUtil
        try {
            $logUtil putF [string cat "Reading: " [jstr $files]] [self] "onFiles"
            for {set index 0} {[expr {$index < [$files length]}]} {jpostincr index 1} {
                set document [[::DomHelper::getInstance] createDocument [$files get $index]]
                set workAreaJPanel [::WorkAreaJPanel new [::WorkAreaDom new $document] [my getSize]]
                $workAreaJPanel setLayout [::GridLayout new 1 1]
                my add $workAreaJPanel
            }
            [my jget fileJDialog] setVisible false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "onFiles" $e
        }
    }
    

    method newGraphics {} {
        try {
            set newName [string cat "graphic" [jstr [::MyFrame::staticGet_numberOfWorkAreas]]]
            set dim [my getSize]
            set newDialog [::NewWorkAreaJDialog new [self] false $dim $newName]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[::LOGGING::contains [::LOGGING::staticGet_MENUEVENT]]} {
                [my jget guiLog] put [[my jget commonStrings] jget EXCEPTION] [self] "newJMenuItemActionPerformed" $e
            }
        }
    }
    

    method openGraphics {} {
        try {
            [my jget logUtil] putF "Starting" [self] "openImageJMenuItemActionPerformed"
            [my jget fileJDialog] setVisible true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[::LOGGING::contains [::LOGGING::staticGet_MENUEVENT]]} {
                [my jget guiLog] put [[my jget commonStrings] jget EXCEPTION] [self] "open" $e
            }
        }
    }
    
    method export {args} {
        if {[llength $args] == 0} {
        try {
            set workAreaJPanel [[my jget jTabbedPane] getSelectedComponent]
            set file [::File new [string cat [string cat [string cat [::MyFrame::staticGet_SAVE_PATH] "/"] [$workAreaJPanel getName]] [my jget JAVAEXTENSION]]]
            set document [$workAreaJPanel toDocument]
            [my jget logUtil] putF [string cat "Export: " [[::DomHelper::getInstance] toString1 $document]] [self] "exportJMenuItem1ActionPerformed"
            [my jget xslHelper] export $file [string cat [string cat [::MyFrame::staticGet_TEMPLATE_EXPORT_PATH] "/"] [my jget JAVA_TEMPLATE]] $document
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[::LOGGING::contains [::LOGGING::staticGet_MENUEVENT]]} {
                [my jget guiLog] put [[my jget commonStrings] jget EXCEPTION] [self] "export" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    method save {args} {
        if {[llength $args] == 0} {
        my variable commonStrings
        try {
            set workAreaJPanel [[my jget jTabbedPane] getSelectedComponent]
            [::DomHelper::getInstance] save [::File new [string cat [string cat [string cat [::MyFrame::staticGet_SAVE_PATH] "/"] [$workAreaJPanel getName]] [my jget SAVEEXTENSION]]] [$workAreaJPanel toDocument]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[::LOGGING::contains [::LOGGING::staticGet_MENUEVENT]]} {
                [my jget guiLog] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget SAVE] $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method onHashMap {hashMap} {
        set angleIncrementInteger [$hashMap get [jstr 0]]
        set totalRotationInteger [$hashMap get [jstr 1]]
        [my getSelectedWorkArea] autoRotate [junbox $angleIncrementInteger intValue] [junbox $totalRotationInteger intValue]
    }
    

    method getSelectedWorkArea {} {
        return [[my jget jTabbedPane] getSelectedComponent]
    }
    

    method updateSelectedWorkArea {} {
        my variable jTabbedPane
        set numberOfTabs [$jTabbedPane getTabCount]
        for {set index 0} {[expr {$index < $numberOfTabs}]} {jpostincr index 1} {
            set workAreaJPanel [$jTabbedPane getComponentAt $index]
            $workAreaJPanel deselect
        }
        set workAreaJPanel [$jTabbedPane getSelectedComponent]
        if {[expr {$workAreaJPanel ne {}}]} {
            $workAreaJPanel select
        }
    }
    
    method add {args} {
        if {[llength $args] == 1} {
            lassign $args newCanvasInterface
        my variable jTabbedPane
        try {
            my jpostinc numberOfWorkAreas 1
            if {[expr {[::MyFrame::staticGet_numberOfWorkAreas] == [::MyFrame::staticGet_MAXWORKAREAS]}]} {
                ::error [jexception Exception {}]
            }
            $jTabbedPane addTab [$newCanvasInterface getName] $newCanvasInterface
            $jTabbedPane setSelectedComponent $newCanvasInterface
            set animationThread [::Thread new $newCanvasInterface]
            $animationThread start
            my updateSelectedWorkArea
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[::LOGGING::contains [::LOGGING::staticGet_GRAPHICSCREATION]]} {
                [my jget guiLog] put [[my jget commonStrings] jget EXCEPTION] [self] "addNewCanvas" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method keyPressed {keyEvent} {
        [my getSelectedWorkArea] keyPressed $keyEvent
    }
    

    method keyReleased {keyEvent} {
    }
    

    method keyTyped {keyEvent} {
    }
    
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame} ::MyFrame {::FileJDialogListenerInterface ::HashMapJDialogListenerInterface ::KeyListener}

namespace eval ::MyFrame {
    variable MAXWORKAREASValue {}
    variable MAXWORKAREASSet 0
    proc staticGet_MAXWORKAREAS {} {
        variable MAXWORKAREASValue
        variable MAXWORKAREASSet
        if {!$MAXWORKAREASSet} {
            set MAXWORKAREASSet 1
            set MAXWORKAREASValue 10
        }
        return $MAXWORKAREASValue
    }
    proc staticSet_MAXWORKAREAS {value} {
        variable MAXWORKAREASValue
        variable MAXWORKAREASSet
        set MAXWORKAREASSet 1
        set MAXWORKAREASValue $value
    }
    variable numberOfWorkAreasValue {}
    variable numberOfWorkAreasSet 0
    proc staticGet_numberOfWorkAreas {} {
        variable numberOfWorkAreasValue
        variable numberOfWorkAreasSet
        if {!$numberOfWorkAreasSet} {
            set numberOfWorkAreasSet 1
            set numberOfWorkAreasValue 0
        }
        return $numberOfWorkAreasValue
    }
    proc staticSet_numberOfWorkAreas {value} {
        variable numberOfWorkAreasValue
        variable numberOfWorkAreasSet
        set numberOfWorkAreasSet 1
        set numberOfWorkAreasValue $value
    }
    variable PATHValue {}
    variable PATHSet 0
    proc staticGet_PATH {} {
        variable PATHValue
        variable PATHSet
        if {!$PATHSet} {
            set PATHSet 1
            set PATHValue "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"
        }
        return $PATHValue
    }
    proc staticSet_PATH {value} {
        variable PATHValue
        variable PATHSet
        set PATHSet 1
        set PATHValue $value
    }
    variable SAVE_PATHValue {}
    variable SAVE_PATHSet 0
    proc staticGet_SAVE_PATH {} {
        variable SAVE_PATHValue
        variable SAVE_PATHSet
        if {!$SAVE_PATHSet} {
            set SAVE_PATHSet 1
            set SAVE_PATHValue [string cat [::MyFrame::staticGet_PATH] "/save"]
        }
        return $SAVE_PATHValue
    }
    proc staticSet_SAVE_PATH {value} {
        variable SAVE_PATHValue
        variable SAVE_PATHSet
        set SAVE_PATHSet 1
        set SAVE_PATHValue $value
    }
    variable TEMPLATE_EXPORT_PATHValue {}
    variable TEMPLATE_EXPORT_PATHSet 0
    proc staticGet_TEMPLATE_EXPORT_PATH {} {
        variable TEMPLATE_EXPORT_PATHValue
        variable TEMPLATE_EXPORT_PATHSet
        if {!$TEMPLATE_EXPORT_PATHSet} {
            set TEMPLATE_EXPORT_PATHSet 1
            set TEMPLATE_EXPORT_PATHValue [string cat [::MyFrame::staticGet_PATH] "/templates/export"]
        }
        return $TEMPLATE_EXPORT_PATHValue
    }
    proc staticSet_TEMPLATE_EXPORT_PATH {value} {
        variable TEMPLATE_EXPORT_PATHValue
        variable TEMPLATE_EXPORT_PATHSet
        set TEMPLATE_EXPORT_PATHSet 1
        set TEMPLATE_EXPORT_PATHValue $value
    }
    variable statusJLabelValue {}
    variable statusJLabelSet 0
    proc staticGet_statusJLabel {} {
        variable statusJLabelValue
        variable statusJLabelSet
        if {!$statusJLabelSet} {
            set statusJLabelSet 1
            set statusJLabelValue {}
        }
        return $statusJLabelValue
    }
    proc staticSet_statusJLabel {value} {
        variable statusJLabelValue
        variable statusJLabelSet
        set statusJLabelSet 1
        set statusJLabelValue $value
    }
    proc main {args} {
        try {
            ::AngleFactory::getInstance
            [::SmallIntegerSingletonFactory::getInstance] init
            [::MyFrame new] show
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set logUtil [::LogUtil::getInstance]
            $logUtil put [[::CommonStrings::getInstance] jget EXCEPTION] {} "main" $e
        }
    }
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_1]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_1 superclass ::WindowAdapter
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_1 {
    superclass ::WindowAdapter
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_1 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_1 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_1 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_1
            next
            my jset jouter $jouter
        }
        

        method windowClosing {evt} {
            [my jget jouter] exitForm $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_1} ::MyFrame_MyFrame_Anon_initComponents_1

namespace eval ::MyFrame_MyFrame_Anon_initComponents_1 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_2]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_2 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_2 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_2 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_2 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_2 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_2
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] jButton2ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_2} ::MyFrame_MyFrame_Anon_initComponents_2 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_2 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_3]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_3 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_3 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_3 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_3 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_3 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_3
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] saveJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_3} ::MyFrame_MyFrame_Anon_initComponents_3 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_3 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_4]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_4 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_4 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_4 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_4 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_4 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_4
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] jButton1ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_4} ::MyFrame_MyFrame_Anon_initComponents_4 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_4 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_5]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_5 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_5 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_5 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_5 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_5 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_5
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] openJButtonActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_5} ::MyFrame_MyFrame_Anon_initComponents_5 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_5 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_6]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_6 superclass ::MouseAdapter
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_6 {
    superclass ::MouseAdapter
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_6 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_6 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_6 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_6
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] playJButtonMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_6} ::MyFrame_MyFrame_Anon_initComponents_6

namespace eval ::MyFrame_MyFrame_Anon_initComponents_6 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_7]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_7 superclass ::MouseAdapter
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_7 {
    superclass ::MouseAdapter
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_7 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_7 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_7 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_7
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] stopJjButtonMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_7} ::MyFrame_MyFrame_Anon_initComponents_7

namespace eval ::MyFrame_MyFrame_Anon_initComponents_7 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_8]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_8 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_8 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_8 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_8 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_8 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_8
        next
            my jset jouter $jouter
        }
        

        method stateChanged {evt} {
            [my jget jouter] jTabbedPaneStateChanged $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_8} ::MyFrame_MyFrame_Anon_initComponents_8 {::ChangeListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_8 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_9]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_9 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_9 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_9 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_9 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_9 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_9
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] fileJMenuActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_9} ::MyFrame_MyFrame_Anon_initComponents_9 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_9 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_10]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_10 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_10 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_10 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_10 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_10 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_10
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] newJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_10} ::MyFrame_MyFrame_Anon_initComponents_10 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_10 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_11]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_11 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_11 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_11 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_11 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_11 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_11
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] openJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_11} ::MyFrame_MyFrame_Anon_initComponents_11 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_11 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_12]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_12 superclass ::MouseAdapter
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_12 {
    superclass ::MouseAdapter
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_12 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_12 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_12 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_12
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] saveJMenuItemMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_12} ::MyFrame_MyFrame_Anon_initComponents_12

namespace eval ::MyFrame_MyFrame_Anon_initComponents_12 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_13]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_13 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_13 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_13 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_13 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_13 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_13
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] exportJMenuItem1ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_13} ::MyFrame_MyFrame_Anon_initComponents_13 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_13 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_14]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_14 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_14 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_14 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_14 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_14 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_14
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] exitJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_14} ::MyFrame_MyFrame_Anon_initComponents_14 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_14 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_15]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_15 superclass ::MouseAdapter
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_15 {
    superclass ::MouseAdapter
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_15 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_15 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_15 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_15
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] zoomInJMenuItemMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_15} ::MyFrame_MyFrame_Anon_initComponents_15

namespace eval ::MyFrame_MyFrame_Anon_initComponents_15 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_16]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_16 superclass ::MouseAdapter
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_16 {
    superclass ::MouseAdapter
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_16 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_16 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_16 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_16
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] zoomOutJMenuItemMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_16} ::MyFrame_MyFrame_Anon_initComponents_16

namespace eval ::MyFrame_MyFrame_Anon_initComponents_16 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_17]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_17 superclass ::MouseAdapter
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_17 {
    superclass ::MouseAdapter
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_17 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_17 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_17 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_17
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] explodeAllJMenuItemMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_17} ::MyFrame_MyFrame_Anon_initComponents_17

namespace eval ::MyFrame_MyFrame_Anon_initComponents_17 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_18]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_18 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_18 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_18 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_18 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_18 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_18
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] frameJMenuActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_18} ::MyFrame_MyFrame_Anon_initComponents_18 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_18 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_19]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_19 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_19 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_19 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_19 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_19 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_19
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] centerJMenuItemActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_19} ::MyFrame_MyFrame_Anon_initComponents_19 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_19 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_20]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_20 superclass ::MouseAdapter
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_20 {
    superclass ::MouseAdapter
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_20 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_20 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_20 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_20
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] autoExplodeJMenuItemMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_20} ::MyFrame_MyFrame_Anon_initComponents_20

namespace eval ::MyFrame_MyFrame_Anon_initComponents_20 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_21]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_21 superclass ::JObject
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_21 {
    superclass ::JObject
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_21 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_21 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_21 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_21
        next
            my jset jouter $jouter
        }
        

        method actionPerformed {evt} {
            [my jget jouter] jMenuItem1ActionPerformed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_21} ::MyFrame_MyFrame_Anon_initComponents_21 {::ActionListener}

namespace eval ::MyFrame_MyFrame_Anon_initComponents_21 {
}

if {[info object isa class ::MyFrame_MyFrame_Anon_initComponents_22]} {
    oo::define ::MyFrame_MyFrame_Anon_initComponents_22 superclass ::MouseAdapter
} else {
oo::class create ::MyFrame_MyFrame_Anon_initComponents_22 {
    superclass ::MouseAdapter
}
}

oo::define ::MyFrame_MyFrame_Anon_initComponents_22 {
    method initDefaults_MyFrame_MyFrame_Anon_initComponents_22 {} {
        my variable jouter
        set jouter {}
    }
    method initFields_MyFrame_MyFrame_Anon_initComponents_22 {} {
            
        return
    }
        
    constructor {jouter} {
        my initDefaults_MyFrame_MyFrame_Anon_initComponents_22
            next
            my jset jouter $jouter
        }
        

        method mousePressed {evt} {
            [my jget jouter] autoRotateGenerationJMenuItemMousePressed $evt
        }
}
jregisterclass {org.allbinary.graphics.j2me.MyFrame_MyFrame_Anon_initComponents_22} ::MyFrame_MyFrame_Anon_initComponents_22

namespace eval ::MyFrame_MyFrame_Anon_initComponents_22 {
}


