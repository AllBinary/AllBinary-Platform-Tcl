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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

if {[info object isa class ::TransactionResult]} {
    oo::define ::TransactionResult superclass ::JObject
} else {
oo::class create ::TransactionResult {
    superclass ::JObject
}
}

oo::define ::TransactionResult {
    method initDefaults_TransactionResult {} {
        my variable logUtil commonStrings keyValuePairs result
        set logUtil {}
        set commonStrings {}
        set keyValuePairs {}
        set result {}
    }
    method initFields_TransactionResult {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_TransactionResult
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs result
                lappend jctorCalls [list jctor_TransactionResult_1 {*}$jctorArgs]
                next 
                my initFields_TransactionResult
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs keyValuePairs
                lappend jctorCalls [list jctor_TransactionResult_2 {*}$jctorArgs]
                next 
                my initFields_TransactionResult
                break
            }
            ::error "No matching TransactionResult constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransactionResult_1 {result} {
        try {
            my jset result $result
            set tokenizer [::Tokenizer new [[::CommonSeps::getInstance] jget AMPERSAND]]
            set tokens [$tokenizer getTokensFromString $result [::BasicArrayListD new]]
            set tokenizer2 [::Tokenizer new [[::CommonSeps::getInstance] jget EQUALS]]
            set hashtable [$tokenizer2 getTokens $tokens]
            [my jget keyValuePairs] putAll $hashtable
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set exceptionMessage "TransactionResult Constructor Failed"
            [my jget logUtil] putF $exceptionMessage [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    method jctor_TransactionResult_2 {keyValuePairs} {
        set keyValuePairs $keyValuePairs
        my jset result "Needs to have the hashmap converted to string for other constructor"
    }
    

    method toString {} {
        return [my jget result]
    }
    

    method toHashMap {} {
        return [my jget keyValuePairs]
    }
    

    method getAllPossibleKeys {} {
        set paymentTransactionKeysFactory [::PaymentTransactionKeysFactory::getInstance]
        set verisignResponseKeys [::BasicArrayListD new]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget RESULT]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget PNREF]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget RESPMSG]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget AUTHCODE]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget AVSADDR]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget AVSZIP]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget ORIGRESULT]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget STATUS]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget FRAUDCODE]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget FRAUDMSG]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget ERRCODE]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget SCORE]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget REASON1]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget REASON2]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget REASON3]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget EXCEPTION1]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget EXCEPTION2]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget EXCEPTION3]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget EXCEPTION4]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget EXCEPTION5]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget EXCEPTION6]]
        $verisignResponseKeys add [jstr [$paymentTransactionKeysFactory jget EXCEPTION7]]
        return $verisignResponseKeys
    }
    

    method getValues {} {
        my variable keyValuePairs
        set keyVector [my getAllPossibleKeys]
        set valueVector [::BasicArrayListD new]
        set size [$keyVector size]
        for {set i 0} {[expr {$i < $size}]} {jpostincr i 1} {
            set key [$keyVector get $i]
            if {[$keyValuePairs containsKey $key]} {
                $valueVector add [$keyValuePairs get $key]
            } else {
                set stringUtil [::StringUtil::getInstance]
                $valueVector add [$stringUtil jget EMPTY_STRING]
            }
        }
        return $valueVector
    }
    

    method getPnRef {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget PNREF]]]
    }
    

    method getRespMsg {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget RESPMSG]]]
    }
    

    method getResult {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget RESULT]]]
    }
    

    method getScore {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget SCORE]]]
    }
    

    method getStatus {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget STATUS]]]
    }
    

    method getFraudCode {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget FRAUDCODE]]]
    }
    

    method getFraudMsg {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget FRAUDMSG]]]
    }
    

    method getOrigResult {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget ORIGRESULT]]]
    }
    

    method getAvsAddr {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget AVSADDR]]]
    }
    

    method getAvsZip {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget AVSZIP]]]
    }
    

    method getErrCode {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget ERRCODE]]]
    }
    

    method getException1 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget EXCEPTION1]]]
    }
    

    method getException2 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget EXCEPTION2]]]
    }
    

    method getException3 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget EXCEPTION3]]]
    }
    

    method getException4 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget EXCEPTION4]]]
    }
    

    method getException5 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget EXCEPTION5]]]
    }
    

    method getException6 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget EXCEPTION6]]]
    }
    

    method getException7 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget EXCEPTION7]]]
    }
    

    method getReason1 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget REASON1]]]
    }
    

    method getReason2 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget REASON2]]]
    }
    

    method getReason3 {} {
        return [[my jget keyValuePairs] get [jstr [[::PaymentTransactionKeysFactory::getInstance] jget REASON3]]]
    }
}
jregisterclass {org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult} ::TransactionResult {::TransactionResultInterface}

namespace eval ::TransactionResult {
}


