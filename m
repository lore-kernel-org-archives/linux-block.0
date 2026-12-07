Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628578;
	b=hyVpbQ1t2xS4CAC3ZneyBd87SnUSPKFf2Nz4vYOhlZ0dTz2ygMQzx2VH5QxNIfjybshr
	 erra60Xc63En2sor+CAcxx6aozcNaCWcrYxLqQa4mAH+RcW5Sv+keu50cZE3OW/IfagCy
	 OGPejfsVufrKfuGg/wn1QOWoj+oY5ga7es/gQLMpxHrzWuHtbKf31iCxZj8bQLtLpy0x4
	 9pkZjFCVRH0rFYizL3L14NwOu0dK/xcJJLXNDpDdaQb6YLEkReBpgT8S/YQ5Y7DYZXpR+
	 1nZVT3/98s0LoPX/5xO2iuyimS+s2QMVuZk41pAi+rjNHEPsaJXFesARtJmZDsTLh6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628578;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=GNmJ1ALPkLVf7wYuFWdD96qIgGjO5OTPCY5IR8h3wnc=;
	b=sHxkEMevSWb7SlOnZOUI630lGUuk85UOwfBrkHoQO0bxRxXZCe8LIrfPK6n7vqg8v2iY
	 KercD2Nr1U7K7yH7/HxrfxrFgonCaa9j1ceM9RI9BydXz86fug959PJvyN7yKj45zLAGe
	 cHwLj6eVy6Qcy/jgNVFzfDgDm9zY3dtAbS4BdGToVgAIB/K49cIALHJ/dsUz5RmgoCZtc
	 7isCtJIEjYS6gIx8N3j52IMzAJEbBIEXx6x2QvgMBmZOCPcx1jgdXzJ+Uh9OEHBsRs/ZE
	 KYfInt92nmal7T3ZPAX1V+/YwVVASdX96dsuAwMbrdDD1NV1ITUgVyieKpBkE5Jydcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HHFq1nDA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eNKglQOs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=S+n20aof;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OihaWykX;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B243606A32F;
	Mon,  7 Dec 2026 07:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B243606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HHFq1nDA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=eNKglQOs;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=S+n20aof;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OihaWykX
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 32BDD207C0;
	Mon,  7 Dec 2026 07:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628575; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GNmJ1ALPkLVf7wYuFWdD96qIgGjO5OTPCY5IR8h3wnc=;
	b=HHFq1nDA7R/lGXL0z4i88X8z+HqCq0H7WE1Z/ZUTGqccmDSYvAuJiLcwyTwUWV0wjQknCt
	Fj543i1sUJ8AsEmYlgKsDsMd6qgJmdOyiYIQ491kofI1haguvU06k0pw+3WdSaH8WEnZWm
	HLTStUvQuYEiTRnq/8F1AMTK8ehpIi0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628575;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GNmJ1ALPkLVf7wYuFWdD96qIgGjO5OTPCY5IR8h3wnc=;
	b=eNKglQOsfS7nO1OwIh6814ZO1jyW1ABpbs6SpFy70NI6E4Xa2quV8F7jyJT7vnm3ntxHV/
	UD/JQlqzy3DPNmDQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=S+n20aof;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=OihaWykX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628574; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GNmJ1ALPkLVf7wYuFWdD96qIgGjO5OTPCY5IR8h3wnc=;
	b=S+n20aofMBFXjh+C6QFtObHJWiFFTcj9imCAos2V6LQbI4WGmJaWfKIMz+Wo1Y4F+nsCuI
	ilspbyjkKDRlUGwb0L6b9lBuhFsZMYZlSzNd6LyVa5V/myLe+mvpspoEZh2qLZ+nD3mU/i
	rP8DvETCUIzxFrTkUPfgvHn6y8vW8JE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628574;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GNmJ1ALPkLVf7wYuFWdD96qIgGjO5OTPCY5IR8h3wnc=;
	b=OihaWykXTrM3JGYIbeJxuMH7M8RqKFHiTgQWqMbumqNRQzPskgER4Gf3ww2rjNQx8C5yQJ
	HUghS1IowMdhgmAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B5891134C6;
	Mon,  7 Dec 2026 07:29:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AabEIV1gFmvdMQAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 07:29:33 +0000
Message-ID: <64083321-5cde-4b4f-a80a-625a8d75cc84@suse.de>
Date: Mon, 7 Dec 2026 08:29:33 +0100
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
Subject: Re: [PATCH v2 2/5] blktrace: pass ioprio to tracing data
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>,
 Niklas Cassel <cassel@kernel.org>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>,
 linux-btrace@vger.kernel.org, "Martin K. Petersen"
 <martin.petersen@oracle.com>, Chaitanya Kulkarni <kch@nvidia.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
 <20261203092748.1960101-3-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261203092748.1960101-3-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 32BDD207C0
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,nvidia.com:email,wdc.com:email,suse.de:dkim,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -13.50

On 12/3/26 10:27 AM, Johannes Thumshirn wrote:
> Pass the I/O priority of the bio or request down to the recording
> functions and store it in struct blk_io_trace2. Events without a bio or
> request (plug, unplug and the zone write plug events) pass -1, so that
> they can later be told apart from requests with an I/O priority of 0.
> 
> No user visible change yet, as __BLK_TA_IOPRIO is not set on any event.
> 
> Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>   kernel/trace/blktrace.c | 50 ++++++++++++++++++++++++-----------------
>   1 file changed, 30 insertions(+), 20 deletions(-)
> 

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
