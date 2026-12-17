<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:template match="/">
        <html><body>
            <h1>Biblioteca</h1>
            <h2>Exercici 1: Llibres disponibles</h2>
            <ul><xsl:for-each select="/biblioteca/llibre[@estat='disponible']">
                <li><xsl:value-of select="titol"/></li>
            </xsl:for-each></ul>
            <h2>Exercici 2: Preu superior a 12</h2>
            <ul><xsl:for-each select="/biblioteca/llibre[preu > 12]">
                <li><xsl:value-of select="titol"/> - <xsl:value-of select="preu"/> €</li>
            </xsl:for-each></ul>
            <h2>Exercici 3: Llibre antic</h2>
            <ul><xsl:for-each select="/biblioteca/llibre">
                <li><xsl:value-of select="titol"/>
                    <xsl:if test="any &lt; 1980"> - Llibre antic</xsl:if>
                </li>
            </xsl:for-each></ul>
            <h2>Exercici 4: Estat</h2>
            <ul><xsl:for-each select="/biblioteca/llibre">
                <li><xsl:value-of select="titol"/> -
                    <xsl:choose>
                        <xsl:when test="@estat='prestat'">En préstec</xsl:when>
                        <xsl:otherwise>Disponible</xsl:otherwise>
                    </xsl:choose>
                </li>
            </xsl:for-each></ul>
            <h2>Exercici 5: Fantasia o distopia</h2>
            <ul><xsl:for-each select="/biblioteca/llibre[genere='fantasia' or genere='distopia']">
                <li><xsl:value-of select="titol"/></li>
            </xsl:for-each></ul>
        </body></html>
    </xsl:template>
</xsl:stylesheet>
