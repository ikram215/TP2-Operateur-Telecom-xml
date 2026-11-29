<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
  <xsl:output method="xml" indent="yes"/>
  <xsl:template match="/">
    <html>
      <body>
        <h2>Liste des clients</h2>

        <ul>
          <xsl:for-each select="operateur/client[@code='C1']">
            <li>Nom du client : <xsl:value-of select="@nom"/></li>

            <table width="90%" border="1">

              <tr>
                <th>Num</th><th>Type</th><th>Date</th><th>Totale factures</th>
              </tr>

              <xsl:for-each select="abonnement">
                <tr>
                  <td><xsl:value-of select="@numero"/></td>
                  <td><xsl:value-of select="@type"/></td>
                  <td><xsl:value-of select="@dateAb"/></td>
                  <td><xsl:value-of select="sum(facture/@montant)"/></td>
                </tr>
              </xsl:for-each>

              <tr>
                <td colspan="3">Nombre d'abonnements</td>
                <td><xsl:value-of select="count(abonnement)"/></td>
              </tr>
              
            </table>

          </xsl:for-each>

          <li>Nombre total de clients : <xsl:value-of select="count(operateur/client)"/></li>
          <li>Nombre total d'abonnements : <xsl:value-of select="count(//abonnement)"/></li>
          <li>Nombre total de factures : <xsl:value-of select="count(//facture/@montant)"/></li>
          <li>Montant total des factures non réglées : <xsl:value-of select="sum(//facture[@reglee='NON']/@montant)"/></li>
          <li>moyenne des factures réglées : <xsl:value-of select="avg(//facture[@reglee='OUI']/@montant)"/></li>
        </ul>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>