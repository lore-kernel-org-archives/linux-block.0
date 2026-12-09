Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798779;
	b=BvvV763xahMcMIb0NBxbk5hVDcbWMyGGIaI3RQB4JexwO37JY2VTbu7HspPWAKmY6MXy
	 88p0n555lE7iihqc8RmK/VSLMxRMil+xWM4jGK4k67P8HA1J4MMjW1SQMLZ1piLZjyK0d
	 wOSaa4b4vUOeUMltUlXMTrQQlA03k6pCHUaSNU4S9Kkc25Hte8qjgy031Fmj/EXgF/cQg
	 j7VfX1GkKlOw12POBUzCul4EfQ6VV2UBedYbObB2nTmmwqgt5nN2h8YIoyKjyf3EVDbAC
	 oRpMEynyVhU8X9zKkKDMJSe8/htHC3NRsn60Ha9Bg38yius40jQ7i8INQnedgF/rM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=bxS5BMsqagZjsuIVnwhsb7wzkW4iqcL/zFoQKXuTEJLoi9ROmzgcz5A8jSva1RRhCsXy
	 HjVpcljcoG56XtrblFPeQhGsRf7t0E2QBnLrg9EWSG4bF9zTp0oYNw+EiWP6qA958qYLC
	 m4AZQIgwVcwFMHAkXUWoG+n2jtQ6nqPm9RJn3eArsLCLSCGdyHh1SoXd+oPS+t7JBNHzQ
	 1OmmyNEwRLhL0yS/0mI1M0N1wv+b6I9fnGaXvCFfLh0/OWqLeOY9Xbamv6Bj8C+FR9GI3
	 2gyNAcTVQHdkFNyBJRDQZYy86uyzl/PPqp4+r0W1aZovvUSBMxmMYLeJjBdMgR9sWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bFXMtiob;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D1B606A33E
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 06:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D1B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bFXMtiob
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04f61282dso3391325ad.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 22:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798778; x=1797403578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=bFXMtiobYgYGZrFIkIaRXHW6uGuK+7CbyuHbgpJQuq94EG15r8guAo5eGCRTNWMk2g
         lVNnIAf8jYjOVRfhpPI4iv+1QnSe4o/Wi9NdrTmGmyjbrlv2G+jwA0EF5NyRb1Capvwk
         JVUR05+IFvSBT7GnMga8A6ZWctE6K/vMy79v0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798778; x=1797403578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=SGScy081Aj/1808isYWHq/B8gP8zd0Oyh8ByhYetVAIRqibuxk6TEnP+gCRe0Ldg8g
         zWQ8yiOtMvPp8YGCP8rc6RpaPyN2710Qum5vU27Ph8mdY2Y0a91n1pGPkxwDo6qaaU4B
         EnUG72cWJ7dwOu46g1nT+mF1ToSGRsGLTh/laPxh3kfXh8C5cr2TR1pvmcxsnuS1E2EV
         mblo4j82iu0h4PcLUm6xVv4WtksRX47l0KFJv8WscpLHU/BvMPZ1Dw33+s31uN/eCBSu
         lpwn3ZClM4ovx5vkBE3fHSeQWNewjTuZ3WoWKrPvsgALX8spojGzr3TJTErjKpdDId3u
         XaNw==
X-Forwarded-Encrypted: i=1; AL+hErGQXquenxKKcRgRj1jRdhV1WuOeiFBA8v6ms54xThKfPLh0guggEEonHaAMc1InMpTlrlMnRnA3q//VzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfqu118WF8CuCV0kggUwhC0DPcl5cxKtgBbwmuxx3dY/t0peNr
	MxiDKBVmAFHMg6Qi6BNt/dtPCqVhIm+Jh1zBasvNbPKzi0b6VZ8EAtnLCbQK7TDfEw==
X-Gm-Gg: AZFdTZdHIV5IcnfCpfikzEHwI87zhM+zmhV0SfOirbSHs1f9REnKemR8I/D/KqsOz/z
	RxzeAg4JhQFupbIW/ZKXc/vT9pHJI0avNZFAiKRiKx1ukfenbeu61T83FTXtNlXNzKtzKavq4/T
	pXdmgbB0aDcEHUzZnAdjMVOqI5i1LWLMbgTL+2KjUbHYEAxECfVCKtlMYnmGqISQsoCrF3zYmHU
	GXvBg4TftLY5wOGsmN3VJictbIjSeHHUUfWNUr9bH8RII5PLksclsK0csS1dAf4zYSVb8220jS/
	0MEhx+5wQjQmViwQ8wThXJFVyO7blX9S1MWd8Fh85gyWepmsf48GFladCOXMNxLLCEoUQ5lPtw3
	0y9hIR1KS75fet+uUJDqM8sUY7Dp/ZLywbFxyj3Ae9R6xndGYtjstAiR2t66soGF7d/roI6/0/x
	zTOZXL04YDG5ZcilZXqE+iIgi3LbQfoeHBP+0ffea10e4JAGapKWhhwSfCqCjNlXt6oNj4z7HGD
	hICFPuPV/yZISISkS4obTCJLIJoN+qS2CzgHajam5DMAGXoQGh+ANG7/U737EJC2kXNNfFOgdaA
	4sFZVtiLDZ6nybNssIw4pcS7jA5avsZRz6Xks6+/N8bUEbWkdhMoip3LC6e0uU8OqF2QxZS8D2w
	47Zykv8CXyG15dlab
X-Received: by 2002:a17:903:2f48:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f42c573204mr16656065ad.59.1796798778196;
        Tue, 08 Dec 2026 22:46:18 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:17 -0800 (PST)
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
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 2/5] zsmalloc: introduce lockless zs_class_can_compact()
Date: Wed,  9 Dec 2026 15:45:39 +0900
Message-ID: <20261209064551.1637354-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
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

