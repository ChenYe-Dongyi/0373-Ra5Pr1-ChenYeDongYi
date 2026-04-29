<?xml version="1.0" encoding="UTF-8"?>
<!--
  Bloc XSLT — Nivell 7. Transformacions més riques
  Ex3: Pàgina HTML amb classe CSS diferent segons l'estat del llibre
  Ex4: Nombre total de llibres al final de la pàgina
  Ex5: Preu mitjà dels llibres (XSLT 1.0: sum/count)
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <head>
        <title>Biblioteca</title>
        <style>
          body  { font-family: Arial, sans-serif; padding: 20px; }
          table { border-collapse: collapse; width: 100%; }
          th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
          th { background-color: #4a90d9; color: white; }
          /* Ex3: Classe CSS per estat */
          .disponible { background-color: #d4edda; }
          .prestat    { background-color: #f8d7da; }
        </style>
      </head>
      <body>
        <h1>Biblioteca</h1>

        <!-- Ex3: Taula amb classe CSS per estat -->
        <h2>Estat dels llibres</h2>
        <table>
          <tr>
            <th>Títol</th>
            <th>Autor</th>
            <th>Any</th>
            <th>Preu</th>
            <th>Estat</th>
          </tr>
          <xsl:for-each select="/biblioteca/llibre">
            <tr class="{@estat}">
              <td><xsl:value-of select="titol"/></td>
              <td><xsl:value-of select="autor"/></td>
              <td><xsl:value-of select="any"/></td>
              <td><xsl:value-of select="preu"/>€</td>
              <td><xsl:value-of select="@estat"/></td>
            </tr>
          </xsl:for-each>
        </table>

        <!-- Ex4: Total de llibres -->
        <p>
          <strong>Nombre total de llibres: </strong>
          <xsl:value-of select="count(/biblioteca/llibre)"/>
        </p>

        <!-- Ex5: Preu mitjà -->
        <p>
          <strong>Preu mitjà dels llibres: </strong>
          <xsl:value-of select="format-number(
            sum(/biblioteca/llibre/preu) div count(/biblioteca/llibre),
            '0.00')"/>€
        </p>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
