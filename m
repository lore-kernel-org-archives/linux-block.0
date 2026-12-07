Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628998;
	b=GIAwfu6dhY5YDHT2MPgK4whZ+X5u0AtD0fqK0tQGUsKX7qh+CbBmV/OVqyuWoDA0F5Kw
	 ve2AJWokAkfJy2mScUjLMdIDt6lKgPkvBUuL48iHWV5FxZwiBuPkdoLTUT7w/3DLyAxWp
	 7Tj6c0WcSeuIukZT3/Ip3D/oIhNL0gZR2bbJiKyCMJYAX3nJg33UDHGICbjUq1ey1Aq0O
	 TtB6gwGj5l4epSO4CojiwSX9rE4ogQAyYlTvjPBGsyX+SsXcbVRJHoDwZaAqnq7EW7HsS
	 Npzc+qFnQW+ElZxf1UTTamWGJjrWpQq1ZTZjApTY81FXpN1qA0TGKS8/1uOP029qmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628998;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=54PhlzFj6iseA9SSeYl6ArzbNxopYm00lRry4izMzgk=;
	b=d9vrdZuiQWgoXH4MSqDnF74OKh/08vXErZjVC74acd6DWymAcCwDqp55SNCISMBQ2S2G
	 T4dqo5CuWtHKd6W157oAjGbzJNzY3+In1mopyoLjqiakRzD1K/pTcg7fiz3D5MMHQL8RW
	 X2F4o9oOxwAqeHFisY5R3/rWkdvfjRrXqEwpA+Buy+xnB4PY7GNpjJUReTqoM+kUoGDJh
	 UGhTyLeIS4a8FUnAqR4OZwVrsjjNJHxzawG4tqVderKh5sv4jkQVENw5S5mjnW+xHd9CV
	 qNTzCdxmhbPm3HqyjRcLhLo1etZ8VrM68Veun/EEN1LXA1w3NtiTY9ng86KzqwZtFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ptVpj4LT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iHHGKPp5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IqHrJEZv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZIIfCnmP;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCBB606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 07:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ptVpj4LT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iHHGKPp5;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IqHrJEZv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ZIIfCnmP
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B9AF83499D;
	Mon,  7 Dec 2026 07:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628996; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=54PhlzFj6iseA9SSeYl6ArzbNxopYm00lRry4izMzgk=;
	b=ptVpj4LTfXtIC6xHZz1EhuFb3UuGU7yAJ1Ms7FAwTFC1s02pXt4Wr82scslmCRaQppaxbE
	ZNoXgK1K40nNbonBjgdHrR7IgR1pf4CStxelftn44VlrN6NdBdMWas5a1wj6bdSl6VbG3K
	49k+J3Udfb6M3/KZMO+QOR1AOdzMIPg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628996;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=54PhlzFj6iseA9SSeYl6ArzbNxopYm00lRry4izMzgk=;
	b=iHHGKPp5RuNwMiqhzOqCvaZFmuo8EuHjS1q9f00Ro8jMuEtZpyNYkK17S/qX7QUKMhSMas
	zC/LfXJvy95Dk+Aw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=IqHrJEZv;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=ZIIfCnmP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628994; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=54PhlzFj6iseA9SSeYl6ArzbNxopYm00lRry4izMzgk=;
	b=IqHrJEZvmK7+mlMdHnM6ZkwRacZmuccYk3ScAaXUGO0qUQfqJDo01FW/VWPmnAzUedquJn
	L2obBGyyZHCbeECoL1LP9A/DsXufiN6gub4nrCa/d97N8qMkM0c9zY9+e4GWW7TPg6wKZU
	1ZWtMqDf+Cvdin7/e/ct235WQCUjv04=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628994;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=54PhlzFj6iseA9SSeYl6ArzbNxopYm00lRry4izMzgk=;
	b=ZIIfCnmPQ0EkCXVVjIqkTIf1VEsD6mKcODnBgpA29PFELcyVmivye0hmPq91B7Swqes26w
	upv2csg/nyftp2DQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6F4AA134C6;
	Mon,  7 Dec 2026 07:36:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id YKs+CwJiFmvzOAAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 07:36:34 +0000
Message-ID: <9887b256-858d-4c44-965a-b66cd95d1402@suse.de>
Date: Mon, 7 Dec 2026 08:36:33 +0100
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
Subject: Re: [PATCH] blktrace: zero out blk_io_trace2 pad
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>
References: <20261204075018.2176638-1-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261204075018.2176638-1-johannes.thumshirn@wdc.com>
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
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,wdc.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: B9AF83499D

On 12/4/26 8:50 AM, Johannes Thumshirn wrote:
> In record_blktrace_event2() zero out struct blk_io_trace2::pad, so any
> uninitialized data in it cannot be relayed to user-space.
> 
> Fixes: c44347d60626 ("blktrace: add definitions for struct blk_io_trace2")
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
> 
> This is a prerequisite to the blktrace io prio series and I thought I
> already sent it, but Shin'ichiro pointed out I forgot it
> 
> 
>   kernel/trace/blktrace.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
> index 27936cd64fc2..04a450542389 100644
> --- a/kernel/trace/blktrace.c
> +++ b/kernel/trace/blktrace.c
> @@ -107,6 +107,8 @@ static void record_blktrace_event2(struct blk_io_trace2 *t2, pid_t pid, int cpu,
>   	t2->error = error;
>   	t2->pdu_len = pdu_len + cgid_len;
>   
> +	memset(t2->pad, 0, sizeof(t2->pad));
> +
>   	if (cgid_len)
>   		memcpy((void *)t2 + sizeof(*t2), &cgid, cgid_len);
>   	if (pdu_len)

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
