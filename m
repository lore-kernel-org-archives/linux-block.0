Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500034;
	b=kGWcWVn3bNFpWHmJywZu8MDxv1X5HDwDKRhDg9aUL9AcqMPZP9RPtcSnA804fYa6WRuE
	 +FQE/gp9gWp9Tps1xCWhf+2cUswjZYpAzuI5WSLdlDQ5DggDISG5Xcp686xgzvluCgnhB
	 u2VPBELK1hrljPbQwaAZJ7ajQsMpPvObMcqEbT4zsDFHGpkIWZ5KPNpbYaisqWLbsny0v
	 Xsu9wLjzcUkYouXeYpYf5e1sBtVbU+TCmIhDl8Ufnwbo9YGNU/7TuulFoPsJ74MNvPDNY
	 j+D8PpUGBnq9HYSXR1uRlsqjDYcuDjH2Q1c9S/BpGYNCUNqH7LO7g2BTh6N1bzcA6uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=EMeAKKVj1FQZ4Kaap92NqTtTWAx3yMEpp9NJBWJk+0c=;
	b=xsbWEz6KEs/a3t19EUhzkZPEyADu3mONrxO7O/YOaTwXa2K9ot6u2e3JFjNe5q4IJPiP
	 64QSIj8hd5Mci7tJxCc++hp0hczG91l8BQ064naYzjmfGoXotMHLmf7Jg0h5icDxxoPn8
	 wzAbCNtV7Xq1IGIDc5uldWEwMsMo8GIkwwqOapoj5E3ZA4/+Brkxvl9uW0OXM7CU/HMMZ
	 1j3MU0+5GYUleHIBrKYTQ1n+w/U3keven85X90qqAcp7VGrIIyIBEpQqwGfE8ypQi6wj7
	 UOZtzn0lSx2MaSKwMclHq8irZB/S/NQ7RYPl7oa6zrS3g0iz6ad1RIaKQYLfIdPqJtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Bob0j4Ms;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C68606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Bob0j4Ms
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jysl510BMz1XM0p8;
	Mon, 28 Dec 2026 23:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1798500018; x=1801092019; bh=EMeAK
	KVj1FQZ4Kaap92NqTtTWAx3yMEpp9NJBWJk+0c=; b=Bob0j4MsCuNbo14+tjGyU
	fFHzlhg/ODCmo8pPBJI8V+aZ7PGofWa+6VTRLUMBfH3Eh5M7nawBrF3YvAxheJT/
	U+V8jK7k6mv7/29N2PyE2+w0WVkzk7GHHX3MLnctEtzwRWvhG4pz50I9Vm87TJ5M
	z5O5l+LPWZEdyO/4xwNTLLPEvLns8PfiFc7wap0mTpGC7O7WtxIV0l9Fv22/5242
	uk4oR9jn3EZ9BySUy0+94lBZychAm1Dy0fI6hQqKlqFmm0JodQWYiUlLxliv9MgN
	Wu7CJbQiLj7oLxXoyu4K8C6Oe/7acIKLqMBboKkiUdcbsZNAdBIEH2SdFXcZuXv/
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Zc7WbzMR9TUH; Mon, 28 Dec 2026 23:20:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskh5PBqz1XM0nn;
	Mon, 28 Dec 2026 23:20:12 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 8/9] nbd: Remove the partial-send handling
Date: Mon, 28 Dec 2026 15:19:57 -0800
Message-ID: <3ebf1e6ed1155acbc79add14a391251d89c065f7.1798499051.git.bvanassche@acm.org>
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

Remove was_interrupted(), nbd_sched_pending_work(),
nbd_pending_cmd_work(), NBD_CMD_PARTIAL_SEND, the nsock->pending,
nsock->sent and nsock->work members, and the sent parameter of
sock_xmit() and __sock_xmit(). Treat any sock_xmit() failure in
nbd_send_cmd() identically by marking the socket dead and requeuing the
request.

The partial-send handling was introduced for the case where sendmsg()
fails with -ERESTARTSYS or -EINTR because a signal is pending in the task
that called nbd_queue_rq(). Since requests are now transmitted from
nbd_tx_work(), which runs on a kernel worker thread, no signal can be
pending while sending and that code is unreachable. Other send errors,
including a send timeout after part of a request has been sent, already
mark the socket dead and requeue the request, so a truncated request is
never followed by another request on the same socket.

The partial-send handling is also racy. nbd_sched_pending_work() queues
nbd_pending_cmd_work(), which reads nsock->pending without holding
nsock->tx_lock. If sock_shutdown() acquires nsock->tx_lock before that
work item runs, nbd_mark_nsock_dead() clears nsock->pending and the work
item dereferences a NULL pointer. Without this patch series, this can be
triggered by letting the server stop reading from a Unix socket, calling
NBD_CLEAR_SOCK and killing the process that submits I/O:

  block nbd0: shutting down sockets
  BUG: kernel NULL pointer dereference, address: 00000000000000f8
  Workqueue: events nbd_pending_cmd_work
  RIP: 0010:nbd_pending_cmd_work+0x21/0x120
  Call Trace:
   process_one_work+0x19b/0x370
   worker_thread+0x172/0x2e0
   kthread+0xdf/0x110

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/nbd.c | 192 +++-----------------------------------------
 1 file changed, 9 insertions(+), 183 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 936ae1c4b6dc..f6e8f0b485ba 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -58,12 +58,9 @@ static int nbd_total_devices =3D 0;
 struct nbd_sock {
 	struct socket *sock;
 	struct mutex tx_lock;
-	struct request *pending;
-	int sent;
 	bool dead;
 	int fallback_index;
 	int cookie;
-	struct work_struct work;
 	spinlock_t cmd_lock;
 	struct list_head cmd_list __guarded_by(&cmd_lock);
 	struct list_head write_list __guarded_by(&cmd_lock);
@@ -155,9 +152,6 @@ struct nbd_device {
  */
 #define NBD_CMD_INFLIGHT	2
=20
-/* Just part of request header or data payload is sent successfully */
-#define NBD_CMD_PARTIAL_SEND	3
-
 struct nbd_cmd {
 	struct nbd_device *nbd;
 	struct mutex lock;
@@ -349,8 +343,6 @@ static void nbd_mark_nsock_dead(struct nbd_device *nb=
d, struct nbd_sock *nsock,
 		}
 	}
 	WRITE_ONCE(nsock->dead, true);
-	nsock->pending =3D NULL;
-	nsock->sent =3D 0;
 }
=20
 static void nbd_apply_limits(struct queue_limits *lim, u32 flags)
@@ -488,12 +480,6 @@ static enum blk_eh_timer_return nbd_xmit_timeout(str=
uct request *req)
 	if (!mutex_trylock(&cmd->lock))
 		return BLK_EH_RESET_TIMER;
=20
-	/* partial send is handled in nbd_sock's work function */
-	if (test_bit(NBD_CMD_PARTIAL_SEND, &cmd->flags)) {
-		mutex_unlock(&cmd->lock);
-		return BLK_EH_RESET_TIMER;
-	}
-
 	if (!test_bit(NBD_CMD_INFLIGHT, &cmd->flags)) {
 		mutex_unlock(&cmd->lock);
 		return BLK_EH_DONE;
@@ -581,7 +567,7 @@ static enum blk_eh_timer_return nbd_xmit_timeout(stru=
ct request *req)
 }
=20
 static int __sock_xmit(struct nbd_device *nbd, struct socket *sock, int =
send,
-		       struct iov_iter *iter, int msg_flags, int *sent)
+		       struct iov_iter *iter, int msg_flags)
 {
 	int result;
 	struct msghdr msg =3D {} ;
@@ -614,8 +600,6 @@ static int __sock_xmit(struct nbd_device *nbd, struct=
 socket *sock, int send,
 					result =3D -EPIPE; /* short read */
 				break;
 			}
-			if (sent)
-				*sent +=3D result;
 		} while (msg_data_left(&msg));
 	}
=20
@@ -629,53 +613,12 @@ static int __sock_xmit(struct nbd_device *nbd, stru=
ct socket *sock, int send,
  *  negtive value on failure, and never return 0.
  */
 static int sock_xmit(struct nbd_device *nbd, int index, int send,
-		     struct iov_iter *iter, int msg_flags, int *sent)
+		     struct iov_iter *iter, int msg_flags)
 {
 	struct nbd_config *config =3D nbd->config;
 	struct socket *sock =3D config->socks[index]->sock;
=20
-	return __sock_xmit(nbd, sock, send, iter, msg_flags, sent);
-}
-
-/*
- * Different settings for sk->sk_sndtimeo can result in different return=
 values
- * if there is a signal pending when we enter sendmsg, because reasons?
- */
-static inline int was_interrupted(int result)
-{
-	return result =3D=3D -ERESTARTSYS || result =3D=3D -EINTR;
-}
-
-/*
- * We've already sent header or part of data payload, have no choice but
- * to set pending and schedule it in work.
- *
- * The request must not be requeued, otherwise this same request may be
- * re-dispatched with different tag, but our header has been sent out wi=
th
- * old tag, and this way does confuse reply handling.
- *
- * Returns true if nsock->work has been scheduled. Returns false if no
- * config_refs reference could be obtained because the device is being t=
orn
- * down. In that case the caller must mark @nsock dead, since a truncate=
d
- * request has been sent, and fail the request.
- */
-static bool nbd_sched_pending_work(struct nbd_device *nbd,
-				   struct nbd_sock *nsock,
-				   struct nbd_cmd *cmd, int sent)
-{
-	struct request *req =3D blk_mq_rq_from_pdu(cmd);
-
-	/* pending work should be scheduled only once */
-	WARN_ON_ONCE(test_bit(NBD_CMD_PARTIAL_SEND, &cmd->flags));
-
-	if (!refcount_inc_not_zero(&nbd->config_refs))
-		return false;
-
-	nsock->pending =3D req;
-	nsock->sent =3D sent;
-	set_bit(NBD_CMD_PARTIAL_SEND, &cmd->flags);
-	schedule_work(&nsock->work);
-	return true;
+	return __sock_xmit(nbd, sock, send, iter, msg_flags);
 }
=20
 /*
@@ -695,7 +638,6 @@ static blk_status_t nbd_send_cmd(struct nbd_device *n=
bd, struct nbd_cmd *cmd,
 	u64 handle;
 	u32 type;
 	u32 nbd_cmd_flags =3D 0;
-	int sent =3D nsock->sent, skip =3D 0;
=20
 	lockdep_assert_held(&cmd->lock);
 	lockdep_assert_held(&nsock->tx_lock);
@@ -718,23 +660,7 @@ static blk_status_t nbd_send_cmd(struct nbd_device *=
nbd, struct nbd_cmd *cmd,
 	if ((req->cmd_flags & REQ_NOUNMAP) && (type =3D=3D NBD_CMD_WRITE_ZEROES=
))
 		nbd_cmd_flags |=3D NBD_CMD_FLAG_NO_HOLE;
=20
-	/* We did a partial send previously, and we at least sent the whole
-	 * request struct, so just go and send the rest of the pages in the
-	 * request.
-	 */
-	if (sent) {
-		if (sent >=3D sizeof(request)) {
-			skip =3D sent - sizeof(request);
-
-			/* initialize handle for tracing purposes */
-			handle =3D nbd_cmd_handle(cmd);
-
-			goto send_pages;
-		}
-		iov_iter_advance(&from, sent);
-	} else {
-		cmd->cmd_cookie++;
-	}
+	cmd->cmd_cookie++;
 	cmd->index =3D index;
 	cmd->cookie =3D nsock->cookie;
 	cmd->retries =3D 0;
@@ -752,36 +678,13 @@ static blk_status_t nbd_send_cmd(struct nbd_device =
*nbd, struct nbd_cmd *cmd,
 		req, nbdcmd_to_ascii(type),
 		(unsigned long long)blk_rq_pos(req) << 9, blk_rq_bytes(req));
 	result =3D sock_xmit(nbd, index, 1, &from,
-			(type =3D=3D NBD_CMD_WRITE) ? MSG_MORE : 0, &sent);
+			(type =3D=3D NBD_CMD_WRITE) ? MSG_MORE : 0);
 	trace_nbd_header_sent(req, handle);
 	if (result < 0) {
-		if (was_interrupted(result)) {
-			/*
-			 * If we haven't sent anything we can just requeue,
-			 * however if we have sent something we need to make
-			 * sure we only allow this req to be sent until we are
-			 * completely done.
-			 */
-			if (sent) {
-				if (nbd_sched_pending_work(nbd, nsock, cmd,
-							   sent))
-					return BLK_STS_OK;
-				/*
-				 * Don't send anything after a truncated request.
-				 * The device is being torn down, so don't notify
-				 * user space that the link is dead.
-				 */
-				nbd_mark_nsock_dead(nbd, nsock, 0);
-				return BLK_STS_IOERR;
-			}
-			nbd_requeue_cmd(cmd);
-			return BLK_STS_OK;
-		}
 		dev_err_ratelimited(disk_to_dev(nbd->disk),
 			"Send control failed (result %d)\n", result);
 		goto requeue;
 	}
-send_pages:
 	if (type !=3D NBD_CMD_WRITE)
 		goto out;
=20
@@ -798,23 +701,8 @@ static blk_status_t nbd_send_cmd(struct nbd_device *=
nbd, struct nbd_cmd *cmd,
 			dev_dbg(nbd_to_dev(nbd), "request %p: sending %d bytes data\n",
 				req, bvec.bv_len);
 			iov_iter_bvec(&from, ITER_SOURCE, &bvec, 1, bvec.bv_len);
-			if (skip) {
-				if (skip >=3D iov_iter_count(&from)) {
-					skip -=3D iov_iter_count(&from);
-					continue;
-				}
-				iov_iter_advance(&from, skip);
-				skip =3D 0;
-			}
-			result =3D sock_xmit(nbd, index, 1, &from, flags, &sent);
+			result =3D sock_xmit(nbd, index, 1, &from, flags);
 			if (result < 0) {
-				if (was_interrupted(result)) {
-					if (nbd_sched_pending_work(nbd, nsock,
-								   cmd, sent))
-						return BLK_STS_OK;
-					nbd_mark_nsock_dead(nbd, nsock, 0);
-					return BLK_STS_IOERR;
-				}
 				dev_err(disk_to_dev(nbd->disk),
 					"Send data failed (result %d)\n",
 					result);
@@ -833,20 +721,10 @@ static blk_status_t nbd_send_cmd(struct nbd_device =
*nbd, struct nbd_cmd *cmd,
 	}
 out:
 	trace_nbd_payload_sent(req, handle);
-	nsock->pending =3D NULL;
-	nsock->sent =3D 0;
 	__set_bit(NBD_CMD_INFLIGHT, &cmd->flags);
 	return BLK_STS_OK;
=20
 requeue:
-	/*
-	 * Can't requeue in case we are dealing with partial send
-	 *
-	 * We must run from pending work function.
-	 * */
-	if (test_bit(NBD_CMD_PARTIAL_SEND, &cmd->flags))
-		return BLK_STS_OK;
-
 	/* retry on a different socket */
 	dev_err_ratelimited(disk_to_dev(nbd->disk),
 			    "Request send failed, requeueing\n");
@@ -855,44 +733,6 @@ static blk_status_t nbd_send_cmd(struct nbd_device *=
nbd, struct nbd_cmd *cmd,
 	return BLK_STS_OK;
 }
=20
-/* handle partial sending */
-static void nbd_pending_cmd_work(struct work_struct *work)
-{
-	struct nbd_sock *nsock =3D container_of(work, struct nbd_sock, work);
-	struct request *req =3D nsock->pending;
-	struct nbd_cmd *cmd =3D blk_mq_rq_to_pdu(req);
-	struct nbd_device *nbd =3D cmd->nbd;
-	unsigned long deadline =3D READ_ONCE(req->deadline);
-	unsigned int wait_ms =3D 2;
-
-	mutex_lock(&cmd->lock);
-
-	WARN_ON_ONCE(test_bit(NBD_CMD_REQUEUED, &cmd->flags));
-	if (WARN_ON_ONCE(!test_bit(NBD_CMD_PARTIAL_SEND, &cmd->flags)))
-		goto out;
-
-	mutex_lock(&nsock->tx_lock);
-	while (true) {
-		nbd_send_cmd(nbd, cmd, cmd->index);
-		if (!nsock->pending)
-			break;
-
-		/* don't bother timeout handler for partial sending */
-		if (READ_ONCE(jiffies) + msecs_to_jiffies(wait_ms) >=3D deadline) {
-			cmd->status =3D BLK_STS_IOERR;
-			blk_mq_complete_request(req);
-			break;
-		}
-		msleep(wait_ms);
-		wait_ms *=3D 2;
-	}
-	mutex_unlock(&nsock->tx_lock);
-	clear_bit(NBD_CMD_PARTIAL_SEND, &cmd->flags);
-out:
-	mutex_unlock(&cmd->lock);
-	nbd_config_put(nbd);
-}
-
 static int nbd_read_reply(struct nbd_device *nbd, struct socket *sock,
 			  struct nbd_reply *reply)
 {
@@ -902,7 +742,7 @@ static int nbd_read_reply(struct nbd_device *nbd, str=
uct socket *sock,
=20
 	reply->magic =3D 0;
 	iov_iter_kvec(&to, ITER_DEST, &iov, 1, sizeof(*reply));
-	result =3D __sock_xmit(nbd, sock, 0, &to, MSG_WAITALL, NULL);
+	result =3D __sock_xmit(nbd, sock, 0, &to, MSG_WAITALL);
 	if (result < 0) {
 		if (!nbd_disconnected(nbd->config))
 			dev_err(disk_to_dev(nbd->disk),
@@ -991,7 +831,7 @@ static struct nbd_cmd *nbd_handle_reply(struct nbd_de=
vice *nbd, int index,
=20
 		rq_for_each_segment(bvec, req, iter) {
 			iov_iter_bvec(&to, ITER_DEST, &bvec, 1, bvec.bv_len);
-			result =3D sock_xmit(nbd, index, 0, &to, MSG_WAITALL, NULL);
+			result =3D sock_xmit(nbd, index, 0, &to, MSG_WAITALL);
 			if (result < 0) {
 				dev_err(disk_to_dev(nbd->disk), "Receive data failed (result %d)\n",
 					result);
@@ -1201,19 +1041,8 @@ static blk_status_t nbd_handle_cmd(struct nbd_cmd =
*cmd, int index)
 		goto again;
 	}
=20
-	/* Handle the case that we have a pending request that was partially
-	 * transmitted that _has_ to be serviced first.  We need to call requeu=
e
-	 * here so that it gets put _after_ the request that is already on the
-	 * dispatch list.
-	 */
 	blk_mq_start_request(req);
-	if (unlikely(nsock->pending && nsock->pending !=3D req)) {
-		nbd_requeue_cmd(cmd);
-		ret =3D BLK_STS_OK;
-		goto out;
-	}
 	ret =3D nbd_send_cmd(nbd, cmd, index);
-out:
 	mutex_unlock(&nsock->tx_lock);
 	return ret;
 }
@@ -1419,8 +1248,6 @@ static int nbd_add_socket(struct nbd_device *nbd, u=
nsigned long arg,
 	nsock->dead =3D false;
 	mutex_init(&nsock->tx_lock);
 	nsock->sock =3D sock;
-	nsock->pending =3D NULL;
-	nsock->sent =3D 0;
 	nsock->cookie =3D 0;
 	nsock->index =3D config->num_connections;
 	spin_lock_init(&nsock->cmd_lock);
@@ -1428,7 +1255,6 @@ static int nbd_add_socket(struct nbd_device *nbd, u=
nsigned long arg,
 	context_unsafe(INIT_LIST_HEAD(&nsock->cmd_list);
 		       INIT_LIST_HEAD(&nsock->write_list));
 	INIT_WORK(&nsock->tx_work, nbd_tx_work);
-	INIT_WORK(&nsock->work, nbd_pending_cmd_work);
 	socks[config->num_connections++] =3D nsock;
 	atomic_inc(&config->live_connections);
=20
@@ -1538,7 +1364,7 @@ static void send_disconnects(struct nbd_device *nbd=
)
=20
 		iov_iter_kvec(&from, ITER_SOURCE, &iov, 1, sizeof(request));
 		mutex_lock(&nsock->tx_lock);
-		ret =3D sock_xmit(nbd, i, 1, &from, 0, NULL);
+		ret =3D sock_xmit(nbd, i, 1, &from, 0);
 		if (ret < 0)
 			dev_err(disk_to_dev(nbd->disk),
 				"Send disconnect failed %d\n", ret);
