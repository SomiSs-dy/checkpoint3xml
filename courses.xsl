<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:param name="teacher" select="'Борисов И.О.'"/>
  <xsl:param name="keyword1" select="'XML'"/>
  <xsl:param name="keyword2" select="'XSLT'"/>

  <xsl:key name="by-teacher" match="teacher" use="."/>
  <xsl:key name="by-keyword" match="keyword" use="."/>

  <xsl:template match="/courses">
    <html lang="ru">
      <head>
        <meta charset="UTF-8"/>
        <title>Наши курсы</title>
      </head>
      <body>
        <h1>Наши курсы</h1>

        <h3>Курсы, которые читает <xsl:value-of select="$teacher"/></h3>
        <ul>
          <xsl:for-each select="key('by-teacher', $teacher)/../..">
            <li><xsl:value-of select="title"/></li>
          </xsl:for-each>
        </ul>

        <h3>Курсы, которые используют <xsl:value-of select="$keyword1"/></h3>
        <ul>
          <xsl:for-each select="key('by-keyword', $keyword1)/../..">
            <li><xsl:value-of select="title"/></li>
          </xsl:for-each>
        </ul>

        <h3>Курсы, которые читает <xsl:value-of select="$teacher"/> и в которых есть тема <xsl:value-of select="$keyword2"/></h3>
        <ul>
          <xsl:for-each select="key('by-teacher', $teacher)/../parent::course[keywords/keyword = $keyword2]">
            <li><xsl:value-of select="title"/></li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
