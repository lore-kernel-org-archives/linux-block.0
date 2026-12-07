Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628881;
	b=0NMmg/Gx98HtHzWxYQ6OyKZNVnswpJISVX/4EFjmSiTYZPcMONvbJrpEJINg9HkgJj8r
	 oRlraHE34XsFXRM6A/dcBF9Yk3/Ma0FruJ308DP7Lkax9doZ1qd7MuHzJ48IQNIUJLCQI
	 kcYipqfnFlZwTVQyJGsPgMXFWpNUi5Zcgia8TDVv6yoQykiixemQOL4HvT4Ll2MTggPjH
	 WWBFYFPcve5A1PtMQls5qnZF8n9a2XUuSSQ5Tt+ajGJJpgfczFiVySBPzviFbWsbJl21l
	 EmRTyUteevSRi0LJZuMmduw/WwadcDlb6XNleF0mJQDJ/O2kRELvTAFDoFqTgH8cKoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628881;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=RN/3RsHIqsfc1Gh1tVFsPaku6JEbaTc4cFIlWyMPfho=;
	b=b/DTNKbBNDcyMY69DaIQBtzdfLpDCCmtJir0fPwQKg+UnLLgMwRcMa4/Zrzn9JM6qU0h
	 I/tEWQhrKWlCZQB82aXO9zWTuhsR3b4F3R66+r4S403GTKjHsVbgkXiYdhBCuP2rgKHPK
	 g17l6U3yX1Ki5CmW5fJyQ8QUdUMiCaO02aPiROyuegl7dr79HElSJq2P7r+3udgZwNgbP
	 YNCMtpl/X8AzsQ3tKlXkiO77pMKEPOJbfknlME6ukLFdSEbP72c3Be/frJdedaltxbDWO
	 OxoOX2ov95BwfIyewv+uMKKmlFn3Hge4z0pdzUwxZ0t1an8rV1mYXkfGfKlj12vnhhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Flm2Dc7w;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="Qj+G+yG/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Flm2Dc7w;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="Qj+G+yG/";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321B3606A31D;
	Mon,  7 Dec 2026 07:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Flm2Dc7w;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Qj+G+yG/;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Flm2Dc7w;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Qj+G+yG/
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3D56134883;
	Mon,  7 Dec 2026 07:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628879; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RN/3RsHIqsfc1Gh1tVFsPaku6JEbaTc4cFIlWyMPfho=;
	b=Flm2Dc7wA7AMMSUet1jQZwyPo7EW7FgdUY09EQnwOkvCW7xLz/4dnDCoEN0s2WEeLlByhK
	KQ55k7mF6pcTwPt4RGBxt+VJF7mfyzsmI2zg/e2lq2mblQSxEG3mJPmQfQ4EXB37Y9Sanq
	j2/3eZqC8Vz/3XfTO7DGnRpQxWkkZcs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628879;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RN/3RsHIqsfc1Gh1tVFsPaku6JEbaTc4cFIlWyMPfho=;
	b=Qj+G+yG/BW2u55IUABdxHlEkZe36oOhNsbaZV/n3QApQxNeY0vNYJzr0yTwh5LNa5eis14
	H995admK2S/+8VBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=Flm2Dc7w;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="Qj+G+yG/"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628879; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RN/3RsHIqsfc1Gh1tVFsPaku6JEbaTc4cFIlWyMPfho=;
	b=Flm2Dc7wA7AMMSUet1jQZwyPo7EW7FgdUY09EQnwOkvCW7xLz/4dnDCoEN0s2WEeLlByhK
	KQ55k7mF6pcTwPt4RGBxt+VJF7mfyzsmI2zg/e2lq2mblQSxEG3mJPmQfQ4EXB37Y9Sanq
	j2/3eZqC8Vz/3XfTO7DGnRpQxWkkZcs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628879;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RN/3RsHIqsfc1Gh1tVFsPaku6JEbaTc4cFIlWyMPfho=;
	b=Qj+G+yG/BW2u55IUABdxHlEkZe36oOhNsbaZV/n3QApQxNeY0vNYJzr0yTwh5LNa5eis14
	H995admK2S/+8VBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CE81F134C6;
	Mon,  7 Dec 2026 07:34:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EVkSIo5hFmsgNwAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 07:34:38 +0000
Message-ID: <f0500e44-3618-403d-838d-f1fee0e83416@suse.de>
Date: Mon, 7 Dec 2026 08:34:38 +0100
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
Subject: Re: [PATCH v2 4/5] blktrace: decode ioprio on ftrace block tracer
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>,
 Niklas Cassel <cassel@kernel.org>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>,
 linux-btrace@vger.kernel.org, "Martin K. Petersen"
 <martin.petersen@oracle.com>, Chaitanya Kulkarni <kch@nvidia.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
 <20261203092748.1960101-5-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261203092748.1960101-5-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,nvidia.com:email,wdc.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 3D56134883

On 12/3/26 10:27 AM, Johannes Thumshirn wrote:
> Add the blk_ioprio option to the ftrace blk tracer. If it is set, events
> with an I/O priority are marked with __BLK_TA_IOPRIO and the I/O priority
> is printed as "class,hint,level" after the RWBS column, in the same
> format as the block_rq_* tracepoints use.
> 
> Mask __BLK_TA_IOPRIO when decoding the action, and when synthesizing v1
> records for the 'bin' output, which has no room for the I/O priority.
> 
> Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>   kernel/trace/blktrace.c | 40 +++++++++++++++++++++++++++++++++++++---
>   1 file changed, 37 insertions(+), 3 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
