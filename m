Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301097;
	b=zwuwlCcJs7xB/UH9frpFPUPCDmsq0OiUqrdb9ZLanvzQeRKizQGJVf3XYEx0vRZBPUNb
	 dlujOcdPrrkh1W3B13PumAJ65GoD6sQy3uLDtaXFErNET/SbfF0P1Z2+JmPZrthO6p+R0
	 dcCcOkGj2OrGKMYjAr4TGi7+O9RWB++TsgoGIBYKmul4hJ+qe5kTpfrwKCU9t4b3/Kd24
	 6MJbDx3t4ts44BoiTOMAYb54VsEa3lqepBtafnKta/9DJpMmYZQzlizdJdOd5YwLiZEnt
	 IHyx6D6WlbYW+98SVxF8p71FBOqpU3feVZQoYVVrwmZhMfFIK9bp/RgtGK07sWheXOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301097;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=7rC4CeKwPY8AYKL6eiubW0wsKha+i9TzUu8XFwpdHqM=;
	b=sEWGUww7l+VBFCNQX0txuftA74IyttmxT2L1lNX/P4nVrCapcGG2rZUlpgG1tvJHTqDY
	 xEFxA7E/m9aqz2sgyMBDTgv/XnebBBJqNgzhe1xYJcckFK8ea2UN6w68mCNmyb64rrdmj
	 ulzXiJ2jlbF4vdpA56+gZmswe2tGzg8m5arwGQZABHsqbeQUYGstym2zWNeEugdHNL3ye
	 TEmc7wzzMOCtLjSmBoXkbAWWkRQeVov/x9AiYMxFEg5nhI7c4JlL5LU+wTSLpjGf49Bfm
	 DYy8witDb59vB4Wxx3bJ5Xwm7ZqlBWPDOkIJxeFmr5ML/DfpoRVQOOX3/YtZwWpil6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dndBT6Jm;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jb0HwYFd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dndBT6Jm;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jb0HwYFd;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55B8606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 02:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dndBT6Jm;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jb0HwYFd;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dndBT6Jm;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jb0HwYFd
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 60DC122632;
	Tue, 15 Dec 2026 02:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797301094; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7rC4CeKwPY8AYKL6eiubW0wsKha+i9TzUu8XFwpdHqM=;
	b=dndBT6JmwuVtmGTXYshro8jS+MwHZLeJ/Z+VJrrD9S2CD5Lptnx0pU1dUMdV0HhGalTalm
	8wObXVPBdOpgbb2OyEQQr4lYF017TnUL4yFXiS1Gyt0eL6i4sKW0kEohDE/XYGCd5OOKPl
	z+tr0wexP6bGebwRxgdaQS3x5it6Fm4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797301094;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7rC4CeKwPY8AYKL6eiubW0wsKha+i9TzUu8XFwpdHqM=;
	b=jb0HwYFdcUkY5Y6xjkrRkWOepaf/g0wQjnp/ft8aXPUzKLkSsTxJxXoVYpq+fsaeU5GfpU
	EZ9TTiUPPyj923Cg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797301094; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7rC4CeKwPY8AYKL6eiubW0wsKha+i9TzUu8XFwpdHqM=;
	b=dndBT6JmwuVtmGTXYshro8jS+MwHZLeJ/Z+VJrrD9S2CD5Lptnx0pU1dUMdV0HhGalTalm
	8wObXVPBdOpgbb2OyEQQr4lYF017TnUL4yFXiS1Gyt0eL6i4sKW0kEohDE/XYGCd5OOKPl
	z+tr0wexP6bGebwRxgdaQS3x5it6Fm4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797301094;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7rC4CeKwPY8AYKL6eiubW0wsKha+i9TzUu8XFwpdHqM=;
	b=jb0HwYFdcUkY5Y6xjkrRkWOepaf/g0wQjnp/ft8aXPUzKLkSsTxJxXoVYpq+fsaeU5GfpU
	EZ9TTiUPPyj923Cg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 835B01344F;
	Tue, 15 Dec 2026 02:18:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id CZrnM2SjIGsHCQAAD6G6ig
	(envelope-from <bdas@suse.de>); Tue, 15 Dec 2026 02:18:13 +0000
Date: Tue, 15 Dec 2026 07:48:09 +0530
From: Brahmajit Das <bdas@suse.de>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Josef Bacik <josef@bacik.io>, Jens Axboe <axboe@kernel.dk>, 
	Deepanshu Kartikey <kartikey406@gmail.com>, Eric Dumazet <edumazet@kernel.org>, linux-block@vger.kernel.org, 
	nbd@other.debian.org, syzbot+38cb8629e443a9be91ff@syzkaller.appspotmail.com
Subject: Re: [PATCH] nbd: refuse sockets whose lock cannot be reclassified
Message-ID: <ayCjLP182w62HEMk@suse.de>
References: <6b10099c.3ba11d86.1c9c77.0033.GAE@google.com>
 <20261214084930.204893-1-listout@listout.xyz>
 <1797239854.456428ba999af512@bacik.io>
 <ayAsfx-ai4JzMML5@suse.de>
 <953be4c9-b656-4ff3-9651-7db37293f045@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <953be4c9-b656-4ff3-9651-7db37293f045@acm.org>
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[38cb8629e443a9be91ff];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[bacik.io,kernel.dk,gmail.com,kernel.org,vger.kernel.org,other.debian.org,syzkaller.appspotmail.com];
	RCPT_COUNT_SEVEN(0.00)[8];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Mon, Dec 14, 2026 at 11:14:39 -0800, Bart Van Assche wrote:
> On 12/14/26 9:52 AM, Brahmajit Das wrote:
> > +	/*
> > +	 * User space still has the socket and may be using it, so its lock
> > +	 * must not be reinitialized.  Change the lockdep class of sk_lock
> > +	 * while holding it instead.
> > +	 */
> > +	lock_sock(sk);
> > +	sk_owner_set(sk, THIS_MODULE);
> > +	lock_set_class(&sk->sk_lock.dep_map, name, key, 0, _RET_IP_);
> > +	release_sock(sk);
> How much do you understand of the Linux kernel?
> 
> Do you review your own work before posting patches?
> 
> A lockdep class must be set after a synchronization object has been
> initialized and before any synchronization operations are invoked on the
> synchronization object. Calling lock_set_class() while holding a lock
> violates the principles on which the lockdep infrastructure has been
> built and corrupts the internal lockdep state.
> 
> Bart.

Bart I'm fairly new. I'm using AI to understand the code and generate
some of the syzkaller patches.

If there are was anymistakes I'm sorry.

-- 
Brahmajit Das
SUSE L3
