<?xml version="1.0" encoding="UTF-8"?>
<!--
  Bloc XSLT — Nivell 5. Ordenació
  Ex1: Ordena els llibres per any de publicació
  Ex2: Ordena els llibres per títol alfabèticament
  Ex3: Ordena els llibres per preu de més car a més barat
  Ex4: Taula HTML amb els llibres ordenats per any
  Ex5: Mostra només els disponibles i ordena'ls per títol
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca — Ordenació</h1>

        <!-- Ex1: Ordenats per any -->
        <h2>Per any de publicació</h2>
        <ul>
          <xsl:for-each select="/biblioteca/llibre">
            <xsl:sort select="any" data-type="number" order="ascending"/>
            <li><xsl:value-of select="titol"/> (<xsl:value-of select="any"/>)</li>
          </xsl:for-each>
        </ul>

        <!-- Ex2: Ordenats per títol -->
        <h2>Per ordre alfabètic</h2>
        <ul>
          <xsl:for-each select="/biblioteca/llibre">
            <xsl:sort select="titol" data-type="text" order="ascending"/>
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

        <!-- Ex3: Ordenats per preu descendent -->
        <h2>Per preu (de més car a més barat)</h2>
        <ul>
          <xsl:for-each select="/biblioteca/llibre">
            <xsl:sort select="preu" data-type="number" order="descending"/>
            <li><xsl:value-of select="titol"/> — <xsl:value-of select="preu"/>€</li>
          </xsl:for-each>
        </ul>

        <!-- Ex4: Taula ordenada per any -->
        <h2>Taula ordenada per any</h2>
        <table border="1">
          <tr>
            <th>Títol</th>
            <th>Autor</th>
            <th>Any</th>
            <th>Preu</th>
          </tr>
          <xsl:for-each select="/biblioteca/llibre">
            <xsl:sort select="any" data-type="number" order="ascending"/>
            <tr>
              <td><xsl:value-of select="titol"/></td>
              <td><xsl:value-of select="autor"/></td>
              <td><xsl:value-of select="any"/></td>
              <td><xsl:value-of select="preu"/>€</td>
            </tr>
          </xsl:for-each>
        </table>

        <!-- Ex5: Disponibles ordenats per títol -->
        <h2>Disponibles ordenats per títol</h2>
        <ul>
          <xsl:for-each select="/biblioteca/llibre[@estat='disponible']">
            <xsl:sort select="titol" data-type="text" order="ascending"/>
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
