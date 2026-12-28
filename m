Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466046;
	b=YVx10fHkp4ouHOyeLhCipYkkwjjUVzpyJ70fd7OJndeYtjxJln39Q0AQGDM9bRJj3t+y
	 Vk/ZiablKR4LAUiPuzAYhKwcXmm3Ie3FLlECK63YH/lSCOur2AxYIqb1gxm3Jt53WfblG
	 +PIFKoVr5qaULlpgBnF60do2cvZ33pF9iCMj1kKWmoXA51B//50D15tgVo8wWoK5j9QXi
	 /FCj9B3L7ylqwS4F1UdN9PdNECNbZCbdB+L/nLnXOWMZb6dCq+b2PnoklNthzFlgJB1nm
	 dYt4aoOalleP7jzR8wl1nxTdGGucwIX/82RmLlXcKvekcq2Bg3OoD6qvNILEFqFv/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yQKPCbuv9cO2wc55Eta7neQ6HXaZTb4Fx9Fwb8sxNhk=;
	b=lay9aHWfKaOIpb0IUkJTB5DJM/8TZ7+HK5xFbVGVknz5uz5cILnaFu92Xf6dScD+tm+d
	 HsZfW0cQMv+WKkne5EsL8dVq0T/l51hL7v/9BjkfaNZOvYxpiORgE+JT4Doiw0KmDlr8h
	 Daluwg+EDkXGaRngd63pE/GMkEHtu5WlEtO/IhzEL1sG/Gpi4nfCuaIElu4U2Nh+jBT9I
	 VFKXcEPvtR3PXn+oQVl+lQQl1ZECKJGpeBqBsNxsNkebpeA9wrelf/vpaoe0sHoBd8mVs
	 5mE3YfRRYCq/V6coE9BdYKs69riNuXq/djBLGWaUNyhMYQWOg99V4QvtQI7645BSqdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1o7xkzi;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60247606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60247606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1o7xkzi
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866146dc791so4153475a34.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466045; x=1799070845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQKPCbuv9cO2wc55Eta7neQ6HXaZTb4Fx9Fwb8sxNhk=;
        b=Z1o7xkzilSwOdBEsT2VLkVEWmTUmdGoWNzYyUXbh0vOY/75GoZg9Edj+p86ocRkHi6
         /6HOVVNMnDWKat1askAl5Qz0B3HsqL3fLZ6PLGZWqKciNCyjPGRjN7+U+LHSGYk9ySzN
         LF4lsMvERKVcGhVFy7eCmUi0Ml9bFwOsQR4fjfBhAvzt4iYVRCZ8zZM8XyfO4IXYu4Xw
         JwT7hTP1viGIwEU8tlJgAE6moq0pEPK/9+nDmPTEYfp4uget0qbzcK3bcqdR9Vifo1Qo
         Si4KPTVnQBzrwfYgwMw/o2hDgu0BLp5eekrUHLXDCSwS4gA9Fp4Ow31uroQP7o+g/dZJ
         Q49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466045; x=1799070845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQKPCbuv9cO2wc55Eta7neQ6HXaZTb4Fx9Fwb8sxNhk=;
        b=esZ5P3ur4NKr8FA7qAiowNaUMi9eozCyIvWTfNcmFDEXJTrsSdsX+jCBwCyW5vU55j
         q23wS7ROGvwpVszM275zNnknyxRJ0rvkMAQ+czWXQsgR5iKQn4vm+M/76mGQmOO8gR2g
         B1Gtb3Szj2r1pFfqiIiWiX4/GIomEZaGda4G27x3rDUsfXFnJWGwLiuMXM73/AhdpUwN
         MjaNxeZIHlhvPo9PSjHxwBsTMmO/KZvk2FDtBPscco2FXUJb2MTG3En6Lr90AKqalrK3
         NHridV+00+3gqBn3L1CJo/fWl6pHhfo7mL/RqkgNdSm351u/4LVySY8mtLDEbPn8sibN
         EO4Q==
X-Forwarded-Encrypted: i=1; AL+hErE6irg/qvbN87IFN3aUFg1HP1FmUXrMrTG85TsT9TvOxE3B6JI5jCbAZ7CxXh8pJncK/3ux/OQqpNkmug==@vger.kernel.org
X-Gm-Message-State: AB4q+uFefZcp8BU093we/TnVukss8VVXiqtPT/FfT1l9pTbmwOkWqBxP
	xENu8lLs+oShYwIEYU9qh0bv6IqjjEJoaRRG024Uo9uY5mFEi5hjYPcN
X-Gm-Gg: AZFdTZfaSeAdkmZQrpFW4CtMVjWpO5yxg/hKRcn7Fkf+kaQ9Q5e2mTs25ITvxHudLAG
	zVCFYlxi3bphRMPtNXXxOVpq9P62p07b5QHWDS17MW4u+kWl6MuVZ35v44HtQO3Z0exld3tj5HK
	ptK5B/o8gQPJMSInNt3WFRxQx1bl8DrfA8uTYsEEWuJ+mGcUM5fobUGH9/n/CNHecKITYoayFXQ
	DNq/+lg+a7avtA+ntLfwyAiccP2AselAvSMtyP1bfyK1OsdqibyDrRNZP8IBvTRc4mgga3RtQhR
	Kr8aGwx8wpu2skI99idDm9KyE1iD6V0V2j1sZiXr6UMYhT927c6d8tFUu9DtlRAjsFh6Pk5zBUu
	15E0kVGr3WVB/0S258Patvm7oa3pEqE7sXo/3XOObmqXnFzAswKIEIT8G9LtffriXwgqKc1kBJP
	teTBCj9T2cR1vLm/O4NFlFo40gD3dEK6V0fMH/kwdlOIh2A0JaFHU1vfvbpcn0U+712K6LMm0oO
	P0wY1TyNjb1GKsti/+cyluL5mUtkLV6gahTfIqrfN0SOv1wQ47vDZ9lnoYXkR+A6gTOK8aVfDAH
	CipXeTFGmpnptEkLkOrC/+tOz4KOGSHTTzhUjQtUnLziXWWgDpCJ1DOInEwNQKWxfb88ZUO1D2a
	WMTZS8qMfQFnnXuc6JvYpAvh1lqC0bvhlU3Uf3RiKAWin4p4bOUPr3j9qoVHStVA0nfA8mXwMht
	gYN7RzQTndLPXYaM7ebpN0sfE4RVoIMlMLiH+YfDvD
X-Received: by 2002:a05:6808:10c4:b0:580:4756:3426 with SMTP id 5614622812f47-5892d1904a6mr12561601b6e.19.1798466045361;
        Mon, 28 Dec 2026 05:54:05 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:05 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Uday Shankar <ushankar@purestorage.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Ming Lei <ming.lei@redhat.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 06/15] ublk: properly serialize all FETCH_REQs
Date: Mon, 28 Dec 2026 21:53:14 +0800
Message-ID: <20261228135323.3014430-7-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Uday Shankar <ushankar@purestorage.com>

[ Upstream commit b69b8edfb27dfa563cd53f590ec42b481f9eb174 ]

Most uring_cmds issued against ublk character devices are serialized
because each command affects only one queue, and there is an early check
which only allows a single task (the queue's ubq_daemon) to issue
uring_cmds against that queue. However, this mechanism does not work for
FETCH_REQs, since they are expected before ubq_daemon is set. Since
FETCH_REQs are only used at initialization and not in the fast path,
serialize them using the per-ublk-device mutex. This fixes a number of
data races that were previously possible if a badly behaved ublk server
decided to issue multiple FETCH_REQs against the same qid/tag
concurrently.

[ Ming: adapted: 6.12.y has ublk_support_user_copy() instead of
  ublk_need_map_io(). Pass tag and issue_flags to ublk_fetch(), since
  ublk_prep_cancel() has to run before ublk_fill_io_cmd() there. ]

Reported-by: Caleb Sander Mateos <csander@purestorage.com>
Signed-off-by: Uday Shankar <ushankar@purestorage.com>
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Link: https://lore.kernel.org/r/20250416035444.99569-2-ming.lei@redhat.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 80 +++++++++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 29 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index d9e0c4d54ddf..584b03588fd6 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1817,8 +1817,8 @@ static void ublk_stop_dev(struct ublk_device *ub)
 
 /* device can only be started after all IOs are ready */
 static void ublk_mark_io_ready(struct ublk_device *ub, struct ublk_queue *ubq)
+	__must_hold(&ub->mutex)
 {
-	mutex_lock(&ub->mutex);
 	ubq->nr_io_ready++;
 	if (ublk_queue_ready(ubq)) {
 		ubq->ubq_daemon = current;
@@ -1830,7 +1830,6 @@ static void ublk_mark_io_ready(struct ublk_device *ub, struct ublk_queue *ubq)
 	}
 	if (ub->nr_queues_ready == ub->dev_info.nr_hw_queues)
 		complete_all(&ub->completion);
-	mutex_unlock(&ub->mutex);
 }
 
 static void ublk_handle_need_get_data(struct ublk_device *ub, int q_id,
@@ -1886,6 +1885,54 @@ static inline void ublk_prep_cancel(struct io_uring_cmd *cmd,
 	smp_wmb();
 }
 
+static int ublk_fetch(struct io_uring_cmd *cmd, struct ublk_queue *ubq,
+		      struct ublk_io *io, unsigned int tag, __u64 buf_addr,
+		      unsigned int issue_flags)
+{
+	struct ublk_device *ub = ubq->dev;
+	int ret = 0;
+
+	/*
+	 * When handling FETCH command for setting up ublk uring queue,
+	 * ub->mutex is the innermost lock, and we won't block for handling
+	 * FETCH, so it is fine even for IO_URING_F_NONBLOCK.
+	 */
+	mutex_lock(&ub->mutex);
+	/* UBLK_IO_FETCH_REQ is only allowed before queue is setup */
+	if (ublk_queue_ready(ubq)) {
+		ret = -EBUSY;
+		goto out;
+	}
+
+	/* allow each command to be FETCHed at most once */
+	if (io->flags & UBLK_IO_FLAG_ACTIVE) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	WARN_ON_ONCE(io->flags & UBLK_IO_FLAG_OWNED_BY_SRV);
+
+	if (!ublk_support_user_copy(ubq)) {
+		/*
+		 * FETCH_RQ has to provide IO buffer if NEED GET
+		 * DATA is not enabled
+		 */
+		if (!buf_addr && !ublk_need_get_data(ubq))
+			goto out;
+	} else if (buf_addr) {
+		/* User copy requires addr to be unset */
+		ret = -EINVAL;
+		goto out;
+	}
+
+	ublk_prep_cancel(cmd, issue_flags, ubq, tag);
+	ublk_fill_io_cmd(io, cmd, buf_addr);
+	ublk_mark_io_ready(ub, ubq);
+out:
+	mutex_unlock(&ub->mutex);
+	return ret;
+}
+
 static int __ublk_ch_uring_cmd(struct io_uring_cmd *cmd,
 			       unsigned int issue_flags,
 			       const struct ublksrv_io_cmd *ub_cmd)
@@ -1938,34 +1985,9 @@ static int __ublk_ch_uring_cmd(struct io_uring_cmd *cmd,
 	ret = -EINVAL;
 	switch (_IOC_NR(cmd_op)) {
 	case UBLK_IO_FETCH_REQ:
-		/* UBLK_IO_FETCH_REQ is only allowed before queue is setup */
-		if (ublk_queue_ready(ubq)) {
-			ret = -EBUSY;
-			goto out;
-		}
-		/*
-		 * The io is being handled by server, so COMMIT_RQ is expected
-		 * instead of FETCH_REQ
-		 */
-		if (io->flags & UBLK_IO_FLAG_OWNED_BY_SRV)
-			goto out;
-
-		if (!ublk_support_user_copy(ubq)) {
-			/*
-			 * FETCH_RQ has to provide IO buffer if NEED GET
-			 * DATA is not enabled
-			 */
-			if (!ub_cmd->addr && !ublk_need_get_data(ubq))
-				goto out;
-		} else if (ub_cmd->addr) {
-			/* User copy requires addr to be unset */
-			ret = -EINVAL;
+		ret = ublk_fetch(cmd, ubq, io, tag, ub_cmd->addr, issue_flags);
+		if (ret)
 			goto out;
-		}
-
-		ublk_prep_cancel(cmd, issue_flags, ubq, tag);
-		ublk_fill_io_cmd(io, cmd, ub_cmd->addr);
-		ublk_mark_io_ready(ub, ubq);
 		break;
 	case UBLK_IO_COMMIT_AND_FETCH_REQ:
 		req = blk_mq_tag_to_rq(ub->tag_set.tags[ub_cmd->q_id], tag);
-- 
2.56.1

