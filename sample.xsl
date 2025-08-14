<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:strip-space elements="*"/>
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <!-- ROOT -->
    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title><xsl:value-of select="/document/@title"/></title>
                <link rel="stylesheet" type="text/css" href="./style.css"/>
                <!-- PDF library -->
                <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
            </head>
            <body>
                <main>
                    <xsl:apply-templates select="/document"/>
                </main>
                
                
                <!-- PDF download script -->
                <script>
                    function downloadSection(sectionId) {
                    const element = document.getElementById(sectionId);
                    if (!element) {
                    alert("Section not found!");
                    return;
                    }
                    
                    // Wait briefly to ensure fonts/images render before PDF creation
                    setTimeout(() => {
                    const opt = {
                    margin: 0.5,
                    filename: sectionId + '.pdf',
                    image: { type: 'jpeg', quality: 0.98 },
                    html2canvas: { scale: 2, useCORS: true },
                    jsPDF: { unit: 'in', format: 'a4', orientation: 'portrait' }
                    };
                    html2pdf().set(opt).from(element).save();
                    }, 500); // delay in ms — increase if needed
                    }
                </script>

            </body>
            
        </html>
    </xsl:template>
    
    <!-- document -->
    <xsl:template match="document">
        <h1 class="site-title"><xsl:value-of select="@name"/></h1>
        <xsl:apply-templates select="adhyaya"/>
    </xsl:template>
    
    <!-- adhyaya -->
    <xsl:template match="adhyaya">
        <div>
            <xsl:attribute name="id">
                <xsl:choose>
                    <xsl:when test="@id">
                        <xsl:value-of select="@id"/>
                    </xsl:when>
                    <xsl:otherwise>
                        adhyaya-<xsl:value-of select="generate-id()"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:attribute>
            <h2 class="adhyaya-title">
                <xsl:value-of select="adhyaya-heading"/>
            </h2>
            <xsl:apply-templates select="pada"/>
            <button onclick="downloadSection(this.parentNode.id)">Download PDF</button>
        </div>
    </xsl:template>
    
    <!-- pada -->
    <xsl:template match="pada">
        <div>
            <xsl:attribute name="id">
                <xsl:choose>
                    <xsl:when test="@id">
                        <xsl:value-of select="@id"/>
                    </xsl:when>
                    <xsl:otherwise>
                        pada-<xsl:value-of select="generate-id()"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:attribute>
            <xsl:apply-templates select="adhikarana"/>
            <button onclick="downloadSection(this.parentNode.id)">Download PDF</button>
        </div>
    </xsl:template>
    
    <!-- adhikarana -->
    <xsl:template match="adhikarana">
        <xsl:apply-templates select="introduction"/>
        <xsl:apply-templates select="sutra"/>
        <xsl:apply-templates select="bhashya-collection"/>
    </xsl:template>
    
    <!-- introduction: shloka vs normal -->
    <xsl:template match="introduction[em[@type='shloka']]">
        <div class="shloka">
            <xsl:attribute name="id">
                <xsl:choose>
                    <xsl:when test="@id">
                        <xsl:value-of select="@id"/>
                    </xsl:when>
                    <xsl:otherwise>
                        intro-<xsl:value-of select="generate-id()"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:attribute>
            <p><xsl:apply-templates/></p>
            <button onclick="downloadSection(this.parentNode.id)">Download PDF</button>
        </div>
    </xsl:template>
    
    <xsl:template match="introduction[not(em[@type='shloka'])]">
        <div class="introduction">
            <xsl:attribute name="id">
                <xsl:choose>
                    <xsl:when test="@id">
                        <xsl:value-of select="@id"/>
                    </xsl:when>
                    <xsl:otherwise>
                        intro-<xsl:value-of select="generate-id()"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:attribute>
            <p><xsl:apply-templates/></p>
            <button onclick="downloadSection(this.parentNode.id)">Download PDF</button>
        </div>
    </xsl:template>
    
    <!-- sutra -->
    <xsl:template match="sutra">
        <div class="sutra subtitle"><xsl:value-of select="."/></div>
    </xsl:template>
    
    <!-- bhashya collection and items -->
    <xsl:template match="bhashya-collection">
        <xsl:apply-templates select="bhashya"/>
    </xsl:template>
    
    <xsl:template match="bhashya">
        <div class="bhashya"><xsl:apply-templates/></div>
    </xsl:template>
    
    <!-- inline tags -->
    <xsl:template match="em">
        <span style="font-style:italic;"><xsl:apply-templates/></span>
    </xsl:template>
    
    <xsl:template match="br"><br/></xsl:template>
    
</xsl:stylesheet>
