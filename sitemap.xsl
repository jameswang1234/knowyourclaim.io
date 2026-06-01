<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:sitemap="http://www.sitemaps.org/schemas/sitemap/0.9">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Sitemap — KnowYourClaim</title>
        <style>
          body { font-family: 'Segoe UI', sans-serif; background: #f8f3ec; color: #3a3630; margin: 0; padding: 40px 24px; }
          .wrap { max-width: 720px; margin: 0 auto; }
          h1 { font-size: 22px; font-weight: 700; margin-bottom: 6px; color: #1f1c18; }
          p { font-size: 14px; color: #857d72; margin-bottom: 28px; }
          table { width: 100%; border-collapse: collapse; background: #fff; border-radius: 8px; overflow: hidden; box-shadow: 0 1px 4px rgba(0,0,0,.07); }
          th { background: #1a5c55; color: #fff; text-align: left; padding: 12px 16px; font-size: 12px; letter-spacing: .05em; text-transform: uppercase; }
          td { padding: 12px 16px; border-bottom: 1px solid #e8e2d9; font-size: 14px; }
          tr:last-child td { border-bottom: none; }
          tr:hover td { background: #f0ebe2; }
          a { color: #1a5c55; text-decoration: none; }
          a:hover { text-decoration: underline; }
          .back { display: inline-block; margin-top: 24px; font-size: 13px; color: #857d72; }
        </style>
      </head>
      <body>
        <div class="wrap">
          <h1>KnowYourClaim — Sitemap</h1>
          <p><xsl:value-of select="count(sitemap:urlset/sitemap:url)"/> URLs indexed</p>
          <table>
            <tr>
              <th>URL</th>
              <th>Last Modified</th>
              <th>Change Frequency</th>
              <th>Priority</th>
            </tr>
            <xsl:for-each select="sitemap:urlset/sitemap:url">
              <tr>
                <td><a href="{sitemap:loc}"><xsl:value-of select="sitemap:loc"/></a></td>
                <td><xsl:value-of select="sitemap:lastmod"/></td>
                <td><xsl:value-of select="sitemap:changefreq"/></td>
                <td><xsl:value-of select="sitemap:priority"/></td>
              </tr>
            </xsl:for-each>
          </table>
          <a class="back" href="/">← Back to KnowYourClaim</a>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
