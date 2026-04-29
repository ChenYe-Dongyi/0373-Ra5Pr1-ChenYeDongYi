<?xml version="1.0" encoding="UTF-8"?>
<!--
  Bloc XSLT — Nivell 4. Filtres i condicions
  Ex1: Mostra només els llibres disponibles
  Ex2: Mostra només els llibres amb preu > 12
  Ex3: Text "Llibre antic" quan any < 1980
  Ex4: Text "En préstec" o "Disponible" segons l'atribut estat
  Ex5: Mostra només gènere fantasia o distopia
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca</h1>

        <!-- Ex1: Llibres disponibles -->
        <h2>Llibres disponibles</h2>
        <ul>
          <xsl:for-each select="/biblioteca/llibre[@estat='disponible']">
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

        <!-- Ex2: Llibres amb preu > 12 -->
        <h2>Llibres amb preu superior a 12€</h2>
        <ul>
          <xsl:for-each select="/biblioteca/llibre[preu > 12]">
            <li><xsl:value-of select="titol"/> — <xsl:value-of select="preu"/>€</li>
          </xsl:for-each>
        </ul>

        <!-- Ex3 i Ex4: Taula amb condicions "Llibre antic" i estat -->
        <h2>Tots els llibres amb condicions</h2>
        <table border="1">
          <tr>
            <th>Títol</th>
            <th>Any</th>
            <th>Estat</th>
            <th>Nota</th>
          </tr>
          <xsl:for-each select="/biblioteca/llibre">
            <tr>
              <td><xsl:value-of select="titol"/></td>
              <td><xsl:value-of select="any"/></td>
              <!-- Ex4: En préstec / Disponible -->
              <td>
                <xsl:choose>
                  <xsl:when test="@estat='prestat'">En préstec</xsl:when>
                  <xsl:otherwise>Disponible</xsl:otherwise>
                </xsl:choose>
              </td>
              <!-- Ex3: Llibre antic -->
              <td>
                <xsl:if test="any &lt; 1980">Llibre antic</xsl:if>
              </td>
            </tr>
          </xsl:for-each>
        </table>

        <!-- Ex5: Fantasia o distopia -->
        <h2>Gènere fantasia o distopia</h2>
        <ul>
          <xsl:for-each select="/biblioteca/llibre[genere='fantasia' or genere='distopia']">
            <li><xsl:value-of select="titol"/> (<xsl:value-of select="genere"/>)</li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
