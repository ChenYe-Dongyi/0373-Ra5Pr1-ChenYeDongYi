<?xml version="1.0" encoding="UTF-8"?>
<!--
  Bloc XSLT — Nivell 6. Plantilles
  Ex1: Plantilla per a "llibre" que genera <li> amb el títol
  Ex2: Plantilla principal aplica plantilles a tots els llibres
  Ex3: Plantilla específica per a "revista"
  Ex4: Sortida amb dues seccions: llibres i revistes
  Ex5: Pàgina HTML amb títol general, llista de llibres i llista de revistes
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <!-- Plantilla principal (Ex2, Ex4, Ex5) -->
  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca</h1>

        <!-- Secció de llibres -->
        <h2>Llibres</h2>
        <ul>
          <xsl:apply-templates select="/biblioteca/llibre"/>
        </ul>

        <!-- Secció de revistes -->
        <h2>Revistes</h2>
        <ul>
          <xsl:apply-templates select="/biblioteca/revista"/>
        </ul>
      </body>
    </html>
  </xsl:template>

  <!-- Ex1, Ex2: Plantilla per a cada llibre -->
  <xsl:template match="llibre">
    <li><xsl:value-of select="titol"/></li>
  </xsl:template>

  <!-- Ex3: Plantilla específica per a revista -->
  <xsl:template match="revista">
    <li>
      <xsl:value-of select="titol"/>
      (Codi: <xsl:value-of select="@codi"/>,
      <xsl:value-of select="mes"/>
      <xsl:value-of select="any"/>)
    </li>
  </xsl:template>

</xsl:stylesheet>
