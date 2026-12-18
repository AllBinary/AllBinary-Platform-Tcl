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
# package org.allbinary.logic.communication.smtp

if {[info object isa class ::EmailsNotUsed]} {
    oo::define ::EmailsNotUsed superclass ::JObject
} else {
oo::class create ::EmailsNotUsed {
    superclass ::JObject
}
}

oo::define ::EmailsNotUsed {
    method initDefaults_EmailsNotUsed {} {
        my variable logUtil commonStrings emailInfoVector
        set logUtil {}
        set commonStrings {}
        set emailInfoVector {}
    }
    method initFields_EmailsNotUsed {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        return
    }
    
    constructor {} {
        my initDefaults_EmailsNotUsed
        next
        my initFields_EmailsNotUsed
        my jset emailInfoVector [::BasicArrayListD new]
    }
    

    method toXmlNode {document} {
        my variable logUtil commonStrings emailInfoVector
        try {
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENT]]} {
                $logUtil putF [$commonStrings jget START] [self] "toXmlNode"
            }
            set node [$document createElement [::EmailData::staticGet_NAME]]
            set size [$emailInfoVector size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                set email [$emailInfoVector get $index]
                set emailNode [$email toXmlNode $document]
                if {[expr {$emailNode ne {}}]} {
                    $node appendChild $emailNode
                }
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PAYMENT]]} {
                $logUtil putF [$commonStrings jget END] [self] "toXmlNode()"
            }
            return $node
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] "toXmlNode()" $e
            }
            set error "Error Processing Order.  Please contact us if error persists.<p/>"
            return [::BasicErrorNodeUtil::get $document $error]
        }
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.EmailsNotUsed} ::EmailsNotUsed {::DomNodeInterface}

namespace eval ::EmailsNotUsed {
}


