<?xml version="1.0" encoding="UTF-8"?>
<!--
  Bloc XSLT — Nivell 7. Transformacions més riques
  Ex2: Text pla — una línia per llibre: Títol - Autor - Any
  Sortida: text pla
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text"/>

  <xsl:template match="/">
    <xsl:for-each select="/biblioteca/llibre">
      <xsl:value-of select="titol"/>
      <xsl:text> - </xsl:text>
      <xsl:value-of select="autor"/>
      <xsl:text> - </xsl:text>
      <xsl:value-of select="any"/>
      <xsl:text>&#10;</xsl:text>
    </xsl:for-each>
  </xsl:template>

</xsl:stylesheet>
