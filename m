Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628932;
	b=0wXgQeA6sTMkg13+9xEr48Wz82na+OkBC45mglFfc+v63lznqa5j0xcxIXkSu7X/tA34
	 W4EaofJINF+3rZRlwsyOnIBoPprNQUWbDNIXebjN+HRDGOK8ZKeoWlZc9+oa1t4U5bivs
	 9oQGv73N/uTfVEZOZCbajr8kUcNljQvzRMdwnFZl0SKHNC63LwUGlnInyehELmzJEPicv
	 GOwA0IHGIK0InFVH6gxrU5hJ9jMMRmCFtniyO+x/TB5XxwacM+EKghZe43j5HWVXHaAxY
	 IC+XD51fm3quHcIflKPPu9NZLlQiyZbVvLnLSRFejNsFgnBo7AeKvUNRRsid7VQb/rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628932;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:
	 X-Spamd-Result:X-Spam-Score;
	bh=OgZbBQDU8kM/nPxgi17UwMquCaMUuTLjZjqa8O+T+cM=;
	b=yISgo2WToz5Wbnkodr7jjd423iEBBONfuB95MB2wYpkKAFEPw20mMQDNvattcbuj42Bh
	 WxWXhEaQlUht11k4NHjqJuY5vUa7XRw95WNW3rLwxd5JWKfd0WbgCnQAeA/jHaLEpLYlv
	 /ltzOFCsnUyteyG2sVjwuRXPZrgS4mcDjZfcKlL0cEne+uVlHTsmARt402KBL0rxpuxnI
	 bn/7cC/8q39Jl3KQ9VlzpxLsPTOro7hn0OsPZ3Iy3cxUoJ27or8IwOSW8kWJLqXnXbec6
	 pYZEvucpnHpZcpedQMDW3QrpHiqjprKIYbXiPcFEiLYaB2g5QOCFWChs741dL8dJmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HrmI5tdK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HNy0kJHh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="K/Df6F94";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oZ1qq+9b;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB63A606A31F;
	Mon,  7 Dec 2026 07:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB63A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=HrmI5tdK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HNy0kJHh;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=K/Df6F94;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oZ1qq+9b
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0B8395FE88;
	Mon,  7 Dec 2026 07:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628930; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OgZbBQDU8kM/nPxgi17UwMquCaMUuTLjZjqa8O+T+cM=;
	b=HrmI5tdKQhuz0kNI105N3+nTONrqL0njsiPVAwPjnxt/c6heNp2vp12I40sy7NLx00v8Xk
	xX/0fBbEVS1Z7NxM/DRHNybS/Ns63f4o6mdg5/v5aU2RZh9y7/KDf5PbgW/QBfKVKhQaU6
	0fpRqGn3Cs3Q7j9jPjD5I6pTdl+hIW0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628930;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OgZbBQDU8kM/nPxgi17UwMquCaMUuTLjZjqa8O+T+cM=;
	b=HNy0kJHhnkplnf0mnhrNr/0muhelKJwTgJoRoVp3TPxAH1skRRc7T6kU+8bf3tJH4fRc3H
	Zn6195aa12ZlnnBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796628929; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OgZbBQDU8kM/nPxgi17UwMquCaMUuTLjZjqa8O+T+cM=;
	b=K/Df6F94nToQ5odddoRd0sRYnFVzOCqh2mitoUrUruSvgKPsMVEmk/0PH/LNJWMXYtH9JJ
	9p6BsKGhsaE+G9uEJlpKXIwrpilpKznmrbHudif7496ZdcjUHcsz36wDDW5YUKOG+5ZmQ+
	uDxX4vrm8ClzIlzcp2VkzETNMwSz7NE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796628929;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OgZbBQDU8kM/nPxgi17UwMquCaMUuTLjZjqa8O+T+cM=;
	b=oZ1qq+9bYMktWpT/aGIRu8xEvZYZlxRU7vQiq5Ob3c6PhXRfbOSvih+oTtXTI9dP/r+3Vx
	+PQTrB9B+v09mtBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 97512134C6;
	Mon,  7 Dec 2026 07:35:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3niqG8BhFmvWNwAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 07 Dec 2026 07:35:28 +0000
Message-ID: <aeb75c00-3a7f-4c57-8133-21db7d4b3524@suse.de>
Date: Mon, 7 Dec 2026 08:35:28 +0100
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
Subject: Re: [PATCH v2 5/5] block: add ioprio to the bio based tracepoints
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>,
 Niklas Cassel <cassel@kernel.org>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>,
 linux-btrace@vger.kernel.org, "Martin K. Petersen"
 <martin.petersen@oracle.com>, Chaitanya Kulkarni <kch@nvidia.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
 <20261203092748.1960101-6-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261203092748.1960101-6-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Level: 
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
	RCPT_COUNT_SEVEN(0.00)[11];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email,wdc.com:email,nvidia.com:email]
X-Spam-Score: -13.29

On 12/3/26 10:27 AM, Johannes Thumshirn wrote:
> The request based block tracepoints already report the I/O priority
> since commit aa6ff4eb7c10 ("block: Add ioprio to block_rq tracepoint").
> Add it to block_bio_complete, the block_bio class (block_bio_backmerge,
> block_bio_frontmerge, block_bio_queue and block_getrq), block_split,
> block_bio_remap and block_rq_remap as well, so the I/O priority can be
> followed through the whole block layer.
> 
> Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>   include/trace/events/block.h | 50 +++++++++++++++++++++++++++++-------
>   1 file changed, 41 insertions(+), 9 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
