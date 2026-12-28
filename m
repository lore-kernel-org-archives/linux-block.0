Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500027;
	b=SvWut7M4hAa/+nEgK8zfo0wgpXyhwoob+E1CxN55BhQNR9kLMf/U3Zk6SoCeRdXNj0ae
	 M4TXjEfdK7kkruEVHM2E6RK48a8CeZbVLoBbsjnfDHwwI6qkYxMgcxRJhAiZSWJPlCco1
	 86AN35l4dfpuyGieuUady5HLVMpSjCctlh5ik75sNahfdWVn1X5FUuBJjRFuOuTqK2RPY
	 g1UoTDB92BP51HKHoJKViTcMIQJWtvuB8RBztSE2IRz/8L5YGozVOFjtjNCgRwv+uwD0S
	 zA9mwYv8PZ5nFIjIA3aX0pSWcptv5oYebLDnKOXTdgpa1DcpI6xRyRRiLZu74IoBKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=3dQaRD1qPJIr3aN04SMUF0bSRfmb8MdGCokJKYUJG8M=;
	b=q+Evk+Xvv12SpbnIWynN6POSz8onV3/giYJGM9IU6wJsrdGrvRiM2k++Hjf6HLiljyQE
	 m6VYhEqQ8leYlavMuPGk8t3kM2Wcac59OGwJawA6gyE41x6alZtjBLuplMSD/79uNCbI/
	 GhX/ONB7XALSDxLJulryXiSUpT/nHSa8xOeQ731PUbQiwFQ7cFm1AEFxdSjNNMgkjlafq
	 E3nxrZ1IKOlk0KJTe9lE8C7SP6zqTh0mqCLkN7RPFkaXt7ajX1oAAVkCKsoAWUQc+j2zt
	 qVxIacFGgTa0r9TT7za/IuYYR3mDobiPENO+LE7SUPuoM9waixbkAZavb7OwbKBHO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OuCz1zhR;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED73606A686
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED73606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OuCz1zhR
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jysky4mgfz1XM6JG;
	Mon, 28 Dec 2026 23:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1798500018; x=1801092019; bh=3dQaR
	D1qPJIr3aN04SMUF0bSRfmb8MdGCokJKYUJG8M=; b=OuCz1zhR8hPoF+9LUNI6X
	8dV9pcqHtQQynWd7W+xvnyHC4EeQHslitgok+9aRs1yv8+wXoTqgi8Ti2dIvlaCR
	EqC6HQ8Swn29gBWZp+hQPNCTGWumHo9gPTzl8HQBmgR7auxnrpNTqzjAHfzayWNA
	GmRKz45ymeYJpIagylwQ/7iIkqjvFnJcEI0IJY4dPwuZQwq5qrfvAcDBCJx+Mqz8
	eREYEUAo3Jk+HTCcpulemQemKwjma2BZclQyTHdxF/CDwwOyQpFQqxPuPCywKF9w
	Q2x7NfcJNIN6qHTpoejEu88Gee0N7d/fpNzhKyn4mAxLCH9iX7zScQiNRFseMM8x
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 7hKouHlS2Bn9; Mon, 28 Dec 2026 23:20:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskj0jDLz1XM0p8;
	Mon, 28 Dec 2026 23:20:13 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 9/9] nbd: Pass MSG_MORE while more requests are queued
Date: Mon, 28 Dec 2026 15:19:58 -0800
Message-ID: <0796c89b8fd1a169355a691ef4f684350bcaaa39.1798499051.git.bvanassche@acm.org>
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

Sending each request without MSG_MORE on its final buffer prevents TCP
from coalescing consecutive queued requests into fewer segments.

Pass MSG_MORE on the final sock_xmit() of a request when more requests
remain queued and the worker does not need to reschedule. Check only
cmd_list for header-only requests so reads are flushed immediately when
only writes remain on write_list, and check both cmd_list and write_list
after write payloads. Track whether the socket has an uncorked MSG_MORE
send in nsock->corked and uncork if a subsequent request fails validation
before calling sock_xmit() or if nbd_tx_work() is about to yield the CPU.
Annotate nbd_mark_nsock_dead() with __must_hold(&nsock->tx_lock) since it
clears nsock->corked.

Uncork by calling the splice_eof() socket operation instead of
tcp_sock_set_cork(). With kTLS, MSG_MORE keeps the TLS record open and
tcp_sock_set_cork() does not close that record. Hence, a request could
remain unsent if the next request fails validation. Additionally,
tcp_sock_set_cork() would clear TCP_CORK if user space has set it.

Suggested-by: Josef Bacik <josef@bacik.io>
Link: https://lore.kernel.org/linux-block/1797494506.0dfd8ce16162@bacik.i=
o/
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/nbd.c | 73 ++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 66 insertions(+), 7 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index f6e8f0b485ba..3efee1142b93 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -59,6 +59,7 @@ struct nbd_sock {
 	struct socket *sock;
 	struct mutex tx_lock;
 	bool dead;
+	bool corked;
 	int fallback_index;
 	int cookie;
 	spinlock_t cmd_lock;
@@ -319,6 +320,7 @@ static int nbd_disconnected(struct nbd_config *config=
)
=20
 static void nbd_mark_nsock_dead(struct nbd_device *nbd, struct nbd_sock =
*nsock,
 				int notify)
+	__must_hold(&nsock->tx_lock)
 {
 	if (!nsock->dead && notify && !nbd_disconnected(nbd->config)) {
 		struct link_dead_args *args;
@@ -343,6 +345,7 @@ static void nbd_mark_nsock_dead(struct nbd_device *nb=
d, struct nbd_sock *nsock,
 		}
 	}
 	WRITE_ONCE(nsock->dead, true);
+	WRITE_ONCE(nsock->corked, false);
 }
=20
 static void nbd_apply_limits(struct queue_limits *lim, u32 flags)
@@ -616,9 +619,52 @@ static int sock_xmit(struct nbd_device *nbd, int ind=
ex, int send,
 		     struct iov_iter *iter, int msg_flags)
 {
 	struct nbd_config *config =3D nbd->config;
-	struct socket *sock =3D config->socks[index]->sock;
+	struct nbd_sock *nsock =3D config->socks[index];
+	int result;
=20
-	return __sock_xmit(nbd, sock, send, iter, msg_flags);
+	result =3D __sock_xmit(nbd, nsock->sock, send, iter, msg_flags);
+	if (send && result > 0)
+		WRITE_ONCE(nsock->corked, !!(msg_flags & MSG_MORE));
+	return result;
+}
+
+static bool nbd_nsock_has_more(struct nbd_sock *nsock, bool include_writ=
es)
+{
+	bool more;
+
+	spin_lock(&nsock->cmd_lock);
+	more =3D !list_empty(&nsock->cmd_list) ||
+	       (include_writes && !list_empty(&nsock->write_list));
+	spin_unlock(&nsock->cmd_lock);
+
+	return more;
+}
+
+static int nbd_more_msg_flags(struct nbd_sock *nsock, bool include_write=
s)
+{
+	return !need_resched() && nbd_nsock_has_more(nsock, include_writes) ?
+		MSG_MORE : 0;
+}
+
+/* Transmit the data that was held back because of MSG_MORE. */
+static void nbd_uncork_sock(struct nbd_sock *nsock)
+{
+	const struct proto_ops *ops;
+
+	lockdep_assert_held(&nsock->tx_lock);
+
+	if (!nsock->corked)
+		return;
+
+	/*
+	 * Unlike tcp_sock_set_cork(), this also closes an open kTLS record and
+	 * preserves TCP_CORK if user space has set it. AF_UNIX sockets ignore
+	 * MSG_MORE and do not implement splice_eof().
+	 */
+	ops =3D READ_ONCE(nsock->sock->ops);
+	if (ops->splice_eof)
+		ops->splice_eof(nsock->sock);
+	WRITE_ONCE(nsock->corked, false);
 }
=20
 /*
@@ -646,13 +692,13 @@ static blk_status_t nbd_send_cmd(struct nbd_device =
*nbd, struct nbd_cmd *cmd,
=20
 	type =3D req_to_nbd_cmd_type(req);
 	if (type =3D=3D U32_MAX)
-		return BLK_STS_IOERR;
+		goto err_uncork;
=20
 	if (rq_data_dir(req) =3D=3D WRITE &&
 	    (config->flags & NBD_FLAG_READ_ONLY)) {
 		dev_err_ratelimited(disk_to_dev(nbd->disk),
 				    "Write on read-only\n");
-		return BLK_STS_IOERR;
+		goto err_uncork;
 	}
=20
 	if (req->cmd_flags & REQ_FUA)
@@ -678,14 +724,15 @@ static blk_status_t nbd_send_cmd(struct nbd_device =
*nbd, struct nbd_cmd *cmd,
 		req, nbdcmd_to_ascii(type),
 		(unsigned long long)blk_rq_pos(req) << 9, blk_rq_bytes(req));
 	result =3D sock_xmit(nbd, index, 1, &from,
-			(type =3D=3D NBD_CMD_WRITE) ? MSG_MORE : 0);
+			   (type =3D=3D NBD_CMD_WRITE && blk_rq_bytes(req)) ?
+			   MSG_MORE : nbd_more_msg_flags(nsock, false));
 	trace_nbd_header_sent(req, handle);
 	if (result < 0) {
 		dev_err_ratelimited(disk_to_dev(nbd->disk),
 			"Send control failed (result %d)\n", result);
 		goto requeue;
 	}
-	if (type !=3D NBD_CMD_WRITE)
+	if (type !=3D NBD_CMD_WRITE || !blk_rq_bytes(req))
 		goto out;
=20
 	bio =3D req->bio;
@@ -696,7 +743,8 @@ static blk_status_t nbd_send_cmd(struct nbd_device *n=
bd, struct nbd_cmd *cmd,
=20
 		bio_for_each_segment(bvec, bio, iter) {
 			bool is_last =3D !next && bio_iter_last(bvec, iter);
-			int flags =3D is_last ? 0 : MSG_MORE;
+			int flags =3D is_last ?
+				nbd_more_msg_flags(nsock, true) : MSG_MORE;
=20
 			dev_dbg(nbd_to_dev(nbd), "request %p: sending %d bytes data\n",
 				req, bvec.bv_len);
@@ -731,6 +779,10 @@ static blk_status_t nbd_send_cmd(struct nbd_device *=
nbd, struct nbd_cmd *cmd,
 	nbd_mark_nsock_dead(nbd, nsock, 1);
 	nbd_requeue_cmd(cmd);
 	return BLK_STS_OK;
+
+err_uncork:
+	nbd_uncork_sock(nsock);
+	return BLK_STS_IOERR;
 }
=20
 static int nbd_read_reply(struct nbd_device *nbd, struct socket *sock,
@@ -1109,6 +1161,12 @@ static void nbd_tx_work(struct work_struct *work)
 			blk_mq_complete_request(req);
=20
 		stop =3D need_resched() || ktime_get_ns() >=3D deadline;
+		if (stop && READ_ONCE(nsock->corked)) {
+			mutex_lock(&nsock->tx_lock);
+			nbd_uncork_sock(nsock);
+			mutex_unlock(&nsock->tx_lock);
+		}
+
 		spin_lock(&nsock->cmd_lock);
 		if (stop) {
 			/* Let other tasks and work items run on this CPU. */
@@ -1308,6 +1366,7 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_de=
vice *nbd, unsigned long arg)
 		nsock->fallback_index =3D -1;
 		nsock->sock =3D sock;
 		WRITE_ONCE(nsock->dead, false);
+		WRITE_ONCE(nsock->corked, false);
 		INIT_WORK(&args->work, recv_work);
 		args->index =3D i;
 		args->nbd =3D nbd;
