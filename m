Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628438;
	b=Z8i2ZMaF1/60LIr17CSihVaphKjA6HxT/YaZmaesFJlqfN9IsIbPKdl9Jm5zi/lJSQ0q
	 DU6ley7lukLf3HalzphpkEohYH8cDoMAUw8nGSZDmfHIstISwN5p+Abu75xyNorkjpjvW
	 odmoeN+3+OdCLyO0zcLBzzqR8wWkNo+8wwuIDQHQ+0kAYXWbiAX2GO0a5Wq9Vnp6l+XtL
	 X9QpCGBxv2BUBWW9x0wyYs2DEAE9bSGQnxTeq9sc/HfGYgJk1FmMDkR+izCtEyF5mkLTf
	 1krJze1R1L/ufNVpbCaLaRCaSYTIkfo6fsfxuRXRQ2cspFI5eG1N+Wg86HCHXD5jb1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628438;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Level:X-Spam-Flag;
	bh=VR9s6JeNZyd+ZByvIJPhwx0wZyUi7e/nW5Pyeayshs0=;
	b=Fwzub+ZLVLTbQm7NYH5Qx/533gvRGIw456EyGmjPeZRf+HSmpokL7yMfcTYNpXKCiVv1
	 IADQs8MT9Mltnybqm9HkrTtzwGOh9Wb/y0D2o/qYT1DVYmLwAN5h7EtXm0fyfLBrQUVZY
	 4S5B1sXuh0y8ssGmikcBirdlV0g8AOrhgtN6MW5pMe8uu9KQM9A95cOlNfBzmxgufpmeC
	 +SynJ7fy72pwBgbOPux32aVGS+EfouySOLdu9tu4KAFggEe8RKmJfD5Qbb8NLcaHc+NZV
	 5e8bDQKAYLuadS1Q+76DJG1Z8TXrxPx8/NSPjg9L0l/hixJSfIk8TzD9YKSvBTns9QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PBr5yLi2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tEWUdgGa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PBr5yLi2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tEWUdgGa;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEA0606A31D;
	Mon,  7 Dec 2026 07:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PBr5yLi2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tEWUdgGa;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PBr5yLi2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=tEWUdgGa
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6AE7933873;
	Mon,  7 Dec 2026 07:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628435; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VR9s6JeNZyd+ZByvIJPhwx0wZyUi7e/nW5Pyeayshs0=;
	b=PBr5yLi26dwyESd+fCqGgipAK49jF/chLxBk9PZnpfERSvDBd0DwniFFqpZqpFY5sF01qK
	IOkjPqTyZIrLXdYwAeQLT8/sBREyNYLJyPO6mE87pe0Z/QCZEYZtCPZJqgy+Dv4p3a/cXd
	ncNyHXN1i1rW0YxNCohTecFRCBCyfLg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628435;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VR9s6JeNZyd+ZByvIJPhwx0wZyUi7e/nW5Pyeayshs0=;
	b=tEWUdgGamnB4secuY7MQ+vVP95BU/1nurB4wRyBVSuUMRtVDx74JJavIR1VVl6fR+FkCjn
	g+Cv3yr84bpKB9DQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628435; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VR9s6JeNZyd+ZByvIJPhwx0wZyUi7e/nW5Pyeayshs0=;
	b=PBr5yLi26dwyESd+fCqGgipAK49jF/chLxBk9PZnpfERSvDBd0DwniFFqpZqpFY5sF01qK
	IOkjPqTyZIrLXdYwAeQLT8/sBREyNYLJyPO6mE87pe0Z/QCZEYZtCPZJqgy+Dv4p3a/cXd
	ncNyHXN1i1rW0YxNCohTecFRCBCyfLg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628435;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VR9s6JeNZyd+ZByvIJPhwx0wZyUi7e/nW5Pyeayshs0=;
	b=tEWUdgGamnB4secuY7MQ+vVP95BU/1nurB4wRyBVSuUMRtVDx74JJavIR1VVl6fR+FkCjn
	g+Cv3yr84bpKB9DQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0B43A1352B;
	Mon,  7 Dec 2026 07:27:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Vf78L9JfFmutLwAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 07:27:14 +0000
Message-ID: <ab0435fa-1256-487a-b401-9b125e1dc37b@suse.de>
Date: Mon, 7 Dec 2026 08:27:14 +0100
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
Subject: Re: [PATCH v2 1/5] blktrace: add ioprio field to struct blk_io_trace2
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>,
 Niklas Cassel <cassel@kernel.org>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>,
 linux-btrace@vger.kernel.org, "Martin K. Petersen"
 <martin.petersen@oracle.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
 <20261203092748.1960101-2-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261203092748.1960101-2-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email]
X-Spam-Score: -13.29
X-Spam-Level: 
X-Spam-Flag: NO

On 12/3/26 10:27 AM, Johannes Thumshirn wrote:
> Add the UAPI definitions for passing I/O priorities, to user space:
> 
> - BLKTRACE_FLAG_IOPRIO in blk_user_trace_setup2::flags to request I/O
>    priority tracing,
> - __BLK_TA_IOPRIO in the action to mark events which carry an I/O
>    priority, and
> - an ioprio member in struct blk_io_trace2, taken from the reserved
>    padding, so the size and layout of the structure do not change.
> 
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>   include/uapi/linux/blktrace_api.h | 10 ++++++++--
>   kernel/trace/blktrace.c           |  2 ++
>   2 files changed, 10 insertions(+), 2 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
