<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:template match="/">
        <html><body>
            <h1>Biblioteca</h1>
            <ul><xsl:for-each select="/biblioteca/llibre">
                <li><xsl:value-of select="titol"/></li>
            </xsl:for-each></ul>
            <p>Nombre total de llibres: <xsl:value-of select="count(/biblioteca/llibre)"/></p>
        </body></html>
    </xsl:template>
</xsl:stylesheet>
