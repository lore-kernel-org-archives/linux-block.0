Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630029;
	b=5JEyOE5U9JLUK6RoMb8wIAGtDv4g/9k+IkizO2kCmgsYPGOLtxNYOU8OHjW2BQCqtm9i
	 5eJicD0pGaNX6u1y9eDqgUAIPGxSKNpEoFnQx/mPJVT75ERRqhwNv3GpqCE7JzUYzTFDT
	 y0Jo8cU6iyb2MD6wHWSsWbfpgCo/y13J3Q0Lnf+afMCBA09bOEnWj5DlnXOxtZjyfIa21
	 Cv0zHEaEJ+1c6u5y0gwuJMqz5qSPcpxQI+sf4WhiziYiIkd+ntlZHTXL01aBHvbCMY8jK
	 +UT38fxxYdtTL5OABieOHYShwP+1hPyRQYK36mjsMC7fmLdcsWEjFlTkVhXnLVGa9Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630029;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Level:X-Spam-Flag;
	bh=IXLkB+yWiU+gReAzAvq8pMv8fElYj0tkkKZkYyJ2ZC4=;
	b=qWiS0esU5T6eNOAsAstX9nutstKuuwnPCywW9njGP2c0nAAjr0X9Lyznw9a8sGZRPsEu
	 JcnDUPP8/t2rBBOGkCYO4qSTtR3U/v1MQzLs/tvFcbcRNknVToQ2pauEKYFPIX1dIE5Rp
	 XiQBTC09dgHiXtuaMf2S4O1vcaBIAtbTQBePTrsxJxOrWf2BClO0W6HGG0JJdvfRcF+SJ
	 OZrroe2JOLqeR0259FdOqfdgzh7mi89TrbzfoV8UUfnm/6fFLnj1LrbH6XudC1muVNPj5
	 vjliTWGBNiSeJEh3R3Cq384LTVgw+B0xPC2uaDyJA472ku+D14d3liwBS2i7M+YgIeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WJvYniY+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uyTnfYzC;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WJvYniY+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uyTnfYzC;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4379606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 07:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4379606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WJvYniY+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uyTnfYzC;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=WJvYniY+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uyTnfYzC
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0FB473416C;
	Mon,  7 Dec 2026 07:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796630027; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IXLkB+yWiU+gReAzAvq8pMv8fElYj0tkkKZkYyJ2ZC4=;
	b=WJvYniY+r2C6lVYVtC4zeBpmke+MWag0vA0WhXI7ZzLvfU0T2RLNz1sPO9BkaExp0G0dd2
	/DyRgQF6yS9stpaR8gGbrrXrjk5R88Znk5CLjX1HqjBgARjbaODbKMorY58LOYK+O2j34G
	jj59rBTCP8gzb1Q75YS5c8I4IrR5kCM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796630027;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IXLkB+yWiU+gReAzAvq8pMv8fElYj0tkkKZkYyJ2ZC4=;
	b=uyTnfYzCPa4weSBJMoxpO9aklGb7rRAmZFLJRVxomNxwLQsQ/C7Zd2G9RkOpDOkDO/PFns
	y1FIk94gQYi2kGAg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796630027; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IXLkB+yWiU+gReAzAvq8pMv8fElYj0tkkKZkYyJ2ZC4=;
	b=WJvYniY+r2C6lVYVtC4zeBpmke+MWag0vA0WhXI7ZzLvfU0T2RLNz1sPO9BkaExp0G0dd2
	/DyRgQF6yS9stpaR8gGbrrXrjk5R88Znk5CLjX1HqjBgARjbaODbKMorY58LOYK+O2j34G
	jj59rBTCP8gzb1Q75YS5c8I4IrR5kCM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796630027;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IXLkB+yWiU+gReAzAvq8pMv8fElYj0tkkKZkYyJ2ZC4=;
	b=uyTnfYzCPa4weSBJMoxpO9aklGb7rRAmZFLJRVxomNxwLQsQ/C7Zd2G9RkOpDOkDO/PFns
	y1FIk94gQYi2kGAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 96975134C6;
	Mon,  7 Dec 2026 07:53:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id aeAKGwpmFmv+SwAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 07:53:46 +0000
Message-ID: <4fb75e67-f6b6-468d-bdb0-27d73e49d0a3@suse.de>
Date: Mon, 7 Dec 2026 08:53:46 +0100
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] block: remove RCU protection for tag_set_list
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, mt4022@columbia.edu,
 hch@lst.de, mkhalfella@purestorage.com, bvanassche@acm.org,
 kbusch@kernel.org, josef@toxicpanda.com, tom.leiming@gmail.com,
 tz2294@columbia.edu, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261203152318.654390-5-nilay@linux.ibm.com>
 <20261203152318.654390-6-nilay@linux.ibm.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261203152318.654390-6-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	FREEMAIL_TO(0.00)[linux.ibm.com,kernel.dk,columbia.edu,lst.de,purestorage.com,acm.org,kernel.org,toxicpanda.com,gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -11.79
X-Spam-Level: 
X-Spam-Flag: NO

On 12/3/26 4:22 PM, Nilay Shroff wrote:
> Commit 495f22c5a99a ("blk-mq: take quiesce_lock when removing a queue
> from the tag set") ensures that set->quiesce_lock serialize both
> traversals of set->tag_list in blk_mq_[un]quiesce_tagset() and
> modifications to the list in blk_mq_[add|del]_queue_tag_set().
> 
> With both list traversal and modification now serialized by
> set->quiesce_lock, RCU protection is no longer necessary for these
> operations.
> 
> Replace the RCU-protected list APIs with their non-RCU counterparts
> and remove the unnecessary RCU read-side critical sections from
> blk_mq_[un]quiesce_tagset().
> 
> Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
> ---
>   block/blk-mq.c | 13 ++++---------
>   1 file changed, 4 insertions(+), 9 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
