Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546969;
	b=CgYKt9PhmKKbZr5np30LqR7eczaBLRLXmXjwZ/FvSYygk5L/dGy8hBFlJJDpnc8+WgVk
	 01pEZ8rzRzup3C8L9wPpJbDAD5duZPXqFOgFWq310YrbdBS320bEwcG4Tf7zlTMQRtWe6
	 wT2i/s7iJ5ZsxOuq43msJkeC+LX4AgQDommB6KBoz4GNcmI7IH/4jGCbnVAmS78XRFMgk
	 bc88bOSBSHxr1+dOCd//10jc1Psgj6+fobWhx/M8N7B5QAMit8pbDWk3tHiOvo6ngda9Z
	 33Tq+heVMGrPEkWjom6BKbqHiJTxNqEkwiRNuA/TiXzQLRUEreRD638FpWyuzTF7QEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nLAa9+tWYNV0YyXc5Y4tXCwlXxBFCUvge8+FJHH0+2c=;
	b=sQlWkb03F7vC8Vj2m7jY9mEDFAXJz4Pww0Y4NlhH8phkgfJcbv4VK3sT13DPffJP/8VY
	 y70DQK3zF6EpB5XWqQSLgCbaF/muSxxB20ISlqYs1k07bUs0D0zxkHmhDmIJbgd3JVBWd
	 OHR1iFs51Vgfvza7BLbtpTzC9j2CZbQtqhf2/f7wxgXrcSQFyPmQWEXAX+rPr0SCWfA6s
	 drol59QusrjseJpAO2q0qdN4WDERIAPewTU/0L/8V2+zKTkEH2DdAMnMmYkGjqNeUPoQP
	 uiBJA5hRr+yr+j2qxd9OqK6dBo/vC+6izHHZX4H+akbn5HuCDRa7leqhLa26/dabIag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FIepfdqv;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5868606A337
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 08:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5868606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FIepfdqv
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso3438979eec.1
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 00:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546968; x=1797151768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLAa9+tWYNV0YyXc5Y4tXCwlXxBFCUvge8+FJHH0+2c=;
        b=FIepfdqvm+B9SYqGjrEuy59ynU/AuYhFk3YTzPbLjZ5KP9pHbUsWgI8QH8CS9l1B/7
         EhmcO9j+WP61eCgBg93IK+Q10bs2kTl7mhFloM79JcKiLOcRwokh6ti6t49Jkszzjtsv
         609epxND5szz32ZIBwZGhcsKZKe0EH5Wz1XlE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546968; x=1797151768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLAa9+tWYNV0YyXc5Y4tXCwlXxBFCUvge8+FJHH0+2c=;
        b=Pcc5IabCg+AqvBUZK7LdBXNmaYy7OnNP1qTHGHxMEu5DODZRCMn6QOrkl4z547DFaH
         W5aEI7+0I6zwJrK8WGozj1gc1sqRG+fWf9VPRNtFC1HFU1HzmJEzm2MHHM+NvCNIvTw+
         PKwgS1hlDd9/N7RAklIEm8chGIdNrxmibGwxbLy0SL+I1pQEsV3/FmDrlRzE59R3+rJm
         /u08HJG/+NnEVWwUP183uXLLjtZEIzJ2UXEyQMD5wXnQ1aj8XeEX8uymcHZ5c03tB1Mx
         /nlITgeHDk3qnZQMmWbl3yLEhZQLkxi/7Xa3qOWQrMB15/s/yqHzhGPLJcUFmQ+NwNr6
         IiDg==
X-Forwarded-Encrypted: i=1; AL+hErFfFYboz0Xswq2Z9z9c57F91DYm95SB47cBoTLZQbhwR/lbhl1/sVEJTgQtNrz5k0itUqVxB4e6UjP7gw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8rfU63HJNhmqRRx9JgPahdQg7kwBFPCnSXXXo4Uzs6a49iIXM
	5btQS1hI88tTEB/1Q2ZucDrxMzHCPHfDRFwc0yJcAfVtDMKt8PhBEw6qYVXfguj3Hg==
X-Gm-Gg: AZFdTZeE/2VILtp+mlmaigkyzbYRg4Kb8Ly8lK/d6VK511DXql1ebFbwsp7Ad8GAmv8
	IaeugBX5OLAmskwgkSrvifgakNS4DiWPUy+IN+EMpPL58WRLMwvnzDpuw402ukjG+b6LVahbj30
	7SG1I2o6urLJ3fJ/xh0mKlbZXrGvuQ99ZgFktApCTM022z3PFoE5Ny8SpYkpSA2PQV7IP73GAC4
	9WSPNHMYPrtvajWdD89lYtfak04twes7LgV1j3IKfeyedenSSI9Du2l2d3AvvarWnW0fIjbyzwu
	Q1JWZQMXRfZRu5uTjGl0BQyQw2KaL4T4ukX/Pv3ZYpYbUv3H9oTLKIjdc+if4lelR2C2QDAzlij
	YcFyUrDalgmgWCS5vOArxYctx64BjKDtGf2UUVGrKe6M09E7JjTSITbLAdAGfu2JwY4l4oKXUYR
	XPVUwXmjjCNXQBvapAedKrkjAxf5GBwuecRyPrcAnBTG1BzCjLPlJBMOBKsgLT2qITTQ4FiTTU/
	+l/3s9EPJKtJ/JHZNEY9bNNswWsfWHdE+jecayJoVzyZ2smF1R6yf8pTIjmhzJynpZSjorx2Va2
	rcDCoQ8dE9cb9cSFDewLJf1jLi85LQIeogl7aqJTVfxV68kU7EvhyMcmwlniElUWacsbOFHISCo
	8k+dh+O+myflOc+oYpQ==
X-Received: by 2002:a05:7301:5156:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-387520ee706mr7682472eec.6.1796546968117;
        Sun, 06 Dec 2026 00:49:28 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:27 -0800 (PST)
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
Subject: [RFC PATCH v2 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Sun,  6 Dec 2026 17:48:54 +0900
Message-ID: <20261206084905.2849666-6-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261206084905.2849666-1-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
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
(5s -> 10s -> 20s -> 40s -> 80s) when deferred compaction has nothing
to compact or fails to free pages, resetting back to 5s once compaction
makes progress or the threshold is changed.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f5a0f9cd4393..5cff1eaf364a 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -43,6 +43,7 @@
 
 #define ZSPAGE_MAGIC	0x58
 #define ZS_COMPACT_DELAY	(5 * HZ)
+#define ZS_COMPACT_MAX_DEFER_SHIFT	4
 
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
@@ -2156,26 +2158,41 @@ static void async_compact_pool(struct work_struct *work)
 	struct zs_pool *pool = container_of(work, struct zs_pool,
 					    compact_work.work);
 	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned int shift = READ_ONCE(pool->compact_defer_shift);
 	unsigned long total_pages;
 	unsigned long pages_to_free;
 
-	if (!threshold || atomic_read(&pool->compaction_in_progress))
+	if (!threshold)
 		return;
 
+	if (atomic_read(&pool->compaction_in_progress))
+		goto backoff;
+
 	total_pages = zs_get_total_pages(pool);
-	if (!total_pages)
+	if (!total_pages) {
+		WRITE_ONCE(pool->compact_defer_shift, 0);
 		return;
+	}
 
 	pages_to_free = zs_pool_can_compact(pool);
 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		goto backoff;
+
+	if (zs_compact(pool)) {
+		WRITE_ONCE(pool->compact_defer_shift, 0);
 		return;
+	}
 
-	zs_compact(pool);
+backoff:
+	if (shift < ZS_COMPACT_MAX_DEFER_SHIFT)
+		WRITE_ONCE(pool->compact_defer_shift, shift + 1);
 }
 
 static void maybe_schedule_compact(struct zs_pool *pool,
 				   struct size_class *class)
 {
+	unsigned long delay;
+
 	if (!READ_ONCE(pool->compact_threshold))
 		return;
 	if (delayed_work_pending(&pool->compact_work))
@@ -2183,8 +2200,8 @@ static void maybe_schedule_compact(struct zs_pool *pool,
 	if (!zs_class_can_compact(class))
 		return;
 
-	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
-			   ZS_COMPACT_DELAY);
+	delay = ZS_COMPACT_DELAY << READ_ONCE(pool->compact_defer_shift);
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work, delay);
 }
 
 static void init_deferred_compact(struct zs_pool *pool)
@@ -2212,6 +2229,7 @@ int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
 		return -EINVAL;
 
 	WRITE_ONCE(pool->compact_threshold, threshold);
+	WRITE_ONCE(pool->compact_defer_shift, 0);
 	if (!threshold)
 		cancel_delayed_work_sync(&pool->compact_work);
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog

