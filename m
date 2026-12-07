Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644761;
	b=AFtTZNy+MbkWl18wvleNkaFhvxf/A9s0ha2zIbK7e6xW2WFWA+fE7ZrAbHKZ/CIU4x0A
	 YycuwRyXsf5GV5dLGlt3NJhpYyCdzqJ6IAgz0EDE1c/ccRaT1yFN7FDMBNgb/28tH4Q1V
	 dqGwlLu26DRrfZUVuQaxg7Lw9DTDBbLioRxAABTWbBNMn1EWWfbOaST/OFFVCWAXQeLgD
	 io8NOMpmeNWz0G+9UUojX7eUpa9uoA5v7y9wJUNZolGxXT+Gg8RvMhuGVF8lVl3dkpvSy
	 yQmbNkpikywaSwcKCbb0giRduWDXPU+xsKsFtJOCryVfS1b7igyZ+o1cmIoLdB6jdHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZeuZRwBuwY2pFzczyYfDXpEUHNO95b3a6NPwvbV/U8E=;
	b=I3Q/TcvJIWflKYKdxwWBTPozMoEivXJpr6HEEc9Og5ICV3rMLcBva6o8Fahk3tQyJ20Y
	 7mEM73HwMQtmDyhe9GI4xFGsyCEjq/LLT2zXJUXyc5Y7JJdwuuMVAnxTUoEdkLiwMsiil
	 eFiuCjc71bozA5lWcYEuGHV9OLZq+u3N69/DTr/GfwZxJV9NwglGMHTLN8ouxzuOth8mf
	 WpyNbdxxCvgNDwIzWrLtDidpuVTTU8SxD8djgqxdMSUDBzIBrlPB/5Vjj4c4Qe/If1bp1
	 yrusA8Z+oRgAu42Phx9T/htfIhPGm5yOk9rcUhWGL+A8+iH/0tEFAFZq5HWQNtTdUNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="S/ANHBE3";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CC4606BB55
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 11:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CC4606BB55
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=S/ANHBE3
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387504e1934so3469408eec.1
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 03:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796644760; x=1797249560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZeuZRwBuwY2pFzczyYfDXpEUHNO95b3a6NPwvbV/U8E=;
        b=S/ANHBE3NextuSwoHMqq9g81jGbud31aFTg0yWWyN9lb0wMZLLXHJu8qxmguuuc/1T
         59LVGCbfrXeXJQ2C9o8JTFA5wkFYEL9ly7tKK5QAoHyDfF2RAxuLzVol2nCYUwezdLYa
         P5UFFbzGTDkpqrIKyrpaXl0hHQR7VAxWsKzSA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644760; x=1797249560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZeuZRwBuwY2pFzczyYfDXpEUHNO95b3a6NPwvbV/U8E=;
        b=W8afo7cSVG58rN/Vm3lfyYwssCc2OqzKIDz+LFmAHjabc+d7QEtkPOyO42U2M93eYJ
         hFqBAeH9kW7Ilg5dTurI/MZ3bRakDwSNG84owrCAFmnplEYGUuch64wIJsDE8861/wA6
         4BIyvmaWH5uuANS9bQSZ+ZVPuO+4O9RXqkBATMVytdHEEbjLjtbqOZe+W3/5/T5p0RRC
         z675UtZzNOu+ykYzqXCKbnHMTMjKvJJS3IllEnNFRPbf+BV8EHSxUtUqUUEt0tdvterB
         rZb5pX2A6uzl36rHg61mdxzJ9QAOcepVajO8rKChnwhv1lWFh4XRuBhCVrdagpCJJmvo
         ojiA==
X-Forwarded-Encrypted: i=1; AL+hErEdMDdWynQyu+fSKKEMAgBYvDY5xRo4lX2QXLdckZgv05oOG+b7+2sv5LCXKM67FTbU2iPEPUDE4Lz55Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHd+3NlgaUrhckJ09pah/xkTil4g9IctTjUVi1NKC6R8eFmslDP
	jLUz7H3fA2T6BcdRqBdC5I06/i273qey0a6q/A6EaQ+lIXSy+C2N77oflM98Eu6rZiw9eVHXJ0Z
	xCEI=
X-Gm-Gg: AZFdTZc8Gf9Zc1VCLobD0sRCbGkHIfPQ0OqgHjsc1egquarEKDtUahw8Vr/3KMRv+Ag
	KR2gwWFI0ZjyW86an/8Vvfxesn4d8Xki3LaEUWcgFRajA3kCSDeuMwU/xmc36mVcDmxFscPnGQF
	RikP/rtpjh1ptSnvDwJYE3s9WLnQv2++wocL4zmYbMqxe2Ujsc8nqOp6DvJHycLXUzWmrwhLTxp
	SGQoGMpe8QbmPX3gD9IH5t76a/Jui02k7vHjEVPdQDq/OEPEWH2tiRM1i/ddwzjZGVY4jf8D967
	J4rE9ej2Y967PhbTHly7Zd1lwXe7yM/Wrsy6k8RiewEjd6cbKaPQEbNwPbuDRZIy++jxPWmLjdu
	2b/gP5fCIlAWB26OmPQhPh/9wNZgmBAOVWSUcEtKbxRWwxG648gvUCvktlM9NemKqvsLgvEB9FU
	A2glBKWXgYzXvhtimh8T9aP+iiYEkhxlCg0Hx/S05kz6fblNBym6f8e8izRSMQ/FMGP3EgwJ8ii
	TeRCPL1lhYUqGME/svZyRnXSuzYXYykhZWIMQk9Y4yEsfYxm6w6Y6FHZIIG3YPQqm0gQlzglJR+
	vfucRwlvTw2iU+uAjXpEK+4ucDXLN1OLlVqYEDmNCBc0HOt1dIoELSEaNIQpDY4rjyAJfzJux/W
	KYJImL3mPaZ+T/FpQAUl9oj3KWBzJ/QEfTeDVvFM=
X-Received: by 2002:a05:7301:da82:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38752188447mr10211178eec.26.1796644759406;
        Mon, 07 Dec 2026 03:59:19 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42648223eec.1.2026.12.07.03.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:59:19 -0800 (PST)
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
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v3 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Mon,  7 Dec 2026 20:58:42 +0900
Message-ID: <20261207115852.49249-6-senozhatsky@chromium.org>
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

With a fixed 5s delay, long stretches of below-threshold frees or
contended compactions that free no pages still wake up the compaction
worker every 5s.

Follow mm/compaction.c's defer-shift pattern: exponentially back off
(5s -> 10s -> 20s -> 40s -> 80s) when fragmentation is below threshold
or zs_compact() frees nothing (including when another compaction is
already running), resetting back to 5s once compaction makes progress,
the pool empties, or the threshold is changed.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 39ba2d1f051a..cfd9a2e2cb2a 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -43,6 +43,7 @@
 
 #define ZSPAGE_MAGIC	0x58
 #define ZS_COMPACT_DELAY	(5 * HZ)
+#define ZS_COMPACT_MAX_DEFER_SHIFT	4U
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -276,6 +277,7 @@ struct zs_pool {
 	struct work_struct free_work;
 #endif
 	unsigned int compact_threshold;
+	unsigned int compact_defer_shift;
 	struct delayed_work compact_work;
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
@@ -2156,6 +2158,8 @@ static void async_compact_pool(struct work_struct *work)
 	struct zs_pool *pool = container_of(work, struct zs_pool,
 					    compact_work.work);
 	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned int shift = READ_ONCE(pool->compact_defer_shift);
+	unsigned int next_shift = min(shift + 1, ZS_COMPACT_MAX_DEFER_SHIFT);
 	unsigned long total_pages;
 	unsigned long pages_to_free;
 
@@ -2163,21 +2167,30 @@ static void async_compact_pool(struct work_struct *work)
 		return;
 
 	total_pages = zs_get_total_pages(pool);
-	if (!total_pages)
-		return;
+	if (!total_pages) {
+		next_shift = 0;
+		goto out;
+	}
 
 	pages_to_free = zs_pool_can_compact(pool);
 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
-		return;
+		goto out;
 
-	zs_compact(pool);
-	/* Drop any timer armed by concurrent zs_free() while compacting */
+	if (zs_compact(pool))
+		next_shift = 0;
+
+out:
+	if (next_shift != shift)
+		WRITE_ONCE(pool->compact_defer_shift, next_shift);
+	/* Drop any timer armed by concurrent zs_free() with a stale shift */
 	cancel_delayed_work(&pool->compact_work);
 }
 
 static void maybe_schedule_compact(struct zs_pool *pool,
 				   struct size_class *class)
 {
+	unsigned long delay;
+
 	if (!READ_ONCE(pool->compact_threshold))
 		return;
 	if (delayed_work_pending(&pool->compact_work))
@@ -2185,8 +2198,8 @@ static void maybe_schedule_compact(struct zs_pool *pool,
 	if (!zs_class_can_compact(class))
 		return;
 
-	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
-			   ZS_COMPACT_DELAY);
+	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
 }
 
 static void init_deferred_compact(struct zs_pool *pool)
@@ -2202,7 +2215,7 @@ static void init_deferred_compact(struct zs_pool *pool)
  *
  * Deferred compaction runs when reclaimable pages reach @threshold percent
  * of the pool's allocated pages. Setting @threshold to 0 disables deferred
- * compaction. Any pending compaction work is cancelled.
+ * compaction. Any pending compaction work is cancelled and backoff is reset.
  *
  * Context: Process context. May sleep.
  */
@@ -2212,7 +2225,9 @@ void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
 		return;
 
 	WRITE_ONCE(pool->compact_threshold, threshold);
-	cancel_delayed_work_sync(&pool->compact_work);
+	disable_delayed_work_sync(&pool->compact_work);
+	WRITE_ONCE(pool->compact_defer_shift, 0);
+	enable_delayed_work(&pool->compact_work);
 }
 EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
 
-- 
2.56.1.987.g2ec0ab4260-goog

