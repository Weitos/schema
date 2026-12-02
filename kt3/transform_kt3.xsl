<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:key name="by-teacher" match="teacher" use="."/>
    <xsl:key name="by-keyword" match="keyword" use="."/>

    <xsl:param name="target-teacher" select="'Борисов И.О.'"/>
    <xsl:param name="target-keyword-1" select="'XML'"/>
    <xsl:param name="target-keyword-2" select="'XSLT'"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Наши курсы</title>
            </head>
            <body>
                <h1>Наши курсы</h1>
                <h3>Курсы, которые читает <xsl:value-of select="$target-teacher"/></h3>
                <ul>
                    <xsl:for-each select="key('by-teacher', $target-teacher)/../..">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul> 
                <h3>Курсы, которые используют <xsl:value-of select="$target-keyword-1"/></h3>
                <ul>
                    <xsl:for-each select="key('by-keyword', $target-keyword-1)/../..">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>
                <h3>Курсы, которые читает <xsl:value-of select="$target-teacher"/>, и в которых есть тема <xsl:value-of select="$target-keyword-2"/></h3>
                <ul>
                    <xsl:for-each select="key('by-teacher', $target-teacher)/../..[keywords/keyword = $target-keyword-2]">
                        <li><xsl:value-of select="title"/></li>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
