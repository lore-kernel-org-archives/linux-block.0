Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035958;
	b=EalLd5cJayldnwJJZoFcd6H/2Z8iqPvGwc8WN5ZgFwgrWNbOM/cEufvPAlHGNjkumFxU
	 LKWjIQRGdWut/mUPsnvdylb0UG93dGVnom5Eyc9PWk5YIR4XDQpSffNZeTwelS8SeM6U1
	 MLAM5orKqsikKpJYxEA/0wO00HJO6VdO50yNjd1wkkje2BUrjSm42VNDebSQCB2oF5+7/
	 FCNJxDnJ7n1Yj533yecoqqWSjQnzTmx+LsZ9uhGyAWGgKsb/wL10bDUVJRCB8xC1xN9B+
	 xFIYNNXr/OvvOlaZ8DiNn6ZFplC8BT/XIDsAyWf1fLm+akWmsTeDJP69Fa2Mt4/OcHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035958;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LiLXSkXMEs3ODx8vt6IeL3opQkxXjiyN6h20HSgH2dI=;
	b=SYqjv7AdKvPElkPHPMILf4SEwtrQvCewnDw6BJ/UrR5Of0rXmiGnfx5w/Bo6i/bCF/qe
	 UIkJEJnXRCOqP11wJiKneuxm+EcHfT+M9OrkSoE0wqgCfCbQKO4nJbGWxiKPmJQLqqPB0
	 1afL2hJJC2YajyWwqwcw+rQVMA01UoS/2mqEFv/ABfp8agI6r4q8A190tmMiSqa0zzkt9
	 0xM0PATZKI/QHpixhm+VoNGL5Skx4awnmGQeEisARFrVnHQJDntr7Qahdu4KUJWYAEEoV
	 uJnTQwuF3DN/JXdbvPcde8BlJ7QseFArndYFwRuLzBtzm2Mb431mF84vABIgLITa+9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d1EpIocx;
	arc=none smtp.remote-ip=91.218.175.134
Received: from mta0.migadu.com (out-134.mta0.migadu.com [91.218.175.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5194606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 00:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5194606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d1EpIocx
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QO01G4QXqPtxbNjhNlpLYiBGPLS+LKeb/3yqKSh3mIg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797035954; v=1; x=1797640754;
 b=d1EpIocx3FS6Ycrf+mQgRcQYaaYBDo4shv+g6/2Bzk/d/i06pxk2Q/6A/WBtP6vCiWDa3Wj2
 0knCdYBcB1PdiIVMKD3eoBqCjbX0NXq+ymnwrL3e0nH1O4V5ShFVF1J3bmHYwE/VWHau/h/dLLY
 T/GeZ0QsTYHhQyhDbiKWwbeU=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 67e611ad0023923d;
	Sat, 12 Dec 2026 00:39:13 +0000
X-Mizu-Trace-ID: 67e611ad0023923d
X-Migadu-Flow: FLOW_OUT
From: Md Haris Iqbal <haris.iqbal@linux.dev>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>,
	Md Haris Iqbal <haris.iqbal@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] block: test GD_DEAD after a bio enters the queue
Date: Sat, 12 Dec 2026 01:39:04 +0100
Message-ID: <20261212003904.92498-1-haris.iqbal@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

For disks that don't own their queue, such as sd and sr, del_gendisk()
sets GD_DEAD and then unfreezes the queue, so that passthrough requests
keep working.  bio_queue_enter() only tests GD_DEAD when
blk_try_enter_queue() fails, so a bio that enters after the unfreeze,
through the fast path or a retry in __bio_queue_enter(), is not failed.

bio_check_eod() does not catch all of them: zero-length bios and bios to
a partition pass it.  For example, fsync() on an sd disk with a write
cache, opened before sd was unbound, sends an empty flush that reaches
scsi_queue_rq() with the driver gone:

  BUG: kernel NULL pointer dereference, address: 00000000000000c0
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP NOPTI
  CPU: 0 UID: 0 PID: 65 Comm: kworker/0:1H Not tainted 7.4.0-rc5-00271-g297435931699 #8 PREEMPT(lazy)
  Workqueue: kblockd blk_mq_requeue_work
  RIP: 0010:scsi_queue_rq+0x5b2/0xb80
  Call Trace:
   <TASK>
   blk_mq_dispatch_rq_list+0x119/0x6f0
   __blk_mq_sched_dispatch_requests+0xb1/0x600
   blk_mq_sched_dispatch_requests+0x28/0x70
   blk_mq_run_hw_queue+0x281/0x2f0
   blk_mq_run_hw_queues+0x44/0x100
   blk_mq_requeue_work+0x157/0x190
   process_one_work+0x19b/0x370
   worker_thread+0x172/0x2e0
   kthread+0xdf/0x110
   ret_from_fork+0x179/0x240
   ret_from_fork_asm+0x1a/0x30
   </TASK>

Test GD_DEAD after blk_try_enter_queue() succeeds, on both paths.
blk_queue_enter() is not changed, so passthrough requests to sd and sr
still work.

Fixes: 8e141f9eb803 ("block: drain file system I/O on del_gendisk")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261205141912.37608-1-haris.iqbal%40linux.dev?part=1
Signed-off-by: Md Haris Iqbal <haris.iqbal@linux.dev>
---
 block/blk-core.c | 9 +++++++--
 block/blk.h      | 5 +++++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/block/blk-core.c b/block/blk-core.c
index 7f74d76ce0c7..a17e5a9b4e09 100644
--- a/block/blk-core.c
+++ b/block/blk-core.c
@@ -375,9 +375,9 @@ int blk_queue_enter(struct request_queue *q, blk_mq_req_flags_t flags)
 
 int __bio_queue_enter(struct request_queue *q, struct bio *bio)
 {
-	while (!blk_try_enter_queue(q, false)) {
-		struct gendisk *disk = bio->bi_bdev->bd_disk;
+	struct gendisk *disk = bio->bi_bdev->bd_disk;
 
+	while (!blk_try_enter_queue(q, false)) {
 		if (bio->bi_opf & REQ_NOWAIT) {
 			if (test_bit(GD_DEAD, &disk->state))
 				goto dead;
@@ -401,6 +401,11 @@ int __bio_queue_enter(struct request_queue *q, struct bio *bio)
 			goto dead;
 	}
 
+	if (test_bit(GD_DEAD, &disk->state)) {
+		blk_queue_exit(q);
+		goto dead;
+	}
+
 	rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
 	rwsem_release(&q->io_lockdep_map, _RET_IP_);
 	return 0;
diff --git a/block/blk.h b/block/blk.h
index a6bc24c83135..ae1c49a6940f 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -91,6 +91,11 @@ static inline int bio_queue_enter(struct bio *bio)
 	struct request_queue *q = bdev_get_queue(bio->bi_bdev);
 
 	if (blk_try_enter_queue(q, false)) {
+		if (test_bit(GD_DEAD, &bio->bi_bdev->bd_disk->state)) {
+			blk_queue_exit(q);
+			bio_io_error(bio);
+			return -ENODEV;
+		}
 		rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
 		rwsem_release(&q->io_lockdep_map, _RET_IP_);
 		return 0;
-- 
2.53.0

