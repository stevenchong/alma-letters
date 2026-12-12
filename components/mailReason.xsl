<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:template name="toWhomIsConcerned">
		<table cellspacing="0" cellpadding="5" border="0">
			<tr>
				<td>
					<xsl:for-each select="notification_data/receivers/receiver/user">
						<p>
							<xsl:attribute name="style">
				        display:block; font-size:1.17em; margin-left:0; margin-right:0; font-weight:bold;
				    </xsl:attribute>
				    @@dear@@&#160;
				    
					<xsl:choose>
					
						<xsl:when test="preferred_first_name and not(preferred_first_name = '')" >
					
						
								<xsl:value-of select="preferred_first_name"/>&#160;
					
						</xsl:when>
						
						<xsl:otherwise>
						
							<xsl:value-of select="first_name"/>&#160;
						
						</xsl:otherwise>
						
					</xsl:choose>	
					
					
					
					
                    <xsl:choose>
					
						<xsl:when test="preferred_last_name and not(preferred_last_name = '')" >
					
						
								<xsl:value-of select="preferred_last_name"/>,
					
						</xsl:when>
						
						<xsl:otherwise>
						
							<xsl:value-of select="last_name"/>,
						
						</xsl:otherwise>
						
					</xsl:choose>	
				</p>
					</xsl:for-each>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>




