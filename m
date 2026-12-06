Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534980;
	b=xrXUkbNOI21xterJMRtkxEbqruQNIAm1lHj7skHg+cXnA0PKZoRm3k0SoHFsIqtmVJ/9
	 B0MKkqQv1vtXiIYqtu38jsr/RfrUGPcqHiKCmrhhsS9tN3yill5UxPTQn7AZLpvkbnHXX
	 coGZMeKiFyGgYsLikXr9SN7Y7HexWB6Tl7uXJurB7rsWXKNvsQMooke30oL2wJ9+qT/Al
	 R5bzrPfbzniCgOAeNhN6MYn6/n99L5bCjkCBuDD+ZLeFzvuLoaLlOnXwtj934ZG0pngCb
	 0an6YlEN9XZbhXn9O1FZmSt45HTrV9g3CnpDAP8bxWJKPSP2Lc0wmQ6nwKVVvQmGAfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LOS9zAvr/FHOjc2YHdSbNivTn3yt0+m2Yn/Z4aN7uAQ=;
	b=qDGVHGp9tq8eYzzMEcFNjzgTYIttumI/SLtnKoffqWJyQl0GsHQRCozn8Weqsxe6DoM5
	 1MS77jZjpE8wtVcvPKPRXNvBorZelDGcwH1CnPOyJVv9+3MSC79YcyVCt/GbCLjLTNdkS
	 K70J+1sZpd4iMb0l1i++iDNvYJkNcyoVe7wmjUzVcNVQzYvaDOT5IC8ZZwVKKGO4pe6Ca
	 If1ltEanvFt11NS4xee/sZ4eKcZf8ybj9ynboYyy+y4dgI64jmqnaxQ3kYr/KIjO9+5E1
	 y1iMOSXRG01jsh9fFEc882+Okn0jjR+n64Oqt2yCP8yTpxd/vtB87CUlRTruW3n7a7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiLt7otG;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4394A606A33D
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 05:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4394A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiLt7otG
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso1082019a12.3
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 21:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534978; x=1797139778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LOS9zAvr/FHOjc2YHdSbNivTn3yt0+m2Yn/Z4aN7uAQ=;
        b=qiLt7otG9mY5/OYKrA954SQAiMTsI2cHDKuAACXbhmc4jmk0IKTWKAoMujLWaSd8ql
         b89iIz5JleZWOq1eR3Oqb6idja9Tr+G22jnbI7ieePN8YACEEGeY2Ja5/zmv9VK0wBmc
         bwjEqqnYuS5CBEwuYk/VbTLiZJGSSwmq4TUdXAQLP4Y8oQVdTwSnWyaVw08d5wuSyiGB
         bX2OljC7alE2iXHXZH8JWMfU0ut+E2evm6Vw64kANvVMYtarvsFA9DZbUVws1U/kWO+A
         O4/lqPCIAJrXUakQpZ2PHbQh7AfXUnRMkRUSVJ3x6Dl3Zq1+WjX3xXcdlPXE46jlMqU/
         HGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534978; x=1797139778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LOS9zAvr/FHOjc2YHdSbNivTn3yt0+m2Yn/Z4aN7uAQ=;
        b=OTL9a7VUNmy+sM8cv1jjwoXfxemHZUagzxUyJ9lYsWe8A+hMhL2JOi0OFQtUJObSLK
         jssI9lqaOOnus1QvutqA8Cc7w5krpjK2fedEznIuX13wDaLug/D9SYqQbPLVYTgCRp7F
         quTLGik0kFU6pwW8rSsAgbm5JS2CTt7rIW6fgt78+4H8iEQE2+EvEggBA1J1bskWzZjw
         WKQKlHCCvtCKSwDM/1zK8f9d/Ec7O0AInPPJ2Lhr60P7UkB0HDKXvc3soGjek2vlQwU2
         bSN9x7gxwtbZS+LRsrlHgt2KE0wFr0va09NqcopOIu6AplrWNTIORN8pVgZjzCZnvn9w
         Jwzg==
X-Forwarded-Encrypted: i=1; AL+hErFg8wZICKUMPa+lKFp9NLFkSOXyR0cqK98cylwjuJl5fRPPXd1T6fTXcmbWcPwudWgiQc9rckk3ld0Lxw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/bk/9oPz6axns0BVvIiJWZa6E8szfel3uATGENxtJ7xiYH66Zn
	7361EXA+M/Y1wYIGHe6XbhMSvN1PKNM7nwLTarmYjkxJRcos43g5lN+I
X-Gm-Gg: AZFdTZe++C3srbiCSboTPjTkaGLzy7vryi4uYBYhUhP4u2G/4NUJv7Z+wSkbgjD8cyS
	OPeiHEwn1IpHVSnc9oTk+lM/Z73/zAEcol4Sbq5X4BNvt+Sc81K3CDMk/f8D42BkIMNVsAHCKVG
	GYKtbv7ULhyMvaVUJ4lpfJV07LmveqqMecudvHck7xIXRcjkz7RCA9jAF5Nqq8LpDIjLKbcdVRM
	C1gRiilqLNc8jCJqWEfkk5dcDS8wlqF/tIEQtBeYPuSIOMaEhhBBrbkC1aAJj5joLIKcjCktBuu
	Iup5Mp5avjQ/2W7wwTmUqfGGpOwFqrhju0Gue1Uy/9eCJh8G4KozADAtOgVtvRJWkshiOvso+px
	yvaxi4+OejwfjlIhbFh+WePiZ9pcZ+U6VNsej/Y6OYjcMuVlImNNrnUzsqqx4p1aXnHfyfS7LeL
	Cklu07qhrsHPqkcIp5lT4+VQgsMu0ziFRIC2lPY7UkcIvAg7ogHn/Nj6nducknZ/TzzNp8lNaVm
	rtWpSz3jthV+WNB9ZUCoaK9/B2IKUzI3FkFS3JzuOBBQmQ6wso0dWarx1vKc8JBwaA3I6/wmpVV
	n/+Sgx95suI0ySSZHNGUgjmah3FfkIvarcnccszF6IYYk92PIA==
X-Received: by 2002:a05:6a21:7e89:b0:3eb:a7ca:4d78 with SMTP id adf61e73a8af0-4155eaf5380mr5980679637.8.1796534978434;
        Sat, 05 Dec 2026 21:29:38 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm3347478a12.15.2026.12.05.21.29.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:29:37 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Date: Sun,  6 Dec 2026 13:29:25 +0800
Message-ID: <20261206052928.1523132-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org> <20261204035642.582133-1-chenhongfeng0212@gmail.com> <axTcYGKlBli05jpe@google.com> <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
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

From: Hongfeng Chen <hongfengchen@xiaomi.com>

On Sun, Dec 06, 2026 at 12:58:53PM +0800, Barry Song wrote:
> On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
> >
> > How about __local64_add() / __local64_sub()?
>
> Makes sense to me, thanks!
>
> > Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
>
> I don't think so if there are cross-CPU reads. get_cpu_ptr()
> only disables preemption on the local CPU and doesn't prevent
> other CPUs from concurrently reading the counter. A remote
> CPU could still observe a torn 64-bit value on a 32-bit
> architecture.

Agreed.  How about the below?  It reads the counters under
u64_stats_sync.  On 32-bit this keeps the 64-bit reads consistent.  On
64-bit u64_stats_sync is empty.

---
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index cadce71c2d2a..820e693f0593 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -106,7 +106,9 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_add(amount, &stats->stat[item]);
+	u64_stats_update_begin(&stats->syncp);
+	__local64_add(amount, &stats->stat[item]);
+	u64_stats_update_end(&stats->syncp);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
@@ -115,19 +117,26 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
 {
 	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
 
-	local64_sub(amount, &stats->stat[item]);
+	u64_stats_update_begin(&stats->syncp);
+	__local64_sub(amount, &stats->stat[item]);
+	u64_stats_update_end(&stats->syncp);
 	put_cpu_ptr(zram->pcpu_stats);
 }
 
 static u64 zram_stat_read(struct zram *zram, enum zram_pcpu_stat item)
 {
 	struct zram_pcpu_stats *stats;
-	s64 sum = 0;
+	unsigned int start;
+	s64 sum = 0, v;
 	int cpu;
 
 	for_each_possible_cpu(cpu) {
 		stats = per_cpu_ptr(zram->pcpu_stats, cpu);
-		sum += local64_read(&stats->stat[item]);
+		do {
+			start = u64_stats_fetch_begin(&stats->syncp);
+			v = local64_read(&stats->stat[item]);
+		} while (u64_stats_fetch_retry(&stats->syncp, start));
+		sum += v;
 	}
 
 	return sum < 0 ? 0 : sum;
@@ -2914,8 +2923,8 @@ static void zram_reset_device(struct zram *zram)
 	zram_destroy_comps(zram);
 	memset(&zram->stats, 0, sizeof(zram->stats));
 	for_each_possible_cpu(cpu)
-		memset(per_cpu_ptr(zram->pcpu_stats, cpu), 0,
-		       sizeof(struct zram_pcpu_stats));
+		memset(per_cpu_ptr(zram->pcpu_stats, cpu)->stat, 0,
+		       sizeof_field(struct zram_pcpu_stats, stat));
 	reset_bdev(zram);
 #ifdef CONFIG_ZRAM_WRITEBACK
 	zram->wb_limit_enable = false;
@@ -3128,7 +3137,7 @@ static int zram_add(void)
 						  BLK_FEAT_SYNCHRONOUS,
 	};
 	struct zram *zram;
-	int ret, device_id;
+	int ret, device_id, cpu;
 
 	zram = kzalloc_obj(struct zram);
 	if (!zram)
@@ -3139,6 +3148,8 @@ static int zram_add(void)
 		ret = -ENOMEM;
 		goto out_free_dev;
 	}
+	for_each_possible_cpu(cpu)
+		u64_stats_init(&per_cpu_ptr(zram->pcpu_stats, cpu)->syncp);
 
 	ret = idr_alloc(&zram_index_idr, zram, 0, 0, GFP_KERNEL);
 	if (ret < 0)
diff --git a/drivers/block/zram/zram_drv.h b/drivers/block/zram/zram_drv.h
index 1fbb00dc2c29..311cea397f6b 100644
--- a/drivers/block/zram/zram_drv.h
+++ b/drivers/block/zram/zram_drv.h
@@ -18,6 +18,7 @@
 #include <asm/byteorder.h>
 #include <asm/local64.h>
 #include <linux/rwsem.h>
+#include <linux/u64_stats_sync.h>
 #include <linux/zsmalloc.h>
 
 #include "zcomp.h"
@@ -111,6 +112,7 @@ enum zram_pcpu_stat {
 
 struct zram_pcpu_stats {
 	local64_t stat[NR_ZRAM_PCPU_STATS];
+	struct u64_stats_sync syncp;
 };
 
 struct zram_stats {
