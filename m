Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014468;
	b=KardcXp8G3IVPHjBOtPHOvZMBVpmsqw+bO9KSvFEsr55QEIM37ZN1Idlbcjhflg1+7Ts
	 VT4pRvuTAKD2G60N1t/EgRt52qfVnfB50X7QKVuteWA9JG/euNUlK5l+uajL+ZE3nuI3W
	 497ynv5UWY/Scta7aIovdXQ50cBYiuQv/xM3i5gPZCJ9lA3fkjXGfTW1fOiYqGmhmvoM2
	 QJJEbMogNX4K71OOE17cinVeCnIU0rgys8a5O1WEz1CtXrxJcK55FOBIFdl/YEUVNNyCT
	 ZXYir4zu5/VY/q7Ic1OSdkXYTiDhHbYCEj/4QhPcsNT5XiEAL2MF4uo+E0gQrpXXxnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iA6TAFa49R3yDRqFAzt/38k989mis+BQ2Jxv52Wuxn4=;
	b=VM/sZxEF+T4NIR0Xkfeiqr7dANXTMYCUOgd2/bXNcTQPmPe/Ki1nzJm5W1jQn3fN9ioA
	 6mTEf8JemF18ruHjQLxLGLfKgDRF6buZDRZC5sOVqsj+LWlfXUXW7H5sxWkSTotQ4Cjzj
	 U+0b2GwUEo36Ku/P3ekvD0Hh9xKxxmtgnaJMkk22+Z027zo7nb5vfuVnr8RMmRTCfWBtf
	 M16J61buMoqqvv4DcTrpMCAbQRfDrgPyMtNvreyXvuMjNIDO3yqHMLAu3bCPt9ETpty6l
	 uu8PQsV6iKzRHK9xyy2Ercmez/wK2q5Jw+1J3p6FOPetokMco43VOiE2/LVh96f7otw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=l2OJllEN;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4CB606A338
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 04:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4CB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=l2OJllEN
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso5625565a12.0
        for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 20:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796014467; x=1796619267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iA6TAFa49R3yDRqFAzt/38k989mis+BQ2Jxv52Wuxn4=;
        b=l2OJllENkdFf44DWvekIJsjAZSnBcnE1GsNr5ycJqexNJHt+sMMij6fdnwPIqFehPF
         tvYigH3CMkeOQmh6PDB/8XrYK09qV99Vyvt1Gkc/fIqn1WKvYvjdD+XTWSMWUewETDcF
         SEtDD4D+QWCvYj0v3X37FNOtvhSNBPcFP7BE4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014467; x=1796619267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iA6TAFa49R3yDRqFAzt/38k989mis+BQ2Jxv52Wuxn4=;
        b=qekpvx5Ri9vSjZ7jXZ0y45NmLLR7+pjRPrnfHldYTNrQagjEQJqgD4TTsrTmeyAbjA
         9ALq0JlZ0GyKvIa6TOr0XLa8pNeOxdCL5DtJlj1PwdRZQiSghQDaVd3wlFdxf1bQaSc+
         42Fl4CjFeOjSLo5KFGK/X0VmYj9FHdEFP+OgGZoDCTzM4Rus/eMo2BgK8GVXzYQOSuv5
         4qhf6dtePVh/44OjTCPdnF3wToDUF83Ku6GxfMemryC1ic48PJls5mzTNRF/yQQ4neM3
         RM8bv3R/YVtyp8c+ugTTjLMZcG1BIjo9DZxR5OOiZCt/DsTO5ApBpPQpN86dSoKlVcHi
         WqCQ==
X-Forwarded-Encrypted: i=1; AL+hErHZ01kWZuO/AmaVOQwqUBU1mpQV0o3Noq2zCCuPiKrynqUqhlK9invzCMhn0s2/LfhMpBdvF2wRJk6c6w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9eh0SBbGVYC8pSXMM5gzCV+JnkO83YV1WZ8aT+l6SDjjZgd06R
	pMuQCHV+6tPgXDwbzTaPvWaWlW/V7gELAofgfjF+402eGH1Cp8IrVx/7eAutL9uMGw==
X-Gm-Gg: AZFdTZeHxEt/3Rq9gSb4/2u5CwnP15YF71CnDAmJnxP5Sg/rofZoiKUStGKvcKI7g3i
	EGIhJPxpVW0BAupH4JuE/vFE/9m4iwP/Dk9pyalEyqrVsGgbOHqu3w1ZA8LKZzvDP1iJZyK1ijh
	/mdQbQfQcOQCHDjlFZp/E7jvLYT/KLGqnyB+OWmFEQ2ErDxjUlAyTEu8FxV2QJdjHRdZg2ul9xz
	BrCPvkLrXDPIYgsbUmpJHA/BcIjzTlJwjJv/CyTpVMSUZIsnT5YJpTcqtW6Q3K6xKC6rdPtTRHb
	ZpxqjsTOsxeVazcB9gj7ONrdhfxhKB6J1TyGLp+lQ6Yvu0YJ+WuWdYJbQZ+j0U34p58VZThUyZl
	aEmTmYC1y5RSY5tzKsn9AU/9+JPLfLzvo4s9JOdsF1z13xphMzYR5rXyQuCa4CMrrL4ht25rgBV
	Fg2Z9hSs0IsBB6Jyg30qJ+KtEOFEMaSZeHdGaOKAlqVywbDjoNbAFpWRxWyDfWUOXKXYpqe7rAR
	Fk8dQPCBuQWvoOPAhYUCsfLNul2ngDe4zKHQFxR87/tuv15EduCsSeLyNBcDqGYUVzGZFmLJsnq
	MXhBNunJozxKlf6s1yHji26wnvHbqyYm7MhZpuPA14pZMlt3d75IGW33R2IiDxHFY42Qssl0Dl6
	rKbjp57y2JIcL0PSCEw==
X-Received: by 2002:a17:90b:1a92:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b41c85283fmr32477454a91.6.1796014466933;
        Sun, 29 Nov 2026 20:54:26 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e1cb:bd66:877f:94c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53558632a91.7.2026.11.29.20.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:54:26 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	stable+noautosel@kernel.org
Subject: [PATCH 2/2] zram: publish streams under lock in zcomp_cpu_up_prepare()
Date: Mon, 30 Nov 2026 13:43:39 +0900
Message-ID: <20261130045410.68479-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130045410.68479-1-senozhatsky@chromium.org>
References: <20261130045410.68479-1-senozhatsky@chromium.org>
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

zcomp_cpu_up_prepare() writes ->ctx and assigns cstrm->buffer and
dstrm->local_copy without taking the stream locks.  Because those
unlocked stores do not pair with cstrm->lock or down_read(&dstrm->lock),
a task resuming on another CPU with a stale stream pointer across an
offline/online cycle (via raw_cpu_ptr() or for_each_online_cpu_wrap())
races with zcomp_cpu_up_prepare(): on weakly ordered architectures such
as arm64, it can observe a non-NULL buffer before ->ctx initialization
is visible (missing release-acquire ordering, and a data race).

Publish ->buffer under cstrm->lock and ->local_copy under
down_write(&dstrm->lock).  The GFP_KERNEL allocations must stay outside
the locks: they can enter reclaim, and swap-out to zram takes
cstrm->lock under fs_reclaim, so holding cstrm->lock across them would
create a cstrm->lock -> fs_reclaim -> cstrm->lock dependency (the same
reason zswap moved its prepare-time allocations outside the mutex in
commit 779b9955f643 ("mm: zswap: move allocations during CPU init
outside the lock")).

Fixes: 2efa9e9eb4db ("zram: permit preemption with active compression stream")
Cc: <stable+noautosel@kernel.org> # depends on the zram R/W stream split, not in stable trees
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zcomp.c | 28 +++++++++++++++++++++++-----
 drivers/block/zram/zcomp.h |  4 ++--
 2 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index 365845af465f..d05f3cbe6d9d 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -162,8 +162,9 @@ struct zcomp_cstrm *zcomp_cstrm_get(struct zcomp *comp)
 		 * cpu_dead() from releasing this stream under us, however
 		 * there is still a race window between raw_cpu_ptr() and
 		 * mutex_lock(), during which we could have been migrated
-		 * from a CPU that has already destroyed its stream.  If
-		 * so then unlock and re-try on the current CPU.
+		 * from a CPU that has already destroyed its stream (or is
+		 * still rebuilding it).  If so then unlock and re-try on
+		 * the current CPU.
 		 */
 		mutex_lock(&zstrm->lock);
 		if (zstrm->buffer)
@@ -192,8 +193,8 @@ static bool zcomp_dstrm_excl_trylock(struct zcomp_dstrm *zstrm)
 	if (mutex_is_locked(&zstrm->excl_lock))
 		return false;
 	/*
-	 * Pin the stream.  The write side of ->lock is only taken by
-	 * zcomp_cpu_dead(), which also sets ->local_copy to NULL.
+	 * Pin the stream.  The write side of ->lock is only taken by CPU
+	 * hotplug callbacks, which publish and clear ->local_copy.
 	 */
 	if (!down_read_trylock(&zstrm->lock))
 		return false;
@@ -332,6 +333,12 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 	void *buffer = NULL, *local_copy;
 	int ret;
 
+	/*
+	 * Allocate outside stream locks: allocations use GFP_KERNEL and
+	 * may recurse into direct reclaim (zram swap), which acquires
+	 * cstrm->lock.  Initializing ->ctx in place is safe while
+	 * ->buffer / ->local_copy remain NULL.
+	 */
 	if (comp->cstream) {
 		cstrm = per_cpu_ptr(comp->cstream, cpu);
 		ret = zcomp_cstrm_ctx_init(comp, cstrm);
@@ -366,9 +373,20 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 		goto err;
 	}
 
-	if (cstrm)
+	/*
+	 * Publish under the stream locks to serialize with tasks that may
+	 * hold a stale pointer to this CPU's stream across an offline/online
+	 * cycle and to order ->ctx initialization before buffer visibility.
+	 */
+	if (cstrm) {
+		mutex_lock(&cstrm->lock);
 		cstrm->buffer = buffer;
+		mutex_unlock(&cstrm->lock);
+	}
+
+	down_write(&dstrm->lock);
 	dstrm->local_copy = local_copy;
+	up_write(&dstrm->lock);
 
 	return 0;
 
diff --git a/drivers/block/zram/zcomp.h b/drivers/block/zram/zcomp.h
index 39efefc43a13..b9a2b57a649b 100644
--- a/drivers/block/zram/zcomp.h
+++ b/drivers/block/zram/zcomp.h
@@ -57,8 +57,8 @@ struct zcomp_cstrm {
 struct zcomp_dstrm {
 	/*
 	 * Pins the stream: held in read mode by every user, regardless
-	 * of the decompression mode, and in write mode only by
-	 * zcomp_cpu_dead().
+	 * of the decompression mode, and in write mode only by CPU
+	 * hotplug callbacks (zcomp_cpu_up_prepare() and zcomp_cpu_dead()).
 	 */
 	struct rw_semaphore lock;
 	/* Serializes users of the mutable stream state: ->local_copy, ->ctx */
-- 
2.56.1.839.g22a8290db9-goog

