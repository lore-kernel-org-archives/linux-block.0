Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116038;
	b=0GEr+gSSl9azIrESttVVoMv7HhLNNIAFMtbUOjLljB+U3WgicjA23UlB3GxczEnYEQsE
	 qeJHf+7Oa3Kb6dszeiVynX1OtzWGAcx3BkbUOWsDdegMRaQGh3HMYlIwNWGf+HjJ+fqzL
	 Ci9h2C55EhcD1Awu9mo6A7WUzqOXHW0wJWHVAAOpcVV3jhisCx1hXpMfv0riSJyLdX9gw
	 b/M2j7CZnq2qqO3fz3p60OmYuzhcqq02NxiXTOElAFvPlPMb4kTENW4ygzCoKyM9hRHXl
	 TO/egyFLZ6agxUJuy8wgPmv6UXbMAsPY54TWJpDyC0oD3A9IBF8sExhVrdeAydCRglg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zUxYcqv7fMM98JHKxsZdpe9x6fezVvP135kFeASS5Oo=;
	b=GkPpbA+VsJei3HPpL4Ct2S0e69j/aLtfEtseTrpRaK1+x8d7U8U9d3N1Gd74s9Izheag
	 s6Tba818aeo9BuWUxxc8N8nWj9j5vJ82Cx9jperURja+j5RGERyI/QLoLhYLicDHoBmAT
	 YBOqXd1pRTSmGFe9mAK/QKSq39VllUgwmsUhyt/olbX+stfayrXyhzJqtVAHjccXaKL95
	 DqSmT/mj/OQhZuIuTecJ3yHVFcj7d6EhMXlsvJiO0X4rBWAAlLzZhornTnvFkVbypVv+F
	 LlF9fkmA/9ZJYY9J5GRV8Cm7KWqB2e4MA3ERYwf7LWd86KO5wSWsge+PovbkTkH6a3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Cm1pQTZl;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7362C606A686
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7362C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Cm1pQTZl
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so7510477a91.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116038; x=1796720838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zUxYcqv7fMM98JHKxsZdpe9x6fezVvP135kFeASS5Oo=;
        b=Cm1pQTZlAQL0M/n1vYJ82FmIwap2Mq2miPu8jjobCH4IjuiwdXoxxYzJGuSjtEPl4k
         dwzOJfPuuCUVTKGUYmWehJ+KlrlepH2n2l8ElbML6jeaGrYNCnTg2YY9e1l/McX03IJd
         9kmLnM1wFn1uZuHYmEAT12dmo+D/Tu5wV1yv4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116038; x=1796720838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUxYcqv7fMM98JHKxsZdpe9x6fezVvP135kFeASS5Oo=;
        b=NmXcrlY2CwTPbJpp9SddITHblCwZ4eJXhkGlkvUUcyAi0wNHo56CNS56BigbsEX8xU
         4z+wkDhPnA1quCpj4Sx3J2j5e8Nvppg+69nACx+a+wo2W4NGfZxsKrChrf8OvHUEl6Cf
         dF9eRuq9MG6U4YqzEti0ytJASzDtrz6sAlPhOcJwwQtRY3k1vTOIwVjTuz/yCxL9TaGP
         WJNEjwLH3rqcQ5xmeB59sC8PaisZKLEC2KH9FW7uJl2FJXTU7YStkWsHohEgC7VCbWBU
         i2dStRMDn5IwRv0LXhBPoau9MSZ2DtQCr9fXr1Cd0x8hlUYxMh7FEc6NzjyNCaFLkt7q
         +O9w==
X-Forwarded-Encrypted: i=1; AL+hErE2hmyuLrhsgdDs9mklx8QmEzi0Pff90yUWjvrAYKJkJnzPng57YeQaq3hKyflYkJhytusqt8WaGHAlrg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/txgbkKux6SdxXOEO4wuXGQHDanxsKvBCRVhHgd4rRxRul0mTZ
	doqeJ6jUR/hLoGM5BiEkJdNsFa75d3r3qTAFYDgf9VdbtDF9KQaEdTOvTX/2YtpIxpMHNhcdTKz
	6qDE=
X-Gm-Gg: AZFdTZc2QMuxUrxActzb0zGDZHt9ceihizWOUmi5sF2L3DXJpU+FM0dL1Tg2ig7Zl+a
	IVcE2Dkp7TQIkXEx1scAWEQjuRQC2QkCwafbrvUO96kKrq2Ukbtoj5FxvPpBdLc+pekzgrTC6Hy
	LWxxZ5Vh6zMBcxa5Qk6+ZMhp6svpk3ZB+vTni0RXL9wqNd5FgUbhzDJi6sMqyiU5PUH9d95nPtf
	Ehj1V6bfIPYuuw+uU2jVV2E0y0YOOBWVg3Ux2gFaWPxA7L1EK1bY6HOKFlqJY5EVtp30R4hxhsZ
	KWNyOoxU5eKm+tbAb7WQZJLc1nbKlCDNlWYz91nje1cpfC+LUwPZtNdD9eOE4Pak4M3zS1rQxa4
	1+06dPkDWkgB+CT0NoAagVIo0NZF4tcE+BT9jWW3Wbaj5Okx4cUHwyz1tdzt0u9PUTyI/wC4sAN
	N0gK1T58ONKDODhLNXcnOgIVv/iYLp1xL/6g8ezTgu99wBVRjg6CGJzz+POpdbr/G51HANIucl9
	ykjA68gW3gYtXpANt8jz7LaqlkJcD6/XHy+49XgORIbNyZ+iI3++Z4Lv/xcsexQIz6YWkxZdSD0
	dZzVhfeEiYIg7JRRmNoETTH6R4GfmpBzwc7M6IsvPXZMnwMNpWmCyaP+SAd66ksNBeqdNKLbofL
	TV4QJ+R4r6wE26cHOBo4gfqglRC4lKR0hEawLQHNR
X-Received: by 2002:a17:90b:2c87:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b41c94df73mr38017149a91.49.1796116037735;
        Tue, 01 Dec 2026 01:07:17 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:17 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 2/7] zram: validate level before allocation in zstd_setup_params()
Date: Tue,  1 Dec 2026 18:06:35 +0900
Message-ID: <20261201090703.1040645-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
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

zstd_setup_params() currently allocates ->drv_data before checking
params->level.  Validate params->level before allocating zstd_params
and compute zstd_get_cparams() only when a dictionary is present,
so that we can drop the error label.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/backend_zstd.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
index d55615f34300..824174815ddf 100644
--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -60,47 +60,43 @@ static int zstd_setup_params(struct zcomp_params *params)
 	zstd_compression_parameters prm;
 	struct zstd_params *zp;
 
-	zp = kzalloc_obj(*zp);
-	if (!zp)
-		return -ENOMEM;
-
-	params->drv_data = zp;
 	if (params->level == ZCOMP_PARAM_NOT_SET) {
 		params->level = zstd_default_clevel();
 	} else if (params->level < zstd_min_clevel() ||
 		   params->level > zstd_max_clevel()) {
 		pr_err("invalid compression level %d\n", params->level);
-		goto error;
+		return -EINVAL;
 	}
 
+	zp = kzalloc_obj(*zp);
+	if (!zp)
+		return -ENOMEM;
+
+	params->drv_data = zp;
 	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
-			       params->dict_sz);
-
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
+	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
 						  prm,
 						  zp->custom_mem);
 	if (!zp->cdict)
-		goto error;
+		return -EINVAL;
 
 	zp->ddict = zstd_create_ddict_byreference(params->dict,
 						  params->dict_sz,
 						  zp->custom_mem);
 	if (!zp->ddict)
-		goto error;
+		return -EINVAL;
 
 	return 0;
-
-error:
-	return -EINVAL;
 }
 
 static void zstd_destroy_cctx(struct zcomp_ctx *ctx)
-- 
2.56.1.839.g22a8290db9-goog

