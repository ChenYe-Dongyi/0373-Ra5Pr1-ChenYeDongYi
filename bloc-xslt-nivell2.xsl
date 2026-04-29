<?xml version="1.0" encoding="UTF-8"?>
<!--
  Bloc XSLT — Nivell 2. Mostrar valors concrets
  Ex1: Títol del primer llibre en HTML
  Ex2: Títol i autor del primer llibre en HTML
  Ex3: Codi de la revista
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca</h1>

        <!-- Ex1 i Ex2: Títol i autor del primer llibre -->
        <h2>Primer llibre</h2>
        <p><strong>Títol:</strong> <xsl:value-of select="/biblioteca/llibre[1]/titol"/></p>
        <p><strong>Autor:</strong> <xsl:value-of select="/biblioteca/llibre[1]/autor"/></p>

        <!-- Ex3: Codi de la revista -->
        <h2>Revista</h2>
        <p><strong>Codi:</strong> <xsl:value-of select="/biblioteca/revista/@codi"/></p>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
