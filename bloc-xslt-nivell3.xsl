<?xml version="1.0" encoding="UTF-8"?>
<!--
  Bloc XSLT — Nivell 3. Recorregut amb xsl:for-each
  Ex1: Llista <ul> amb el títol de tots els llibres
  Ex2: Llista <ul> amb "títol - autor" per a cada llibre
  Ex3: Taula HTML amb Títol, Autor i Any
  Ex4: Taula HTML amb quarta columna Preu
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca</h1>

        <!-- Ex1: Llista de títols -->
        <h2>Títols dels llibres</h2>
        <ul>
          <xsl:for-each select="/biblioteca/llibre">
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

        <!-- Ex2: Llista títol - autor -->
        <h2>Títol i autor</h2>
        <ul>
          <xsl:for-each select="/biblioteca/llibre">
            <li>
              <xsl:value-of select="titol"/> - <xsl:value-of select="autor"/>
            </li>
          </xsl:for-each>
        </ul>

        <!-- Ex3 i Ex4: Taula amb Títol, Autor, Any i Preu -->
        <h2>Taula de llibres</h2>
        <table border="1">
          <tr>
            <th>Títol</th>
            <th>Autor</th>
            <th>Any</th>
            <th>Preu</th>
          </tr>
          <xsl:for-each select="/biblioteca/llibre">
            <tr>
              <td><xsl:value-of select="titol"/></td>
              <td><xsl:value-of select="autor"/></td>
              <td><xsl:value-of select="any"/></td>
              <td><xsl:value-of select="preu"/>€</td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
