Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318415;
	b=gkvLhuYjpjSt4fRn81BRy7nDapmsVH0hi9por6RHaTqhmNwFkCtOHhCEaB2vTIXiluJz
	 NliUBNSjT5cND9aNpPzKaiZoYA2ZALkXcO7QrBMqoF2BFQRiAkpN1IDoDxaa+3qkTZkiE
	 yr3A+/k4NBeqc9iVGTwR1lsdr7US2HmULGg+YaWnGQHrUL1v2/PF/ySRywAP07WmFdVoL
	 MV4knae07X9yoDJy9fbo6L6Naid/z66KfgZTW0bG2yZIJ4D0UYFOHUesY23oOJ3UWaoaN
	 +dADVpWVK/ZGjCKTuiz3ZVzmQpXqzMmqfQiCAsPDH1OIhi04e346haioIhzimGVGjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=jX62ZnwXhYXzl/nU4LIkvHZBHnUYenogNTUZgMNG0sE=;
	b=c9HmNx8/BntkWsdQ3l3kKckLWk3JA01vhnN2DYylKArNGIN5L0EzUkdH5PSjBlbmTpV3
	 8kgHYWER8tB/ErjeaYvoSMRNo6wQ2lrowVq8Rg6lGQSkiTamRynTigVTdcmrToZkEBVrv
	 lXX/KfctgYkH0eJrmek6jv9wdLYweDw0e0G8t9+VSrRK2w4PfjwiXBS6Ms0YsbeWPEdgZ
	 dphsasNS11/vUAU3cVao0LvqCmWfYjkoBMycM9/WG49OzqKEuiWpCrfXWSSnW3yULOMWU
	 16Vcs7IkQz8CepBJNpgQaVy6HYa/F0W3Alo1/uestzQ3uq9d1skjt9EuKnNyhIRms3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=DhaXqKEb;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD07606A334;
	Tue, 15 Dec 2026 07:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD07606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=DhaXqKEb
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jpSlW3hBPz8Xrrc;
	Tue, 15 Dec 2026 15:06:47 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797318407;
	bh=1dL9blOTsh3FMyYXJ/Qmyf/SV75ZEa2CLIKvrWYK/jM=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=DhaXqKEb+e/eQBgBRBo9gWl+Gbf4YRVUDw1hSHWQuL6qNKGH9ilKLadMt/P853Py/
	 OJTAsJflGuiq124LmB7uQJ8zYQE9cAYLkHV4maSnufVTJSjT1k6ebyhbH8MGWiw3yC
	 NlYHS2KTb/pqMNXkKajRnwEf7SMK2QQzxkEEpyLhjtDhcv6IDzXayb3KqNEPbZ8EEl
	 gRpIm9jzZ7aOQ8SaPnXWmPtQ6wwRhAd7VT9goRVWzOGrMnhCle5zLJ0yMCwErjHetH
	 AASILomrwfq50PO952zF4eLbtFogQoazr8nNL2ytHOKRZZjTVpgsltfFnT551b9Isc
	 MDNP1r71XMVRQ==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BF76aCN045144;
	Tue, 15 Dec 2026 15:06:36 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 15 Dec 2026 15:06:38 +0800 (CST)
X-Zmail-TransId: 2af96b20e6feca8-4c99b
X-Mailer: Zmail v1.0
Message-ID: <20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn>
In-Reply-To: <202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn>
References: 202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn
Date: Tue, 15 Dec 2026 15:06:38 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <tom.leiming@gmail.com>, <axboe@kernel.dk>
Cc: <linux-block@vger.kernel.org>, <shuah@kernel.org>,
        <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDEvMl0gdWJsazogY2FuY2VsIGNvbW1hbmRzIGxlZnQgcGVuZGluZyBkdXJpbmcgcmVjb3Zlcnk=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BF76aCN045144
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Tue, 15 Dec 2026 15:06:47 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B20E707.000/4jpSlW3hBPz8Xrrc

From: Shao Mingyin <shao.mingyin@zte.com.cn>

Commit b79225a8965f ("ublk: cancel commits arriving after the quiesce
scan") handles a COMMIT_AND_FETCH_REQ that arrives after cancellation
scans its tag. Two paths can still leave the server waiting for a
completion and keep the device from reaching QUIESCED.

A NEED_GET_DATA command can requeue its request after mapping fails.
That command remains active, but cancellation prevents dispatch from
handing it another request. Separately, COMMIT can publish the next
FETCH before a scan starts, while a registered buffer keeps the old
request started. The scan then skips the new FETCH because it sees
the old request's started state.

Mark a COMMIT ready for cancellation once its handler is done using the
command. Clear the flag before queuing task work for a new request in
both non-batch dispatch paths. With dispatch quiesced, the scan can
therefore distinguish a reference to the old request from task work
for a new one. Keep the started-request check for other commands.

Run the same cancel check after a COMMIT or a NEED_GET_DATA mapping
failure. Pair the command publication and cancellation checks with
full barriers so the scan and the handler cannot both miss each
other's state. The existing cancel lock still arbitrates completion.
The queue also stays canceling when the quiesce idle wait fails, so a
command that arrives after the failed wait also takes the cancellation
path.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Link: https://lore.kernel.org/r/avkYMF-_bBaIfBly@fedora-laptop
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
This is the driver part of a two-patch follow-up on top of
b79225a8965f, which took patch 3/4 of the original series.

The scenarios were run on 29beb21 (next-20261204) in a 4-vCPU QEMU/TCG
guest.  unpatched is that tree with only b79225a8965f; patched adds
this patch.  Both kernels use the same initramfs, built from the
companion selftest, and no kernel hook is used.

                            unpatched              patched
  delayed COMMIT            write done, QUIESCED   write done, QUIESCED
  late NEED_GET_DATA        3/4 ABORT             4/4 ABORT
  held COMMIT               3/4 ABORT             4/4 ABORT
  stop_restart              8/8 reads             8/8 reads
  stop_live_restart         8/8 reads             8/8 reads

On patched both command scenarios reach QUIESCED and the held COMMIT
write completes.  On unpatched the fourth tag in each returns no ABORT
within the 3 s wait.  The test ran twice per kernel with the same
results.  It covers these three arrival patterns only; concurrent
buffer registration and unregistration, other buffer modes, and
weak-memory architectures were not exercised.

 drivers/block/ublk_drv.c | 49 +++++++++++++++++++++++++++++++---------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index bfeda6dbf928961f577bdb2e436947563fed1f31..2e359414e12886b52c2fef961432a7f5a42790c6 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -185,6 +185,12 @@ struct ublk_batch_io_data {
  */
 #define UBLK_IO_FLAG_AUTO_BUF_REG 	0x10
 
+/*
+ * COMMIT published a command, but its old request may still hold references.
+ * Cleared before task work is queued to this command for a new request.
+ */
+#define UBLK_IO_FLAG_COMMIT_READY	0x20
+
 /* atomic RW with ubq->cancel_lock */
 #define UBLK_IO_FLAG_CANCELED	0x80000000
 
@@ -2104,9 +2110,11 @@ static void ublk_batch_queue_cmd(struct ublk_queue *ubq, struct request *rq, boo
 
 static void ublk_queue_cmd(struct ublk_queue *ubq, struct request *rq)
 {
-	struct io_uring_cmd *cmd = ubq->ios[rq->tag].cmd;
+	struct ublk_io *io = &ubq->ios[rq->tag];
+	struct io_uring_cmd *cmd = io->cmd;
 	struct ublk_uring_cmd_pdu *pdu = ublk_get_uring_cmd_pdu(cmd);
 
+	WRITE_ONCE(io->flags, io->flags & ~UBLK_IO_FLAG_COMMIT_READY);
 	pdu->req = rq;
 	io_uring_cmd_complete_in_task(cmd, ublk_cmd_tw_cb);
 }
@@ -2291,6 +2299,8 @@ static void ublk_queue_rqs(struct rq_list *rqlist)
 			continue;
 		}
 
+		WRITE_ONCE(this_io->flags,
+			   this_io->flags & ~UBLK_IO_FLAG_COMMIT_READY);
 		if (io && !ublk_belong_to_same_batch(io, this_io) &&
 				!rq_list_empty(&submit_list))
 			ublk_queue_cmd_list(io, &submit_list);
@@ -2511,7 +2521,7 @@ static void ublk_set_canceling(struct ublk_device *ub, bool canceling)
 
 	ub->canceling = canceling;
 	for (i = 0; i < ub->dev_info.nr_hw_queues; i++)
-		ublk_get_queue(ub, i)->canceling = canceling;
+		WRITE_ONCE(ublk_get_queue(ub, i)->canceling, canceling);
 }
 
 static bool ublk_check_and_reset_active_ref(struct ublk_device *ub)
@@ -2830,14 +2840,21 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
 	struct ublk_io *io = &ubq->ios[tag];
 	struct ublk_device *ub = ubq->dev;
 	struct request *req;
+	unsigned int flags;
 
-	if (!(io->flags & UBLK_IO_FLAG_ACTIVE))
+	/* Pair with the publication barrier in ublk_ch_uring_cmd_local(). */
+	smp_mb();
+	flags = READ_ONCE(io->flags);
+	if (!(flags & UBLK_IO_FLAG_ACTIVE))
 		return;
-
 	/*
-	 * Don't try to cancel this command if the request is started for
-	 * avoiding race between io_uring_cmd_done() and
-	 * io_uring_cmd_complete_in_task().
+	 * A committed request can retain buffer references while its next
+	 * command is waiting. That request has no task work using this cmd.
+	 * Dispatch clears COMMIT_READY before queuing new task work; setting
+	 * canceling with dispatch quiesced makes that clear visible here.
+	 *
+	 * Otherwise, keep the started-request guard to avoid racing
+	 * io_uring_cmd_done() against io_uring_cmd_complete_in_task().
 	 *
 	 * Either the started request will be aborted via __ublk_abort_rq(),
 	 * then this uring_cmd is canceled next time, or it will be done in
@@ -2845,7 +2862,8 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
 	 * that ublk_dispatch_req() is always called
 	 */
 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (req && blk_mq_request_started(req) && req->tag == tag)
+	if (!(flags & UBLK_IO_FLAG_COMMIT_READY) && req &&
+	    blk_mq_request_started(req) && req->tag == tag)
 		return;
 
 	ublk_complete_cancelled_cmd(ubq, io, issue_flags);
@@ -3573,6 +3591,8 @@ static int ublk_ch_uring_cmd_local(struct io_uring_cmd *cmd,
 		ublk_apply_io_buf(ub, io, cmd, addr, &auto_buf, &buf_idx);
 		if (buf_idx != UBLK_INVALID_BUF_IDX)
 			io_buffer_unregister(cmd, buf_idx, issue_flags);
+		/* No further access to cmd: cancellation may now complete it. */
+		WRITE_ONCE(io->flags, io->flags | UBLK_IO_FLAG_COMMIT_READY);
 		compl = ublk_need_complete_req(ub, io);
 
 		if (req_op(req) == REQ_OP_ZONE_APPEND)
@@ -3580,9 +3600,6 @@ static int ublk_ch_uring_cmd_local(struct io_uring_cmd *cmd,
 		if (compl)
 			__ublk_complete_rq(req, io, ublk_dev_need_map_io(ub), NULL);
 
-		/* Quiesce may have scanned this slot before this command arrived. */
-		if (unlikely(READ_ONCE(ubq->canceling)))
-			ublk_complete_cancelled_cmd(ubq, io, issue_flags);
 		break;
 	}
 	case UBLK_IO_NEED_GET_DATA:
@@ -3603,6 +3620,16 @@ static int ublk_ch_uring_cmd_local(struct io_uring_cmd *cmd,
 	default:
 		goto out;
 	}
+	/*
+	 * Publish ACTIVE before testing canceling, paired with ublk_cancel_cmd().
+	 * This also covers NEED_GET_DATA falling back to requeue. queue_rq sees
+	 * canceling after the queue is unquiesced and aborts requeued I/O.
+	 * Keep the started-request check here: a request may have been queued
+	 * to this command before cancellation began.
+	 */
+	smp_mb();
+	if (unlikely(READ_ONCE(ubq->canceling)))
+		ublk_cancel_cmd(ubq, tag, issue_flags);
 	return -EIOCBQUEUED;
 
  out_done:

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.43.0
