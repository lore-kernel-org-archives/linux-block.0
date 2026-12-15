Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313371;
	b=CkdQ9e6LzJtLmZ45KN4al+xvnmeIwqtkon7d3H6DPtOHOAkWTrVjq5kq37g9XOS+aLMl
	 4HRHe1XBRoWL6rVa46g1vuhi8bdMGRZq3r+S/+DNXuQQVe1D7aTAYzUw83J3RxOygfoNq
	 89JuEzXu9nLDsjkid3ooqZKhe8T0giQsgA6vUnNUHPD3sGUX+kQrsjz3kao9e3UGmLsbi
	 Qo3BflWX+dSHOAsuka0kfkX2+mBXNgrjXV1a9VQ2Fr8aH5XcbLVAmOs5lfB2wtadURGIp
	 DcBIkeBlVhJcZu6LqLlt4y9tHJx+5RyKQrRukdI7XsVJFCqvvOG/VY3TJQ/LAGYyyCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313371;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=784Mm52wV15MhPbNedhDmkah6J95hXEy8PamThBNbXg=;
	b=5Gru6OX+2joFm9zpdjgYyC+HDJ3z3SA7EFHUFGNKcwChsCjYneY7ty/bzsUiumkZCo5c
	 mOhTzobTbcqP6nLVMmYmSPzmszUzltpLlMBT9Q72j51gHb+zxOiMwIMp/0+Cl8vVEo7R7
	 GlhAcEVMgOhNwp/+hUtrKsCF1VlUA93EI0Llp10Hh/NQFS8zw9GalpgVxIE4fhjyfnmEx
	 Rpsj4N6Nqh0/csQE+zCuyprgAjXM/th+ngESqf5OJ0iZIsDlmf48CtjJUy4WZBT0BlMP6
	 muhMUvjfOP3P2zYVXW3QOnloMgR+5UETerR5v0w7beb6y+qc9ejK1OzyxRLkf5NfmpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=plvX4ZoU;
	arc=none smtp.remote-ip=91.218.175.34
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271CC606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 05:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=plvX4ZoU
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zwT+YuUn1xXc0Jo7gXS5PgAcVzniUmJAEYA3IpAkpmg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797313368; v=1; x=1797918168;
 b=plvX4ZoU01UCwTo+bmQT2BlVBnehm/IJyDxRwUB619JQ2hqjnghu0zmUXlD22yzwG6F53/2W
 nOO98SVnOeOfugFAyJOOZAAyusMUWJAwciPOTILiv18UBHH0r6B3jzimokw3Hgtitct0w24xxxW
 gV8hNCqxKrbmSlFan/XGiZMg=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e0141e008b6282ed;
	Tue, 15 Dec 2026 05:42:48 +0000
X-Mizu-Trace-ID: e0141e008b6282ed
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 00:42:42 -0500
Subject: [PATCH] block: skip quiescing the queue for the default elevator
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-feat-blk-elv-default-quiesce-v1-1-104482a033d2@linux.dev>
X-B4-Tracking: v=1; b=H4sIAFHTIGsC/x3MQQqDMBAF0KvIrDtgEgnYq5QuRvNThwbbJiqCe
 HdDl2/zDirIikL35qCMTYt+5gpza2icZH6BNVSTba031nQcIQsP6c1IGwdEWdPCv7UeI9h7OCe
 uD70MVItvRtT93z+e53kByKDiG24AAAA=
To: Jens Axboe <axboe@kernel.dk>, Ming Lei <tom.leiming@gmail.com>, 
 Nilay Shroff <nilay@linux.ibm.com>, Hannes Reinecke <hare@suse.de>
Cc: linux-block@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

elevator_set_default() attaches mq-deadline from blk_register_queue(),
before add_disk_final() makes the block device openable, so only
passthrough requests can reach the queue. Commit 245a489e81e1 ("block:
avoid to quiesce queue in elevator_init_mq") relied on this to set up
the default elevator with the queue frozen and the dispatch work
cancelled, without quiescing it.

The default elevator now goes through elevator_switch(), which quiesces
the queue again, so adding a disk with a scheduler waits for an RCU
grace period, or an SRCU one for BLK_MQ_F_BLOCKING tag sets. The comment
in elevator_change() still says the quiesce is not needed. Disks added
one after another, such as multipath maps created at boot, pay for it
once each.

Skip the quiesce when elevator_set_default() changes the elevator.

Creating 16 request-based dm-multipath devices one after another, and
adding a scsi_debug host with 32 LUNs, on a 32 vCPU VM, median of the
per-boot medians of 10 runs over 3 boots of each kernel, range of the
per-boot medians in parentheses:

  operation          before (ms)           after (ms)          change
  16 dm-multipath    255.9 (251.3-256.4)   106.0 (103.8-108.1)   -59%
  32 scsi_debug LUNs 124.5 (122.8-125.8)   118.1 (115.1-121.3)    -5%

Fixes: 1e44bedbc921 ("block: unifying elevator change")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 block/elevator.c | 7 +++++--
 block/elevator.h | 2 ++
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/block/elevator.c b/block/elevator.c
index 66edf1a5768a8..8a022f6133d33 100644
--- a/block/elevator.c
+++ b/block/elevator.c
@@ -573,7 +573,8 @@ static int elevator_switch(struct request_queue *q, struct elv_change_ctx *ctx)
 			return -EINVAL;
 	}
 
-	blk_mq_quiesce_queue(q);
+	if (!ctx->no_quiesce)
+		blk_mq_quiesce_queue(q);
 
 	if (q->elevator) {
 		ctx->old = q->elevator;
@@ -594,7 +595,8 @@ static int elevator_switch(struct request_queue *q, struct elv_change_ctx *ctx)
 	blk_add_trace_msg(q, "elv switch: %s", ctx->name);
 
 out_unfreeze:
-	blk_mq_unquiesce_queue(q);
+	if (!ctx->no_quiesce)
+		blk_mq_unquiesce_queue(q);
 
 	if (ret) {
 		pr_warn("elv: switch to \"%s\" failed, falling back to \"none\"\n",
@@ -731,6 +733,7 @@ void elevator_set_default(struct request_queue *q)
 	struct elv_change_ctx ctx = {
 		.name = "mq-deadline",
 		.no_uevent = true,
+		.no_quiesce = true,
 	};
 	int err;
 
diff --git a/block/elevator.h b/block/elevator.h
index 3eb32516be0b1..b55b7e7ec977d 100644
--- a/block/elevator.h
+++ b/block/elevator.h
@@ -43,6 +43,8 @@ struct elevator_resources {
 struct elv_change_ctx {
 	const char *name;
 	bool no_uevent;
+	/* set before the disk is added, when freezing the queue is enough */
+	bool no_quiesce;
 
 	/* for unregistering old elevator */
 	struct elevator_queue *old;

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261214-feat-blk-elv-default-quiesce-66e33a39d9ab

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

