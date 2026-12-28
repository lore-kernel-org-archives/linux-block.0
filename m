Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500026;
	b=A00gU1baR4t1PJXyr9RkhxYh9QQZzHJ9BY+paTd4tsYIZb4HrQ5K5e6a7WPvnobXRW2i
	 AFvIgwl/6TLlNtda2r9WxwrRqoz7BU2z4j8qqnZhTaNGHQajwgW+gGzH2bn0Y690HzPql
	 Ejz2msapWEnCZblOPdS/9nUzFfE/qqFxy3j5Vtc2O7/5oARmQePKpQ0hOlBB8WOFKDNv4
	 s6n9mOr0L95VArBiG51oaA10JBae0/cT1k+edY8Qswjywh+BxqzRRBwntSPRuLTePXnCL
	 q+bGsSqzsbfNyvkBdsq1I4wIG9ttDm+uFeFlpJ1mLgQdoVj/UXE5L8q6GSPd36EcbQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=fVa6NAK6K0D6LbTXZ0M2kd+O7zvtyokQmihsOipi7tI=;
	b=p4ra2FYWu07SUeh1z0gzRCFVZhZtAxw/HsU+fGPPzrG4UrMg+Y750dbG4mKKeunSE/n5
	 q/oW12N1F11USRvt29VKfk7cMUG1/asx9fnDdhcE4VZxBB4ejFN4Ce6cHqSzBb96V7/sx
	 6fK5YB7cW3uscPOKZXHqBxje5GKRxiNW7af/1LPUywgDLF76gSCH6Tj0LDn2UOxyU2BJf
	 vjCAMM00rL8XjSCgG9kaWRSrT5IklnKVRhLMhdITK6Fn3GLH3hUHZWxImJH2NlXDDEwK4
	 j6GevYbYR6WhO3W1drW75zIGtcOomOrZKMZA0FLne2lUg4J7tfP7lOhoL9ufiozLOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cqLpqY1m;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694CD606A335
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 694CD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cqLpqY1m
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jyskx73b4z1XM0nk;
	Mon, 28 Dec 2026 23:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1798500016; x=1801092017; bh=fVa6N
	AK6K0D6LbTXZ0M2kd+O7zvtyokQmihsOipi7tI=; b=cqLpqY1m7syTtKxyLRRJn
	W0oxe4qt8BhsB0QChTLBNtT6yNkKN43nz+ktTWZbFYd8Xqisk+9ByeJ1VQO5upOa
	1tIAYzYHyWkTTmn2+iax4r86EYzbc/hu6AvP9r+iLqnxec+iY7sJiqZNYFKWYV17
	tXyuf78o0EdbncWBxzh0pt+5bVVDHJGka0r6iem5ISy8+DiGcz2e2yuLttFr6MoD
	ETBw6awUBmpIlB7JZxd2q2xaD/0lV644zX9fTspTa9wy72K2LvSyPaFBKRCTCpMM
	89B9TL4SFxeCmWcWzl1GPxh7V8gMWlUn6CCNk7VlP9BjUf7nCSs1a/pIZJH3GGYX
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id BUcs08JgAO-h; Mon, 28 Dec 2026 23:20:16 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskg3rTCz1XM6JG;
	Mon, 28 Dec 2026 23:20:11 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 5/9] nbd: Stop taking a config_refs reference per request
Date: Mon, 28 Dec 2026 15:19:54 -0800
Message-ID: <738a422498befee3c0c3983a9fe97e2f8db255e4.1798499051.git.bvanassche@acm.org>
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

Check refcount_read(&nbd->config_refs) in nbd_queue_rq() instead of
calling nbd_get_config_unlocked() and nbd_config_put() for every request
in nbd_handle_cmd(), and use refcount_inc_not_zero() in
nbd_sched_pending_work().

nbd_config_put() calls nbd_clear_sock() -> nbd_clear_que(), which
quiesces the request queue before freeing config->socks and nbd->config.
Any nbd_queue_rq() call that observes config_refs > 0 completes before
blk_mq_quiesce_queue() returns, and any nbd_queue_rq() call after
blk_mq_unquiesce_queue() observes either config_refs =3D=3D 0 or a newly
allocated configuration. Avoiding nbd_config_put() in the request
submission path also avoids acquiring nbd->config_lock from the send
workqueue when request transmission is deferred to a workqueue.

This patch does not affect the race between nbd_add_socket(), which
reallocates config->socks, and I/O submitted through a partition that
remained from an earlier connection. Holding a config_refs reference
does not prevent that race. It exists since commit 285908f554fe ("nbd:
remove queue freeze in nbd_add_socket").

If nbd_sched_pending_work() fails because config_refs dropped to zero
after part of a request has been sent, mark the socket dead so that no
other request is sent after the truncated request.

Use smp_wmb() instead of smp_mb__before_atomic() in
nbd_alloc_and_init_config() because refcount_set() is not a
read-modify-write operation, and document both readers that pair with
this barrier.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/nbd.c | 91 ++++++++++++++++++++++++++++++---------------
 1 file changed, 60 insertions(+), 31 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index c2037f8cefc4..9b11a4317f6f 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -631,11 +631,16 @@ static inline int was_interrupted(int result)
  * We've already sent header or part of data payload, have no choice but
  * to set pending and schedule it in work.
  *
- * And we have to return BLK_STS_OK to block core, otherwise this same
- * request may be re-dispatched with different tag, but our header has
- * been sent out with old tag, and this way does confuse reply handling.
+ * The request must not be requeued, otherwise this same request may be
+ * re-dispatched with different tag, but our header has been sent out wi=
th
+ * old tag, and this way does confuse reply handling.
+ *
+ * Returns true if nsock->work has been scheduled. Returns false if no
+ * config_refs reference could be obtained because the device is being t=
orn
+ * down. In that case the caller must mark @nsock dead, since a truncate=
d
+ * request has been sent, and fail the request.
  */
-static void nbd_sched_pending_work(struct nbd_device *nbd,
+static bool nbd_sched_pending_work(struct nbd_device *nbd,
 				   struct nbd_sock *nsock,
 				   struct nbd_cmd *cmd, int sent)
 {
@@ -644,11 +649,14 @@ static void nbd_sched_pending_work(struct nbd_devic=
e *nbd,
 	/* pending work should be scheduled only once */
 	WARN_ON_ONCE(test_bit(NBD_CMD_PARTIAL_SEND, &cmd->flags));
=20
+	if (!refcount_inc_not_zero(&nbd->config_refs))
+		return false;
+
 	nsock->pending =3D req;
 	nsock->sent =3D sent;
 	set_bit(NBD_CMD_PARTIAL_SEND, &cmd->flags);
-	refcount_inc(&nbd->config_refs);
 	schedule_work(&nsock->work);
+	return true;
 }
=20
 /*
@@ -736,8 +744,16 @@ static blk_status_t nbd_send_cmd(struct nbd_device *=
nbd, struct nbd_cmd *cmd,
 			 * completely done.
 			 */
 			if (sent) {
-				nbd_sched_pending_work(nbd, nsock, cmd, sent);
-				return BLK_STS_OK;
+				if (nbd_sched_pending_work(nbd, nsock, cmd,
+							   sent))
+					return BLK_STS_OK;
+				/*
+				 * Don't send anything after a truncated request.
+				 * The device is being torn down, so don't notify
+				 * user space that the link is dead.
+				 */
+				nbd_mark_nsock_dead(nbd, nsock, 0);
+				return BLK_STS_IOERR;
 			}
 			nbd_requeue_cmd(cmd);
 			return BLK_STS_OK;
@@ -774,8 +790,11 @@ static blk_status_t nbd_send_cmd(struct nbd_device *=
nbd, struct nbd_cmd *cmd,
 			result =3D sock_xmit(nbd, index, 1, &from, flags, &sent);
 			if (result < 0) {
 				if (was_interrupted(result)) {
-					nbd_sched_pending_work(nbd, nsock, cmd, sent);
-					return BLK_STS_OK;
+					if (nbd_sched_pending_work(nbd, nsock,
+								   cmd, sent))
+						return BLK_STS_OK;
+					nbd_mark_nsock_dead(nbd, nsock, 0);
+					return BLK_STS_IOERR;
 				}
 				dev_err(disk_to_dev(nbd->disk),
 					"Send data failed (result %d)\n",
@@ -1122,25 +1141,12 @@ static blk_status_t nbd_handle_cmd(struct nbd_cmd=
 *cmd, int index)
 {
 	struct request *req =3D blk_mq_rq_from_pdu(cmd);
 	struct nbd_device *nbd =3D cmd->nbd;
-	struct nbd_config *config;
+	struct nbd_config *config =3D nbd->config;
 	struct nbd_sock *nsock;
 	blk_status_t ret;
=20
 	lockdep_assert_held(&cmd->lock);
=20
-	config =3D nbd_get_config_unlocked(nbd);
-	if (!config) {
-		dev_err_ratelimited(disk_to_dev(nbd->disk),
-				    "Socks array is empty\n");
-		return BLK_STS_IOERR;
-	}
-
-	if (index >=3D config->num_connections) {
-		dev_err_ratelimited(disk_to_dev(nbd->disk),
-				    "Attempted send on invalid socket\n");
-		nbd_config_put(nbd);
-		return BLK_STS_IOERR;
-	}
 	cmd->status =3D BLK_STS_OK;
 again:
 	nsock =3D config->socks[index];
@@ -1161,7 +1167,6 @@ static blk_status_t nbd_handle_cmd(struct nbd_cmd *=
cmd, int index)
 			 * and instead just error out.
 			 */
 			sock_shutdown(nbd);
-			nbd_config_put(nbd);
 			return BLK_STS_IOERR;
 		}
 		goto again;
@@ -1181,7 +1186,6 @@ static blk_status_t nbd_handle_cmd(struct nbd_cmd *=
cmd, int index)
 	ret =3D nbd_send_cmd(nbd, cmd, index);
 out:
 	mutex_unlock(&nsock->tx_lock);
-	nbd_config_put(nbd);
 	return ret;
 }
=20
@@ -1189,8 +1193,32 @@ static blk_status_t nbd_queue_rq(struct blk_mq_hw_=
ctx *hctx,
 			const struct blk_mq_queue_data *bd)
 {
 	struct nbd_cmd *cmd =3D blk_mq_rq_to_pdu(bd->rq);
+	struct nbd_device *nbd =3D cmd->nbd;
+	struct nbd_config *config;
+	unsigned int index =3D hctx->queue_num;
 	blk_status_t ret;
=20
+	/*
+	 * No config_refs reference is held here. nbd_config_put() does not
+	 * free nbd->config and config->socks while this function is running
+	 * because it calls nbd_clear_que(), which quiesces the request queue,
+	 * before freeing them.
+	 */
+	if (!refcount_read(&nbd->config_refs)) {
+		dev_err_ratelimited(disk_to_dev(nbd->disk),
+				    "Socks array is empty\n");
+		return BLK_STS_IOERR;
+	}
+	/* Pairs with smp_wmb() in nbd_alloc_and_init_config(). */
+	smp_rmb();
+	config =3D READ_ONCE(nbd->config);
+
+	if (index >=3D config->num_connections) {
+		dev_err_ratelimited(disk_to_dev(nbd->disk),
+				    "Attempted send on invalid socket\n");
+		return BLK_STS_IOERR;
+	}
+
 	/*
 	 * Since we look at the bio's to send the request over the network we
 	 * need to make sure the completion work doesn't mark this request done
@@ -1208,7 +1236,7 @@ static blk_status_t nbd_queue_rq(struct blk_mq_hw_c=
tx *hctx,
 	 * this case we need to return that we are busy, otherwise error out as
 	 * appropriate.
 	 */
-	ret =3D nbd_handle_cmd(cmd, hctx->queue_num);
+	ret =3D nbd_handle_cmd(cmd, index);
 	mutex_unlock(&cmd->lock);
=20
 	return ret;
@@ -1758,12 +1786,13 @@ static int nbd_alloc_and_init_config(struct nbd_d=
evice *nbd)
=20
 	nbd->config =3D config;
 	/*
-	 * Order refcount_set(&nbd->config_refs, 1) and nbd->config assignment,
-	 * its pair is the barrier in nbd_get_config_unlocked().
-	 * So nbd_get_config_unlocked() won't see nbd->config as null after
-	 * refcount_inc_not_zero() succeed.
+	 * Order the nbd->config assignment before refcount_set(), such that
+	 * readers that observe a non-zero config_refs also observe the new
+	 * nbd->config value. Pairs with the barrier after
+	 * refcount_inc_not_zero() in nbd_get_config_unlocked() and with the
+	 * smp_rmb() in nbd_queue_rq().
 	 */
-	smp_mb__before_atomic();
+	smp_wmb(); /* Pairs with smp_rmb() and smp_mb__after_atomic(). */
 	refcount_set(&nbd->config_refs, 1);
=20
 	return 0;
