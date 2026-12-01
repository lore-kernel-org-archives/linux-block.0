Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116041;
	b=hZ9anES5VdFl+Eec6PE5FG0RQW2u4dU16Shi32f6Q6jw4TdxaWSlGplcqxQckluTV4eG
	 zHHLsQjbsakdovS+8dhdiJHx5GbEWrqEpKSu/41QDSWxND/S6ki2HnDzD/WgnIUNDxGKG
	 lMqYD4okLzd3aGj+iTjn4aFfODbhte+2t7D1ZbGqV9XrKyi3/0ACRf6jGXuujvDHsuXWQ
	 uq8BCACUWoD7cSwnwtWGHVl3NDrBMyMeFjHQYh9aijf8y8XD7pnfgsqfOo5f1X74wYnrk
	 bUpuF4YQks0jo3uDiFej5gUam7xRfJBzZUqv6bx0K+qlZ1Guj6HYxTZ1UyOytjWOc2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vFF8qRxEWsSmIIo/ed6OpkG/WvMTioboZ7YnHs+p3A=;
	b=fhhwxBv98kvty74n8pbiRD2r7hynG9vsNeRwDTEyQTcWjQ0pJIk8RStqDPg111s1y9pm
	 1RwIuUwZiSwodDNRUKDWvUYaJkgeYfSKtrO1Dw/yHI/9FHCOebiE6/2kmEThirqu1t0La
	 aYTM6tnR8bwBasZ8u1XBC8rU1++S7uqIa+nHqUZcFGVhp+09igsUOqB9X4okINfXAendw
	 86qyslLr1uMqPyJ5dVfC+3MQtGeQLLAeFMn9DPBZun/qKI9qKVQHLQ1bI1cSx9ZNgoqmC
	 pXn54BnWfYBaxxmeTIhtEHfrJKNYU3cwLX4bKX7Dcb/rwIj6hojPkoytojxC71ply1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="JPfrisi/";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642C3606A696
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 642C3606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JPfrisi/
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so7369970a91.3
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116039; x=1796720839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vFF8qRxEWsSmIIo/ed6OpkG/WvMTioboZ7YnHs+p3A=;
        b=JPfrisi/USbOYTF0t8CyE+mYJnDyKfgs3JTO1DiHUypCcovcET7LwN6xN+KiTW10+i
         uEOGKAMtT3Jb8q8oXhBKs06EdmjsZgsEOO8nE0Lw0CH6okq7OtVMdXMzJW21oY3WU0n6
         BQplLlxs/7ROBZ0qNcl+YqnMjDkzWKj4d8D6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116039; x=1796720839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vFF8qRxEWsSmIIo/ed6OpkG/WvMTioboZ7YnHs+p3A=;
        b=bWjIjQu8CrRpLTMY9/mvRX0n6+U4YZPfa0875QBKosdAWQLdG9AcHX2t8tnVajOQ2X
         oteo64RaIPupfEouBynNTiPK0jtoS8kea3EP3PGdBnUG5N71BChvU/lN9bs2Zh8DG/cY
         +78iM7U1fg5GkkRbf1Lm/b2VUkzSqQPAdpvv82SRVbJcWmdMcSMjB6kDn31Rz4P6PrWV
         YI1wQRxgl6FPeELRMpnQK3Q8CDIBywxe4pvKp9jIdhWSWHdxO3wqFL7yt0jpyVXNC7mk
         O9iE9KBlUlp3eT5c1qGqPpLIAxnVDbFxzdhh13LWwcPH26yRYFybzVUrQDmKonCr5HT3
         w9TA==
X-Forwarded-Encrypted: i=1; AL+hErHYJSHae9njkAnohNX5CwKkB1IuFAmiNd1vX8KQvWfBfhNoyjIL18RrTxaGG2b7ewPS+VR0cOXHmCq12g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LTP5eflsFD9maWpHncdHk4ScBO218qKs/uWd45G1P7rCsnNgL
	KSXTsZU3Xf3Qj8IdT6fNq/A8XqHYkrDpzkV+TmCOpsrb88T82s6R8BhkuznZQminUg==
X-Gm-Gg: AZFdTZehZwVtg88XSCzxnaUXf3aE/fU5KUmGLeFO6tQwOzygc56wmOePFO2jvzO+HHd
	SuqQQFwxhUvmajx57x0smAPeS4hlVpr+rAnBGkPwAivGngu2ttOfzhZnVS3jKpzOwdYt5z4Pznv
	EJedDTjkfxhFtSaKcnOexhyUbdDHcndd+sB8yw1Sw4vL+h5aHoZ0SdvEmCilUUV57kD8V9L6Z0d
	Q/X+jgOMPtpOQ65vFiEL6wyaBlRMM65FO7FVqkIeSsky72mp/HUytmHdonhTfy+rAjJXLFE9tkC
	16ViuzCwSReGNa2KA7X870b2OZjXWcyrALeGQ2EF7nxeCISnULgZNqhL9pSkBsEMAzu4D8HU1sR
	VQp2qe5viOnf3CbTnbffAv8MVxlsusSW4PnoDpIAtDKWp5LZEkLCGvNoTKZRO48nsvqzRPCLzSz
	vzuJIUzUC1EIsLSUtlv1xrMtO689UDmQuTn05RyBZJRvI1bzmqIE5iVpbdDz/PN6i8+Xi6riqTY
	Kb6bk6/CTg83JS0TtknNe67wdpJAu2Qn32BV1FCbjwaBxHNZM+cHPw+3Q7C666N+7ew/7A1jy7c
	gTte++UxhaoKmyZMMtmTDZbwy2D8ju6CIZUUHbfoKqvwTB20S0ttS8qaaT1S9IE6bQ5hhef7MnO
	Ts13n08WumQDgLUzwPw==
X-Received: by 2002:a17:90b:5287:b0:3b4:1ada:3c89 with SMTP id 98e67ed59e1d1-3b41cafd797mr36845809a91.43.1796116039637;
        Tue, 01 Dec 2026 01:07:19 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:19 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 3/7] zram: defer wb_ctl allocation in writeback_store()
Date: Tue,  1 Dec 2026 18:06:36 +0900
Message-ID: <20261201090703.1040645-4-senozhatsky@chromium.org>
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

Defer wb_ctl allocation until writeback_store() has parsed and
validated its parameters.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ca12c1918aec..76778089b376 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -1277,8 +1277,8 @@ static ssize_t writeback_store(struct device *dev,
 	struct zram *zram = dev_to_zram(dev);
 	unsigned long nr_pages;
 	unsigned long lo = 0, hi;
-	struct zram_pp_ctl *pp_ctl = NULL;
-	struct zram_wb_ctl *wb_ctl = NULL;
+	struct zram_pp_ctl *pp_ctl;
+	struct zram_wb_ctl *wb_ctl;
 	char *kbuf __free(kfree) = NULL;
 	char *args, *param, *val;
 	ssize_t ret = len;
@@ -1302,12 +1302,6 @@ static ssize_t writeback_store(struct device *dev,
 	if (!pp_ctl)
 		return -ENOMEM;
 
-	wb_ctl = init_wb_ctl(zram);
-	if (!wb_ctl) {
-		ret = -ENOMEM;
-		goto out;
-	}
-
 	args = skip_spaces(kbuf);
 	while (*args) {
 		args = next_arg(args, &param, &val);
@@ -1370,13 +1364,19 @@ static ssize_t writeback_store(struct device *dev,
 		}
 	}
 
+	wb_ctl = init_wb_ctl(zram);
+	if (!wb_ctl) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
 	err = zram_writeback_slots(zram, pp_ctl, wb_ctl);
 	if (err)
 		ret = err;
+	release_wb_ctl(wb_ctl);
 
 out:
 	release_pp_ctl(zram, pp_ctl);
-	release_wb_ctl(wb_ctl);
 
 	return ret;
 }
-- 
2.56.1.839.g22a8290db9-goog

