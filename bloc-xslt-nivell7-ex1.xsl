<?xml version="1.0" encoding="UTF-8"?>
<!--
  Bloc XSLT — Nivell 7. Transformacions més riques
  Ex1: Transforma XML: llibre->obra, titol->nom, autor->escriptor
  
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" indent="yes"/>

  <xsl:template match="/">
    <biblioteca>
      <xsl:for-each select="/biblioteca/llibre">
        <obra isbn="{@isbn}" estat="{@estat}">
          <nom><xsl:value-of select="titol"/></nom>
          <escriptor><xsl:value-of select="autor"/></escriptor>
          <genere><xsl:value-of select="genere"/></genere>
          <any><xsl:value-of select="any"/></any>
          <preu><xsl:value-of select="preu"/></preu>
        </obra>
      </xsl:for-each>
      <xsl:for-each select="/biblioteca/revista">
        <revista codi="{@codi}">
          <titol><xsl:value-of select="titol"/></titol>
          <mes><xsl:value-of select="mes"/></mes>
          <any><xsl:value-of select="any"/></any>
        </revista>
      </xsl:for-each>
    </biblioteca>
  </xsl:template>

</xsl:stylesheet>
