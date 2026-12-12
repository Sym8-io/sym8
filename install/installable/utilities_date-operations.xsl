<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<!--
    Performs date calculations by adding or subtracting days from a given date.
    Converts the Gregorian date to a Julian Day Number (JDN), applies the day offset,
    and converts the result back to a Gregorian date.

    Required parameters:
    - givenDate: The input date in YYYY-MM-DD format (optional time component supported).
    - daysDiff: The number of days to add or subtract.

    Based on "Date operations on xsl 1.0" by michael.hor257k
    on Stack Overflow:
    https://stackoverflow.com/a/23569278

    Licensed under CC BY-SA 3.0:
    https://creativecommons.org/licenses/by-sa/3.0/

    Adapted for Sym8 by wrapping the date calculation in a
    reusable named template.
-->
<xsl:template name="date-operations">
    <xsl:param name="givenDate"/>
    <xsl:param name="daysDiff"/>
    <xsl:param name="JDN">
        <xsl:call-template name="JDN">
            <xsl:with-param name="date" select="$givenDate"/>
        </xsl:call-template>
    </xsl:param>
    <xsl:param name="newDate">
        <xsl:call-template name="GD">
            <xsl:with-param name="JDN" select="$JDN + $daysDiff"/>
        </xsl:call-template>
    </xsl:param>
    <xsl:value-of select="$newDate" />
</xsl:template>

<!-- Converts a Gregorian calendar date into a Julian Day Number (JDN). -->
<xsl:template name="JDN">
    <xsl:param name="date"/>
    <xsl:param name="year" select="substring($date, 1, 4)"/>
    <xsl:param name="month" select="substring($date, 6, 2)"/>
    <xsl:param name="day" select="substring($date, 9, 2)"/>
    <xsl:param name="a" select="floor((14 - $month) div 12)"/>
    <xsl:param name="y" select="$year + 4800 - $a"/>
    <xsl:param name="m" select="$month + 12*$a - 3"/>
    <xsl:value-of select="$day + floor((153*$m + 2) div 5) + 365*$y + floor($y div 4) - floor($y div 100) + floor($y div 400) - 32045" />
</xsl:template>

<!-- Converts a Julian Day Number (JDN) back into a Gregorian calendar date. -->
<xsl:template name="GD">
    <xsl:param name="JDN"/>
    <xsl:param name="f" select="$JDN + 1401 + floor((floor((4 * $JDN + 274277) div 146097) * 3) div 4) - 38"/>
    <xsl:param name="e" select="4*$f + 3"/>
    <xsl:param name="g" select="floor(($e mod 1461) div 4)"/>
    <xsl:param name="h" select="5*$g + 2"/>
    <xsl:param name="D" select="floor(($h mod 153) div 5 ) + 1"/>
    <xsl:param name="M" select="(floor($h div 153) + 2) mod 12 + 1"/>
    <xsl:param name="Y" select="floor($e div 1461) - 4716 + floor((14 - $M) div 12)"/>
    <xsl:param name="MM" select="substring(100 + $M, 2)"/>
    <xsl:param name="DD" select="substring(100 + $D, 2)"/>
    <xsl:value-of select="concat($Y, '-', $MM, '-', $DD)" />
</xsl:template>

</xsl:stylesheet>
