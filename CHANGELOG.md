# Changelog

## [1.3.8] - 2025-10-10
1. Ported from tyme4j v1.3.8.

## [1.3.9] - 2025-10-31
1. Added: ThreePillars.
2. Added: Get ThreePillars from LunarDay and SixtyCycleDay.
3. Added: Get SolarDay from ThreePillars.
4. Added: Get SolarDay from SolarTerm.
5. Optimized: Get SixtyCycleMonth from SixtyCycleDay.
6. Optimized: Get SolarTerm from SolarDay.

## [1.4.0] - 2025-11-05
1. Added: 2026 legal holidays.

## [1.4.1] - 2026-01-22
1. Fixed: Errors in SixtyCycle of LunarMonth.
2. Fixed: Errors in SolarTerm of SolarDay.
3. Fixed: Errors in converting SolarDay to SixtyCycleDay.
4. Removed: Cached data for LunarMonth.
5. Optimized: Reduced object references.

## [1.4.2] - 2026-02-10
1. Fixed: Workday adjustment issue for 2026-09-20.
2. Optimized: Performance of LunarFestival.

## [1.4.3] - 2026-03-20
1. Fixed: Errors in isBefore/isAfter comparison for LunarDay.
2. Refactored: Tibetan calendar.
3. Added: Event.
4. Optimized: Code and algorithms.
5. Modified: Names of SolarFestival and LegalHoliday.

## [1.4.4] - 2026-05-12
1. Removed: FestivalType.
2. Optimized: SolarFestival and LunarFestival are now implemented by Event.
3. Optimized: SolarWeek and LunarWeek share the same name. 
4. Optimized: RabByungMonth uses the name of LunarMonth. 
5. Optimized: RabByungElement use separate names.

## [1.5.0] - 2026-06-28
1. Added：Hijri calendar。
2. Optimized：Code and algorithms.

## [1.5.1] - 2026-11-06
1. Added: 2027 legal holidays.

## [1.5.2] - 2026-12-15
1. Added: getMonthValue() to replace the deprecated getMonthWithLeap(), returning a negative number when the month is a leap month.
2. Fixed: Error when getting the day list of a solar month in October 1582.
3. Fixed: Errors or false matches when searching, deleting, or updating events whose names contain regular expression special characters.
4. Fixed: Searching, deleting, or updating events mistakenly affecting another event when one event name is a prefix of another.
5. Fixed: Missing single-character events when getting all events.
6. Fixed: Error when date overflow occurs due to event delay days (negative delay), now returns null.
7. Optimized: Eliminated redundant calculations of Jupiter direction, TwelveStar and TwentyEightStar.
8. Optimized: Improved performance of calculating the SixtyCycle of the hour.
9. Optimized: More abstraction and refactoring to reduce duplicate code.
10. Optimized: RabByungDay reuses the name of LunarDay.

## [1.5.3] - 2026-12-19
1. Fixed: SolarTime.getTerm() returned the previous solar term between the precise term instant and midnight when the instant falls on the evening of the previous calendar day.
2. Fixed: JulianDay.getSolarTime() throws an error when seconds are rounded to 60.
