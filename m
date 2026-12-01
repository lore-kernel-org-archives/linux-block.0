Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116046;
	b=kpc0rUhmOh7f9lwGC5UB/xIcaoXjur8DJGq+L7ZEKgArIJEE5wzc+FNyK+HZSPw3oJmz
	 icPFy1eaO6CgmihODKABgOEzGQZg95+cCdPIp0l4/67fjKsoSmLQO1+aYpT7iM+uBYeSF
	 WPQWdVHfi5b+T0crq/OtgUg5t18gtwtOh5T+09mhFoTwnpLZNxWCUya+vMTD0ey2ng3uG
	 mYY49ecvW4wH8mzZY+xunJfJPo9dv5QOX0FVwSDvmapSEFm0j8CCt6jkaApMvrCiEzLET
	 R1VChRIUGZ+7O7NKkM+IUygRRUBvudpKpWzpEdJP1l9tKuNvfQokCv5Nr1dvIDcHKOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hic+gsOuXxQ8YlJa17q03wMHmem1bmvye0Gr3mQX/mU=;
	b=0xvsOWqoLiiOMQ6tSaUwis4DpueiEFeTQmsgOSsW/uBdnHmoyZlA434zm9KOrLsFnZfc
	 b+aDs1PcAy5OAwLY6eaQZztRbDH7UErbzs834GXtAdXnZ7RT7c0EQ53owjdve7uhNOI72
	 i5A+Ew7rScfR7jC2p6yYxqxbfgoGY2Lq0oT6hS9R0MtVXXOfGUDHPkha/qWb2WUQ+bPTA
	 IeCu95uRgQA2xWhxs31QlbblZqyADWCZeZQxVt17CrpZO321GPBHhkomHOiftrTbc5NGy
	 7zyOa1vk2TDhO6Pw/oqAdr9YACRr6QRbr2++DGiWV2mtEUEQ3mlwDwq7LQ+zz5t7lMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gOh+JfPY;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813B0606A337
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813B0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gOh+JfPY
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so4788091a91.3
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116046; x=1796720846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hic+gsOuXxQ8YlJa17q03wMHmem1bmvye0Gr3mQX/mU=;
        b=gOh+JfPYSUJBqulSUJQDDYjaI47ciAvPMd3TpC5w7ADJrz5ZXZ6/lOctmUo5dBLiI5
         wtHsccqhoPATc+rYWAYtYKW05kDNVahpiPQhWkY4ww9tt7T7lqbbwFof8qlyJgocnLhR
         SIfNgxDRKc8qxAp1Y/H0E4/BJcUaReYvKRZ9I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116046; x=1796720846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hic+gsOuXxQ8YlJa17q03wMHmem1bmvye0Gr3mQX/mU=;
        b=eFwAyZfQiwzgLsPW5AhFBW0Jq1B7LcEwwlQEvJaS/0pHDoZIZO7MYLl3QBqcVXSCLt
         S1COU4PGwGY6i3gUUCN808f31tO2bQzSKfG4m3Y+fkKfRmrJtv2ddU8olcUNtaFudGWF
         4UbubYxzs2PvWe3myPexigm1ZPLmJ42ErN4LepA8QJiHAARwCgrP7isOmIjvT1VdE1RY
         DE3qKIeDsjVIV/V2LmzNOV6tMIGhoegncpBXHIii1R8t7DyO7jc2Hw9SSV35JeFlfWCV
         BrUSOrXO7BGEK1l+IqEbxssZ/viOYkETU8rIoxlc0YsJdgCfbtZmDvZnCwi5CMgsZKh5
         qNow==
X-Forwarded-Encrypted: i=1; AL+hErGXcdmik0JnS1pC/SIsxiX7X4s0677IWLPs2HGK6cJ9T60L6dYBXU8yq0WdKCyREyQaiVcFTMsJQgx6bA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WXydLQ+Nm7Pl5ds3JFuFKev3S30FvNT5h6ocU2RIurVmQYj4F
	BEMbklZ0tiW3wU7veO6zkVGvHm44eBlvMkyuxW/k8Y9o6aCosJDtInVIGUDbYvxlYw==
X-Gm-Gg: AZFdTZdzCQ5kEzCBt3ZyYhM8ssC/Q+dFnyRJgF0PpJcVscUj1F7EPOFWsqe19NhR2kW
	0Xw32bjkK1BOwHiJB2v8EmYQjXM8ifr+yn359+xd6i0qaAo+sSb7Oehm+pTtY7zmvmsBk6CZpd4
	+gIb4bi9nt4VTezBBOQTymPlz3NrJSQ3k1JK5IowFGPSmqyI0ZwG/ZQYN1BK3KzQ0CrVBgJ2sKv
	qQh62AAW61ASOfwmUavvbxXElgO5x7M/UEtzOXNNQc4oQmFRKw4x/Y3uqDLaTNGKpsIGSqtfbPf
	OuTdMV2QWMCyO9Td5zp+KdEjV3QY1+rQQ3qBsc7+kwAXaeKx4okikaH/BirNudZiywNS39lM6Fy
	79oVXnZNPD4sPXQAXWaXpcgAWcqTLLoHEXe0wkCGjVJ6gPB9KN5nMdtjvhFDutaDtlYKRzacx35
	P4ZamA3LnxWar01eXboyN1KtQkCS4mm1x/wpK45U4t8jaWQUwNqA9DU2S4cpV8pfPgqLrvUcVLz
	5hMhI5VgofSzIWS9r4jFpQneC70mfF5Nj7d9fVOu9SB9UaM8MgnHkWoysks3vj1HCaEiMbHJWEH
	Y7AafIXnLRrWAeSzyGIEeYMuNNbS6AAnRAygcjCzQKsNMCb1qekLn4q4En7QvpnkkmlCNZ5rVZu
	6U2LdjRk4UdXLZYQsk9EGcv1/DMxx2A3vY+tVsFU=
X-Received: by 2002:a17:90b:534b:b0:3b5:32db:12b with SMTP id 98e67ed59e1d1-3b532db04c4mr15214870a91.22.1796116045483;
        Tue, 01 Dec 2026 01:07:25 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:25 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 6/7] zram: respect 80-cols limit in zram_meta_alloc()
Date: Tue,  1 Dec 2026 18:06:39 +0900
Message-ID: <20261201090703.1040645-7-senozhatsky@chromium.org>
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

Make lockdep_init_map() call follow the 80-cols limit.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 3a6360e1a5a0..6a48f11b26c0 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2069,7 +2069,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
 
 	lockdep_register_key(&zram->table_lock_key);
-	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock", &zram->table_lock_key, 0);
+	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock",
+			 &zram->table_lock_key, 0);
 
 	return true;
 }
-- 
2.56.1.839.g22a8290db9-goog

