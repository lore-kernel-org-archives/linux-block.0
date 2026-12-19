Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686524;
	b=PQ2G0IxEr6xXMmNpaveWh7Cz2JXUltEpwztnOM/YhTtSVQbMMhu7T1umUnrY6PyNWak7
	 zUe14afQeeGuv+4gjDNgjPSxZiouexkYr2YxV5A5n0Ps+AxptDYNMTLhQSy2UslFiYebE
	 PiJvoOkFo7scOcqYwPj2oDrm2hF8/ifq1gqbIahRCwYGn//AG2enouvsxm/Tj1Q00mNUo
	 r0Lf9muWiKWMoXlKfByv3yuDfi4siW0EYHQWwoNC9YokwvRbnG/19cGgm5OCyxGDLRckX
	 4AgtrXyeCjno5F+m7s9UqatWpQlER2ld+pOg9qnClFM1KntLmW1A7FSrxfvndpsPG6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KB0f3gM8diD8TWuPNXHjZXMMvqz5GRdYg30QcR+/LqQ=;
	b=XNV8Gyqk03d8hvxIKKridynX+04IGTkWgmGDnqaYymzyTNVELyC5fZkpxAvWEO14uRSu
	 XML3Ar3c0EYN1ZMmM7umjOfZOsf+cohY2kQpkXxWdoOxih8PPeGaBRIKoHf0DRRZ87OGR
	 CAVo3RkxZcgpwvrT3ViuIiV5Gjcq6yh4GD5ZgzKNslmF3eH6UiW/wJCIp7IcHRs46tkXG
	 gl6xVmkMvKe5wWbqgHgdsVXMGXf6wblYMyMWUl702S3S2fOkDxQjrtrW12vSWJlLDDoQE
	 1jcAcGsfg2uAiRdGGTXXZz3vxG4PKm/7IuklemAcRcN+tAnK/4YHvQWUZCwNHEiEEYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2GOaD2M;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D03606A333
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 13:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D03606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2GOaD2M
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b965bdaf18so754605a91.0
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 05:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686523; x=1798291323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KB0f3gM8diD8TWuPNXHjZXMMvqz5GRdYg30QcR+/LqQ=;
        b=b2GOaD2M293yXCuZK6XnKAMFf2w4qBEQKoiEEyYKVDIcvrwPVFfWyvnwu0DtCnXkVu
         8A7QaG3hedRB9/RYEE4FPH/ucbYdHgWY8z0UqFYiJLG9NiKCwP08D4Uxg4iRDjvFRlnn
         vaMNJbuXqcYqywPWNzRSixm4EYBJbZAuFBtObu3+AYC7v9SnSEb/jLErrEKS23Xsiei/
         gGQ0M3ZW5bnK2f2kvjSzsN6VAxLomwsdjMRtM/wgA+agrS2H7IXnj06kB0T+XE8qsA6/
         dNFBaq6AtHX8RLk6b8CgDDmBXI/6xxTuX410MQDfKKOqtvGkJ+n/7lQJH8+CCeYwYgiP
         dVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686523; x=1798291323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KB0f3gM8diD8TWuPNXHjZXMMvqz5GRdYg30QcR+/LqQ=;
        b=ihZBhgiY/bGVE6fxOXBKFxBIPSMaLpnOMOv6tfMiFCCKOStM58AJGuqwg/qxQ6FsIl
         teE2SKuGAJ8Wp46pwtUOYM+LuYz+4Dub5zRIXS0Izss1veSieAnrQltkTSrsLOS+Xe8T
         6t6xKF3IlILkUlUNEZVsLb0SSS8Q9/RdehEGaOHHZHeETRtw7plLXo+6ucnhbsNSsu2Z
         Yz8Uzf1BokPApAjTSszDwEG7AUlNoj0tG8I7Rwp6cpemGCPJCLKuNZh9wZHs5MVldR/e
         X4eG8iC9YMmLHV5mVOL14BH/HHLcGYgOa8Xaxnjdne+QINZW0CAkTPqB9Gq4Ma12Qn6G
         b/Zw==
X-Forwarded-Encrypted: i=1; AL+hErFvwVc5Xg/kBIvkmlj8vqVkhyaGH9XQLwbyokjJ8zOhf3/8215eu/yDDHyZPtPQvgbsd2LKYL+Fp3YXuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGKWbNSzS4ZQEwXmHN7zEoCNb+762LJ6PNvCPzaREuHiXIdo/y
	ovPibjFBLCrE68x3qLZuQO2yWLJw7MvZasmh15uQeesJexrYjrvxFhc/
X-Gm-Gg: AZFdTZdADeDrV4mIrhMTfRf6vX7FmKCuxjwSt8Zz71vvo7t1Kurw6C6FMstFJEPH6yg
	zEM3XyNsbR2hrA/CALaEWP0DNKWQlxnAC7pMUaKGMDK/otmh1jK2YTyxO/DLwxz9MbTfs/eq2g1
	3S3SPrn8/Y9qzJBAhH7NV7m3eePT5dKo4UBxXR3d1PgZxzq2eBL/bbeertHY3qz0heHE+usp3sm
	eXjlX1cv9Hj7tuyaI1wIj0P+U4yV91/dR9eYZO+1ccWO1hz5s1V4xQ3KxwIbvsnRbZWHpMpSCR9
	IUUydwhAXqeuHJ8u2LmELRQSNADbvLbDX8Xs1LCepc0a+MVJK7fnnjRFrCbmspHvxzeMOybGYDl
	/B+dUiaPWjYnuzrusknZH/tzbZlEDyBHDwO36J6tpwEewi/GJ3KZnzLt2IDNPNPWk3mflx2nRR+
	prDIAUwlCk9QYeqJaiJW+1pkRBbP7U+adDouEEkUVStjy9xurr2VO57d/FYPTjQERik7VPGsWwI
	8/m4cTCDhxdfE0J15tDWjxQ9kdUmh362NBzSrLnHwglDlrtVu/pD+Nuv0+m7o7i1wJzPaol6UKH
	UmQdW0bA2XUM0MuSN4LDqhIFFhpnyeKUs0uaBi7djVVXGP7AWCiAx0CcP9M=
X-Received: by 2002:a17:90b:5244:b0:3aa:6b5d:9fe4 with SMTP id 98e67ed59e1d1-3b9b3878afbmr1349542a91.12.1797686522712;
        Sat, 19 Dec 2026 05:22:02 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm4054448a91.16.2026.12.19.05.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:22:02 -0800 (PST)
From: l1za0.sec@gmail.com
To: axboe@kernel.dk
Cc: cachen@purestorage.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] block: count integrity segments across all cloned bios
Date: Sat, 19 Dec 2026 21:21:50 +0800
Message-Id: <20261219132150.2175111-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The integrity scatterlist mapper traverses all bios in the request.
Counting only the first bio underestimates the required entries and can
trigger the segment-count assertion. Sum each bio against the lower
queue limits and check the full count before storing it.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 2c6e6a18a37b ("block: recompute nr_integrity_segments in blk_insert_cloned_request")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/block/blk-mq.c b/block/blk-mq.c
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -3301,14 +3301,18 @@
 	if (blk_integrity_rq(rq) && rq->bio) {
 		unsigned short max_int_segs = queue_max_integrity_segments(q);
 
-		rq->nr_integrity_segments =
-			blk_rq_count_integrity_sg(rq->q, rq->bio);
-		if (rq->nr_integrity_segments > max_int_segs) {
+		unsigned int segs = 0;
+		struct bio *bio;
+
+		__rq_for_each_bio(bio, rq)
+			segs += blk_rq_count_integrity_sg(rq->q, bio);
+		if (segs > max_int_segs) {
 			printk(KERN_ERR "%s: over max integrity segments limit. (%u > %u)\n",
-				__func__, rq->nr_integrity_segments,
+				__func__, segs,
 				max_int_segs);
 			return BLK_STS_IOERR;
 		}
+		rq->nr_integrity_segments = segs;
 	}
 
 	if (q->disk && should_fail_request(q->disk->part0, blk_rq_bytes(rq)))

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
