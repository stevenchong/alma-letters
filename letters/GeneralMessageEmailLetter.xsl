<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:include href="header.xsl"/>
	<xsl:include href="senderReceiver.xsl"/>
	<xsl:include href="mailReason.xsl"/>
	<xsl:include href="footer.xsl"/>
	<xsl:include href="style.xsl"/>
	<xsl:include href="recordTitle.xsl"/>
	<xsl:template match="/">
		<html>
			<xsl:if test="notification_data/languages/string">
				<xsl:attribute name="lang">
					<xsl:value-of select="notification_data/languages/string"/>
				</xsl:attribute>
			</xsl:if>
			<head>
				<title>
					<xsl:value-of select="notification_data/general_data/subject"/>
				</title>
				<xsl:call-template name="generalStyle"/>
			</head>
			<body>
				<xsl:attribute name="style">
					<xsl:call-template name="bodyStyleCss"/>
					<!-- style.xsl -->
				</xsl:attribute>
				<xsl:call-template name="head"/>
				<!-- header.xsl -->
				<table role='presentation' cellspacing="0" cellpadding="5" border="0">
					<tr>
						<td>
							<h3>@@header@@</h3>
						</td>
					</tr>
				</table>
				<xsl:call-template name="toWhomIsConcerned"/>
				<!-- mailReason.xsl -->
				<br/>
				<div class="messageArea">
					<div class="messageBody">
						<table role='presentation' cellspacing="0" cellpadding="5" border="0">
							<tr>
								<td>
									<strong>@@request@@</strong>
								</td>
							</tr>
						</table>
						<br/>
						<table role='presentation' cellspacing="0" cellpadding="5" border="0">
							<xsl:attribute name="style">
								<xsl:call-template name="listStyleCss"/>
								<!-- style.xsl -->
							</xsl:attribute>
							<tr>
								<td>
									<strong> @@requestId@@: </strong>
									<xsl:value-of select="notification_data/request/external_request_id"/>
								</td>
							</tr>
							<tr>
								<td>
									<strong> @@title@@: </strong>
									<xsl:value-of select="notification_data/request/display/title"/>
								</td>
							</tr>
							<tr>
								<td>
									<strong> @@author@@: </strong>
									<xsl:value-of select="notification_data/request/display/author"/>
								</td>
							</tr>
							
							
							<!--
							<tr>
								<td>
									<strong> Call Number: </strong>
									<xsl:value-of select="/notification_data/request/display/barcode/call_number"/>
								</td>
							</tr>
							
							-->
												<xsl:choose>
													<xsl:when test="/notification_data/request/display/barcode/alt_call_number !='' ">				

				
														<tr>
								<td>
									<strong> Call Number: </strong>
									<xsl:value-of select="/notification_data/request/display/barcode/alt_call_number"/>
								</td>
							</tr>
							</xsl:when>
													<xsl:otherwise>
							
																					<tr>
								<td>
									<strong> Call Number: </strong>
									<xsl:value-of select="/notification_data/request/display/barcode/call_number"/>
								</td>
							</tr>
							</xsl:otherwise>
												</xsl:choose>
							
							<tr>
								<td>
									<strong> Barcode: </strong>
									<xsl:value-of select="/notification_data/request/display/barcode/barcode"/>
								</td>
							</tr>
							<tr>
								<td>
									<strong> @@requestDate@@: </strong>
									<!-- <xsl:value-of select="notification_data/request/create_date_str"/> -->
									<xsl:value-of select="concat(substring(notification_data/request/create_date_str, 4, 2), '/', substring(notification_data/request/create_date_str, 1, 2), '/', substring(notification_data/request/create_date_str, 7, 4))"/>

								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<strong> @@note@@: </strong>
									<xsl:value-of select="notification_data/note_to_partner"/>
								</td>
							</tr>
						</table>
						<br/>
						<br/>
						<table role='presentation'>
							<tr>
								<td>@@signature@@</td>
							</tr>
							<td>		
											
												Interlibrary Services
											
											
										</td>
							<tr>
								<td>
												lending-library@berkeley.edu
											</td>
							</tr>
							<tr>
								<td>
												510-642-7367
												
											</td>
							</tr>
							<!-- 	
							<tr>
								<td>
									<xsl:value-of select="notification_data/library/name"/>
								</td>
							</tr>
							<xsl:if test="notification_data/library/address/line1 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/library/address/line1"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/library/address/line2 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/library/address/line2"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/library/address/line3 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/library/address/line3"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/library/address/line4 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/library/address/line4"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/library/address/line5 !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/library/address/line5"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/library/address/city !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/library/address/city"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="notification_data/library/address/country !=''">
								<tr>
									<td>
										<xsl:value-of select="notification_data/library/address/country"/>
									</td>
								</tr>
							</xsl:if>  -->
								<tr>
									<td>
										
									</td>
								</tr>
								<tr>
									<td>
										Library Hours: http://www.lib.berkeley.edu/hours
									</td>
								</tr>
						</table>
					</div>
				</div>
				<xsl:call-template name="lastFooter"/>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>

