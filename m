Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116037;
	b=GDvvbXEZJ3AD4gHe4bcomREgNK0+C0qGb74d7aKp2075qaFO2MZtQOy8IQSmhCpDJfNr
	 xK2jWAP0Vn1ZX4UB65AzQF4ON5EnXorQWqWL0TJT43/QN9wZUVQxAW/58C1/UxprzX3Ut
	 dl28RyF08ilWMceG3wNjIHzMRihhoM7gv+1nK1aNIlWyva7FkVFy4DsclErYR3TklQdet
	 Q2j1FsvawR5dq8fl8SeAzHgJWbfStAFR6oN77714IZSDXOUfry9CePnJ8+3xCd0y/EOkz
	 gt5UVpP4a+lL1UYxGcDa8tviSOVdZldOu4I1pKVh4vo1YfqE21QiMr2T6BpBInfxmJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xpJzo9Srw1AhttOYJQQxNCdXMRJ8Sc6F58JxbCaeHts=;
	b=O7aDqrhij39/4MULVVFrB8J57F8SvXB2utIdD0ufLJpDvEAW1DN0uyRv+3RQMoczu7yp
	 HIXRtOKK0u+kF/wLnnarOJ+/Rk5w1Zk0JrOZLXCn2vjId8gKeOv4d4ytjV8IAoGTkryLL
	 8gJpPMXStOcN6erh4Glc/bQP4ei8gBS4Xxj/XK66uQh0qHNje6lQW/CtK8j+tYSoSMbp5
	 vb8u9Vs25N8H3V/ogKg5k1e+VzigF0vZPYfMpEdC8KH8lhxbXXf0pBii9A74/KSBLDPVR
	 xG7+hCQ6KIq4CTesLqoueV4yQTzx9oCX5xcPew3LcbCjoXyw33HfsFD+LyPhgZacyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fH7xZean;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0A7606A335
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D0A7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fH7xZean
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1306331a91.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116036; x=1796720836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpJzo9Srw1AhttOYJQQxNCdXMRJ8Sc6F58JxbCaeHts=;
        b=fH7xZeanfk+yptz0IhWktt7Jy6qADN+ngRT9+uORx8j6SQl72IbkftJun0okobcVXy
         QKg3p5ISlZAJjtf7O1ad/Zl4vCe5oPCPDukfkAjgeCDLcrYgw0/k/4dy/W9pntnKyqZ4
         RM+f1jVreLkGBH7bXMlQWaFs285Qp1K6ijTvY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116036; x=1796720836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xpJzo9Srw1AhttOYJQQxNCdXMRJ8Sc6F58JxbCaeHts=;
        b=XPnHNKDQgKqHEe/a80XyZnIUTT/qKUpjMs/sBDC13Oiq85iRomV8HN1ZOmJOrexYN3
         0TANv7E2XXeWrtsBpHqBtNgtX7FhKphNV5JE+78djDLbqfgX4US06+n0rwtojgXyT21q
         CctEkxbsDG/EqeONByR0/PnhfQDXzUa1rSuGby5psL88yO3iupSEjNfl1hO5AiztfeDm
         GFlt0solQwgx3ffIBrHh3UAtuDbizQKL53W1KtzRj/TRXZ4N5dYSbsmTKeLYzKHlVq3F
         Sg/vjKs4/sLK/L5CLOM6nmPHCLhOidJ4bENYHuFRnnY7lhuPWaEYxmOespF/vW93hJ41
         IBJg==
X-Forwarded-Encrypted: i=1; AL+hErGgr8ekNfeUOyYk1TLZRpRajpeYy3aHEZeVq+SASXiGqJKV0UNxwdkS1rqvagf5uuOUdL0q+YP/+R9NoA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZtPPpeqyJ07qmgeyArYb1665sD+SB5YEnpWWkCGRh2ECid/r5
	4cUAJeNubg29DZcqRk4FzDYOQuakOzZizcPR628wmnFGGWKkv45Wqqe5i9HV8p0/Sg==
X-Gm-Gg: AZFdTZf2h3VWeI7GzuqOSN4GN1PNY2M3cSNl2cB5jZhzlJFSEDBJB8Y/X+0npYndZhF
	IUUPAuUtnPVKBlD4e3cvSjUyjBbkMU8qidcogZeUI92tPHVGQ6z1+6PmN+f0oDwOskF9vzNwA/0
	balt6fCIIhxFA/GWkTHRxcfJjxECf5+eUz7dht6fYiy5AJ3oc+lkOb+HmDDIqjpCqrpVG5Eh4Xx
	l7lb/aEDHUaeTWXwrx7vxGPxnhFb+kNOS9BjD4FRI6o1vTcVAzZXoGWnJ/ydsI+gaw2dfRaZuzn
	kum6J2xQwQEY5y27AOB7C+dRX9e63G61VdWkRw97pFz1gEdmQnaLce1XfcqzZFnDhpR8/jin4uL
	NS1D3ghFLKoZh4yUNvBgckWGtODibMKDtpc+OtZ2V/uM9OZ/YJ6NH32h6h597sAZ2YabjKaI86B
	NOQbe10oxAkPFCMEVqwjKKg6ftju2KBLHzf212gnwbHS4OsG4zfvkr3SuCNmXqPItsCLgw/p/sk
	/LbDafOPF2CLKYhlFxmJwxIcBiJ2M6MCpgovcliFsF663kf9/6uMZ82Dds3Yrk6C1OVAKMeRk2z
	Jq58dSCj3ceKtEA9CYiy9rbGTx3+zeGFqGc1Z0dTpatvsrsdueWfOL+kKexHmh7CaKHPMl1IPsF
	XCvaMe2T3BAmBobqvOg==
X-Received: by 2002:a17:90b:288e:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b41c907e21mr35693646a91.26.1796116035829;
        Tue, 01 Dec 2026 01:07:15 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:15 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 1/7] zram: allocate comp only if it is supported
Date: Tue,  1 Dec 2026 18:06:34 +0900
Message-ID: <20261201090703.1040645-2-senozhatsky@chromium.org>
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

Currently comp allocation happens before zram checks if
requested algorithm is even supported.  Defer comp
allocation.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zcomp.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index d05f3cbe6d9d..adf6d368ae6c 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -506,6 +506,7 @@ void zcomp_destroy(struct zcomp *comp)
 struct zcomp *zcomp_create(const char *alg, struct zcomp_params *params,
 			   bool recomp)
 {
+	const struct zcomp_ops *ops;
 	struct zcomp *comp;
 	int error;
 
@@ -517,16 +518,15 @@ struct zcomp *zcomp_create(const char *alg, struct zcomp_params *params,
 	 */
 	BUILD_BUG_ON(ARRAY_SIZE(backends) <= 1);
 
+	ops = lookup_backend_ops(alg);
+	if (!ops)
+		return ERR_PTR(-EINVAL);
+
 	comp = kzalloc_obj(struct zcomp);
 	if (!comp)
 		return ERR_PTR(-ENOMEM);
 
-	comp->ops = lookup_backend_ops(alg);
-	if (!comp->ops) {
-		kfree(comp);
-		return ERR_PTR(-EINVAL);
-	}
-
+	comp->ops = ops;
 	error = zcomp_init(comp, params, recomp);
 	if (error) {
 		kfree(comp);
-- 
2.56.1.839.g22a8290db9-goog

