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
# package org.allbinary.graphics

if {[info object isa class ::CellPositionFactory]} {
    oo::define ::CellPositionFactory superclass ::JObject
} else {
oo::class create ::CellPositionFactory {
    superclass ::JObject
}
}

oo::define ::CellPositionFactory {
    method initDefaults_CellPositionFactory {} {
        my variable logUtil NONE cellPositionArray columns rows
        set logUtil {}
        set NONE {}
        set cellPositionArray {}
        set columns 0
        set rows 0
    }
    method initFields_CellPositionFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset NONE [::CellPosition new [expr {-1}] [expr {-1}] [expr {-1}] [expr {-1}]]
        my jset cellPositionArray [jarrayof 0 {jarray 0 {}}]
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_CellPositionFactory
        next
        my initFields_CellPositionFactory
    }
    

    method init {columns rows} {
        set commonStrings [::CommonStrings::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Init: columns: "
        $stringBuffer appendint $columns
        $stringBuffer append " rows: "
        $stringBuffer appendint $rows
        [my jget logUtil] putF [jstr $stringBuffer] [self] [$commonStrings jget INIT]
        my jset cellPositionArray [jarrayof $columns {jarray $rows {}}]
        my jset columns $columns
        my jset rows $rows
        for {set column 0} {[expr {$column < $columns}]} {jpostincr column 1} {
            for {set row 0} {[expr {$row < $rows}]} {jpostincr row 1} {
                my createInstance $column $row
            }
        }
    }
    

    method getInstanceColRow {i_column i_row} {
        try {
            return [{*}[[my jget cellPositionArray] rowCommand $i_column] get $i_row]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [jstr [[[[[[[[[::StringMaker new] append "columns: "] appendint [my getColumns]] append " rows: "] appendint [my getRows]] append " col: "] appendint $i_column] append " row: "] appendint $i_row]] [self] [$commonStrings jget GET_INSTANCE] $e
            return [my jget NONE]
        }
    }
    

    method createInstance {i_column i_row} {
        my variable cellPositionArray
        set cellPositionCanBeNull [{*}[$cellPositionArray rowCommand $i_column] get $i_row]
        if {[expr {$cellPositionCanBeNull eq {}}]} {
            set cellPositionCanBeNull [::CellPosition new $i_column $i_row [my jget columns] [my jget rows]]
            {*}[$cellPositionArray rowCommand $i_column] set $i_row $cellPositionCanBeNull
        }
        return $cellPositionCanBeNull
    }
    

    method getColumns {} {
        return [my jget columns]
    }
    

    method getRows {} {
        return [my jget rows]
    }
}
jregisterclass {org.allbinary.graphics.CellPositionFactory} ::CellPositionFactory

namespace eval ::CellPositionFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::CellPositionFactory new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::CellPositionFactory::staticGet_SINGLETON]
    }
}


