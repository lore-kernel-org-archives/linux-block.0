Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116043;
	b=djah47FEK38PS17TOFcrIWdYA1e5tV047y8AhVkg5MBwvhhNeae4t1ti7ZG7o5CxeIUh
	 ci3uacHFCGk6L5buW6koz+ZqqO1UHjOGdN1MwBRtRwOrUeJ1wwl62mIJxXfY1djlT/7KW
	 nnxcOWGMGnMlFgg2bYule6YhUfOLcp/MiINqFsi4YW3qGYmqQl0W68FedGwdOSKVuWMaM
	 YydHD98UfxoN94bU4vP99dnAk+dJ89n7APVaWgss49sRvuDynYOR8TB8RY9pWVlPC7j8j
	 QuRZc5kjQpUaItNOOvyth37bZMBWO/YUS0EW4N+QBn6iRJqo86qkUpAmZThqp3j6iVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b6B0l+5us5YIRxFHxHYnQ9QbSdRo/lWm9M2hEyB8kTs=;
	b=n2RK0TLIRB5Oa3yyuMAc9+QPYkMuG7z9W7qfW/TYpNRIxRmUBMV4nZ7sp+GCf0L7V0QG
	 WGbGtlqHTLN4cI1jG52EgxsPL5bYRszd1tlfYvLm57rXS/8klDlnU/Lq8eEl8lDK6h7BV
	 qnRv9FWkWgDzqckFsjXIXnxwZ7aUXjlI6SwqTMS86mMdXtbJU2OGWxMKv8tOYmBj/fdFo
	 wg0YsNCSdejAWUfvT6k46LGByDxM1WrffIeXaNGfWSWGD7+D/EMqJQjpyRDqZnJs4qOHQ
	 m8gPpWyyohHKK3Kwkr5oOR4AAQkwKnCL0uiwSvO84VR6FWOtmLPQcoHNHdCbXYQ8HvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Lrp6K5g5;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813C8606A6A8
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813C8606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Lrp6K5g5
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1488024a91.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116042; x=1796720842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6B0l+5us5YIRxFHxHYnQ9QbSdRo/lWm9M2hEyB8kTs=;
        b=Lrp6K5g55Q+AKqbgCwcsVO3eOygEZh7rDtz48UhULIOqohppxihSWF1OKlXO1FTDMf
         Z81dyDfXEo5JqWVyV7ac2CRgarJoKXK+kL8zq08gp7kQrVvI/boAdOQOkECd6hRlf5ZE
         Be1KuvsBTV+zKHO53hg7wuvugCxRTHn/eh6G4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116042; x=1796720842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6B0l+5us5YIRxFHxHYnQ9QbSdRo/lWm9M2hEyB8kTs=;
        b=V3YGFdt9QWozMU9EnHFpGuKfi0UNONQDotwyPMVUHo6qR7Dt5EiYYcA99HspPo5NYm
         Ib/eEIqwo+YMu71xWEOd6R40DQk/dAEm7CMikgCb0EvIZrn/Rm2h3kl6/HEIr0IlQc57
         5K7r/WaNPPerNKxqbVlvyG4npJZgQGVPJVXxa3N55rPwG90SoCus1EM9RIAKce2NWbNj
         TRMSkK4jYeNpS9/8TWsEfJgw+AKJQRxl+swWLp1pC1kp6c6rPl2symUufNuB/LNh2pGu
         ifpJSgpzmkJ840YiU9mrZJNrWvWOKSe7UpIOV+lSDLfy6z40pgA7gESW/I1xbvH+w3Bq
         nc7Q==
X-Forwarded-Encrypted: i=1; AL+hErGvwRvuBKeyFiWmLgvY73qzXz33Qji/G2FT+SMJ/Uc8mRfFKv614TfpDbNqfk7bfXzJhvUWficZ/Z9cdA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/8ad/kd8Qc27vgvZADm8Q/VTnAQXE6qgy8VfWXYCjfgxQ849oN
	9BCo6Ob0NSgHHuWx+ep7aMRDwMcn0eTeN381RRvNwYkdxT7X4gGUnmBODUMUcLRsIA==
X-Gm-Gg: AZFdTZcYU4rjSLcIOGtxwVwlG6/KXkSStEFukMRQ9xl68SIjcOVtdyYQ97wLG5lJKx2
	vfbRcvZdB1eCrij9RrrZRAN6IUjRgzQD3alBJjrABxsIDrMVZN4NyvNVZzELG1BpHm2X7UhY/wB
	LOupcl0XGZEoKba4Zsf/lGdqGxerQJ1qYwJH0cql1IrQL+bkoIWJQLL69KhPRP6mJ2EZCDvwFWc
	aUKWM/kMoKLmRPZ6XRuZ6umVuhn2t9NC06BqrrQgzhxBT33tnfbmItaIS36Hz049hYAx8aiHcSw
	wQVBWUDx7tSrroeRjpv2LYGpGGKzbu/6Fxf1g34OU09x17dz5W3aHmmAHbLeVEL0W/UJftsToPs
	ZtQU9zvUm8KotJxl4/XL9etPYv9paMM4LIU6Poowt9X9T51ckqlvT5BWU9QCFhJDa+iky+SjI/s
	4S1xhCNqt2n+9mI3HuoGTPC17NhYFVKC0td/x6XcdW+y/lH6cZ545gTC2dVPS6nIMUprEKMcDfC
	LdfhFASr+0VDrRb+E6mv/negtk1H00xoo1x6/jLtazsGulz7fNOlEGepialVwWF2uHbCHcP92PR
	/cbvR9AFOfdQYqF0T9vK+46TYX14bLYFnVDfdmjHPVGAadimPioqJOadpsvPTiZ9nbz9aQgQmJW
	B/xEEX5ZzqehBi772+w==
X-Received: by 2002:a17:90b:5289:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b41c92c416mr37330861a91.42.1796116041559;
        Tue, 01 Dec 2026 01:07:21 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:21 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 4/7] zram: remove out label in recompress_store()
Date: Tue,  1 Dec 2026 18:06:37 +0900
Message-ID: <20261201090703.1040645-5-senozhatsky@chromium.org>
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

The only two jumps to the out label in recompress_store() are the
alloc_page() and init_pp_ctl() failure paths.  Return directly on those
two paths instead and simplify the function return path.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 76778089b376..9b9c21e6aebd 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2594,11 +2594,11 @@ static ssize_t recompress_store(struct device *dev,
 	char *args, *param, *val, *algo = NULL;
 	u64 num_recomp_pages = ULLONG_MAX;
 	char *kbuf __free(kfree) = NULL;
-	struct zram_pp_ctl *ctl = NULL;
+	struct zram_pp_ctl *ctl;
 	s32 prio = ZRAM_SECONDARY_COMP;
 	u32 mode = 0, threshold = 0;
 	struct zram_pp_slot *pps;
-	struct page *page = NULL;
+	struct page *page;
 	bool prio_param = false;
 	ssize_t ret;
 
@@ -2689,15 +2689,13 @@ static ssize_t recompress_store(struct device *dev,
 		return -EINVAL;
 
 	page = alloc_page(GFP_KERNEL);
-	if (!page) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!page)
+		return -ENOMEM;
 
 	ctl = init_pp_ctl();
 	if (!ctl) {
-		ret = -ENOMEM;
-		goto out;
+		__free_page(page);
+		return -ENOMEM;
 	}
 
 	scan_slots_for_recompress(zram, mode, prio, ctl);
@@ -2727,9 +2725,7 @@ static ssize_t recompress_store(struct device *dev,
 		cond_resched();
 	}
 
-out:
-	if (page)
-		__free_page(page);
+	__free_page(page);
 	release_pp_ctl(zram, ctl);
 	return ret;
 }
-- 
2.56.1.839.g22a8290db9-goog

