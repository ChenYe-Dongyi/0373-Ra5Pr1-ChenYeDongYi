<?xml version="1.0" encoding="UTF-8"?>
<!--
  Bloc XSLT — Nivell 1. Estructura mínima
  Ex1: Document XSLT mínim amb xsl:stylesheet i match="/"
  Ex2: Genera <html> + <body> + títol "Biblioteca"
  Ex3: Afegeix paràgraf "Llista de documents disponibles"
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca</h1>
        <p>Llista de documents disponibles</p>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
