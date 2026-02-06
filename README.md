#  Hello

This is another "Badly written application"

We want from you create mechanism to make human-readable description of ical recurrance string. From `FREQ=WEEKLY;BYDAY=MO,WE` to `every week on Monday, Wednesday`

Main change point is `TestDescription/DescriptionFormatter.swift` file.
I suggest start from daily recurrence, then continue to weekly etc.

This links wil help you:
 - https://www.textmagic.com/free-tools/rrule-generator
 - https://jkbrzt.github.io/rrule/
 - https://icalendar.org/iCalendar-RFC-5545/3-8-5-3-recurrence-rule.html
