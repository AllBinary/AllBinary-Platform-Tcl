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
# package org.allbinary.layer
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::LayerManagerLoggingBase}

if {[info object isa class ::LayerManagerLogging]} {
    oo::define ::LayerManagerLogging superclass ::LayerManagerLoggingBase
} else {
oo::class create ::LayerManagerLogging {
    superclass ::LayerManagerLoggingBase
}
}

oo::define ::LayerManagerLogging {
    method initDefaults_LayerManagerLogging {} {
        my variable logUtil stringBuilder APPEND APPEND_ _AT_ ATTEMPT_REMOVE_ REMOVE_ REMOVE DID_NOT_REMOVE CLEAR
        set logUtil {}
        set stringBuilder {}
        set APPEND {}
        set APPEND_ {}
        set _AT_ {}
        set ATTEMPT_REMOVE_ {}
        set REMOVE_ {}
        set REMOVE {}
        set DID_NOT_REMOVE {}
        set CLEAR {}
    }
    method initFields_LayerManagerLogging {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset stringBuilder [::StringMaker new]
        my jset APPEND "append"
        my jset APPEND_ " append: "
        my jset _AT_ " at: "
        my jset ATTEMPT_REMOVE_ " Remove Attempt: "
        my jset REMOVE_ " Remove: "
        my jset REMOVE "remove"
        my jset DID_NOT_REMOVE " Did not remove: "
        my jset CLEAR " Clear List"
        return
    }

    constructor {} {
        my initDefaults_LayerManagerLogging
        next
        my initFields_LayerManagerLogging
    }
    
    

    method append {layerInterface} {
        my variable stringBuilder
        $stringBuilder delete 0 [$stringBuilder length]
        [my jget logUtil] putF [jstr [[[$stringBuilder appendint [[::TsUtil::getInstance] hashCode1 [self]]] append [my jget APPEND_]] append [$layerInterface getName]]] [self] [my jget APPEND]
    }
    

    method appendAt {layerInterface index} {
        my variable stringBuilder
        $stringBuilder delete 0 [$stringBuilder length]
        [my jget logUtil] putF [jstr [[[[[$stringBuilder appendint [[::TsUtil::getInstance] hashCode1 [self]]] append [my jget APPEND_]] append [$layerInterface getName]] append [my jget _AT_]] appendint $index]] [self] [my jget APPEND]
    }
    

    method remove {layerInterface} {
        my variable logUtil stringBuilder ATTEMPT_REMOVE_ REMOVE
        if {[expr {$layerInterface eq {}}]} {
            $stringBuilder delete 0 [$stringBuilder length]
            $logUtil putF [jstr [[[$stringBuilder appendint [[::TsUtil::getInstance] hashCode1 [self]]] append $ATTEMPT_REMOVE_] append [[::StringUtil::getInstance] toString1 $layerInterface]]] [self] $REMOVE
        } else {
            $stringBuilder delete 0 [$stringBuilder length]
            $logUtil putF [jstr [[[$stringBuilder appendint [[::TsUtil::getInstance] hashCode1 [self]]] append $ATTEMPT_REMOVE_] append [$layerInterface getName]]] [self] $REMOVE
        }
    }
    

    method removeResult {layerManager layerInterface result} {
        my variable logUtil stringBuilder REMOVE_ REMOVE
        if {[expr {$layerInterface eq {}}]} {
            $stringBuilder delete 0 [$stringBuilder length]
            $logUtil putF [jstr [[[$stringBuilder appendint [[::TsUtil::getInstance] hashCode1 [self]]] append $REMOVE_] append [[::StringUtil::getInstance] toString1 $layerInterface]]] [self] $REMOVE
        } elseif {$result} {
            if {[::LayerManagerLogging::staticGet_removeFailed]} {
                $stringBuilder delete 0 [$stringBuilder length]
                $logUtil putF [jstr [[[$stringBuilder appendint [[::TsUtil::getInstance] hashCode1 [self]]] append $REMOVE_] append [$layerInterface getName]]] [self] $REMOVE
            }
        } else {
            $stringBuilder delete 0 [$stringBuilder length]
            $logUtil putF [jstr [[[$stringBuilder appendint [[::TsUtil::getInstance] hashCode1 [self]]] append [my jget DID_NOT_REMOVE]] append [$layerInterface getName]]] [self] $REMOVE
            ::LayerManagerLogging::staticSet_removeFailed true
        }
    }
    

    method log {layerManager} {
        my variable stringBuilder
        $stringBuilder delete 0 [$stringBuilder length]
        set size [$layerManager getSize]
        set commonSeps [::CommonSeps::getInstance]
        [$stringBuilder append [::Integer::toHexString [[::TsUtil::getInstance] hashCode1 $layerManager]]] append [$commonSeps jget COLON_SEP]
        [$stringBuilder appendint $size] append [$commonSeps jget COLON_SEP]
        set allBinaryLayer {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set allBinaryLayer [$layerManager getLayerAt $index]
            [$stringBuilder append [$allBinaryLayer getName]] append [$commonSeps jget COMMA]
        }
        [my jget logUtil] putF [jstr $stringBuilder] [self] [my jget REMOVE]
    }
    

    method clear {} {
        my variable stringBuilder CLEAR
        $stringBuilder delete 0 [$stringBuilder length]
        [my jget logUtil] putF [jstr [[$stringBuilder appendint [[::TsUtil::getInstance] hashCode1 [self]]] append $CLEAR]] [self] $CLEAR
    }
}
jregisterclass {org.allbinary.layer.LayerManagerLogging} ::LayerManagerLogging

namespace eval ::LayerManagerLogging {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LayerManagerLogging new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    variable removeFailedValue {}
    variable removeFailedSet 0
    proc staticGet_removeFailed {} {
        variable removeFailedValue
        variable removeFailedSet
        if {!$removeFailedSet} {
            set removeFailedSet 1
            set removeFailedValue false
        }
        return $removeFailedValue
    }
    proc staticSet_removeFailed {value} {
        variable removeFailedValue
        variable removeFailedSet
        set removeFailedSet 1
        set removeFailedValue $value
    }
    proc getInstance {} {
        return [::LayerManagerLogging::staticGet_instance]
    }
}


