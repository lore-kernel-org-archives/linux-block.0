Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270900;
	b=w1mjhSxyyJDtunWwLlAIgQcU5WtT0fRuH6dm/CN86WHFzp9TqDGDG83UEpFWNyfDHxry
	 8nQWWF7wRTQx+cqUFSwVlgYbKy+hRnRD2BmI4FD/q+c6RYt85IkrJwUDQh/hDn4dyD7u1
	 oT8mawsJVvdG46dkG1yj+3kvdcWpodzXjeDk/lFKFtJF8DFP+C/eQ1xqbKhL2nFtlEzTi
	 KaLoINIA/UpboEqM013GgaAe+W98aO4OALSAx0Vyk8E2vapEReyhBaTYE/KDfrKWKC5jT
	 T66HvZoDfft0SYPq2NnLfaLtxyAoG4+6koG2c7L1wEWnqjlD4/pcnYj0kTKLushQBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270900;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=e8n4bBrVIIZBJK8OnzLYoH17OBzI/EWuZIo2sLSslcs=;
	b=qohzmJ2fQjWArSQ6U9GPIfgUjktHGozv290B43x7yMzdWdPsR3Iib6F0OpZ2MpcbpA7Q
	 ihZoaYS4igTlcxyfiZFpSR+L6ZuCvryJ++rKlYC5tDYTCmfgFiHr4KqeN06i84/HKbiQD
	 gZmXkkB+Cj9RHCIAtLYfdNtwWlXZSkCe8kUWOrOJ6LWsaJWRPJfQ31/KhahQsGCwdVRiY
	 UZ5W/bxPPV97OlFmU238WVd/iIgAVd9LxgKbxn2nWBTaFqHMycRozb/UeMxl67KPhxeVz
	 4Ouvv74eVztMXdz7jnYL5LV1KdxEvHqs6Okzi3E4daGRIrZK1CL4gXajBBDvOSYsCZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=juuVtOvI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=87NEwxxF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=juuVtOvI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=87NEwxxF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33749606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33749606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=juuVtOvI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=87NEwxxF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=juuVtOvI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=87NEwxxF
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1C74021E03;
	Mon, 14 Dec 2026 17:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797270893; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e8n4bBrVIIZBJK8OnzLYoH17OBzI/EWuZIo2sLSslcs=;
	b=juuVtOvIiJyHU31RsGnJknhu3xOsRZqSNmERltyTn+7TF4K39Rb2Cs1b8ppMhJTb9qeZwq
	BzgWGAc2wRiNZn6zd+LGdPOyfW73V7q0h9iqWckAwJqIGyGzen1womKk4ym1aP4poA7//i
	e4vWKL8gxtHJz6960c+HYWqUjldvb/g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797270893;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e8n4bBrVIIZBJK8OnzLYoH17OBzI/EWuZIo2sLSslcs=;
	b=87NEwxxFhft5gNVqvA/VV64DtznW0sgeqbEJvhjvjGA2T8fi93K6ETw0I3DjnEH/vsDQ9E
	+TSRHxcCZHePbQBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797270893; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e8n4bBrVIIZBJK8OnzLYoH17OBzI/EWuZIo2sLSslcs=;
	b=juuVtOvIiJyHU31RsGnJknhu3xOsRZqSNmERltyTn+7TF4K39Rb2Cs1b8ppMhJTb9qeZwq
	BzgWGAc2wRiNZn6zd+LGdPOyfW73V7q0h9iqWckAwJqIGyGzen1womKk4ym1aP4poA7//i
	e4vWKL8gxtHJz6960c+HYWqUjldvb/g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797270893;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e8n4bBrVIIZBJK8OnzLYoH17OBzI/EWuZIo2sLSslcs=;
	b=87NEwxxFhft5gNVqvA/VV64DtznW0sgeqbEJvhjvjGA2T8fi93K6ETw0I3DjnEH/vsDQ9E
	+TSRHxcCZHePbQBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 64CC41344F;
	Mon, 14 Dec 2026 17:54:52 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ZpdsO2stIGsEDAAAD6G6ig
	(envelope-from <bdas@suse.de>); Mon, 14 Dec 2026 17:54:52 +0000
Date: Mon, 14 Dec 2026 23:24:50 +0530
From: Brahmajit Das <bdas@suse.de>
To: Josef Bacik <josef@bacik.io>
Cc: Jens Axboe <axboe@kernel.dk>, 
	Deepanshu Kartikey <kartikey406@gmail.com>, Eric Dumazet <edumazet@kernel.org>, linux-block@vger.kernel.org, 
	nbd@other.debian.org, syzbot+38cb8629e443a9be91ff@syzkaller.appspotmail.com
Subject: Re: [PATCH] nbd: refuse sockets whose lock cannot be reclassified
Message-ID: <ayAtHB396-kPnHJc@suse.de>
References: <6b10099c.3ba11d86.1c9c77.0033.GAE@google.com>
 <20261214084930.204893-1-listout@listout.xyz>
 <1797239854.456428ba999af512@bacik.io>
 <ayAsfx-ai4JzMML5@suse.de>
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
In-Reply-To: <ayAsfx-ai4JzMML5@suse.de>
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
	FREEMAIL_CC(0.00)[kernel.dk,gmail.com,kernel.org,vger.kernel.org,other.debian.org,syzkaller.appspotmail.com];
	RCPT_COUNT_SEVEN(0.00)[7];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

On Mon, Dec 14, 2026 at 23:22:03 +0530, Brahmajit Das wrote:
> On Mon, Dec 14, 2026 at 10:07:44 -0500, Josef Bacik wrote:
...
> Josef,
> does this look good?
> 
> diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
> index b2b27f90a7ed..ce020208f8c0 100644
> --- a/drivers/block/nbd.c
> +++ b/drivers/block/nbd.c
> @@ -1240,35 +1240,39 @@ static struct socket *nbd_get_socket(struct nbd_device *nbd, unsigned long fd,
> 
>  #ifdef CONFIG_DEBUG_LOCK_ALLOC
>  static struct lock_class_key nbd_key[3];
> -static struct lock_class_key nbd_slock_key[3];
> 
>  static void nbd_reclassify_socket(struct socket *sock)
>  {
>  	struct sock *sk = sock->sk;
> -
> -	if (!sock_allow_reclassification(sk))
> -		return;
> +	struct lock_class_key *key;
> +	const char *name;
> 
>  	switch (sk->sk_family) {
>  	case AF_INET:
> -		sock_lock_init_class_and_name(sk, "slock-AF_INET-NBD",
> -					      &nbd_slock_key[0],
> -					      "sk_lock-AF_INET-NBD",
> -					      &nbd_key[0]);
> +		key = &nbd_key[0];
> +		name = "sk_lock-AF_INET-NBD";
>  		break;
>  	case AF_INET6:
> -		sock_lock_init_class_and_name(sk, "slock-AF_INET6-NBD",
> -					      &nbd_slock_key[1],
> -					      "sk_lock-AF_INET6-NBD",
> -					      &nbd_key[1]);
> +		key = &nbd_key[1];
> +		name = "sk_lock-AF_INET6-NBD";
>  		break;
>  	case AF_UNIX:
> -		sock_lock_init_class_and_name(sk, "slock-AF_UNIX-NBD",
> -					      &nbd_slock_key[2],
> -					      "sk_lock-AF_UNIX-NBD",
> -					      &nbd_key[2]);
> +		key = &nbd_key[2];
> +		name = "sk_lock-AF_UNIX-NBD";
>  		break;
> +	default:
> +		return;
>  	}
> +
> +	/*
> +	 * User space still has the socket and may be using it, so its lock
> +	 * must not be reinitialized.  Change the lockdep class of sk_lock
> +	 * while holding it instead.
> +	 */
> +	lock_sock(sk);
> +	sk_owner_set(sk, THIS_MODULE);
> +	lock_set_class(&sk->sk_lock.dep_map, name, key, 0, _RET_IP_);
> +	release_sock(sk);
>  }
>  #else
>  static inline void nbd_reclassify_socket(struct socket *sock) {}
> 

Two things I forgot to say in the prev. mail:

- I passed the NBD names ("sk_lock-AF_INET-NBD" etc.) to lock_set_class()
  instead of sk->sk_lock.dep_map.name, so lockdep reports still show
  which sockets belong to NBD. I can switch back to the old name if
  you'd rather keep it.

- My mail client turned the tabs into spaces, so the diff above won't
  apply. It was only for review, and I'll send a proper v2 with
  git send-email.

I also haven't run syzbot's reproducer yet. I'll do that before sending
v2.

-- 
Brahmajit Das
SUSE L3
