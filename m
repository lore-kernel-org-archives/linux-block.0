Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500026;
	b=k0wcKgDN9I9d9dnOBsNrjpv1c+4eUumHxiEXxz5sBSIqb5OsPPoMTiAwzvrtnM4jKwUb
	 NEQfE9zxK0e9Fb+3tpIxfa9u1c6fZ/6HTEwdN9pd0SQg8xT7LEt76XYOpnCrNyfUcC1d0
	 0WXGAcwrVgNKCwiq3AGmKYM298r92UmHT7i6Whtdwp/4fiwdLD54ZVxkT+vZ8ogH+3f1N
	 eze0sN9c2Hn5BBmsq80TcNNGDKQgm6Xn5OohWuwH4AjBo4WDbIaOspysfVM521UCR8Bil
	 h1Dj7oRA2+Ov+TO6Wd8kNf72QcouE6nfpzyCs0xusoGIUYIxuDQNDIWYnNfYN1z7WzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Vvjly+EwJ4PXsU63pfiQ3D5NWcohl2bnBkkBoFmBf8U=;
	b=cj/EJvg+BgtamzRrOYs15hT+qDbqpmsrNRGZh/D0CSqUyL8ZZOhGRDzdlOoxnS55ukXV
	 9SJZA7zaQl+MGPTDJ1ldjaDC0HNLMyD2rYQJOqClB+SKXyT96492qTR2bQ+bFl48BSNgS
	 GaTdUVupu176J/nmZu1hjtVzbjXEpEre2N6ZoEr6CoBzLPpdy0zpyS7AFCXqm/f2TSyn4
	 VIqLsOv7Bf1EzEyrzdis7Jq+r75O2L1XYszRLF3lHJs1OLIBS5UyXQ9FGcxJ4OvpYzCmT
	 kdu9sEONqWTQkUX7dRIWbqSqyVB6C3eSF5Ot98PlERgefF/42xTdWq3TU3aTzFsoPcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tiWH2xS5;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002ED606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tiWH2xS5
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jyskx3vhMz1XM30w;
	Mon, 28 Dec 2026 23:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1798500018; x=1801092019; bh=Vvjly
	+EwJ4PXsU63pfiQ3D5NWcohl2bnBkkBoFmBf8U=; b=tiWH2xS5Wsnbzraeo/s6z
	w8E/yhawwmSHJGDWbbLqdGR+wvwnYsjUdV4t+6awy1Ljet004uLCziRqEh+g2374
	yvbpgP2Z73HHIBiXBEj7aW84lxi7NDGdqnC8f3DD3rYkdww3dED4czsfINhY3ZO4
	IS/Z8zaBTKk83R8gfJjOi2DQ+zWpaTjaNZmQSrtnH7Jms/saZHjUAocgNoG/ZZF6
	ZTLzpCSzuHt2h/1cI8t9X9ZDGoU7CGHsjs1nty1FbYFK5xMZ5Nd+lObd9P+eJs2l
	AOlfgk31WphmmWWiHsTruXLEJacX+9AKcgv6AXz6LfPhKO+nEc+hN6E+OO7NizVz
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id HCkTo60K0mO6; Mon, 28 Dec 2026 23:20:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskh2Lndz1XM0nk;
	Mon, 28 Dec 2026 23:20:12 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	syzbot+b29ed72382b0e218323a@syzkaller.appspotmail.com,
	syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com,
	syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com
Subject: [PATCH v2 7/9] nbd: Remove socket lockdep reclassification
Date: Mon, 28 Dec 2026 15:19:56 -0800
Message-ID: <79e728ce579299eae2f0164306a80f2f24b0c559.1798499051.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <cover.1798499051.git.bvanassche@acm.org>
References: <cover.1798499051.git.bvanassche@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Remove nbd_reclassify_socket() and its lockdep class keys, reverting
commit d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular
dependency"), commit 9280e6edf656 ("nbd: don't warn when reclassifying
a busy socket lock") and commit 553d28925fde ("nbd: Reclassify sockets
in the reconnect path").

Unlike kernel-internal sockets created via sock_create_kern(), NBD socket=
s
are passed from user space as already-connected file descriptors and
remain accessible to user-space system calls, timers, and softirqs.
Calling sock_lock_init_class_and_name() on a live user-space socket:
- Races lockdep_init_map_type() against concurrent lock_acquire() calls
  in bh_lock_sock() and lock_sock_nested(), corrupting lockdep state and
  causing spinlock/lockdep splats.
- Clears sk->sk_lock.owned. This can happen while another thread owns the
  socket lock because sock_allow_reclassification() is called without
  holding that lock.
- Calls sk_owner_set() repeatedly when the same socket fd is passed to
  NBD_SET_SOCK multiple times, leaking module reference counts because
  sk_prot_free() only calls sk_owner_put() once.
- Does not prevent circular lockdep reports when user space performs
  sendmsg() on the retained socket fd and faults in user pages under
  sk_lock-AF_INET-NBD.

The reclassification suppressed a false positive involving the chain
fs_reclaim -> q->q_usage_counter -> ... -> sk_lock, where the last step
was socket transmission from nbd_queue_rq(). Now that request
transmission is deferred from nbd_queue_rq() to a workqueue, sk_lock is
no longer acquired while blk-mq holds q->q_usage_counter, and
transmission happens under memalloc_noio_save(), so no fs_reclaim ->
sk_lock dependency is recorded for NBD sockets. Hence socket lockdep
reclassification is no longer needed.

Fixes: d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular d=
ependency")
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lo=
ck")
Fixes: 553d28925fde ("nbd: Reclassify sockets in the reconnect path")
Reported-by: syzbot+b29ed72382b0e218323a@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6aec63fd.5f5735a5.290c1c.0003.GAE@goo=
gle.com/
Reported-by: syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D9b95ff76ab8e05e53422
Reported-by: syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3Dd89dddba22e48805d194
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/nbd.c | 38 --------------------------------------
 1 file changed, 38 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 1cae1751099c..936ae1c4b6dc 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1363,42 +1363,6 @@ static struct socket *nbd_get_socket(struct nbd_de=
vice *nbd, unsigned long fd,
 	return sock;
 }
=20
-#ifdef CONFIG_DEBUG_LOCK_ALLOC
-static struct lock_class_key nbd_key[3];
-static struct lock_class_key nbd_slock_key[3];
-
-static void nbd_reclassify_socket(struct socket *sock)
-{
-	struct sock *sk =3D sock->sk;
-
-	if (!sock_allow_reclassification(sk))
-		return;
-
-	switch (sk->sk_family) {
-	case AF_INET:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET-NBD",
-					      &nbd_slock_key[0],
-					      "sk_lock-AF_INET-NBD",
-					      &nbd_key[0]);
-		break;
-	case AF_INET6:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET6-NBD",
-					      &nbd_slock_key[1],
-					      "sk_lock-AF_INET6-NBD",
-					      &nbd_key[1]);
-		break;
-	case AF_UNIX:
-		sock_lock_init_class_and_name(sk, "slock-AF_UNIX-NBD",
-					      &nbd_slock_key[2],
-					      "sk_lock-AF_UNIX-NBD",
-					      &nbd_key[2]);
-		break;
-	}
-}
-#else
-static inline void nbd_reclassify_socket(struct socket *sock) {}
-#endif
-
 static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
 			  bool netlink)
 {
@@ -1421,7 +1385,6 @@ static int nbd_add_socket(struct nbd_device *nbd, u=
nsigned long arg,
 	sock =3D nbd_get_socket(nbd, arg, &err);
 	if (!sock)
 		return err;
-	nbd_reclassify_socket(sock);
=20
 	if (!netlink && !nbd->task_setup &&
 	    !test_bit(NBD_RT_BOUND, &config->runtime_flags))
@@ -1487,7 +1450,6 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_de=
vice *nbd, unsigned long arg)
 	sock =3D nbd_get_socket(nbd, arg, &err);
 	if (!sock)
 		return err;
-	nbd_reclassify_socket(sock);
=20
 	args =3D kzalloc_obj(*args);
 	if (!args) {
