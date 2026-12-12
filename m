Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073575;
	b=EZcF0sl+m8bMMgS5DH+h9r9z80D7lLsO8TDWqhFvC47xK+JtyEItD+G/mA1VFSzVKGsJ
	 /qOIg7blhzwObrrKthXz5ktC27mXiUyCVcQkreNtLi+bi9xr8Y3XUkCi+CU4F5frVr0yJ
	 zuA/JH7UIvczQkoD9pxChPtCkcBtkFoMaFJWJPnkSANA75f/R0BmBd9gWhBE2anSjvVLA
	 27VKdGF/1peFohBNJPed+iUhSbbb6FjMoUOvgq++pM92w49qb4MyOejM+HY3mxZ/9T5cU
	 AVjcqi6+l5UkCHXIjVcpYWsoR70ZccAKUL8vum3JdFKzU1er4Gm79B1d3W8fbKk2Zyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KV8Ek9nLMYO0aNIIqA1vUz7zCtf6Q8tONGAECKpRB4U=;
	b=Lae7xH6bDabhl5ZfCzFP+UrLiaBGvlpk9Co/hCvdONnIDW0b+5SI8KEGjuSGxgRX9lSI
	 A8jEa8kJgP+czljH3IGrxHM58sooZLMeEVP62eUFOF1prI5TS6UnKSdrgA7N37WVjcCLr
	 KE/7rXFI5ZNE+B1qNVmALCZILaRxzIHUJLJbcAUwonVEqMK5gG1o2Gcub7nGnyZ/dlXAr
	 Pda0X652fr/HPhtN6N4wS/m8BnDw9T2PcFgL6mFjtMh8i2z5YmTD71n6NxZc7GepjN4+M
	 2sZ2j0AUnA9g5w5hpPaTcs80Cb1YQ62XVx9L1cEa/LtsVzSKe5I7h5NgY78X4DHQGpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl47mr+K;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5AE606A327
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 11:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5AE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl47mr+K
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so604564a91.1
        for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 03:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073574; x=1797678374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KV8Ek9nLMYO0aNIIqA1vUz7zCtf6Q8tONGAECKpRB4U=;
        b=Pl47mr+KeTJLu052LaFiJjVxDOu27pZx7gRwy88KCfxhn9wnCnO2qcc/z24uTKy+2V
         qIT/O8IlsWJf5KRxRx88WaCIRUCu5e9g86RFqAzRTfpWZlT6F9L7l+nq5iJUSexQskoa
         nJ0Zqu36RhCrRzRjO3Yknk1c7ChRyxhiSD/IHbcq31TzZLYDbezvlsCRUPfSPb/NDSol
         zkTR/lQsXJC1kccqSd8dFuoGacmfIk070NvRm0PkuPoT7l/+rpf/+KAcNLy9P1nZ926A
         f8I0+x3R1vy8lzZlee7s/uDquAUOKXvoDF19fOUStylxPuMooaVG3lceBL1vo7/hUBoE
         vX8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073574; x=1797678374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KV8Ek9nLMYO0aNIIqA1vUz7zCtf6Q8tONGAECKpRB4U=;
        b=gkyujl5rqzrkJKDalqKfjzaibaT5+JMrSrSFyWwi/yR/A4YrZY6Zh/0QaeELj7RJT0
         5kfUNZEvRSWlKzsH6ZMCLGEp27AmzSf4NXQVFy46zg0CNAofCiU/3dfIj/4Aj9LXqHBQ
         laXwRMZ4Sp7h1PvLix/symZ/cxnkmW3WOBd6Wy3RCd4ojmwXM+2kRzwpCHdh+VTaNLAd
         mkRKtJ0zFUajtNn/DuUA7NRB0ONmJc/v6Mp6B2uHzytVhY6jXHY6gDEdwGoNbXqE95Sm
         nKqjaoNxJsTrlLtT1yDAvaHlNxHvANsyjDTuo3s6LVVEFRkNB5dK2BENV6pt95Zw74QF
         aUaw==
X-Forwarded-Encrypted: i=1; AL+hErFtwYu3xTbNXAVDkivWImOQ1yPA/nhzYb9B2jdG34XE95SupcxvEaeGaCfIm4rUQiGr9YqlTT7TYGNLUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGObxIdLpQHr2ipxfzvBmCvUQDsuNRFd2cJmhDUou3Z4MHMNhB6
	KPaQwVG1NaWY3t48/PND34BmuN+QBAL2CzTxjQPZso+rZPb0Tey24cD2
X-Gm-Gg: AZFdTZdcPv+fsc9CXZkSHodvOM9w0aJVzjJHSYmPzw42+EsFPxo1NNgKxVXu+t/bqzh
	W9AASlF5o9o2kwW3wecDvJu8sa2Lg5r6s44AiNzW+EB84K0liDC/T7Z8KRi2rdgqyawvm2RT+j1
	pWy3UUU1pOxP0KxIuK9j23trN8DSvffllYOPPqhRupX1clDtAmuGXu5SKvwRWM7WHfldRvykFit
	HxiEVCgQvRt2t8zbRxvcLKFLuYyTOfPETmVoJaunYxLfr+EsC8Ccc4Ix3XkDMl2Ac452ZBVaVbB
	xiwY99eMDMIEYLwiyoarxWfqk1o6a1qGbYW6vy6WDExrWJRUVion8pFZTtNbbaog4iFu+wt6A84
	l3A3X9HMOan1p4aRL9WJJxvThvMsLdf2/EjTG9DO4cOC+Bgd/zUsvGXPLI6K9jk+YD5hRCEKa+7
	mBsbuZTbw2fopnLbAyCBAEqShM6wzAlGMqLHYfB0yDBNHLG+Uut3PcNy14B9ha/frCV4+cJlyXa
	kgMqSY9dhSuTbIp6eDfaFz2/MC9jaxZ7Te1HLafcUUVpq7IlrPWzOGWymmqP0PjXvwa4scmqym3
	SoPpYW/+MdWIbZRHdH8fdSBOD+05x+qXPGEaGl6ltKkZfPWlUYfjgFESwSKg26qzdExcwL455vk
	81gWzJ28F4I8y
X-Received: by 2002:a17:90b:568f:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b8ea02f374mr355073a91.46.1797073574158;
        Sat, 12 Dec 2026 03:06:14 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:06:13 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 3/4] zram: backend_zstd: use multi-page size for zstd parameter setup
Date: Sat, 12 Dec 2026 19:05:47 +0800
Message-ID: <20261212110548.2540976-4-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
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

From: Barry Song <baohua@kernel.org>

zstd_setup_params() passes PAGE_SIZE to zstd_get_params() and
zstd_get_cparams() as the source size hint. When multi-page compression
is enabled, compressing 16 KiB blocks with 4 KiB-tuned parameters limits
zstd's match window to a single page and prevents it from finding
cross-page redundancy.

Pass ZCOMP_MULTI_PAGES_SIZE instead of PAGE_SIZE so that zstd configures
its parameters for the multi-page block size.

Signed-off-by: Barry Song <baohua@kernel.org>
Co-developed-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 drivers/block/zram/backend_zstd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
index 824174815ddf..63f133fcb4b3 100644
--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -73,7 +73,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 		return -ENOMEM;
 
 	params->drv_data = zp;
-	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
+	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
@@ -81,7 +81,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
 			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
