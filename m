Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644751;
	b=NIZFuV5jMf7b6iy1GXqfRrDnI+jNtpoNs3XpsSp595YaMhldqtVyL9tMKFDBFx+IT1aJ
	 miv6NDV9OQHb/zcsonLZJX94/YzvreVEZcO5d5bcie5NX986KfWqGlq3kxndp558gblGE
	 Kt72EoAf3IABS3amxc1olWJV54QGXR3LWJetJkSyJJsLq9H5gzOlXhXl1FyVh1nxb17uV
	 zxZgNfyzmTlyxO1U5xW6KskKZqRiRLSYm7o8ZjLHu92vtYy4HmpmPoz2kHFWHuy56FR+P
	 Xt8JxhFKtPvveuO/w80YRRQDpYyGZQPYE5OVWDD3d+ZrkESoCEWA9xJ4f8ys9kcIAhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=qu3IUG5iAMEgZJJc6G56GIX7vHUN7wk2aPlf3wiXq/ovG2Bc5buaqn6vUhvOISJeALJF
	 gU/v5hUpr/DMY77GY7BrK6nF8qfie92aPaDFs18r52xU9DmV1usWbFDc+nbYMybFxHyDN
	 VqS5w9VkxaDBAW16kQkzi8ao4+bZyCi/AeWmrJgw6mqBZPlnL4sZ0ke7GKXUr5B8e0LSl
	 gWgOVUAz5Qp6evFYjLrpwK88CGw9izur0no5NixUpscDy2+4HQM+aeS0Bm5JwawNgdUu9
	 4BO+GaBpVJrTt0hr/v95A7vPYSQ1pYFvIk8lYOB/PQ2GjIXoQX7WjqcfPovL+KOrsMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mpxnL0FQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299CF606AF0E
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 11:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299CF606AF0E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mpxnL0FQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so4938472eec.0
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 03:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644750; x=1797249550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=mpxnL0FQciW0Qp6I13RAYvF023GmNbD4x4bvv+rKxJwPwmD0pKKeh2DW/ytdYyPjIO
         ytRt22wJlue6YWrXxBIkH+TAldAmpBfGzuRtty8BozxnedCRVIHZ7JnL2KxGmGFxP8HS
         JH8Vc2wiuqHEjLN++qZW18mF+UyOGh6tQUbdQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644750; x=1797249550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=Kuin3OaMbOCM+CD+nMsQwEY8RvDpnaT1UX1pEETEQxXjvQtgN6GAaosDVe3VSxUdSp
         PkQIyBAmISnc/bmo9xVHDWSCYSqq6ep1Iv5FU9bDEDdRqIwYF3Vlu8lKGgnLpcYnEhMc
         WsnaiKSu6IzahnHtvE1oG7b8g6h6K2pXLN8H1HGhyf2d05YrrH12SE0kke9rDQqk0v3t
         RKcwqAPm6B8JCHRQEo4azi83EQ5hqZ9y+xjcGEtxJt2lIBAQELKqWBFRoIDuY+OVUmgi
         1gDPKCeam8MNHkU95zMGfW5SYS9n5MITDN4AS+T5IzgRufATV6zsnafDDjuXY1rO67RP
         Np0g==
X-Forwarded-Encrypted: i=1; AL+hErHmqd6JH1fTqIx4cnxKOKrFGOtzVJKmeAsDuzNmQglA2kWSrdM1ePvQzas1jdbvaA5l2XUlbGuAD1QrIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3tpgN0lCQzcvSVDrQcsWAgNjuQjEyStWIxDSyx4gQb1/XaF6J
	kkXKyuBL7g6Ltk4sRRP/px2Erfo1T8QJrEZJ+kDPMT6XwLFWK6DiCmyFyROmpP5NCw==
X-Gm-Gg: AZFdTZcULOHtMMza/OcfNzvMWPytMbmNWcIC6W7+2r9aouVh7Wm33nsTr3ETr8m0mx6
	O9er8KxjqUyOhmsSJZtad5Hjl+ECA1cHijbua/STOmzYnhgzyYlcNnF+PcN2lU9hEM6WADvEdfq
	zD7iUX3xkMprcS7UqPvdbQfIf3JKiCwECZyfGdUNv139//UMiCUuwkUFKQIHitMW2x2QvZQP0E4
	HmyDiLEWkUyNztaaSc3SfTjMgk06klKc9KczPEL1TF5rQsd7KFxzgLA4MB0ylRQnLOwaCWwwo8h
	UzD8B6NmVH8Ts3jqJMNKo1L/J+yjIcaMoE9VQGKhBjp+RsUugHK/MFrQAox6IZq/IMabou4iu9z
	fPeZVk4Y85SiJcXtnUxE5Mmcypg6QGbIDxtF1lmRZfTICT3RrZTKCCWWZj3eKH8DIoZAD20vsEw
	vGhr5XIiVVdd9g75jlu/QF1hmJk2Tn292QZoc6ldo0l2vqm3p8mGvFcGHvgv/C5QQ2Ocg6AOmOC
	WqFv99aWHHreRWLpTNZGQavM+I6UdDxfLMm9zb9zDGfu+hhkjEqMbHTcMRjEK+QLDPYfvqG1VyK
	5Q1Vw9xx0a+ClJ9NoJHdt/zNkthjIavuKEJlnRGCcYwGvmHtU2ZEITrY/13lQa+RUAihzcMmcKz
	ItowS2d2dLAxYsZSuXCwR/6bRx23U4RHtQ+KJBSY=
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr9627731eec.36.1796644750360;
        Mon, 07 Dec 2026 03:59:10 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:09 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Chris Wiseman <chriswiseman@google.com>
Subject: [RFC PATCH v3 2/5] zsmalloc: introduce lockless zs_class_can_compact()
Date: Mon,  7 Dec 2026 20:58:39 +0900
Message-ID: <20261207115852.49249-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207115852.49249-1-senozhatsky@chromium.org>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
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

__zs_compact() always takes pool->lock for writing and class->lock
before checking if a class can be compacted, which can be expensive
and slow if the locks are contended.

Introduce an optimistic lockless fast path and check
zs_class_can_compact() locklessly at the start of __zs_compact()
before taking the locks; once locked, the loop checks it again
with exact counts.

x86_64 QEMU/KVM (8 vCPUs, LZ4 zram, 64 MiB across 64 size-class
buckets, medians across interleaved boots):

                                            before    after
  No-op compact (2000 calls)               9.50 us  6.01 us (-36.8%)
  Partial frag (4/64 buckets, 50 rounds)  11.75 us  8.68 us (-26.1%)
  Contended compact + 4 I/O threads       10.27 us  6.40 us (-37.7%)
  Contended concurrent I/O p99             4.57 us  4.40 us  (-3.7%)

Suggested-by: Nhat Pham <nphamcs@gmail.com>
Suggested-by: Chris Wiseman <chriswiseman@google.com>
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index e4a359fcfaa8..6e4caf264330 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -535,18 +535,27 @@ static struct size_class *lookup_size_class(struct zs_pool *pool, size_t size)
 static inline void class_stat_add(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] += cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] + cnt);
 }
 
 static inline void class_stat_sub(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] -= cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] - cnt);
 }
 
 static inline unsigned long class_stat_read(struct size_class *class, int type)
 {
-	return class->stats.objs[type];
+	return READ_ONCE(class->stats.objs[type]);
+}
+
+static inline bool zs_class_can_compact(struct size_class *class)
+{
+	unsigned long obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	unsigned long obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+
+	return obj_allocated > obj_used &&
+	       obj_allocated - obj_used >= class->objs_per_zspage;
 }
 
 static void __init zs_stat_init(void)
@@ -1999,6 +2008,9 @@ static unsigned long zs_can_compact(struct size_class *class)
 		return 0;
 
 	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return 0;
+
 	obj_wasted /= class->objs_per_zspage;
 
 	return obj_wasted * class->pages_per_zspage;
@@ -2011,6 +2023,14 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	struct zspage *dst_zspage = NULL;
 	unsigned long pages_freed = 0;
 
+	/*
+	 * Fast lockless check to avoid taking pool->lock and class->lock
+	 * for classes that have no compactable pages.  The exact counts
+	 * are re-checked under locks below.
+	 */
+	if (!zs_class_can_compact(class))
+		return 0;
+
 	/*
 	 * Protect against races between zpage migration and zs_free() /
 	 * zs_rebind_handle() (only when ZS_OBJ_CLASS_BITS does not apply),
@@ -2018,7 +2038,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	 */
 	write_lock(&pool->lock);
 	spin_lock(&class->lock);
-	while (zs_can_compact(class)) {
+	while (zs_class_can_compact(class)) {
 		int fg;
 
 		if (!dst_zspage) {
-- 
2.56.1.987.g2ec0ab4260-goog

