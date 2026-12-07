Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630168;
	b=SxyaM/bu8qSzOjT0qPQJLZLryj4yDAWewu0uclSwUf22VFPOR5cXKTPg2uwMz+F2I6e3
	 0OaoV9BCSHfWFPPlmc9RBtBBTcEMqfIwKdji2reXCOsqzW5+T6ArYtXbq7n4qKRkRoTXU
	 xlbnOtKU589h8XuKmA9+TTBqL8lVodrv6sdhgWXFU23hUIU2j9uV6aAlzb/Gs6FmjrR04
	 1xWy6yuKML073tM+aZq+rKZlj5DHdlngOd1wagdicNnaNy1Jyh4Wht/WVY+bUeQbVN8fP
	 3OkVqzVQcwnxOqouigkQaLW0q81smIMHWLXVpq7DqM3wwOQV/YtpbOD1ixmrpsdCa8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630168;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:
	 X-Spamd-Result:X-Spam-Score;
	bh=bfA9EbUxMMldRU4Msr2w78lG2hzq0FiIdYjMdxyFZT4=;
	b=LWHqQJM9lhXU81egDtLvKchMLaRHm1M/K06jNuvl/RHOl/dHOlE1mZ8GW9QYQdv7C36k
	 axhqr+ue0EMGTVZG0fAZCF/h9dJrPdTIXthUrKsAG3fLXsVjJC4P8fu/PJT1H5RfJcQPw
	 3IqCO9PM+vBURDQKUaxJcZrE6EBo6g+6vktCu6T3Hv+Pj3QeIguevCbwiHiPAMcaZnrT7
	 Q0htLUh22kwASb0H6OEj41aHvubwDvmLNo43AH8ojs0CdH+A5pEaSqAqmtle53Hh+kCOV
	 88dIzydyIHDF5u5NHLGivmvugT7j8i7me001dUKq8XiRe6f7Yr5aMFhksOA2Bm5vQnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BHh3LfV5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/TwsIllH";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BHh3LfV5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/TwsIllH";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183AA606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 07:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BHh3LfV5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/TwsIllH;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BHh3LfV5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/TwsIllH
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 803A434913;
	Mon,  7 Dec 2026 07:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796630166; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bfA9EbUxMMldRU4Msr2w78lG2hzq0FiIdYjMdxyFZT4=;
	b=BHh3LfV5AtP1Z/4cswKh+suAbrFZ3yTGto6ooS2cAI60XS+cFM8WCg0dsjMgW4w5A3SmMe
	MKayBzkHOJmU1lATHBotJtfouge8fgR8QrEP9BoLMNhF2toQlXdHUc/awzZldBBSvYwkfQ
	eWuRzMJWOsfyA1PN4XfdNsVu7N+z2rg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796630166;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bfA9EbUxMMldRU4Msr2w78lG2hzq0FiIdYjMdxyFZT4=;
	b=/TwsIllHaNg/WltI1gwMcrij1IBNHYAP3jmRiTwA6MZJ8s5o/6ULUq/XvBJZFFzKVCS52k
	LpSydsnBjkZYsGDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796630166; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bfA9EbUxMMldRU4Msr2w78lG2hzq0FiIdYjMdxyFZT4=;
	b=BHh3LfV5AtP1Z/4cswKh+suAbrFZ3yTGto6ooS2cAI60XS+cFM8WCg0dsjMgW4w5A3SmMe
	MKayBzkHOJmU1lATHBotJtfouge8fgR8QrEP9BoLMNhF2toQlXdHUc/awzZldBBSvYwkfQ
	eWuRzMJWOsfyA1PN4XfdNsVu7N+z2rg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796630166;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bfA9EbUxMMldRU4Msr2w78lG2hzq0FiIdYjMdxyFZT4=;
	b=/TwsIllHaNg/WltI1gwMcrij1IBNHYAP3jmRiTwA6MZJ8s5o/6ULUq/XvBJZFFzKVCS52k
	LpSydsnBjkZYsGDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 04772134C6;
	Mon,  7 Dec 2026 07:56:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id f5DkLpVmFmt0TgAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 07:56:05 +0000
Message-ID: <66180980-de01-44b6-88b4-aeb844b7a4e1@suse.de>
Date: Mon, 7 Dec 2026 08:56:05 +0100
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
Subject: Re: [PATCH 3/3] block: add context annotations for tag_list_lock and
 quiesce_lock
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, mt4022@columbia.edu,
 hch@lst.de, mkhalfella@purestorage.com, bvanassche@acm.org,
 kbusch@kernel.org, josef@toxicpanda.com, tom.leiming@gmail.com,
 tz2294@columbia.edu, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261203152318.654390-5-nilay@linux.ibm.com>
 <20261203152318.654390-8-nilay@linux.ibm.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261203152318.654390-8-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_TO(0.00)[linux.ibm.com,kernel.dk,columbia.edu,lst.de,purestorage.com,acm.org,kernel.org,toxicpanda.com,gmail.com];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.79

On 12/3/26 4:22 PM, Nilay Shroff wrote:
> Access to ->tag_list is protected by either tag_list_lock or
> quiesce_lock for reads, and by both locks for writes. Annotate
> ->tag_list using __guarded_by(&tag_list_lock, &quiesce_lock)
> to document this locking requirement.
> 
> Similarly, all accesses to ->quiesce_depth are protected by
> quiesce_lock, so annotate it using __guarded_by(&quiesce_lock).
> 
> Additionally, annotate blk_mq_alloc_sched_ctx_batch(),
> blk_mq_alloc_sched_res_batch(), blk_mq_update_tag_set_shared(),
> blk_mq_del_queue_tag_set(), blk_mq_add_queue_tag_set(), and
> __blk_mq_update_nr_hw_queues()  with __must_hold(&tag_list_lock)
> to document that tag_list_lock must be held when these functions
> are called.
> 
> Finally, mark blk_mq_alloc_tag_set() with __context_unsafe()
> because it initializes lock-guarded variables before they are
> published and accessed by other contexts. This avoids false
> positive warnings from the context analyzer during initialization.
> 
> Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
> ---
>   block/blk-mq-sched.h   | 6 ++++--
>   block/blk-mq.c         | 4 ++++
>   include/linux/blk-mq.h | 9 ++++++---
>   3 files changed, 14 insertions(+), 5 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
