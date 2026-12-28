Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500034;
	b=SekPvk6hmADTRXu0abgjsuSdCzF58fo/gEPb6Ma6SLZBC3QEn0NtRU4N8JKFRDRHJYFP
	 C4VoS+yN5TE14ETAl2lWhg0feRCZdfozb+ChsGJq/X+xIM/pv++CJaLbjjMvgroAw91FK
	 v9MRxtd9fhacoB2tryVYNOZwfX8ZvfAbePPpVH7jStjftcQYPyri5+a4Fk8qozNroGsij
	 kcYvRLNVp/2/OWtFqcbJ7ggy3lwQ3IfHo1XonMzi8DBu+1D8ZBHA90ZcL/SxkAjl54CZr
	 18TJvckj2njpW9iCRt8MtgQyolbT09EG4wf2DJtrj0/VFCFP+JvN39+zWwYqPMDkqbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bUOTgTZM2GxHcjNcLHzQ+fHXYkYhrU6ajaT9KDicfGg=;
	b=AZVazjUZ92+HKAAHo99+oc06bvV8OmSGlUD/J8LuuXmkIpOviXfuyjAhyRXA0gSOF3E7
	 nS3KfrYb3fnIjPV2let+OBlHwDqKdAYKlGG72hVyO01Wgh39fuHYveHMs/8aE02mBgLRq
	 6KoIb1afKhGIiuW0Y4M0vDhidjXrMoY2rBINjTo3pvfYQkcqnPGVduBVpIS0R0uELOorW
	 KY6hEzEAehh3YxoT70rRua1sHw5EzQtDqt5DJ9IbGKfB/zjXC0opJgW4PZjebVjQ6AlYm
	 6GGs7cvHuP/7Bf/5uGqi4WrqwFtI/0UzHXz60yMQtTilTUrxjBC2y3RDjYV7zoF4o1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=XOBEDXrt;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CEB606A330
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CEB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=XOBEDXrt
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jysl51gqrz1XM0nn;
	Mon, 28 Dec 2026 23:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1798500016; x=1801092017; bh=bUOTg
	TZM2GxHcjNcLHzQ+fHXYkYhrU6ajaT9KDicfGg=; b=XOBEDXrtszMyZjb4nKg1Q
	LTNyWaCpPKaq8/PFc93bkM/Zr2WX7U24Zol6VDS11WiWvy6O/21HuRLvGdeGX7d5
	EIEJLfsEBro9+ILRSNlmThfNiaq7ekPTNZqNdpmRm7RASL+1+NV0AlFzBtmaH99k
	EKRV5fJcqCAoPt/yY5pPmUG1WiyQv+y9Ux76ktBLOamZM0TCLJgkl8+Becx1tYDd
	n4A5pbbqgK90dl0DOg/lUndqzVSWBbKpiktFVQNLOmnTlCPoOlvdk6OZxRwiCjnp
	f2HhWwmOg5yBeqQF4HStZLSLq19bHYs2Qj4OyEm/Z8ccB+7/JG+HCXrao0yCGf8B
	g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id hxnwKGkF8ugk; Mon, 28 Dec 2026 23:20:16 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskg6FB3z1XM0nj;
	Mon, 28 Dec 2026 23:20:11 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	syzbot+a761911cb2560f3ca2f7@syzkaller.appspotmail.com,
	syzbot+d7d72f3d467710442af0@syzkaller.appspotmail.com,
	syzbot+e0faf21748da6475085c@syzkaller.appspotmail.com,
	syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
Subject: [PATCH v2 6/9] nbd: Defer request transmission to a workqueue
Date: Mon, 28 Dec 2026 15:19:55 -0800
Message-ID: <867f67d5130fee087b828174eadf60c38c1335f4.1798499051.git.bvanassche@acm.org>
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

Transmit requests from a per-device per-CPU workqueue using per-socket
command lists and a work item instead of transmitting directly from
nbd_queue_rq(), similar to the loop driver.

Transmitting over a socket directly from nbd_queue_rq() acquires
cmd->lock, nsock->tx_lock, and sk_lock while blk-mq holds
q->q_usage_counter, q->elevator_lock, and set->srcu. Because NBD sockets
are created and owned by user space, other operations on those sockets
or sockets sharing the same lockdep class acquire sk_lock before memory
reclaim (fs_reclaim), mm->mmap_lock, or other subsystem locks, causing
circular lockdep dependency reports.

Break this dependency chain by queueing commands onto per-socket lists
protected by a spinlock in nbd_queue_rq() and performing socket
transmission from a workqueue under memalloc_noio_save(). Queue
REQ_OP_WRITE requests onto nsock->write_list and non-write requests
(reads, flushes, trims, and write-zeroes, which only transmit a header)
onto nsock->cmd_list, and drain cmd_list before dequeuing from
write_list in nbd_tx_work() so reads do not wait behind queued write
payloads. Send at most NBD_TX_CMD_BATCH requests from cmd_list while a
write is waiting to prevent that a continuous stream of reads starves
writes.

Requeue nbd_tx_work() after NBD_TX_BUDGET_NS or if need_resched() returns
true instead of letting it run for as long as requests are queued.
Otherwise it can monopolize a CPU and the workqueue core complains that
nbd_tx_work() hogged the CPU. Calling cond_resched() is not necessary
since the workqueue core does that after each work item. Since
flush_workqueue() does not wait for work that requeues itself, call
drain_workqueue() from nbd_clear_que().

Drop BLK_MQ_F_BLOCKING from the tag set flags because nbd_queue_rq() no
longer sleeps. Without that flag, blk_mq_quiesce_queue() would wait for
a normal RCU grace period instead of an SRCU grace period of the tag
set, slowing down repeated NBD_CLEAR_SOCK calls (e.g. blktests nbd/003).
Keep nbd_clear_que() fast by calling blk_mq_quiesce_queue_nowait() and
synchronize_rcu_expedited(), which matches the rcu_read_lock() section
used by non-blocking blk-mq dispatch.

Allocate the send workqueue with WQ_MEM_RECLAIM | WQ_HIGHPRI | WQ_PERCPU
rather than WQ_UNBOUND so QD=3D1 I/O runs on the submitting CPU with a
warm cache without waking an idle CPU. Each nsock->tx_work still runs
on at most one CPU at a time. WQ_MEM_RECLAIM is required because the
send workqueue is in the writeback path, e.g. for swap over NBD, and
because nbd_clear_que() drains it from recv_work() and from the block
layer timeout handler, both of which may run on WQ_MEM_RECLAIM
workqueues. Do not use WQ_FREEZABLE since request transmission was not
frozen during system suspend before this change.

Since request transmission now happens from a kernel worker thread, no
signal can be pending while sending and the partial-send handling in
nbd_send_cmd() is only kept for robustness. Destroy the send workqueue
before freeing the tag set in nbd_dev_remove().

Fixes: ffa1e7ada456 ("block: Make request_queue lockdep splats show up ea=
rlier")
Reported-by: syzbot+a761911cb2560f3ca2f7@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/lkml/6aec646f.aca85a03.3b899.0000.GAE@goo=
gle.com/
Reported-by: syzbot+d7d72f3d467710442af0@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/lkml/6aec66fc.059f5055.2712e4.0001.GAE@go=
ogle.com/
Reported-by: syzbot+e0faf21748da6475085c@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/lkml/6aec699e.73adde43.12e2c1.0001.GAE@go=
ogle.com/
Reported-by: syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D95c9d8eea222a3da64f8
Suggested-by: Josef Bacik <josef@bacik.io>
Link: https://lore.kernel.org/linux-block/1797494506.0dfd8ce16162@bacik.i=
o/
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/nbd.c | 168 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 139 insertions(+), 29 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 9b11a4317f6f..1cae1751099c 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -27,6 +27,7 @@
 #include <linux/file.h>
 #include <linux/ioctl.h>
 #include <linux/mutex.h>
+#include <linux/rcupdate.h>
 #include <linux/compiler.h>
 #include <linux/completion.h>
 #include <linux/err.h>
@@ -63,6 +64,16 @@ struct nbd_sock {
 	int fallback_index;
 	int cookie;
 	struct work_struct work;
+	spinlock_t cmd_lock;
+	struct list_head cmd_list __guarded_by(&cmd_lock);
+	struct list_head write_list __guarded_by(&cmd_lock);
+	/*
+	 * Number of cmd_list requests sent while a write was waiting. Only use=
d
+	 * by nbd_tx_work().
+	 */
+	unsigned int cmd_batch;
+	struct work_struct tx_work;
+	int index;
 };
=20
 struct recv_thread_args {
@@ -124,6 +135,7 @@ struct nbd_device {
 	struct mutex config_lock;
 	struct gendisk *disk;
 	struct workqueue_struct *recv_workq;
+	struct workqueue_struct *send_workq;
 	struct work_struct remove_work;
=20
 	struct list_head list;
@@ -137,7 +149,7 @@ struct nbd_device {
=20
 #define NBD_CMD_REQUEUED	1
 /*
- * This flag will be set if nbd_queue_rq() succeed, and will be checked =
and
+ * This flag will be set if nbd_send_cmd() succeeded, and will be checke=
d and
  * cleared in completion. Both setting and clearing of the flag are prot=
ected
  * by cmd->lock.
  */
@@ -149,6 +161,7 @@ struct nbd_device {
 struct nbd_cmd {
 	struct nbd_device *nbd;
 	struct mutex lock;
+	struct list_head list_entry;
 	int index;
 	int cookie;
 	int retries;
@@ -165,6 +178,11 @@ static struct dentry *nbd_dbg_dir;
=20
 #define NBD_DEF_BLKSIZE_BITS 10
=20
+/* Maximum number of cmd_list requests to send while a write is waiting.=
 */
+#define NBD_TX_CMD_BATCH 16
+/* Time after which nbd_tx_work() requeues itself. */
+#define NBD_TX_BUDGET_NS (5 * NSEC_PER_MSEC)
+
 static unsigned int nbds_max =3D 16;
 static int max_part =3D 16;
 static int pre_defined_connections =3D 1;
@@ -268,6 +286,7 @@ static void nbd_dev_remove(struct nbd_device *nbd)
 	struct gendisk *disk =3D nbd->disk;
=20
 	del_gendisk(disk);
+	destroy_workqueue(nbd->send_workq);
 	blk_mq_free_tag_set(&nbd->tag_set);
=20
 	/*
@@ -1081,7 +1100,16 @@ static bool nbd_clear_req(struct request *req, voi=
d *data)
=20
 static void nbd_clear_que(struct nbd_device *nbd)
 {
-	blk_mq_quiesce_queue(nbd->disk->queue);
+	/*
+	 * Without BLK_MQ_F_BLOCKING, blk_mq_quiesce_queue() waits for a normal
+	 * RCU grace period, which slows down repeated NBD_CLEAR_SOCK calls.
+	 * Dispatch runs under rcu_read_lock(), so an expedited RCU grace perio=
d
+	 * suffices.
+	 */
+	blk_mq_quiesce_queue_nowait(nbd->disk->queue);
+	synchronize_rcu_expedited();
+	/* nbd_tx_work() may requeue itself, so flushing is not sufficient. */
+	drain_workqueue(nbd->send_workq);
 	blk_mq_tagset_busy_iter(&nbd->tag_set, nbd_clear_req, NULL);
 	blk_mq_unquiesce_queue(nbd->disk->queue);
 	dev_dbg(disk_to_dev(nbd->disk), "queue cleared\n");
@@ -1167,6 +1195,7 @@ static blk_status_t nbd_handle_cmd(struct nbd_cmd *=
cmd, int index)
 			 * and instead just error out.
 			 */
 			sock_shutdown(nbd);
+			blk_mq_start_request(req);
 			return BLK_STS_IOERR;
 		}
 		goto again;
@@ -1189,20 +1218,96 @@ static blk_status_t nbd_handle_cmd(struct nbd_cmd=
 *cmd, int index)
 	return ret;
 }
=20
+static void nbd_tx_work(struct work_struct *work)
+{
+	struct nbd_sock *nsock =3D container_of(work, struct nbd_sock, tx_work)=
;
+	const u64 deadline =3D ktime_get_ns() + NBD_TX_BUDGET_NS;
+	struct nbd_cmd *cmd;
+	unsigned int memflags;
+
+	/* See nbd_queue_rq() for why nsock and nbd->config remain valid. */
+	memflags =3D memalloc_noio_save();
+
+	spin_lock(&nsock->cmd_lock);
+	for (;;) {
+		struct list_head *list;
+		struct nbd_device *nbd;
+		struct request *req;
+		blk_status_t ret;
+		bool stop;
+
+		/*
+		 * Prefer cmd_list such that reads do not wait behind queued
+		 * writes, but do not starve writes.
+		 */
+		if (list_empty(&nsock->write_list))
+			nsock->cmd_batch =3D 0;
+		if (!list_empty(&nsock->cmd_list) &&
+		    nsock->cmd_batch < NBD_TX_CMD_BATCH) {
+			nsock->cmd_batch++;
+			list =3D &nsock->cmd_list;
+		} else if (!list_empty(&nsock->write_list)) {
+			nsock->cmd_batch =3D 0;
+			list =3D &nsock->write_list;
+		} else {
+			break;
+		}
+
+		cmd =3D list_first_entry(list, struct nbd_cmd, list_entry);
+		list_del_init(&cmd->list_entry);
+		spin_unlock(&nsock->cmd_lock);
+
+		nbd =3D cmd->nbd;
+		req =3D blk_mq_rq_from_pdu(cmd);
+		/*
+		 * Since we look at the bio's to send the request over the
+		 * network we need to make sure the completion work doesn't
+		 * mark this request done before we are done doing our send.
+		 * This keeps us from dereferencing freed data if we have
+		 * particularly fast completions (ie we get the completion
+		 * before we exit sock_xmit on the last bvec) or in the case
+		 * that the server is misbehaving (or there was an error)
+		 * before we're done sending everything over the wire.
+		 */
+		mutex_lock(&cmd->lock);
+		clear_bit(NBD_CMD_REQUEUED, &cmd->flags);
+		ret =3D nbd_handle_cmd(cmd, nsock->index);
+		if (ret !=3D BLK_STS_OK)
+			cmd->status =3D ret;
+		mutex_unlock(&cmd->lock);
+
+		if (ret !=3D BLK_STS_OK)
+			blk_mq_complete_request(req);
+
+		stop =3D need_resched() || ktime_get_ns() >=3D deadline;
+		spin_lock(&nsock->cmd_lock);
+		if (stop) {
+			/* Let other tasks and work items run on this CPU. */
+			queue_work(nbd->send_workq, &nsock->tx_work);
+			break;
+		}
+	}
+	spin_unlock(&nsock->cmd_lock);
+
+	memalloc_noio_restore(memflags);
+}
+
 static blk_status_t nbd_queue_rq(struct blk_mq_hw_ctx *hctx,
 			const struct blk_mq_queue_data *bd)
 {
-	struct nbd_cmd *cmd =3D blk_mq_rq_to_pdu(bd->rq);
+	struct request *req =3D bd->rq;
+	struct nbd_cmd *cmd =3D blk_mq_rq_to_pdu(req);
 	struct nbd_device *nbd =3D cmd->nbd;
 	struct nbd_config *config;
+	struct nbd_sock *nsock;
 	unsigned int index =3D hctx->queue_num;
-	blk_status_t ret;
=20
 	/*
-	 * No config_refs reference is held here. nbd_config_put() does not
-	 * free nbd->config and config->socks while this function is running
-	 * because it calls nbd_clear_que(), which quiesces the request queue,
-	 * before freeing them.
+	 * No config_refs reference is held here or in nbd_tx_work().
+	 * nbd_config_put() does not free nbd->config and config->socks while
+	 * these functions are running because it calls nbd_clear_que(), which
+	 * quiesces the request queue and drains nbd->send_workq, before
+	 * freeing them.
 	 */
 	if (!refcount_read(&nbd->config_refs)) {
 		dev_err_ratelimited(disk_to_dev(nbd->disk),
@@ -1219,27 +1324,15 @@ static blk_status_t nbd_queue_rq(struct blk_mq_hw=
_ctx *hctx,
 		return BLK_STS_IOERR;
 	}
=20
-	/*
-	 * Since we look at the bio's to send the request over the network we
-	 * need to make sure the completion work doesn't mark this request done
-	 * before we are done doing our send.  This keeps us from dereferencing
-	 * freed data if we have particularly fast completions (ie we get the
-	 * completion before we exit sock_xmit on the last bvec) or in the case
-	 * that the server is misbehaving (or there was an error) before we're
-	 * done sending everything over the wire.
-	 */
-	mutex_lock(&cmd->lock);
-	clear_bit(NBD_CMD_REQUEUED, &cmd->flags);
-
-	/* We can be called directly from the user space process, which means w=
e
-	 * could possibly have signals pending so our sendmsg will fail.  In
-	 * this case we need to return that we are busy, otherwise error out as
-	 * appropriate.
-	 */
-	ret =3D nbd_handle_cmd(cmd, index);
-	mutex_unlock(&cmd->lock);
+	nsock =3D config->socks[index];
+	spin_lock(&nsock->cmd_lock);
+	list_add_tail(&cmd->list_entry,
+		      req_op(req) =3D=3D REQ_OP_WRITE ? &nsock->write_list :
+						    &nsock->cmd_list);
+	queue_work(nbd->send_workq, &nsock->tx_work);
+	spin_unlock(&nsock->cmd_lock);
=20
-	return ret;
+	return BLK_STS_OK;
 }
=20
 static struct socket *nbd_get_socket(struct nbd_device *nbd, unsigned lo=
ng fd,
@@ -1366,6 +1459,12 @@ static int nbd_add_socket(struct nbd_device *nbd, =
unsigned long arg,
 	nsock->pending =3D NULL;
 	nsock->sent =3D 0;
 	nsock->cookie =3D 0;
+	nsock->index =3D config->num_connections;
+	spin_lock_init(&nsock->cmd_lock);
+	/* nsock is not yet published. */
+	context_unsafe(INIT_LIST_HEAD(&nsock->cmd_list);
+		       INIT_LIST_HEAD(&nsock->write_list));
+	INIT_WORK(&nsock->tx_work, nbd_tx_work);
 	INIT_WORK(&nsock->work, nbd_pending_cmd_work);
 	socks[config->num_connections++] =3D nsock;
 	atomic_inc(&config->live_connections);
@@ -1989,6 +2088,7 @@ static int nbd_init_request(struct blk_mq_tag_set *=
set, struct request *rq,
 	struct nbd_cmd *cmd =3D blk_mq_rq_to_pdu(rq);
 	cmd->nbd =3D set->driver_data;
 	cmd->flags =3D 0;
+	INIT_LIST_HEAD(&cmd->list_entry);
 	mutex_init(&cmd->lock);
 	return 0;
 }
@@ -2022,7 +2122,6 @@ static struct nbd_device *nbd_dev_add(int index, un=
signed int refs,
 	nbd->tag_set.queue_depth =3D 128;
 	nbd->tag_set.numa_node =3D NUMA_NO_NODE;
 	nbd->tag_set.cmd_size =3D sizeof(struct nbd_cmd);
-	nbd->tag_set.flags =3D BLK_MQ_F_BLOCKING;
 	nbd->tag_set.driver_data =3D nbd;
 	INIT_WORK(&nbd->remove_work, nbd_dev_remove_work);
 	nbd->backend =3D NULL;
@@ -2064,6 +2163,15 @@ static struct nbd_device *nbd_dev_add(int index, u=
nsigned int refs,
 		goto out_err_disk;
 	}
=20
+	nbd->send_workq =3D alloc_workqueue("nbd%d-send",
+					  WQ_MEM_RECLAIM | WQ_HIGHPRI |
+					  WQ_PERCPU, 0, nbd->index);
+	if (!nbd->send_workq) {
+		dev_err(disk_to_dev(nbd->disk), "Could not allocate knbd send work que=
ue.\n");
+		err =3D -ENOMEM;
+		goto out_free_recv_work;
+	}
+
 	mutex_init(&nbd->config_lock);
 	refcount_set(&nbd->config_refs, 0);
 	/*
@@ -2090,6 +2198,8 @@ static struct nbd_device *nbd_dev_add(int index, un=
signed int refs,
 	return nbd;
=20
 out_free_work:
+	destroy_workqueue(nbd->send_workq);
+out_free_recv_work:
 	destroy_workqueue(nbd->recv_workq);
 out_err_disk:
 	put_disk(disk);
