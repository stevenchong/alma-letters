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
				<xsl:call-template name="senderReceiver"/>
				<!-- SenderReceiver.xsl -->
				<br/>
				<xsl:call-template name="toWhomIsConcerned"/>
				<!-- mailReason.xsl -->
				<div class="messageArea">
					<div class="messageBody">
						<table role='presentation' cellspacing="0" cellpadding="5" border="0">
							<tr>
								<td>
									<!-- <xsl:if test="notification_data/short_loans='true'"> -->
									<!-- <strong>@@short_loans_message@@</strong> -->
									<!-- </xsl:if> -->
									<!-- 					<xsl:if test="notification_data/short_loans='false'">
 -->
									<strong>@@message@@</strong>
									<!-- 					</xsl:if>
 -->
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<strong>@@loans@@</strong>
								</td>
							</tr>
							<tr>
								<td>
									<table cellpadding="5" class="listing">
										<xsl:attribute name="style">
											<xsl:call-template name="mainTableStyleCss"/>
											<!-- style.xsl -->
										</xsl:attribute>
										<tr>
											<th>@@title@@</th>
											<th>@@description@@</th>
											<th>@@author@@</th>
											<th>Call Number</th>
											<th>Barcode</th>
											<th>@@due_date@@</th>
											<th>@@library@@</th>
										</tr>
										<xsl:for-each select="notification_data/item_loans/item_loan">
											<tr>
												<td>
												
																<a>
					<xsl:attribute name="href">
				<!--	    <xsl:value-of select='concat("https://search.library.berkeley.edu/discovery/fulldisplay?docid=alma", /notification_data/item_loans/item_loan/mms_id, "&amp;vid=01UCS_BER:UCB&amp;lang=en" )' /> -->
				<xsl:value-of select='concat("https://search.library.berkeley.edu/discovery/fulldisplay?docid=alma", mms_id, "&amp;vid=01UCS_BER:UCB&amp;lang=en" )' />
				
				<!-- <xsl:value-of select='concat("https://search.library.berkeley.edu/discovery/fulldisplay?docid=alma", /notification_data/loans_by_library/library_loans_for_display/item_loans/overdue_and_lost_loan_notification_display/item_loan/mms_id, "&amp;vid=01UCS_BER:UCB&amp;lang=en" )' /> -->
		            </xsl:attribute>
			        <xsl:value-of  select="title"/>
				</a>
												
												
												
												
												<!--	<xsl:value-of select="title"/>  -->
												</td>
												<td>
													<xsl:value-of select="description"/>
												</td>
												<td>
													<xsl:value-of select="author"/>
												</td>
												<!--											<td>
													<xsl:value-of select="call_number"/>
												</td> -->
												
												
												<xsl:choose>
													<xsl:when test="/notification_data/item_loans/item_loan/alternative_call_number !='' ">
														
															<td>
																
																<xsl:value-of select="alternative_call_number"/>
																<!-- recordTitle.xsl -->
															</td>
														
													</xsl:when>
													<xsl:otherwise>
														
															<td>
																
																<xsl:value-of select="call_number"/>
																
															</td>
														
													</xsl:otherwise>
												</xsl:choose>
												
												
												<td>
													<xsl:value-of select="barcode"/>
												</td>
												<td>
													<xsl:value-of select="due_date"/>
												</td>
												<td>
													<xsl:value-of select="library_name"/>
												</td>
											</tr>
										</xsl:for-each>
									</table>
								</td>
							</tr>
						</table>
						<br/>
						<br/>
				@@additional_info_1@@
			<br/>
						<br/>
			@@additional_info_2@@
				<br/>
						<br/>
						<table role='presentation'>
							<tr>
								<td>@@sincerely@@</td>
							</tr>
							<tr>
								<td>@@department@@</td>
							</tr>
							<tr>
								<td/>
							</tr>
							<tr>
								<td>Library Hours: http://www.lib.berkeley.edu/hours</td>
							</tr>
						</table>
					</div>
				</div>
				<!-- footer.xsl -->
				<xsl:call-template name="lastFooter"/>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
