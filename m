Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500015;
	b=j2MJOyGsC+d9svufk3sh+dXnOgQjQEmf0zaCOD7ABPXLzAepcEVQ31Px+KseZRbw8lwJ
	 jUn4vq37a3RZhipStPmLClcnJ8m7cU5Ub8JsdON+oSVJlfNynFnYd89QqPJIM1/VLncD+
	 ZGLQ8+BrRjiTl7EpKW+Yk9NC0HInK3q43+cqlhq6t0JqHeuRDLJVd/GGMzx1eOl8a+9AU
	 +rGmERUCVAuFkZtXUbzKgbSxrJuNQMnG5Z1fDN7GxXdfYgkjy8qqmb6YjFhGgzctR0z8C
	 6VTR0/IZ5Uv0lXFGzoogamIAtop3haJPc6lSpanwwzjjwQ5uUWCjszQHNXeGPT6zPMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/Vwj9jnABNIo/5CVGdvpCiIkAX3QkM2pPcNVplkqKY8=;
	b=cuhJPmmCtxFseB4J03gJYKiVmTG6nygmp31az9s2RcXdfw+27LF7fEEgmGfeWnGN9Iaq
	 qF6GjZ1fTeauqy4oaVm2xh3VTi203jGqiK53FYTJiGjQVjmqnvOz50Fo1VXPQi92FdSv6
	 9QMI3teP4iepDxmeQ5HDr3FDem0Fw6qHrZyavV2BiiyA+A3sLzL7EbFPdt4fSyUnZRLY8
	 eJE5cFcksfBmutHEzyTQb9qkG6hMonAJSnvfoC1N0aAwtAZKfiOzrEOclZb6AK8s9OlHu
	 1CYWZG+QEPflpcGgm/gHtT6GQiqGN+S85cctDnRVPIiiZbqBVL1Cjct8BvY/xMBruqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=u6uwyTlZ;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665D2606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=u6uwyTlZ
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jyskk4vrGz1XLyhn;
	Mon, 28 Dec 2026 23:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1798500010; x=1801092011; bh=/Vwj9
	jnABNIo/5CVGdvpCiIkAX3QkM2pPcNVplkqKY8=; b=u6uwyTlZdB8hU4ovZ9gsP
	9g+VdA5N0c5V1N9hAndGRBkkw+rTvQBlvsWNdbPFzjgp9lodPRHQbjctwEMQY6Mj
	8FAWeL3cPPXQG6VT0XJJAXW4xBWawn7rQjeiZa/8z8fPnfoIwazsr5K49/CPIYmi
	HRqs8tQghXKfHZx8bnNeyip39VYMeP0FIX7toOMzA5zqWf7s/4LJQNcNFVmkQDXg
	be3oKRu+rrCm4V/KQR6ypRkrddZXSZYlZJ9adSZAzKCphpwEvD2eK+fYLUO/W8Z3
	S7ZAx0xk2+HDnkU54p9b30tnKr5aaHC8ZEGotJEVIT5Y/px0abDWqFg6KcLaZ1Gm
	g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id kG5Tsm4W1dTs; Mon, 28 Dec 2026 23:20:10 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskf15vHz1XM6Hv;
	Mon, 28 Dec 2026 23:20:10 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 1/9] nbd: Wake up config->conn_wait when setting NBD_RT_DISCONNECTED
Date: Mon, 28 Dec 2026 15:19:50 -0800
Message-ID: <75ad6c034cf1181f30d0ceaeae8185df0778cd8c.1798499051.git.bvanassche@acm.org>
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

Wake up config->conn_wait in sock_shutdown() after setting
NBD_RT_DISCONNECTED and marking all sockets dead, and also in
nbd_mark_nsock_dead() when it sets NBD_RT_DISCONNECTED because the last
live connection died after a disconnect request. Remove the wake_up()
call from nbd_disconnect_and_put() since it is no longer necessary.

wait_for_reconnect() waits on config->conn_wait for NBD_RT_DISCONNECTED
to be set or for a live connection to become available. However, neither
sock_shutdown() nor nbd_mark_nsock_dead() woke up config->conn_wait after
setting NBD_RT_DISCONNECTED. Hence, callers of wait_for_reconnect() kept
waiting until dead_conn_timeout expired unless the flag was set by
sock_shutdown() called from nbd_disconnect_and_put(). Waking up waiters
wherever NBD_RT_DISCONNECTED is set also guarantees that a wakeup happens
if sock_shutdown() returns early because nbd_mark_nsock_dead() already
set NBD_RT_DISCONNECTED.

Fixes: 491bf8f236fd ("nbd: Fix hung on disconnect request if socket is cl=
osed before")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/nbd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 3d000a3d1f38..615920da08fc 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -323,6 +323,7 @@ static void nbd_mark_nsock_dead(struct nbd_device *nb=
d, struct nbd_sock *nsock,
 					       &nbd->config->runtime_flags)) {
 				set_bit(NBD_RT_DISCONNECTED,
 					&nbd->config->runtime_flags);
+				wake_up(&nbd->config->conn_wait);
 				dev_info(nbd_to_dev(nbd),
 					"Disconnected due to user request.\n");
 			}
@@ -421,6 +422,7 @@ static void sock_shutdown(struct nbd_device *nbd)
 		nbd_mark_nsock_dead(nbd, nsock, 0);
 		mutex_unlock(&nsock->tx_lock);
 	}
+	wake_up(&config->conn_wait);
 	dev_warn(disk_to_dev(nbd->disk), "shutting down sockets\n");
 }
=20
@@ -2344,7 +2346,6 @@ static void nbd_disconnect_and_put(struct nbd_devic=
e *nbd)
 	mutex_lock(&nbd->config_lock);
 	nbd_disconnect(nbd);
 	sock_shutdown(nbd);
-	wake_up(&nbd->config->conn_wait);
 	/*
 	 * Make sure recv thread has finished, we can safely call nbd_clear_que=
()
 	 * to cancel the inflight I/Os.
