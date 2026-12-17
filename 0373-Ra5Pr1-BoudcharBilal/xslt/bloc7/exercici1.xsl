<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" indent="yes"/>

    <xsl:template match="@* | node()">
        <xsl:copy>
            <xsl:apply-templates select="@* | node()"/>
        </xsl:copy>
    </xsl:template>

    <xsl:template match="llibre">
        <obra><xsl:apply-templates select="@* | node()"/></obra>
    </xsl:template>

    <xsl:template match="titol">
        <nom><xsl:apply-templates select="@* | node()"/></nom>
    </xsl:template>

    <xsl:template match="autor">
        <escriptor><xsl:apply-templates select="@* | node()"/></escriptor>
    </xsl:template>
</xsl:stylesheet>
