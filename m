Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292860;
	b=XBsk1SyFtztMe1Ufzx2l3WKCwz3YPM9ngHGRJSw3+OnjAdVdyjqDKpdlWYJ/ll/cCMv+
	 Q8FCkXKJ0XySG8MIV1ZkTr+iPRMHvIF87BHm1NTf+83W0e2vC1iJoeDVn6kOczyHvkSYX
	 43eWLyq34H7qd185hazhggGudw88Qa9JaMvqndDaTohqI+VBdB5JYVaLYXnj6Bv41dfNh
	 aStBPLunlhgkxA0jm0U+7zY61uIQjN8AAU7jhTw7wFzZ6RroP/3vFZng+Ndr6Mvn0kZ3F
	 zx/tJT/ACOU/AchEVGZL110X8DgdAn2CZpjEy/MxNCjxUIyYIem3M1/Y+NMXepsqDXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Sc0oKmk/Nk5rgYHLxPHVcPMJ/cBwwLU6CCmahSJvyk=;
	b=JYA5HIn5SQ78nUDCIT60OhSskQF7SGFlk/1izsckWyBLsR7+dpqIZ88Lc2zNvhMCQtMk
	 BZclwNS28rlH/BbtWKPD//iM0pbbrKEbPL4WJkwPOx4i2233zzmxBY/LkDFM308LgKfmF
	 Rh+7ZbZhEDkSvU8qefsfy93atE9CtSxf3J8EpzoDbnSza0Klq6mgiOjIG1HKu6DQMvteY
	 HFroWJKXg02NFP5F8SugMz/NcepXeTdYg+ul8JOSjhMRTB6GVjLgFNbKH18ucONvB4020
	 5eb55qFLQ0AYDLrQ26508bUf5nAonMYVzSm8tj5V633nUHu9XiqmUkPvvNHGcxtUThg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jRx9MPkw;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A7B606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 10:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A7B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jRx9MPkw
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so2488201eec.0
        for <linux-block@vger.kernel.org>; Thu, 03 Dec 2026 02:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292858; x=1796897658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Sc0oKmk/Nk5rgYHLxPHVcPMJ/cBwwLU6CCmahSJvyk=;
        b=jRx9MPkwWW/wpLQeZJ/1ld9PUfiVKDPSlj1FRaMZI/wFRwBwy4VOhNuSxkrQvBt5et
         +vmHCm1LJe9bC+rGtdXyj8Z10WTPvOedsLLyWmRMihYAMsEDu0UHpKNgxbGiA9Jg2mwq
         D+xbFbwJJPCL8xliycat2RpTLg8O593R9uny4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292858; x=1796897658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Sc0oKmk/Nk5rgYHLxPHVcPMJ/cBwwLU6CCmahSJvyk=;
        b=UHD7nnC7xO6B5S6LiBFHJFOkgO49oNiwWxEJLzKTzvQrirXkBjKRVmTYn3iufOH6WM
         u/WYb9/2EdMwv6DV6gxF7wF7wjXzlO5mhWThRUSD9KvPBotWdSbfoeEvu97SdIwo39vg
         GBydSGkXSAMAJJbI95sLYnLCYrctRWRf9Ns+iR9zAWqJ+2PW9J7c18iI9PJkJG0t2BvJ
         INXUlQ943HsDzUbfPRoTq13rDuCOpFQ7NByFfXhnoVbtXsxMwRO8dOFD5yR95jfImIBW
         64y7bTpJhPfHfW+ywtvtDytyqQH73SYYeYd6N5sQTtcOc33963KRfWZubcxV9grHafo5
         LwDw==
X-Forwarded-Encrypted: i=1; AL+hErHFS876C9BAZXi60+eD6k3hSBprmK0P1qxYReh+V9nixTkJkRrNEgfA7NOL0oqMUtk5qgg2l8fkkkpb1g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9jibW2uQuHlw2awWvIz1DMUraWZkx7HJ7KlBoZnMgQGhvLKWTr
	jHuCO35apnB2HRQrk3b9i4Sb6LE7Su+tnUyDAjkZq9wvJZVTDe7yZH2MzwdW1IVNyQ==
X-Gm-Gg: AZFdTZdzUAc7Nr2XH+0WYQOffzT2B3bmlMUO1Nf0gVcW6bD8NAdDV8ix9/0HS2Ofork
	+wAikfAeOIRDc+wqGWD2XwjN8ceUYZbLKc2/L1EInfbDQOefKGwxi8NEM0C97qfTxGzf6K6YlGV
	MzhLaXph4zdQfr4dpbjjwy4dan7ly6kxugGugDqnD0I6sh6qj4IGjyySNr+W1XvwpotCv1MZhyN
	8KI+WyQypjUtX5YNhbSzoSy9J1lDrOCTdn6HIdQICvVpIuHHswgYRVeSuTXEIA7RAY9O/g0OlGq
	m3vCx21bWh4G7yalBduP3g08W1GonL3TzI4MEFCqcNAP3N6qhSUhh3Jo+0zKkiMcPHANkes0Yhx
	P4FYlKe4iHwTS8c4m7y/Ct+aqUCqYoyF5gDUQd6kxddg5Yd/NpkTrdId7hvOIucJpSKjXw/YX5E
	KV1ji4XgXApfMHSBhiHHDxrHErWOswMEBma0S2Yne2MsgmyLdIAXEfCQ99gn1AisiZYhSNMnizk
	PYt17hLnSgbSv9wH8B127VZdsFaWfLHWKUGQUBt6/wpruIepZNIyLo+PVgqdnd3O7qm/uZSWDUg
	hHvKjCzdy/mcj+OcFWQh92s3Mg/TneWcoPOZ/LcwIH29I7xX4XCyjhUbNWwfl2E8xJNCy6aGgm7
	/4GrQVVHjaJfnUODvW/rwsSLQgB7CGxyd6s3ovMU=
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr35710685eec.37.1796292858600;
        Thu, 03 Dec 2026 02:14:18 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:18 -0800 (PST)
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
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred compaction
Date: Thu,  3 Dec 2026 19:13:33 +0900
Message-ID: <20261203101411.3609533-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This is a follow-up to Chris's shrinker removal patch [1] and Barry's
Pixel 6 fragmentation numbers [2].

Removing the shrinker avoids mid-swap compaction stalls, but without
any automatic compaction we risk regressing memory footprint on systems
that do not run a userspace compaction daemon, and on systems that do
proactive swap-out without hitting memory pressure (no shrinker
triggers).

Replace shrinker callbacks (now removed) with deferred threshold-based
compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
configure or disable it).

Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (3):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute

 Documentation/ABI/testing/sysfs-block-zram  |   9 ++
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  45 +++++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 136 ++++++++++++--------
 6 files changed, 142 insertions(+), 54 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

