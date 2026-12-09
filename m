Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822680;
	b=peE+8/akXgj8CzC2TUusOEHGfwuqNtGd0ix2jgMS2mnu7tsP7v60cDQgIVJc5HgF//QK
	 lxHN/NQs+hl1ZVqrOS1YEgOisJQpQZkG7Y8EtXTMXjguAmWykx126WloNyXk2t4+YhIsR
	 2k+7mJhkifg3mvSjyydX9PClEcUViV9FwWf113kJ94+zYS5s5tL84IuMg+RDMO7xtNViG
	 fADwqtJjmG+rhGoaqEFfkkv+dzknxiCQlH/IMtgynC8UA3EqCLKSInrBqaBDZu1EuzmeV
	 HqCsqosNfmlEQcciHGc+PNIjwLgSS207QFSmmclUlqc+xp+HYuIo9qEx6KS5MdP8M2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=POjPtsg51dCI4aD2GzSW5cChZNhQSi2zh6/jWGmrbPI=;
	b=4wZdbly+t/a0zXP/X6blasi5tlvMZCB4pOAKmCtlsFtLtRlHMNaK/5wI7CFh7D2zD85f
	 V3ZBXhXg/RkGMPmlGmBqes0Tmuna0t8H/VERc/b1DpSW7fk/j9ZSOji6HtrGEnOrR/x6N
	 5D9j6fUtkyrRdtAqrxoX627DV7335KKjHH1hy8MZ3S3PtISjVo6Zoy4JOdK69fS3ijp5C
	 kqLUDUWChFBs4W2r6qoMcGZBhnp48lcuWmXpQniNYV6OLCfZSSUvwX4FSm5WLd3YJNire
	 9oUIOdVWoC6zjFvN3OOLBu7bhT0rEZPaK0VR22pQxqyycgHylMHsBLEc+3faCwb2Klw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzjli7Ez;
	arc=none smtp.remote-ip=74.125.227.194
Received: from mail-pi2-f2.google.com (mail-pi2-f2.google.com [74.125.227.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FF6606A330
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 13:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FF6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzjli7Ez
Received: by mail-pi2-f2.google.com with SMTP id 41be03b00d2f7-ce1416fb632so41371a12.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 05:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822679; x=1797427479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=POjPtsg51dCI4aD2GzSW5cChZNhQSi2zh6/jWGmrbPI=;
        b=Fzjli7Ez6sI4LDd2rnqKlaywOlUiMfz7VtjS7WgUhVEkW7VQz5f1zPaG6sP/Vv82Fb
         4+FTr+aBFEWxkPczbzSpGklvAZbH9JRKPYHEfFZ9cNz1LlCypeXu0LykMEqzqjTIowsT
         c9jI+2fHZ2t8Ws4CG73GdI1km16g6xBB4LbZ/44EUoEvXqwZmIDxqTgcIsmBLWcjcJ1R
         9NDmq4ZoSWNHCswyT9ITIYAZOxFfoAExhTVODGENU+g43tcyopQuTmygqIoCZM0hha18
         aXCb+/ZogD4vC9cbAuo8eO6ToMweOW+qo/slaiDhajQqQoG1OC4zIAc6bklyjUaBl9Sm
         ujjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822679; x=1797427479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POjPtsg51dCI4aD2GzSW5cChZNhQSi2zh6/jWGmrbPI=;
        b=1Cnv2E2I7DmB6nJBJ5udkiGubD6mpHPBkkapZMUVQvcwOwzn54gfJAFTwNWtC3uwWJ
         ZKSYHTFf508Z1BYh4R4rVnDtYfXzH702gAbC1imarpvxnzSfaXaTfomHPTDUkOKe/Ngd
         VUXbzYAcEWFnXJ+ke/n6CjAnXe3YdwgbbQR+2Q9T08UQI25WCAqoqS33t8wz+PWV1bZR
         w6qaWLnqyVGJ4MS2YdJO5LKyb/1Kg8+P/MWuHSWS2SHrHhZppx9TLIWWn1emfZU9tBnD
         +J5wgUdMk1GSQgFBQOSQ6pm7Dpx3saZBRxtDJTETE3l97CQEgMhm4K8oHnFLQ03iUR9G
         VCTQ==
X-Forwarded-Encrypted: i=1; AL+hErFWymeUBfCvfz1jU3O/+3wG9JkDFsnLXjbVriDv0F1VxrAU7GAvnm4CTqOuMLIJNXfgMnndjdsnUNUcJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmzPtDvHlag7EwD/HQkbWYOJf2OjrwtoJkckWlmsmiEwqpdkwU
	LP+o3eQOT9vXV6PQ9XD+6jRevxVfiKv7ekHxhAQvD6XY05Zk0XcPenAN
X-Gm-Gg: AZFdTZcRtYYcv3uSEkN7Z9KVU65vurzdPMMi9zrwoJ2IxZMbjbgdoOgDFj3k0ikybUN
	EMXVftkjGPpMS3PbwICgY3xSqXFQYCGAuXyWM6duCN796m7X4gFHdyIOBu49wBMcO0SWcZX4U94
	CWiUYgA9/qUdBiGdk+SihAprxwasIWECVP2YYxEKHucgjXY57GMTNtqhtPxkGK2sx2LcC3wHcAM
	s47+BNzV+hnEKAYl3MwuB4cDzNBWvUXTPfaOI8ObMV0graGF/czDRorvTIYtGT8wjVlvFZ46kUS
	6/OGMkYNozgt3d0EdUic9D6Y4DcQWPMeAKaRz9NfrKcq7KY1ol5mM4Wm1jGZMWva080HAgeT8rC
	BDcs2WCFLqQtrnzXZAKZf8al+D0L60IN0NXLLmDZEjKVkEqTR7P4ieOlWA8t72t79nPv5xGpcB6
	b81JSH0jJqVIgQid7bYmCFm508Btr0R42jr70e+n9oq8ibb28tYJsx62HDGMCkjck/Z4t0tGhlf
	BJNfIcZSIKY33oupJLRvAVtiHqqwkKIyDzcTvaT3xrgCG0UU2ignaHpUlnlY5vYplkXDKLkj3Xn
	DFzFLLNUa9jfT2DuPx9cXQI1Xji11eHudIkAqSCkCKBLc9WuaqM5do0wRld5+D/MvWGn
X-Received: by 2002:a05:6a00:1d0f:b0:883:7868:94d7 with SMTP id d2e1a72fcca58-8e4fdf406bfmr2225517b3a.10.1796822678943;
        Wed, 09 Dec 2026 05:24:38 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e624514612sm119038b3a.31.2026.12.09.05.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:24:38 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Wed,  9 Dec 2026 21:24:32 +0800
Message-ID: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209064551.1637354-6-senozhatsky@chromium.org>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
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

Hi Sergey,

> 	pages_to_free = zs_pool_can_compact(pool);
> 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> 		goto out;

I retested this on Pixel 6 with a shorter workload than our initial test
on Chris's standalone shrinker removal patch [2] (using the same workload
as in my previous v1 email [1]).

The delay here still quickly climbs to the 80s ceiling. I compared three
setups across 5 runs each (zram 8G, threshold 5%):
1. Baseline without this series applied (shrinker intact)
2. v4 without backoff when below threshold (forcing next_shift = 0, fixed 5s)
3. v4 default (dynamic delay, 5s-80s)

Wasted memory (mem_used_total - compr_data_size) across 5 runs
(values are mean with min - max in parentheses):

Metric                                Baseline (shrinker)     v4 (fixed 5s)           v4 default (5s-80s)
---------------------------------------------------------------------------------------------------------
Wasted mean (MiB)                     33.1 (28.6 - 39.5)      40.4 (35.9 - 45.7)      72.7 (61.0 - 80.7)
Wasted P90 (MiB)                      53.0 (44.7 - 59.3)      73.6 (65.1 - 84.1)      195.1 (138.0 - 268.5)
Wasted P99 (MiB)                      182.7 (104.4 - 259.6)   179.7 (169.6 - 200.6)   339.0 (272.5 - 382.8)
Time waste > 100 MiB (% of run time)  1.9% (0.1% - 3.7%)      2.9% (2.3% - 4.5%)      19.5% (15.9% - 21.3%)
Time waste > 100 MiB (seconds)        13.5s (1.1s - 25.7s)    20.7s (16.6s - 31.4s)   139.0s (114.4s - 155.2s)

Once we stop increasing the shift when below the threshold, the tail memory
waste immediately drops back to the baseline range.

Here I ask the same [1]:

1. Is increasing the delay every time the threshold is not met a bit too
aggressive?

2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
how many pages compaction could free across all size classes? It would be
updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
check the pool-wide threshold directly, instead of looking only at the class
being freed. One possible downside is the extra shared atomic access on the
zs_free() path, which might cause cache-line contention. Any thoughts on this
direction?

[1] https://lore.kernel.org/linux-mm/20261205085745.12736-1-zhaonanzhe@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CAO9r8zMnR=RYVFPgkjN26rd0=EmkrXPZr4WMNueCOBBaK4UUVg@mail.gmail.com/

Thanks,
Nanzhe
