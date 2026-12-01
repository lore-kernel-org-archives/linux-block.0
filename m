Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116044;
	b=SokdmN8SfaSa28azBaPBYEoyYJVAUGl1SP/Og96kfxdSXLBPzvYGYFqkvrteh7myfZ2f
	 EXpJ774RvpnrgH3M5zYA0rtGn0Opmu08ghnvN1hs9BBBf81W2xX97hiGJ2s4TekdWSB9x
	 eNieZzPiaqYjZsy4GtTdpTxg+D+7dZBAtzHEJhdXo+HQ1/3+3G4gX9rxRBRYe4D9dKhtt
	 0YfwRjiNcJWBxNpeGBqpkPaterUMhS2C5xVJMwulRbfuhWt7xKVUvdKO4lCFg5NbgjIZ8
	 BqhKufurzQBGMJyHePmGdXYeFT+aJyFIQOjRzm/DTQm0pnmczczzKFbGcMxn9M+wyHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j89hzuM5bfK/DmjupxcRyd3Mqj36mChgYKeiRtge6Cw=;
	b=YhJs+hg7Bzho1dQNtr1eUPuxeVZ0l3lXFgmM0efhzMXvXAlXO6J0AJY2qTw4cPYjRXZu
	 vS9+HlItLuk0XE7GuIcMr/gXuAoohm4Wdk/JrGX+3SzIjCsTW6jLTZzjbDjVl1lk3fnHV
	 +XlZjpuXxb78N8FLFGhGBX6L0m4gzPGijz9lm6h+/VoLgMHTw9k/pg6v0AFmnf0MfPKma
	 skFnFb79VpnV6Il41Le+vdzvykQOte8qDRSaKsFsNv84cr0hyV2hP7pa59i/s2CM1yxZW
	 kTr1cMvvGsWePrkvTX+mjTeArpaNgbWBv9573fhvIdzsn4yoDZDzbeDxxpQSDW4T+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Mvqg2MQV;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6890F606A68D
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6890F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Mvqg2MQV
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso2228163a91.2
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116043; x=1796720843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j89hzuM5bfK/DmjupxcRyd3Mqj36mChgYKeiRtge6Cw=;
        b=Mvqg2MQVJsnY1OyW9yiz4+sWMcTnZRxjAaimY9b+YWVTigJPNQNsmm/m3cYtaRMCud
         vsdShmuFSV2YqxXmstYq7qnOURxOVmBcHn7Z6pT8v0j3vPqF57YD+H9JgSuOdMZYQBBs
         QDiu0T6DZxlzFFvwJXICCjqDXqXrWKkNreOZY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116043; x=1796720843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j89hzuM5bfK/DmjupxcRyd3Mqj36mChgYKeiRtge6Cw=;
        b=U7iFMgIlGet9R/mhSDiEiUUC0rw3JuLE4UU63xsgqEoVQF+K4Ff3SZcZRCcfii7jGe
         vsk8Ip8pNHNILBZsj5QP96AVPFnfxyVS0vsAdcOZCqBi5D+VBa9RX+ReCEYS7/CVo1Gq
         5W7u8317qGFpAbDVjWJX2K8T/YbBMnp8UAGpQPnUNbLD4zbP8BgODmtemKUyuTBGr6a/
         2Ktzyhq3wsyOl1qVro89UrtMmQeTj/THadaVzkW00Abtr6Xt/JeJYt0lH9zWhbsFYoS2
         Ch585sBAWiTzez1UKQyySC8OslTKmL6a44vnKU4rRXFKaU0XPSPKGx5N9BMX41X7ZJd5
         O79Q==
X-Forwarded-Encrypted: i=1; AL+hErG1QjAK2k3orYbPAh5XGSsOi6HAcQaIqw9XnE5TWOTiyq8yymBQu8Cc/mgYprlhzsjsxx0M2l1IqaxIkw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9MUKAVuOexgi+Drre/lYBbD+kbIZPsG2zTkQ0Phkox4m0Iq1qC
	FKv8TOTwCjbdYUgP5xEuf2MvGtO5dyHhTzccgtB3RaBcsivj12DHnogiT5fc7odEZg==
X-Gm-Gg: AZFdTZdUJswm89cWW3/q2h1+tIzY3euLAsSksejVhq8upChiTWHJtdLo51DllV/rjVA
	ef3E1Pcu9IbS3Vvg/UGL0lnMMCleE5KmIaYSuJHDuou29B5+Ltz74SlfJAo0TrOdKx0exA9L29H
	NT2GazUZBAxt1K8FwwaJFAIyxMhqh15hx7nYev35pCdhdvaMXcpCkK/Rvnbn6DYfJRJLEJjQ/xY
	sthJQ44e0PqFAj5zH/Ot6S5JwcGFntL1t2B4kQ5JWdHlJ4MtkfkpBtEMBLZ4TFmHL+TlkZFgI9Q
	gUtZ9M4cz8SWagwOHyN/ZuKNrhPReXDveu3bfycd77u18bV1LjynYERSCeZwJ+qLRYyHJ4cVBEh
	177Gv+VDlF9kgDNHuSOuCFK4/zlJ/EeHJ/1q5+UxSzWifSeRajakmIX86w6UCL5U19jaOxK+IJp
	vhQkyYBfQqzgJjjq1PwPrKjbXJfFZYg/xQw34PyvADFGJ2CPPV8Tw5Mpm8KCKklDp6TlQzC7CT0
	Qk3lyVneuLLn0f+dPp92/O1oJJyAGQuTG/eiMh02+W9LWL24yFSumhEcbRyssb51ISCvtAfOYL0
	p8TTpGRfUnOiJS7mYNqGeSvqoMVT0I2y2yhuYWZjlyBtrjSB2XMacRIHQlu5baubc0P1Rl4g7Gj
	t+ItGgvqwPTIlpzYdTA==
X-Received: by 2002:a17:90b:388b:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b41c982e09mr36619599a91.66.1796116043570;
        Tue, 01 Dec 2026 01:07:23 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:23 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 5/7] zram: create debugfs dir after register_blkdev() in zram_init()
Date: Tue,  1 Dec 2026 18:06:38 +0900
Message-ID: <20261201090703.1040645-6-senozhatsky@chromium.org>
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

Move zram_debugfs_create() after register_blkdev() to slightly
simplify error handling.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 9b9c21e6aebd..3a6360e1a5a0 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -3339,16 +3339,16 @@ static int __init zram_init(void)
 		return ret;
 	}
 
-	zram_debugfs_create();
 	zram_major = register_blkdev(0, "zram");
 	if (zram_major <= 0) {
 		pr_err("Unable to get major number\n");
 		class_unregister(&zram_control_class);
-		zram_debugfs_destroy();
 		cpuhp_remove_multi_state(CPUHP_ZCOMP_PREPARE);
 		return -EBUSY;
 	}
 
+	zram_debugfs_create();
+
 	while (num_devices != 0) {
 		mutex_lock(&zram_index_mutex);
 		ret = zram_add();
-- 
2.56.1.839.g22a8290db9-goog

