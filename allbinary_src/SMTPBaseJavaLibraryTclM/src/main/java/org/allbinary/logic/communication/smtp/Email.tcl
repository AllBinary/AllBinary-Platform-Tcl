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

if {[info object isa class ::Email]} {
    oo::define ::Email superclass ::JObject
} else {
oo::class create ::Email {
    superclass ::JObject
}
}

oo::define ::Email {
    method initDefaults_Email {} {
        my variable logUtil commonStrings msg properties bs isDebug
        set logUtil {}
        set commonStrings {}
        set msg {}
        set properties {}
        set bs {}
        set isDebug false
    }
    method initFields_Email {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_Email
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 7} {
                lassign $jctorArgs from to subject server textBody htmlAttachment contentBase
                lappend jctorCalls [list jctor_Email_1 {*}$jctorArgs]
                next 
                my initFields_Email
                break
            }
            if {[llength $jctorArgs] == 8} {
                lassign $jctorArgs from to subject server textBody htmlAttachment contentBase isDebug
                lappend jctorCalls [list jctor_Email_2 {*}$jctorArgs]
                next 
                my initFields_Email
                break
            }
            ::error "No matching Email constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Email_1 {from to subject server textBody htmlAttachment contentBase} {
        my jset isDebug false
        my init $from $to $subject $server $textBody $htmlAttachment $contentBase
    }
    
    method jctor_Email_2 {from to subject server textBody htmlAttachment contentBase isDebug} {
        my jset isDebug $isDebug
        my init $from $to $subject $server $textBody $htmlAttachment $contentBase
    }
    
    method init {args} {
        if {[llength $args] == 7} {
            lassign $args from to subject server textBody htmlAttachment contentBase
        try {
            set stringValidationUtil [::StringValidationUtil::getInstance]
            set mimeBodyParts [jarray [expr {[expr {![$stringValidationUtil isEmpty $htmlAttachment]}] ? 2 : 1}] {} {ClassOrInterfaceType}]
            $mimeBodyParts set 0 [::MimeBodyPart new]
            [$mimeBodyParts get 0] setText $textBody
            if {[expr {![$stringValidationUtil isEmpty $htmlAttachment]}]} {
                set internetHeaders [::InternetHeaders new]
                $internetHeaders addHeader "Content-Type" "text/html"
                if {[expr {![$stringValidationUtil isEmpty $contentBase]}]} {
                    $internetHeaders addHeader "Content-Base" $contentBase
                }
                $mimeBodyParts set 1 [::MimeBodyPart new $internetHeaders [jgetbytes $htmlAttachment]]
            }
            my init $server {} [jarrayfrom [list [::InternetAddress new $from]] {ClassOrInterfaceType}] [jarrayfrom [list [::InternetAddress new $to]] {ClassOrInterfaceType}] {} {} $subject $mimeBodyParts
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "emailConstructor" $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 8} {
            lassign $args server authenticator addresses_from addresses_to addresses_cc addresses_bcc subject mimeBodyParts
        my variable logUtil msg properties bs isDebug
        my jset properties [::Properties new]
        $properties put [::Email::staticGet_SMTP_HOST] $server
        try {
            set hostName [[::StringUtil::getInstance] jget EMPTY_STRING]
            if {[[::StringValidationUtil::getInstance] isEmpty $hostName]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                    $logUtil putF "Unable to get HostName so using fake" [self] "init()"
                }
                $properties put [::Email::staticGet_SMTP_LOCAL_HOST] "FakeHostName"
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                $logUtil put "Continuing on Exception: Unable to get HostName" [self] "init()" $e
            }
            $properties put [::Email::staticGet_SMTP_LOCAL_HOST] "FakeHostName"
        }
        if {$isDebug} {
            $properties put [::Email::staticGet_DEBUG] "true"
        }
        set session [::Session::getInstance $properties $authenticator]
        if {$isDebug} {
            $session setDebug true
            my jset bs [::ByteArrayOutputStream new]
            set printStream [::PrintStream new $bs]
            $session setDebugOut $printStream
        }
        my jset msg [::MimeMessage new $session]
        $msg addFrom $addresses_from
        $msg setRecipients [[::Message::staticGet_RecipientType] jget TO] $addresses_to
        $msg setRecipients [[::Message::staticGet_RecipientType] jget CC] $addresses_cc
        $msg setRecipients [[::Message::staticGet_RecipientType] jget BCC] $addresses_bcc
        $msg setSubject $subject
        set mimeMultipart [::MimeMultipart new]
        for {set i 0} {[expr {$i < [$mimeBodyParts length]}]} {jpostincr i 1} {
            $mimeMultipart addBodyPart [$mimeBodyParts get $i]
        }
        $msg setContent $mimeMultipart
            return
        }
        return [next {*}$args]
    }
    
    

    method getMimeMessage {} {
        return [my jget msg]
    }
    

    method getDebugInfo {} {
        if {[my jget isDebug]} {
            return [string cat "More Logging Before This To Standard Out: " [jstr [jstringfrom [jstr [my jget bs]]]]]
        } else {
            return "Debugging Is Off"
        }
    }
    

    method log {} {
        return [string cat "\nHashMap: " [jstr [my toHashMap]]]
    }
    

    method toHashMap {} {
        my variable msg
        try {
            set hashMap [[::StdUtil::getInstance] createHashMap]
            $hashMap put [::EmailData::staticGet_SERVER] [[my jget properties] get [::Email::staticGet_SMTP_HOST]]
            set addresses [$msg getFrom]
            if {[expr {$addresses ne {}}]} {
                for {set index 0} {[expr {$index < [$addresses length]}]} {jpostincr index 1} {
                    $hashMap put [::EmailData::staticGet_FROM] [jstr [$addresses get $index]]
                }
            }
            set addresses [$msg getRecipients [[::Message::staticGet_RecipientType] jget TO]]
            if {[expr {$addresses ne {}}]} {
                for {set index 0} {[expr {$index < [$addresses length]}]} {jpostincr index 1} {
                    $hashMap put [::EmailData::staticGet_TO] [jstr [$addresses get $index]]
                }
            }
            set addresses [$msg getRecipients [[::Message::staticGet_RecipientType] jget CC]]
            if {[expr {$addresses ne {}}]} {
                for {set index 0} {[expr {$index < [$addresses length]}]} {jpostincr index 1} {
                    $hashMap put [::EmailData::staticGet_CC] [jstr [$addresses get $index]]
                }
            }
            set addresses [$msg getRecipients [[::Message::staticGet_RecipientType] jget BCC]]
            if {[expr {$addresses ne {}}]} {
                for {set index 0} {[expr {$index < [$addresses length]}]} {jpostincr index 1} {
                    $hashMap put [::EmailData::staticGet_BCC] [jstr [$addresses get $index]]
                }
            }
            $hashMap put [::EmailData::staticGet_SUBJECT] [$msg getSubject]
            set mimeMultipart [$msg getContent]
            if {[expr {$mimeMultipart ne {}}]} {
                for {set index 0} {[expr {$index < [$mimeMultipart getCount]}]} {jpostincr index 1} {
                    set content [[$mimeMultipart getBodyPart $index] getContent]
                    $hashMap put [::EmailData::staticGet_CONTENT] $content
                }
            }
            return $hashMap
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget EMAILLOGGINGERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] "toHashMap()" $e
            }
            ::error $e
        }
    }
    

    method toXmlNode {document} {
        set node [::ModDomHelper::createNameValueNodes $document [::EmailData::staticGet_NAME] [my toHashMap]]
        return $node
    }
    

    method toXmlDoc {} {
        ::error [jexception Exception [[::CommonStrings::getInstance] jget NOT_IMPLEMENTED]]
    }
}
jregisterclass {org.allbinary.logic.communication.smtp.Email} ::Email {::EmailInterface}

namespace eval ::Email {
    variable DEBUGValue {}
    variable DEBUGSet 0
    proc staticGet_DEBUG {} {
        variable DEBUGValue
        variable DEBUGSet
        if {!$DEBUGSet} {
            set DEBUGSet 1
            set DEBUGValue "mail.debug"
        }
        return $DEBUGValue
    }
    proc staticSet_DEBUG {value} {
        variable DEBUGValue
        variable DEBUGSet
        set DEBUGSet 1
        set DEBUGValue $value
    }
    variable SMTP_HOSTValue {}
    variable SMTP_HOSTSet 0
    proc staticGet_SMTP_HOST {} {
        variable SMTP_HOSTValue
        variable SMTP_HOSTSet
        if {!$SMTP_HOSTSet} {
            set SMTP_HOSTSet 1
            set SMTP_HOSTValue "mail.smtp.host"
        }
        return $SMTP_HOSTValue
    }
    proc staticSet_SMTP_HOST {value} {
        variable SMTP_HOSTValue
        variable SMTP_HOSTSet
        set SMTP_HOSTSet 1
        set SMTP_HOSTValue $value
    }
    variable SMTP_PORTValue {}
    variable SMTP_PORTSet 0
    proc staticGet_SMTP_PORT {} {
        variable SMTP_PORTValue
        variable SMTP_PORTSet
        if {!$SMTP_PORTSet} {
            set SMTP_PORTSet 1
            set SMTP_PORTValue "mail.smtp.port"
        }
        return $SMTP_PORTValue
    }
    proc staticSet_SMTP_PORT {value} {
        variable SMTP_PORTValue
        variable SMTP_PORTSet
        set SMTP_PORTSet 1
        set SMTP_PORTValue $value
    }
    variable SMTP_USERValue {}
    variable SMTP_USERSet 0
    proc staticGet_SMTP_USER {} {
        variable SMTP_USERValue
        variable SMTP_USERSet
        if {!$SMTP_USERSet} {
            set SMTP_USERSet 1
            set SMTP_USERValue "mail.smtp.user"
        }
        return $SMTP_USERValue
    }
    proc staticSet_SMTP_USER {value} {
        variable SMTP_USERValue
        variable SMTP_USERSet
        set SMTP_USERSet 1
        set SMTP_USERValue $value
    }
    variable SMTP_RETURN_ADDRESSValue {}
    variable SMTP_RETURN_ADDRESSSet 0
    proc staticGet_SMTP_RETURN_ADDRESS {} {
        variable SMTP_RETURN_ADDRESSValue
        variable SMTP_RETURN_ADDRESSSet
        if {!$SMTP_RETURN_ADDRESSSet} {
            set SMTP_RETURN_ADDRESSSet 1
            set SMTP_RETURN_ADDRESSValue "mail.from"
        }
        return $SMTP_RETURN_ADDRESSValue
    }
    proc staticSet_SMTP_RETURN_ADDRESS {value} {
        variable SMTP_RETURN_ADDRESSValue
        variable SMTP_RETURN_ADDRESSSet
        set SMTP_RETURN_ADDRESSSet 1
        set SMTP_RETURN_ADDRESSValue $value
    }
    variable SMTP_LOCAL_HOSTValue {}
    variable SMTP_LOCAL_HOSTSet 0
    proc staticGet_SMTP_LOCAL_HOST {} {
        variable SMTP_LOCAL_HOSTValue
        variable SMTP_LOCAL_HOSTSet
        if {!$SMTP_LOCAL_HOSTSet} {
            set SMTP_LOCAL_HOSTSet 1
            set SMTP_LOCAL_HOSTValue "mail.smtp.localhost"
        }
        return $SMTP_LOCAL_HOSTValue
    }
    proc staticSet_SMTP_LOCAL_HOST {value} {
        variable SMTP_LOCAL_HOSTValue
        variable SMTP_LOCAL_HOSTSet
        set SMTP_LOCAL_HOSTSet 1
        set SMTP_LOCAL_HOSTValue $value
    }
}


