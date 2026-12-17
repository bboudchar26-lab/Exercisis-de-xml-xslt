<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:template match="/">
        <html>
            <head>
                <title>Biblioteca</title>
                <style>
                    .disponible { color: green; }
                    .prestat { color: red; }
                </style>
            </head>
            <body>
                <h1>Llibres de la biblioteca</h1>
                <ul>
                    <xsl:for-each select="/biblioteca/llibre">
                        <li>
                            <xsl:attribute name="class"><xsl:value-of select="@estat"/></xsl:attribute>
                            <xsl:value-of select="titol"/> - <xsl:value-of select="autor"/>
                        </li>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
