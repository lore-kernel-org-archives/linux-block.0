Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270725;
	b=G1naD3jP+k9mHytzIvJKehWY8MeLPZ2mkesZ7cIf3bLfjDxIYlW9NtOlf1NzebyJwDgc
	 k9Ykoctq9HMn3KsH50YnvbfuGEmKixGBBUPA35RCGLL2x3g0vueIOF4vczCxlYs7k35f5
	 u4qFXrNc/UPGFGEukwzQGRRcw036yssoBmhAQ6ByIr6lXMMvyyNvbkcqfVPvXAqcl0Qy9
	 KJ16FKJ60CcWH9QQ8d4t/7HLihw/myurG5C0y0G5cxKIA/E0CxOIonn2Q0oab/1Haekhg
	 nOTz7oJkusz8G/E190usGTJLJs5DYW39ip92ZwMZnX6SYfs5WpvSfD96sq0bgoNauFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270725;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=A0Rs1eCpDRsYtP4jDV1vYBlrVeEVNGHsZ4srER9diWM=;
	b=gnNFp1+8UUOlSXungtnNRx9nJji8hpIKh/dbh3/oTyLJWU0XnsUWlJxbcAuFjDYRt56p
	 6ibWJK/jHn85T8pBhQ3P2W7IxzlP/i35fGkX3d8X+nYNZhGdbIzc0vzawaWC2kdyaGr87
	 72J5G0L6gpm8Csy3RvGHL1e6aQb86dSwU2IsZ0yZbphqi/DNtapDeU23CR+0grClN7xQ6
	 uxdgyMGkV6G8ADWnbrGpJLURxK/LYt3lb+uEXti7YH2PZJpFWO/URzOgf2Ugv6WxWSGUD
	 JcOexvtP+rY1b8yhtc2+S8j2no7kHSM6+BXAfK4dF1CoEHvqeh6IKdM69u5XchyX9Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rG7jwEDI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W0SAKYI+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rG7jwEDI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W0SAKYI+;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AABD606A31F
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AABD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rG7jwEDI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W0SAKYI+;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rG7jwEDI;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W0SAKYI+
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 157991FD7F;
	Mon, 14 Dec 2026 17:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797270723; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A0Rs1eCpDRsYtP4jDV1vYBlrVeEVNGHsZ4srER9diWM=;
	b=rG7jwEDIIgXJxKd/3fo0VcRjRzvVJ6DVdvwnz6g+oMYLFeRg3ReqMlnxkZhxPXZyGuyhwK
	LS295zZ8KXU+MpQfidZt95r0PhbPcat8vLdaiNbFjW1XT7XPHaPoI3wYce1YRflf6uMFKd
	2CLvCsxn8zuV6Zgq/C1Vf7jSbpzTdY4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797270723;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A0Rs1eCpDRsYtP4jDV1vYBlrVeEVNGHsZ4srER9diWM=;
	b=W0SAKYI+AVtc9/Pu8oQRKTrdTzvcikFijxK7qzUQGwmJd+KtYxgqeSkYxRF1qQd4LGWefr
	JqpEUveFQK34XUDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797270723; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A0Rs1eCpDRsYtP4jDV1vYBlrVeEVNGHsZ4srER9diWM=;
	b=rG7jwEDIIgXJxKd/3fo0VcRjRzvVJ6DVdvwnz6g+oMYLFeRg3ReqMlnxkZhxPXZyGuyhwK
	LS295zZ8KXU+MpQfidZt95r0PhbPcat8vLdaiNbFjW1XT7XPHaPoI3wYce1YRflf6uMFKd
	2CLvCsxn8zuV6Zgq/C1Vf7jSbpzTdY4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797270723;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A0Rs1eCpDRsYtP4jDV1vYBlrVeEVNGHsZ4srER9diWM=;
	b=W0SAKYI+AVtc9/Pu8oQRKTrdTzvcikFijxK7qzUQGwmJd+KtYxgqeSkYxRF1qQd4LGWefr
	JqpEUveFQK34XUDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6E4D81344F;
	Mon, 14 Dec 2026 17:52:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3qNAAMIsIGtECQAAD6G6ig
	(envelope-from <bdas@suse.de>); Mon, 14 Dec 2026 17:52:02 +0000
Date: Mon, 14 Dec 2026 23:22:00 +0530
From: Brahmajit Das <bdas@suse.de>
To: Josef Bacik <josef@bacik.io>
Cc: Jens Axboe <axboe@kernel.dk>, 
	Deepanshu Kartikey <kartikey406@gmail.com>, Eric Dumazet <edumazet@kernel.org>, linux-block@vger.kernel.org, 
	nbd@other.debian.org, syzbot+38cb8629e443a9be91ff@syzkaller.appspotmail.com
Subject: Re: [PATCH] nbd: refuse sockets whose lock cannot be reclassified
Message-ID: <ayAsfx-ai4JzMML5@suse.de>
References: <6b10099c.3ba11d86.1c9c77.0033.GAE@google.com>
 <20261214084930.204893-1-listout@listout.xyz>
 <1797239854.456428ba999af512@bacik.io>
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
In-Reply-To: <1797239854.456428ba999af512@bacik.io>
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
	FREEMAIL_CC(0.00)[kernel.dk,gmail.com,kernel.org,vger.kernel.org,other.debian.org,syzkaller.appspotmail.com];
	RCPT_COUNT_SEVEN(0.00)[7];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Mon, Dec 14, 2026 at 10:07:44 -0500, Josef Bacik wrote:
> On Mon, Dec 14, 2026 at 02:19:30PM +0530, Brahmajit Das wrote:
> > So fail with -EBUSY instead of using a socket that lockdep cannot tell
> > apart from all other sockets. This only changes behaviour with
> > CONFIG_DEBUG_LOCK_ALLOC, and user space can retry.
> 
> I'd rather not have NBD_SET_SOCK fail at random because lockdep is on.  A
> packet at the wrong time is enough, if the other end sends 64 bytes every
> ms I get that in 5 of 3000 calls.
> 
> The real problem is also still there, we reinitialize the socket's spinlock
> while somebody else can take it.  If another process reads from the socket,
> I get "BUG: spinlock already unlocked" with and without your patch.
> 
> You're right about lock_set_class(), but that's only because of the name,
> so can we keep that?  Something like
> 
> 	lock_sock(sk);
> 	sk_owner_set(sk, THIS_MODULE);
> 	lock_set_class(&sk->sk_lock.dep_map, sk->sk_lock.dep_map.name,
> 		       &nbd_key[i], 0, _RET_IP_);
> 	release_sock(sk);
> 
> That works for me, but I haven't tried it with syzbot's reproducer.  Thanks,
> 
> Josef

Josef,
does this look good?

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index b2b27f90a7ed..ce020208f8c0 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1240,35 +1240,39 @@ static struct socket *nbd_get_socket(struct nbd_device *nbd, unsigned long fd,

 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 static struct lock_class_key nbd_key[3];
-static struct lock_class_key nbd_slock_key[3];

 static void nbd_reclassify_socket(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
-
-	if (!sock_allow_reclassification(sk))
-		return;
+	struct lock_class_key *key;
+	const char *name;

 	switch (sk->sk_family) {
 	case AF_INET:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET-NBD",
-					      &nbd_slock_key[0],
-					      "sk_lock-AF_INET-NBD",
-					      &nbd_key[0]);
+		key = &nbd_key[0];
+		name = "sk_lock-AF_INET-NBD";
 		break;
 	case AF_INET6:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET6-NBD",
-					      &nbd_slock_key[1],
-					      "sk_lock-AF_INET6-NBD",
-					      &nbd_key[1]);
+		key = &nbd_key[1];
+		name = "sk_lock-AF_INET6-NBD";
 		break;
 	case AF_UNIX:
-		sock_lock_init_class_and_name(sk, "slock-AF_UNIX-NBD",
-					      &nbd_slock_key[2],
-					      "sk_lock-AF_UNIX-NBD",
-					      &nbd_key[2]);
+		key = &nbd_key[2];
+		name = "sk_lock-AF_UNIX-NBD";
 		break;
+	default:
+		return;
 	}
+
+	/*
+	 * User space still has the socket and may be using it, so its lock
+	 * must not be reinitialized.  Change the lockdep class of sk_lock
+	 * while holding it instead.
+	 */
+	lock_sock(sk);
+	sk_owner_set(sk, THIS_MODULE);
+	lock_set_class(&sk->sk_lock.dep_map, name, key, 0, _RET_IP_);
+	release_sock(sk);
 }
 #else
 static inline void nbd_reclassify_socket(struct socket *sock) {}

-- 
Brahmajit Das
SUSE L3
