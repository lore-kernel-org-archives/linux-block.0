Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606996;
	b=IBkFp8dPLMWxhE455TL7wGqwrkh5zDOMN7hDGDnJcAyqukHBt3gAfTAYtF4VsV1vOz5n
	 InHHbgTq0PiMHekoMIJN5NogrSEceCcyjcQ7i2pvZ7+QdhKd3mgCMV1e6g5vEOZy4Hu2V
	 YO+wBGqT+5MPdJazAjL24r1p+x3GSCbs5o1AnEODXF/V7iSoZkheS3Y1U5CEtyBnLcWXo
	 whBO9VkksJmjmf8YQeusDdgU+KTzBKKzhCSJw1RsyrCBKYOacWVMNlZ3LmOcNL88UXN9U
	 PgcuC27Tn/BQj0yB6lmHEWMWGhWRzqNSXaVBSORIDIXvD1z5pSEt5jZPfhzG8gTRyHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e5Kcu5OEpPGKWZA7WOo4W8Ot4x21ZTWCaDBXlUvXkho=;
	b=oZlK74RqYflON5lv9nAjWywiV14aBEqEdEs4CfeYVp/sqcTdYMJMZl6ojDq8b78+d3bL
	 N7kZZ2df+FIQ2ivvwoXm0yIcJUdRijB8IEW3YIbQg0wVGv0Hot2t58eyiQBy6xSsahtWy
	 CsKogwlIN1R+eRr+yNi70uKxGJgRcPNAr3Xha51R3C3VdpGysZ+qHssOQSXCZIDFS/Itj
	 D7XPEPq3T9ncfzmnKRKuf6451GQBqKQDhlTZGn0Gb3Fqw6CKMNXEGo8MVo7x1qK2dOGZk
	 3LBcrtvm2yzzJQkqjIp55ILV4WxVhtwVKRpjgQNjS5I5F704/qqN7QxQv1oIp0dL66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfC8Smgk;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D466A606A6AB
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D466A606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfC8Smgk
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8651abf0325so1306735a34.3
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606994; x=1798211794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5Kcu5OEpPGKWZA7WOo4W8Ot4x21ZTWCaDBXlUvXkho=;
        b=CfC8SmgkDRIocyN85cOAoayMDgFpGl4bO5x5kRlVGIm6DNTBlEJgltW710+F3xqlT3
         CGfvsYbid4zQ8d0rYK6bxrIHzZH6/4kxm7unyCYRZ0K9FO0wjMO04536tK2hXCt/UPpN
         mea4206sjugCBkY/G2iF5Gmn034Dyu7ZjPS6M9vXq3wssAHWM5okWH+Ymb4kRg4Fb4CD
         1FPK3BoPozR0XdSb2xT7ihINlBxH3x9+YCB+Zv9I1woq4a/1ug3qy9hwz5RMMgG2stne
         kIHffMZU/PUPmieA7vqtxVUajijamL6ten2rzDq9LlwybxyFE7ARQWNXsV+UwXOHKlkK
         teaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606994; x=1798211794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e5Kcu5OEpPGKWZA7WOo4W8Ot4x21ZTWCaDBXlUvXkho=;
        b=DuRydJFyr2qiqia8O7JcTZr9r2H8TAb4nIOTuMP/iPmBkGykS9Dt9yD997NGqQvbvh
         53QKFCD9F60wZtW+o82jueHC07hrsP7Z6lt0nCE6ZIxTbcMOmAjIUKIb5OtS1fUsP4vL
         M1SnG0Sg2M0iS6Tzf07lWUwx0kVxiZRYJMAjn4/Z9oU5r3n2R7mdaiqFEHNIdbeMab79
         k6+J/PAE3KGfdJiy95KghgqZjJB3+jzfDApBbXRKAxMvqUHdmah3WKipqcB8mfwFWSYX
         h5kbVfl/dHVFd4AE+fiRitEJyw3k14SOSIyK/SFhWEzPggEV7bfsPDPgIj4jYX82Og4y
         JaCQ==
X-Forwarded-Encrypted: i=1; AL+hErG0PKak7ukjtHW3USGdi/jFQEAP3Ij6Tue+K76OMHSyMmvks93UQvkrVF4dPKSGIT3h974k0VOmPKEyQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPPDWT8JRya5n86Uyb/ffTzQXotyjvvCqHlkHw+PQPFz8kSH2z
	WMiORMK3r0ghazZSV3tzycMH2AV1Z6z7nIz1ZzJClUNriSMFoHtDBt90jds2xXNsZ3S5uA==
X-Gm-Gg: AZFdTZelrdLgIArstf19Ajr4WgjhZhZb67QQUrZijvoJ9tRnoLWt3hzZ6+xhNNj9etU
	g2u/PiNfvdi+EhYx6Xi9tMrvjtqHT3Iq+9vAOOygSpsYYINF5/1UMEM1qJrNrNH9zlDUB8tSKzR
	wRlTlzrxgw4OP8tKzg/idsXCT3JGV+iRNaa8srgEAqnv0KyPJachBzKms4F2VNdmLiknxC9y/8/
	Njn7mMGqdCsOBVQx76oqHf5Z+hTrg8j/aBYiIof/QOetHsTnfYyONpvJUfMj3MGfolQh5zOCGEY
	UZ+HDYaHSvNOEf1+8Ojqz/kiOjrftW36EOxOMw0Tc27uFj1c2zj1gWTcLEtxRxZ0awAtZO0c5EG
	6em0ajwRbIColifiFyO72nCZt7auwOusTmyPRymugFl3O6LR3aDHHrT/Ep6cX9zS7aPix9FYsGN
	r7Mait/+kmHdxpgJCmpSz4VcmKec+FfOjEwV/pkWitFAnhK5tufHeO1SKAk5JxtdESrXSNh4n34
	VTJXRZRbLpLuce9zDBhSrM3of8f4qZJFWv3svn9Mf6Vrj4bcxuAJMdYEKz7dZjGCpPfL8fuTp4O
	7DVwqXdtnYGR1LhrqMUSapy45+wk6otiq7jAJ9t80z5SkPG1qT8R5FsrX3Qbq+fBCCgVAFKzSye
	v9715t+jKBRSPWoPxueLZ5O0nqED++2MZ0KqZsOi0GZaY2+VL2znRadUmUdiRW/UlNWRGo6rdZK
	lkEoav31kwPRAUr10F5KUclP4keFfHwzsTkeTFnEA=
X-Received: by 2002:a05:6830:43ac:b0:81e:b506:592d with SMTP id 46e09a7af769-866304c52f9mr4610377a34.27.1797606993703;
        Fri, 18 Dec 2026 07:16:33 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:33 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 4/7] ublk: let the cancel helpers take a drained flag
Date: Fri, 18 Dec 2026 16:24:35 +0100
Message-ID: <228b8c0cf43c2a36607914b0db547c1676ba2bf1.1797605771.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797605771.git.tom.leiming@gmail.com>
References: <cover.1797605771.git.tom.leiming@gmail.com>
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

ublk_cancel_cmd() doesn't cancel a command whose request is in flight,
because task work may be queued for it. The command is then left to a
later cancel, or to the task work.

A caller which has drained the device, i.e. no request was in flight
when ->canceling got set, knows that no such task work exists. But it
can still meet a request in flight: ublk_prep_req() starts a request
before ->canceling is checked, and __ublk_abort_rq() requeues it. The
command of that request would be skipped, and it stays pending for
ever if the caller cancels only once.

Add a 'drained' parameter to ublk_cancel_cmd(), ublk_cancel_queue() and
ublk_cancel_dev(), which skips the in-flight check. All callers pass
false, so there is no functional change. QUIESCE_DEV will pass true in
the following patch.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 6a39464c275b..efb226707b7b 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2869,7 +2869,7 @@ static void ublk_complete_cancelled_cmd(struct ublk_queue *ubq,
 }
 
 static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
-		unsigned int issue_flags)
+		unsigned int issue_flags, bool drained)
 {
 	struct ublk_io *io = &ubq->ios[tag];
 	struct ublk_device *ub = ubq->dev;
@@ -2890,9 +2890,14 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
 	 *
 	 * A completed request isn't in the way: ublk has ended it, and it
 	 * may wait for a post-flush while this command is fetched again.
+	 *
+	 * @drained: no request was in flight when ->canceling got set, so no
+	 * such task work exists, and a request seen in flight here is heading
+	 * to __ublk_abort_rq(). Don't skip its command.
 	 */
 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT && req->tag == tag)
+	if (!drained && req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT &&
+	    req->tag == tag)
 		return;
 
 	ublk_complete_cancelled_cmd(ubq, io, issue_flags);
@@ -2998,7 +3003,7 @@ static void ublk_uring_cmd_cancel_fn(struct io_uring_cmd *cmd,
 	/* NULL if a cancel from the control path took it meanwhile */
 	cur = READ_ONCE(io->cmd);
 	WARN_ON_ONCE(cur && cur != cmd);
-	ublk_cancel_cmd(ubq, pdu->tag, issue_flags);
+	ublk_cancel_cmd(ubq, pdu->tag, issue_flags, false);
 }
 
 static inline bool ublk_queue_ready(const struct ublk_queue *ubq)
@@ -3011,7 +3016,7 @@ static inline bool ublk_dev_ready(const struct ublk_device *ub)
 	return ub->nr_queue_ready == ub->dev_info.nr_hw_queues;
 }
 
-static void ublk_cancel_queue(struct ublk_queue *ubq)
+static void ublk_cancel_queue(struct ublk_queue *ubq, bool drained)
 {
 	u16 i;
 
@@ -3021,16 +3026,16 @@ static void ublk_cancel_queue(struct ublk_queue *ubq)
 	}
 
 	for (i = 0; i < ubq->q_depth; i++)
-		ublk_cancel_cmd(ubq, i, IO_URING_F_UNLOCKED);
+		ublk_cancel_cmd(ubq, i, IO_URING_F_UNLOCKED, drained);
 }
 
 /* Cancel all pending commands, must be called after del_gendisk() returns */
-static void ublk_cancel_dev(struct ublk_device *ub)
+static void ublk_cancel_dev(struct ublk_device *ub, bool drained)
 {
 	u16 i;
 
 	for (i = 0; i < ub->dev_info.nr_hw_queues; i++)
-		ublk_cancel_queue(ublk_get_queue(ub, i));
+		ublk_cancel_queue(ublk_get_queue(ub, i), drained);
 }
 
 static bool ublk_check_inflight_rq(struct request *rq, void *data)
@@ -3155,7 +3160,7 @@ static void ublk_stop_dev(struct ublk_device *ub)
 	/* no server: nothing to cancel */
 	if (!file)
 		return;
-	ublk_cancel_dev(ub);
+	ublk_cancel_dev(ub, false);
 	__fput_sync(file);
 }
 
@@ -5543,7 +5548,7 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	 * No ublk char device means no server, and nothing to cancel.
 	 */
 	if (file) {
-		ublk_cancel_dev(ub);
+		ublk_cancel_dev(ub, false);
 		fput(file);
 	}
 	return ret;
-- 
2.56.1

