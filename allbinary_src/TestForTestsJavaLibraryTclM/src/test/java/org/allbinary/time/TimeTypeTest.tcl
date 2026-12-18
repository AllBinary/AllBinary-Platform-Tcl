# Generated Code Do Not Modify
# package org.allbinary.time
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TimeTypeUtil}

if {[info object isa class ::TimeTypeTest]} {
    oo::define ::TimeTypeTest superclass ::JObject
} else {
oo::class create ::TimeTypeTest {
    superclass ::JObject
}
}

oo::define ::TimeTypeTest {
    method initDefaults_TimeTypeTest {} {
    }
    method initFields_TimeTypeTest {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method isNight_returnsTrue_for_hours_less_than_6 {} {
        {# Otherwise - statement - ForEachStmt}
    }
    

    method isNight_returnsTrue_for_hours_greater_than_18 {} {
        {# Otherwise - statement - ForEachStmt}
    }
    

    method isNight_returnsFalse_for_boundary_hours_6_and_18 {} {
        {# Otherwise - statement - ForEachStmt}
    }
    

    method getNightOrDay_returns_expected_label {} {
        set nightUtil [::TimeTypeTest_TestableTimeTypeUtil new 0]
        ::Assertions::assertEquals [$nightUtil jget NIGHT] [$nightUtil getNightOrDay]
        set dayUtil [::TimeTypeTest_TestableTimeTypeUtil new 12]
        ::Assertions::assertEquals [$dayUtil jget DAY] [$dayUtil getNightOrDay]
    }
    

    method getHourOfDay_long_converts_epoch_to_local_hour {} {
        set util [::TimeTypeUtil new]
        {# Otherwise - statement - ForEachStmt}
    }
    

    method isNight_long_expected_ranges {} {
        set util [::TimeTypeUtil new]
        {# Otherwise - statement - ForEachStmt}
        {# Otherwise - statement - ForEachStmt}
    }
    

    method getNightOrDay_long_consistency {} {
        set util [::TimeTypeUtil new]
        set nightMillis [::TimeTypeTest::millisForHourLocal 0]
        set dayMillis [::TimeTypeTest::millisForHourLocal 12]
        ::Assertions::assertEquals [$util jget NIGHT] [$util getNightOrDay $nightMillis]
        ::Assertions::assertEquals [$util jget DAY] [$util getNightOrDay $dayMillis]
    }
    

    method boundaries_day_for_long_based_api {} {
        set util [::TimeTypeUtil new]
        {# Otherwise - statement - ForEachStmt}
    }
    

    method constants_accessible_and_stable {} {
        set util [::TimeTypeUtil new]
        ::Assertions::assertEquals "Night" [$util jget NIGHT]
        ::Assertions::assertEquals "Day" [$util jget DAY]
    }
    

    method getInstance_returns_same_singleton {} {
        set a [::TimeTypeUtil::getInstance]
        set b [::TimeTypeUtil::getInstance]
        ::Assertions::assertSame $a $b
    }
}
jregisterclass {org.allbinary.time.TimeTypeTest} ::TimeTypeTest

namespace eval ::TimeTypeTest {
    proc millisForHourLocal {hour} {
        set cal [::Calendar::getInstance]
        $cal set [::Calendar::staticGet_HOUR_OF_DAY] $hour
        $cal set [::Calendar::staticGet_MINUTE] 0
        $cal set [::Calendar::staticGet_SECOND] 0
        $cal set [::Calendar::staticGet_MILLISECOND] 0
        return [$cal getTimeInMillis]
    }
}

if {[info object isa class ::TimeTypeTest_TestableTimeTypeUtil]} {
    oo::define ::TimeTypeTest_TestableTimeTypeUtil superclass ::TimeTypeUtil
} else {
oo::class create ::TimeTypeTest_TestableTimeTypeUtil {
    superclass ::TimeTypeUtil
}
}

oo::define ::TimeTypeTest_TestableTimeTypeUtil {
    method initDefaults_TimeTypeTest_TestableTimeTypeUtil {} {
        my variable hour
        set hour 0
    }
    method initFields_TimeTypeTest_TestableTimeTypeUtil {} {
            
        return
    }
        
    constructor {hour} {
        my initDefaults_TimeTypeTest_TestableTimeTypeUtil
        next
            my jset hour $hour
        }
        
        method getHourOfDay {args} {
        if {[llength $args] == 0} {
            return [my jget hour]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.time.TimeTypeTest_TestableTimeTypeUtil} ::TimeTypeTest_TestableTimeTypeUtil

namespace eval ::TimeTypeTest_TestableTimeTypeUtil {
}


