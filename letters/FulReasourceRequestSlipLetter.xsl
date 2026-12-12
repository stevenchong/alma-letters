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
			<head>
				<xsl:call-template name="generalStyle"/>
			</head>
			<body>
				<xsl:attribute name="style">
					<xsl:call-template name="bodyStyleCss"/>
				</xsl:attribute>
				<h1>
					<b>&#160;&#160;@@To@@: </b>
					<xsl:value-of select="notification_data/request/calculated_destination_name"/>
				</h1>
				<!--	&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160; -->
				<!-- whitespace characters to align the text -->
				<xsl:if test="notification_data/phys_item_display/alt_call_number !='' or notification_data/phys_item_display/call_number !=''">
					<xsl:choose>
						<xsl:when test="notification_data/phys_item_display/alt_call_number !=''">
							<h1>&#160;&#160;Call Number: 
									<xsl:value-of select="notification_data/phys_item_display/alt_call_number"/>
							</h1>
						</xsl:when>
						<xsl:otherwise>
							<h1>&#160;&#160;Call Number: 
								<xsl:value-of select="notification_data/phys_item_display/call_number"/>
							</h1>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:if test="/notification_data/phys_item_display/issue_level_description != '' and contains(notification_data/request/calculated_destination_name, 'Digitization Department')">
					<p/>
					<font size="3">
						<b>&#160;&#160;&#160;Description: </b>
						<xsl:value-of select="/notification_data/phys_item_display/issue_level_description"/>
					</font>
				</xsl:if>
				<xsl:if test="not(contains(notification_data/request/calculated_destination_name, 'Digitization Department')) and /notification_data/phys_item_display/issue_level_description != ''">
					<tr>
						<td>
							<font size="3">
								<strong>&#160;&#160;&#160;Description: </strong>
								<xsl:value-of select="/notification_data/phys_item_display/issue_level_description"/>
							</font>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not(contains(notification_data/request/calculated_destination_name, 'Digitization Department'))">
					<xsl:if test="notification_data/request/note != ''">
						<p/>
						<font size="3">
							<b>&#160;&#160;&#160;@@request_note@@: </b>
							<xsl:value-of select="notification_data/request/note"/>
						</font>
					</xsl:if>
				</xsl:if>
				<p/>
				<xsl:if test="notification_data/user_for_printing/name != ''">
					<font size="3">
						<b>&#160;&#160;&#160;@@requested_for@@: </b>
					</font>
					<font size="+1">
						<xsl:value-of select="substring(notification_data/user_for_printing/name,1,3)"/>, 
										<xsl:value-of select="substring(substring-after(notification_data/user_for_printing/name,',') , 1,4)"/>. </font>
				</xsl:if>
				<p/>
				
				
				
				
				<xsl:if test="contains(/notification_data/request_type, 'Patron digitization request')"> 
				
					<xsl:if test="contains(notification_data/request/user_group, 'NETWORK')">
							
						<tr>
							<td>
								<font size="3">
									<b>&#160;&#160;&#160;AFN Digitization: </b>
								
								 Eligible (NETWORK user - give to RSD)
								</font>
							</td>
						</tr>
										
					</xsl:if>
					
					<xsl:if test="not(contains(notification_data/request/user_group, 'NETWORK'))">
					
						<tr>
							<td>
								<font size="3">
									<b>&#160;&#160;&#160;AFN Digitization: </b>
								
								Not Eligible
								</font>
							</td>
						</tr>
					
					</xsl:if>
				</xsl:if>
					
				
						
				<p/>
				<xsl:if test="not(contains(notification_data/request/calculated_destination_name, 'Digitization Department'))">
					<tr>
						<td>
							<font size="3">
								<b>&#160;&#160;&#160;Process Date: </b>
								<xsl:value-of select="/notification_data/request/work_flow_entity/action_date"/>
							</font>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="contains(notification_data/request/calculated_destination_name, 'Digitization Department')">
					<tr>
						<td>
							<font size="3">
								<b>&#160;&#160;&#160;Request Date: </b>
								<xsl:value-of select="/notification_data/request/create_date"/>
							</font>
						</td>
					</tr>
				</xsl:if>
				<p/>
				<br/>
				<tr>
					<td>
						<p/>
						<p/>
						<font size="3">
							<b>&#160;&#160;&#160;@@request_id@@: </b>
						</font>
						<img src="cid:request_id_barcode.png" alt="Request Barcode"/>
					</td>
				</tr>
				<p/>
				<tr>
					<td>
						<font size="3">
							<!--								<xsl:if test="not(contains(notification_data/request/calculated_destination_name, 'Digitization Department'))">		
										<b>&#160;&#160;&#160;@@request_date@@: </b>	
										</xsl:if>  -->
							<xsl:if test="contains(notification_data/request/calculated_destination_name, 'Digitization Department')">
								<b>&#160;&#160;&#160;Process Date: </b>
								<xsl:value-of select="/notification_data/request/work_flow_entity/action_date"/>
							</xsl:if>
						</font>
					</td>
				</tr>
				<p/>
				<xsl:if test="/notification_data/request/assigned_unit_name != ''">
					<font size="3">
						<b>&#160;&#160;&#160;Managed By Desk: </b>
						<xsl:value-of select="notification_data/request/assigned_unit_name"/>
					</font>
					<br>
</br>
					<br/>
				</xsl:if>
				<xsl:if test="contains(notification_data/request/calculated_destination_name, 'Digitization Department')">
					<tr>
						<td>
							<font size="3">
								<b>&#160;&#160;&#160;Owning Library: </b>
								<xsl:value-of select="/notification_data/phys_item_display/location_name"/>
							</font>
						</td>
					</tr>
					<tr>
						<td/>
					</tr>
				</xsl:if>
				<p/>
				<p/>
				<tr>
					<td>
						<font size="3">&#160;&#160;&#160;We are transferring the item below</font>
					</td>
				</tr>
				<!--			<xsl:call-template name="head"/>    -->
				<!-- header.xsl -->
				<div class="messageArea">
					<div class="messageBody">
						<table cellspacing="0" cellpadding="5" border="0">
							<!--				<xsl:choose>  
						<xsl:when test="notification_data/phys_item_display/alt_call_number !='' or notification_data/phys_item_display/call_number !=''">
							<tr>
								<td><h1>
									Call Number: 
									<xsl:value-of select="notification_data/phys_item_display/alt_call_number"/>
								</h1></td>
							</tr>
						</xsl:when>
						<xsl:otherwise>
							<td>
								<h2>Call Number: 
								<xsl:value-of select="notification_data/phys_item_display/call_number"/></h2>
							</td>
						</xsl:otherwise>
					</xsl:choose> 
	-->
							<xsl:if test="notification_data/user_for_printing/name">
								<!--								
								<xsl:if test="notification_data/user_for_printing/email">
									<tr>
										<td>
											<b>@@email@@: </b>
											<xsl:value-of select="notification_data/user_for_printing/email"/>
										</td>
									</tr>
								</xsl:if>
-->
								<!--								
								<xsl:choose>
									<xsl:when test=" notification_data/request/user_group = 'NETWORK' and (/notification_data/request/user_statistics1 != '' or /notification_data/request/user_statistics2 != '')">
										<tr>
											<td>
												<font size="3">
													<b>&#160;&#160;Requester Institution: </b>
												</font>
												<xsl:value-of select="/notification_data/request/user_statistics1"/>
											</td>
										</tr>
									</xsl:when>
									<xsl:otherwise>
										<xsl:if test="/notification_data/request/user_statistics2 != '' and notification_data/request/user_group = 'NETWORK'">
											<tr>
												<td>
													<font size="3">
														<b>&#160;&#160;Requester Institution: </b>
													</font>
													<xsl:value-of select="/notification_data/request/user_statistics2"/>
												</td>
											</tr>
										</xsl:if>
									</xsl:otherwise>
								</xsl:choose> 
-->
								<!--								<xsl:if test="/notification_data/request/user_statistics1 != ''">
									
									<tr>
										<td>
											<font size="3"><b>&#160;&#160;Requester Institution: </b></font>
											<xsl:value-of select="/notification_data/request/user_statistics1"/>
										</td>
									</tr>
								</xsl:if>
								
-->
								<tr>
									<td/>
								</tr>
								<!--
							<tr>
								<td>
									<b>@@from@@: </b>
									<xsl:value-of select="notification_data/request/assigned_unit_name"/>
								</td>
							</tr>
							-->
								<!--
							<tr>
								<td>
									<b>@@transfer_date@@: </b>
									<xsl:value-of select="notification_data/request/create_date"/>
								</td>
							</tr>
							-->
								<!--
							<tr>
								<td>
									<b>@@transfer_time@@: </b>
									<xsl:value-of select="notification_data/request/create_time"/>
								</td>
							</tr>
							-->
								<!--
							<xsl:if test="notification_data/request/material_type_display">
								<tr>
									<td>
										<b>@@material_type@@: </b>
										<xsl:value-of select="notification_data/request/material_type_display"/>
									</td>
								</tr>
							</xsl:if>
							-->
								<xsl:if test="notification_data/user_for_printing/note">
									<tr>
										<td>
											<font size="3">
												<b>&#160;&#160;@@user_note@@:</b>
											</font>
										</td>
									</tr>
									<tr>
										<td>
											<xsl:value-of select="notification_data/user_for_printing/note"/>
										</td>
									</tr>
								</xsl:if>
								<!--							<xsl:if test="not(/notification_data/request/system_notes = '')">
									<tr>
										<td>
											<font size="3">
												<b>&#160;&#160;@@system_notes@@:</b>
											</font>
										</td>
									</tr>
									<tr>
										<td>
											<font size="3">
												<xsl:value-of select="notification_data/request/system_notes"/>
											</font>
										</td>
									</tr>
								</xsl:if> -->
								<!--
								<xsl:if test="notification_data/user_for_printing/phone">
									<tr>
										<td>
											<b>@@tel@@: </b>
											<xsl:value-of select="notification_data/user_for_printing/phone"/>
										</td>
									</tr>
								</xsl:if>
								-->
								<!--
								<tr>
									<td>
										<b>@@request_date@@: </b>
										<xsl:value-of select="notification_data/request/create_date"/>
									</td>
								</tr>
								-->
								<xsl:if test="notification_data/request/lastInterestDate">
									<tr>
										<td>
											<font size="3">
												<b>&#160;&#160;@@expiration_date@@: </b>
											</font>
											<xsl:value-of select="notification_data/request/lastInterestDate"/>
										</td>
									</tr>
								</xsl:if>
								<xsl:if test="/notification_data/request/lastInterestDate = '' and /notification_data/request/work_flow_entity/expiration_date != ''">
									<tr>
										<td>
											<font size="3">
												<b>&#160;&#160;@@expiration_date@@: </b>
											</font>
											<xsl:value-of select="notification_data/request/work_flow_entity/expiration_date"/>
										</td>
									</tr>
								</xsl:if>
							</xsl:if>
							<tr>
								<td>
									<font size="3">
										<xsl:call-template name="recordTitle"/>
									</font>
								</td>
							</tr>
							<!--
							<tr>
								<td>
									<b>Barcode: </b>
									<xsl:value-of select="notification_data/phys_item_display/barcode"/>
								</td>
							</tr>
							-->
							<xsl:if test="not(/notification_data/request/manual_description = '')">
								<tr>
									<td>
										<font size="3">
											<b>&#160;&#160;Manual Description: </b>
											<xsl:value-of select="/notification_data/request/manual_description"/>
										</font>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="/notification_data/request/volume != ''">
								<tr>
									<td>
										<font size="3">
											<strong>&#160;&#160;Volume: </strong>
											<xsl:value-of select="/notification_data/request/volume"/>
										</font>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="/notification_data/request/issue != ''">
								<tr>
									<td>
										<font size="3">
											<strong>&#160;&#160;Issue: </strong>
											<xsl:value-of select="/notification_data/request/issue"/>
										</font>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="/notification_data/request/part != ''">
								<tr>
									<td>
										<font size="3">
											<strong>&#160;&#160;Part: </strong>
											<xsl:value-of select="/notification_data/request/part"/>
										</font>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="/notification_data/request/publication_date != ''">
								<tr>
									<td>
										<font size="3">
											<strong>&#160;&#160;Publication Date: </strong>
											<xsl:value-of select="/notification_data/request/publication_date"/>
										</font>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="/notification_data/request/chapter_article_title != ''">
								<tr>
									<td>
										<font size="3">
											<strong>&#160;&#160;Chapter/Article Title: </strong>
											<xsl:value-of select="/notification_data/request/chapter_article_title"/>
										</font>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="/notification_data/request/chapter_article_author != ''">
								<tr>
									<td>
										<font size="3">
											<strong>&#160;&#160;Chapter/Article Author: </strong>
											<xsl:value-of select="/notification_data/request/chapter_article_author"/>
										</font>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="/notification_data/request/scan_from_page != ''">
								<tr>
									<td>
										<font size="3">
											<strong>&#160;&#160;Required Pages: </strong>
											<xsl:value-of select="/notification_data/request/scan_from_page"/> to <xsl:value-of select="/notification_data/request/scan_to_page"/>
										</font>
									</td>
								</tr>
							</xsl:if>
							<!--							<tr>
								<td>
									<b>@@item_barcode@@: </b>
									<img src="cid:item_id_barcode.png" alt="Item Barcode"/>
								</td>
							</tr>
-->
							<!--							<tr>
								<td>
									<b>@@print_date@@: </b>
									<xsl:value-of select="notification_data/request/create_date"/>-

                <xsl:value-of select="notification_data/request/create_time"/>
							</tr>
-->
							<p/>
							<xsl:if test="not(contains(notification_data/request/calculated_destination_name, 'Digitization Department'))">
								<tr>
									<td>
										<font size="3">
											<b>&#160;&#160;Owning Library: </b>
											<xsl:value-of select="/notification_data/phys_item_display/location_name"/>
										</font>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="contains(notification_data/request/calculated_destination_name, 'Digitization Department')">
								<xsl:if test="notification_data/request/note != ''">
									<tr>
										<td>
											<font size="3">
												<b>&#160;&#160;@@request_note@@: </b>
												<xsl:value-of select="notification_data/request/note"/>
											</font>
										</td>
									</tr>
								</xsl:if>
							</xsl:if>
						</table>
					</div>
				</div>
				<!-- recordTitle.xsl -->
				<xsl:call-template name="lastFooter"/>
				<!-- footer.xsl -->
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
