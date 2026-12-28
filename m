Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500017;
	b=Kxab5yeJ4FnsmFwGCJLa0w4ka1OpX4Fn7Q+yOKz/Hwh4C5j5O4FulDwXsRG3XK+R8Nig
	 PMpM/WK3N025RnImyobi6gms4ZcgPmjcdmOdPTzYX6nKjlqAlLNcJcX2+ZzsswWLN2cRa
	 hD/rMTELMUzgL0vV5J1WF2peVyH4GI4tn1az2MYXUsihpLP05PsUxHYQ9Rnaw3JjPgOlT
	 RDRYlDamlBZ7QmFXfEfzl3wI7ja72dZ7STDNEdzTQpEHmUfPF4vkPz5aX8l+Oklx0uWco
	 33cYjOa+vGvDO5uT4t9Y3zmUGTu+hPaWnAQCXYB1aAEjWD+yNhgDUlL76QAvGJKxLQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=UA0rqjzi03F/JE+nbgBr8ufxJGCWPQcY65kHoHyDZOk=;
	b=NcmmDwAslXA2u5HRw8ZFfyFNIPUdZcVtTdHTItkt3BPgSr7PAG/Gmj7TggoksfzPBfGv
	 9mzxsmkPtSpYwWDKMhOkVgSGQQ93Xtr9BwD05oQnIAmZ5qfv1MxN9bt78AEFaPaBI6lpS
	 +jcbdoTKeWkUaOlAp2fPgkpsf6G01MhvuurfRUFjnZQ4GkkdUHlzAOOha7u6YWo6bcN8b
	 eQRoEdwJ+pwtIN8q/a+3c/maBXS0gaivOYhNzO6w+4XesUlC7leVjHsImDhsYLBzFH3um
	 2hZEmCucsBmm+NHawJAWkFTvNGyTn/QGFGP6V/8KgkYYiXAbYoARnfgRy8raTRe2nXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=a1AqK3jL;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F3F606A6A3
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F3F606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=a1AqK3jL
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jyskm38smz1XM6Hv;
	Mon, 28 Dec 2026 23:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1798500010; x=1801092011; bh=UA0rq
	jzi03F/JE+nbgBr8ufxJGCWPQcY65kHoHyDZOk=; b=a1AqK3jLCIzupxkYlSiPl
	2u6/baQNwZDYmu9lglwWAxDtIjM2uU7vNY1Mq/MgPnr2gA2HlnvXybClgnz/LZX7
	98G1deON9f9kfC+2ICt6ALJahamKVL6OssYPhR6jdRw1e7MLoCZqgsclXbL2IumD
	qNGxeu9ohV1hTNLUy8RBlmYcNNnGDsIpnk1OpAGj1OP5ez+ATSKbokgNdyOhhfTl
	N67jtQjpG5jodDb0yNiXbfDow7ymWnbcKohsj8Vg8TB1yRnNxQOsQWcsGxu3ZEqf
	+X6hxE8f19Izll/igmMeA1/BWGiRTsk4OfCXQlcHD7SrftO26QjBe+x5PRWxmn77
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id tsmaecxyRoyO; Mon, 28 Dec 2026 23:20:10 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskf3Wb8z1XM6JF;
	Mon, 28 Dec 2026 23:20:10 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	syzbot+72fceb8393e04ce876d9@syzkaller.appspotmail.com
Subject: [PATCH v2 2/9] nbd: Call sk_set_memalloc() outside nsock->tx_lock
Date: Mon, 28 Dec 2026 15:19:51 -0800
Message-ID: <89ce37004c7478e8c9ebec6948410b7dbc9e94f9.1798499051.git.bvanassche@acm.org>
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

Call sk_set_memalloc() before acquiring nsock->tx_lock in
nbd_genl_reconnect_sock_cb() instead of while holding nsock->tx_lock.

sk_set_memalloc() increments the memalloc_socks_key static branch, which
acquires cpu_hotplug_lock and jump_label_mutex. Calling it under
nsock->tx_lock creates a nsock->tx_lock -> cpu_hotplug_lock lockdep
dependency chain. Because nbd_genl_reconnect_sock_cb() is called with
nbd->config_lock held and is the only place that transitions nsock->dead
from true to false, nsock->dead cannot become false after the initial
check, so sk_set_memalloc() can safely be called before acquiring
nsock->tx_lock. Since other contexts may set nsock->dead concurrently,
read it with READ_ONCE() and annotate the stores in
nbd_mark_nsock_dead() and nbd_genl_reconnect_sock_cb() with
WRITE_ONCE(). Also use READ_ONCE() in find_fallback() since it reads
nsock->dead of other sockets without holding their tx_lock.

Fixes: b7aa3d39385d ("nbd: add a reconfigure netlink command")
Reported-by: syzbot+72fceb8393e04ce876d9@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/lkml/6aece79e.382bd2ce.33e041.0001.GAE@go=
ogle.com/
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/nbd.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 615920da08fc..41a1eb6ff19c 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -329,7 +329,7 @@ static void nbd_mark_nsock_dead(struct nbd_device *nb=
d, struct nbd_sock *nsock,
 			}
 		}
 	}
-	nsock->dead =3D true;
+	WRITE_ONCE(nsock->dead, true);
 	nsock->pending =3D NULL;
 	nsock->sent =3D 0;
 }
@@ -1083,11 +1083,11 @@ static int find_fallback(struct nbd_device *nbd, =
int index)
 		goto no_fallback;
=20
 	if (fallback >=3D 0 && fallback < config->num_connections &&
-	    !config->socks[fallback]->dead)
+	    !READ_ONCE(config->socks[fallback]->dead))
 		return fallback;
=20
 	for (i =3D 0; i < config->num_connections; i++) {
-		if (i !=3D index && !config->socks[i]->dead) {
+		if (i !=3D index && !READ_ONCE(config->socks[i]->dead)) {
 			new_index =3D i;
 			break;
 		}
@@ -1368,26 +1368,31 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_=
device *nbd, unsigned long arg)
 		return -ENOMEM;
 	}
=20
+	lockdep_assert_held(&nbd->config_lock);
+
 	for (i =3D 0; i < config->num_connections; i++) {
 		struct nbd_sock *nsock =3D config->socks[i];
=20
-		if (!nsock->dead)
+		/*
+		 * Only this function, with config_lock held, clears
+		 * nsock->dead. Other contexts may set it concurrently; if that
+		 * happens after this check, the socket is reconnected on a
+		 * later reconfigure request.
+		 */
+		if (!READ_ONCE(nsock->dead))
 			continue;
=20
-		mutex_lock(&nsock->tx_lock);
-		if (!nsock->dead) {
-			mutex_unlock(&nsock->tx_lock);
-			continue;
-		}
 		sk_set_memalloc(sock->sk);
 		if (nbd->tag_set.timeout)
 			sock->sk->sk_sndtimeo =3D nbd->tag_set.timeout;
 		atomic_inc(&config->recv_threads);
 		refcount_inc(&nbd->config_refs);
+
+		mutex_lock(&nsock->tx_lock);
 		old =3D nsock->sock;
 		nsock->fallback_index =3D -1;
 		nsock->sock =3D sock;
-		nsock->dead =3D false;
+		WRITE_ONCE(nsock->dead, false);
 		INIT_WORK(&args->work, recv_work);
 		args->index =3D i;
 		args->nbd =3D nbd;
