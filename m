Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546961;
	b=Q1nIxQ80W8sdJKChzUSXUHD3j8USIxWUuothm453CpVv2kFDjdGQzdSem8+fwqu1xmwE
	 ki+US+OX96+vzgAzj6u124N1FxbEnt/0H6zzJFG86zNgvPfCUXQc7c10X8yDJ7CKQrE/V
	 zXM/sTKQYgfbGQHflKUDWCgWuApj4SrgbuGrsh0sjfrB49/3NWbzDE2+2Kq0XomCagvZY
	 WZGyH/eNYpOughckCLUBbV2apzTkKkX/mCs6njzrTI6WK3wn9P7QA/Aeuc0lY6s1vsA6Y
	 3dsBwLGgARnpwE7PJqlMfhoTUUowJe3uj/RtZXP5Krhm6nVYePi/5XYLTtD435kEHFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
	b=FQyLrFP2xN4tHE8wKK4avlKDq5tswmz7sTqRC65OvclRrJPZ7tZ6tnY4tIhPd8cYGlvF
	 Hgxl1V3CQRpD98yL2gZwYaIpBMaGwfIKd7ZKd3X/zmhmV60dzFcx1pESOh8ar5KtptaGt
	 ANHgqJpZmV36892Tck4aQd0QUl8Af1wGNcqubshlPIpHCoI6SrjoIsmz91hCKQfiIjoWD
	 p95oHqwKRO5wqTHem/C0K6QHAOdkBpAnNkFj2bXD/3pOv5DPjoRQGEt5r5EdWG19yyAoG
	 XQe+xxTvSYj4NKoNyMiPy+LFbNLwOxvpERmUX1h/TBTRuIvxVV545heLBwSofRKzikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UPm3YdHi;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38E4606A31F
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 08:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UPm3YdHi
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c71feeeaso3017957eec.0
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 00:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796546960; x=1797151760; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=UPm3YdHix1Mobn4KYGxzmkCWAeyMkiPuFEHL3UmptCm/RIUIxZo8UvDzC9lSP+jguM
         zJLVEbYEyVJ4mvSZAM/T9PNBLnGpQ5hn5iucp0AnMWg8UiVVOx+Q83sKdL9mwX6pAKIv
         U3Ng6CPrwXmtZEAFM1FyFFRwDGu2HUZGHe854=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546960; x=1797151760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A7U2Jbji0rlgPA29mGqM7xcw5Bdh4gtNq0aU1GFUumg=;
        b=QJhtmyb3gCTjORfxaTkkma2sbU4JTu6R9SbPerl8U19f20pzhDQZKqmuzI+bF7egYX
         H7J60KewaTdaCIciFD64D8eVxBTnpF/bFth2N3ZWmABB7f2Xh2RJWFQxzw1AG/MC3Gm8
         3ZCvcturyhmR55Fp9hETgyic9CD0rO0s/DARPK4dZIDOu7VLwW233bsNPgMLyzTps7tp
         hKA3NIPv9vyMCsgnK7O2o1iPuLUjrreHtfglwq8ddKOeNDBaNbRSWSmndsltURpWPsnU
         0GIZvtB22iUD5E6AwySAb2OC4xfNZgriKK3CEKcwDgKoH2n4rntTxL7QVvhNJPwERn15
         7TYA==
X-Forwarded-Encrypted: i=1; AL+hErHczKnBWFHBSDg3N0ZeORsiLl8/dVo+SiYrI+2TwR84oYcSn3TcPtYF5Czx4XeSm0ZAE4VIpc2B2rCacA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgvR32GIw/BR1KnXmyzvkVmUKDFJWanoxkJyrmSJFfvXTvEU2A
	ysR3hE1DSLMcK8u9h2HBw3eqsK7oczdkeU3AIQ/q7Q+CdUrs9bBLVwl10D7xZ5E2Rg==
X-Gm-Gg: AZFdTZcl8Yiun3ReY7xu2mvtcpUaeYwvNYYxEb17/ipzikQMQ50uil+Q0A98gz1PLlJ
	lOG0YwGrhzLG/DEPcpUiF+sL14Qe3yGVrVORY91dl1XVTRHsx6dmy7qUS2XCknCVogCxWzS6cOz
	9t0qSRK476JH1+5KP6C+tSDmxOXhf6W8oICc7RArTfp1QzVA3CCNb0LXfzzXMF1W4y658hM2Kxw
	iDuq8oZDjEsUhAvLPHH7C1a3pAKivbxCTSBMPWwqbjH/DsM4FH6jvFgPNahXgGkMAsR6drBVySD
	z1GTcVgKFBSoexMDW0Lx38K2aMF0/OSbU5YuG31HQ6XEjgOLgVJod8Xq7kvDY7TNEK6GHB16adH
	KDhtMt1zQU7f/X1CzQodU2BsxI6tPr71O0uRJTMGgzGevhWtiNdhhZR6a4qaDKFDnyPBSTrTSCA
	lda2Y38vkiSbgsU4eKS6ioOmnKhAWojCQFsSMbvzf0qezp1g0R5m2oTAOp1pQqcDRr+HpMWtlYR
	LfVXzGxoFbf0VTsIv57f3e+tuxBabEXmvzES2pAX4voYfkxXyOfn1A/EkGj+rJ945D1hBBm3BoE
	gF2V0ATthgoVG+Npr43LvooPmalTwZ1CbyPShbZibVqI3K1HJ2tLO3nivF0NXz1HzizARhghVJv
	bCK2JmS90WSCGUR8lnAY=
X-Received: by 2002:a05:7300:c8c6:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-3875219fe35mr7575641eec.20.1796546959789;
        Sun, 06 Dec 2026 00:49:19 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm28289274eec.12.2026.12.06.00.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:49:19 -0800 (PST)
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
Subject: [RFC PATCH v2 2/5] zsmalloc: introduce lockless zs_class_can_compact()
Date: Sun,  6 Dec 2026 17:48:51 +0900
Message-ID: <20261206084905.2849666-3-senozhatsky@chromium.org>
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

