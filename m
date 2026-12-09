Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825675;
	b=qF+D8vdWs/EiJUrYH+/BWsAQSpRmmZJgMMC5ZgLdq44KxZy06ISWfG8mo+RE7vhPXQ9+
	 Xy4GHPkO/tiUIHvhfMoD+MS3CvOuKjiZ5uJVeNmXzCUDGWV5UFfZh6lCxdHx0WTDTL5yW
	 WdnvWTj84UErTzKS0yjIUVOsElTfcPp1IJC9+l3VEhEHoMA4XYp2ipRt1dxUT3CMUMfMz
	 gZXXOajwSZKOf6wXyncObqjPPkgIzpMURzKZKu32XwcMYBURnN77sK/vXNlxOryhcEu6R
	 5umvArdPVwuWApQC+hBZKkaFJTtEZkLpyQ4rB1v3EUE+2yMSkXQRitss8ecKhhByr4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qgDhemMPszUvwj0g6D5wttmgFtp/nj1dgosAuzBvJBA=;
	b=IQJTHSwm90UUu7C1VfcuH/Tb5OkZsd58JiCHJTBLuEv0JUeR6A6693Gqj+GbLZ5rU981
	 fKpSnDgjZ1CM8bAAwiW1Vs7d/pKha+wVLYKjmod9xIkhHjmtHSnZnESoxkVb38+NMUmAd
	 54RNhtJJvc7dpvKTlG99SiRaDb9wFVbRxWMUj3fJrjFrjsfJiv8ro5cY3AJMUGCf0sfe7
	 WZoBJ5ytmH/E+8CJ/aOUJcpdjHb6ke4GsgzgdhISBtlpsyOMMJlzC7nNdHDQZLeKerOF0
	 /0AHUw3PpDfRn122CcOhY7vXqOA8j26cpTpt+ZONA1DdEzlWFasUeroCdo0MEUhNnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="iElu/y46";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A171606A32D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 14:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A171606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=iElu/y46
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1378383c88.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 06:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796825674; x=1797430474; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qgDhemMPszUvwj0g6D5wttmgFtp/nj1dgosAuzBvJBA=;
        b=iElu/y46GULqNuAeDhKfNyymQqkNS+8t0eHT5x0w3fK+S5uSE3Rd6Mzz3sjFTslwR/
         R6WhNSEa5RPzoBQjFIXVKjoDvKjNYrvbYChp2ZsQd3m0NXjcnvC7I4j48UMtI0ZitIaj
         Ahy+UDbNW2cyA6Ww0PKrkFhepaGSDFin6/t7A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825674; x=1797430474;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgDhemMPszUvwj0g6D5wttmgFtp/nj1dgosAuzBvJBA=;
        b=P/ozFRUNsUgu076zN6GMEgeDExQWvxGiKFHnHrK5zgh2Dz0GBKBXQhI7JVWAZauYga
         URacOmEBPRMdLXzUYTjHz4m2l363GaVW3kIF/sn5tREuarkbTPKJ/ZBBAlyx4pAWkMOK
         J0cH0jrpWl60G2e4opHITnWqvekYMdN1xmnFZuMSbXpvnOudF3Nx++IE5lf1Gy5XQtXH
         icIN3YfX3SmQ40r0GzUi+dm1Ry/aqsrrQefpjMR0XD67B+V1gupFaiz2vLbV3XWwpX+q
         azGPuHz54ONIZxFgn7nk8T3PyI6maHJW3Z4/Rgxjb7SHOqNvBEJVa2GeqPBJqSnN0r38
         EW3A==
X-Forwarded-Encrypted: i=1; AL+hErFML53k4lX6IYExlZaW3tj+qKjNcbisXhgzimb0Sf2rVNHTgGSPA6gPxhbh31upf4c/VofV3umbp51GAg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9RicfNFIDH6IWbY+SYeGVUdgvA8UWGC5yukK5SSLwitjDntq9h
	yZgb/sG57zZFrlc4xGx4TpVnohNba9boi8An7pkhkJsz5YlvAeeFz3lgMV2CMP2xhA==
X-Gm-Gg: AZFdTZd6/HtDhmUAwUkEs+AXgWvlCxLqMe9ejWGeqlYuZReGxsx5PwrCvOEckD7O6UG
	tYk1pw4wWuaK3s3knuN3dnE500HrKTcteVEAPgbzSijnjKtaQhuuEn8gKftV/JD2Zy9HR8OD54E
	d6iI8VlWE2+5hwUaux7nSnzY8FH2QM5TyLYJ/pUhF+lsSivK2CAiz+5rxPxa7mIIetQQNHJ+NjD
	th8FPjISl7ekF9KrBQkNkJXCTq4KLBpHS+ytofOOUuNh0IU1IlfMbxBsluCOm2JJKsbe1PoE2nd
	EYp5TGVSY7O42RBughwwy1NxJJGP4Os6TlRxUOnkwt1Ym2LgWpJ7lsvyz4iXIoRQ8x08nd5gK0o
	VhWGPHkUmNFS3i58LFTJGVeQ/AZGPYhtlRXq5bmWaoSd6W19b0tVA9lboJhv0VU5kHxe13BNxYU
	WrMvHzr5toLeAUG309XZIytXkremob2rlrYPeNbgp7UjsusTWMJoaERITBFga0KotkHJ/EgJKA1
	QkbKItVTxoZWRCHLwBf+vtFfPvu9OXEQoZlVNPtKIFPY7V4faKu/GjhAhvN/beWmjP09h3eTB00
	GukVlXMTs1VFXV7+b50UHSAADPvaBn9NTfovjOaiOlsxrsoLheg9VfNqYD7Mt3SXvHI=
X-Received: by 2002:a05:701b:4594:20b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5fe715c2emr1867097c88.4.1796825673806;
        Wed, 09 Dec 2026 06:14:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm8007730c88.4.2026.12.09.06.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:14:33 -0800 (PST)
Date: Wed, 9 Dec 2026 23:14:23 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axlgXxHq494C22-B@google.com>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>

Hi Nanzhe,

On (26/12/09 21:24), Nanzhe Zhao wrote:
> Hi Sergey,
> 
> > 	pages_to_free = zs_pool_can_compact(pool);
> > 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> > 		goto out;
> 
> I retested this on Pixel 6 with a shorter workload than our initial test
> on Chris's standalone shrinker removal patch [2] (using the same workload
> as in my previous v1 email [1]).
> 
> The delay here still quickly climbs to the 80s ceiling. I compared three
> setups across 5 runs each (zram 8G, threshold 5%):
> 1. Baseline without this series applied (shrinker intact)
> 2. v4 without backoff when below threshold (forcing next_shift = 0, fixed 5s)
> 3. v4 default (dynamic delay, 5s-80s)
> 
> Wasted memory (mem_used_total - compr_data_size) across 5 runs
> (values are mean with min - max in parentheses):
> 
> Metric                                Baseline (shrinker)     v4 (fixed 5s)           v4 default (5s-80s)
> ---------------------------------------------------------------------------------------------------------
> Wasted mean (MiB)                     33.1 (28.6 - 39.5)      40.4 (35.9 - 45.7)      72.7 (61.0 - 80.7)
> Wasted P90 (MiB)                      53.0 (44.7 - 59.3)      73.6 (65.1 - 84.1)      195.1 (138.0 - 268.5)
> Wasted P99 (MiB)                      182.7 (104.4 - 259.6)   179.7 (169.6 - 200.6)   339.0 (272.5 - 382.8)
> Time waste > 100 MiB (% of run time)  1.9% (0.1% - 3.7%)      2.9% (2.3% - 4.5%)      19.5% (15.9% - 21.3%)
> Time waste > 100 MiB (seconds)        13.5s (1.1s - 25.7s)    20.7s (16.6s - 31.4s)   139.0s (114.4s - 155.2s)

Hmm.  I see.
So fixed timeout is not that bad.  We probably still can do something
with the backoff, just need to think what.

> Once we stop increasing the shift when below the threshold, the tail memory
> waste immediately drops back to the baseline range.
> 
> Here I ask the same [1]:
> 
> 1. Is increasing the delay every time the threshold is not met a bit too
> aggressive?
> 
> 2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
> how many pages compaction could free across all size classes? It would be
> updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
> check the pool-wide threshold directly, instead of looking only at the class
> being freed. One possible downside is the extra shared atomic access on the
> zs_free() path, which might cause cache-line contention. Any thoughts on this
> direction?

Since this is the first time I actually received email from you ;)
(also other 20+ emails from you that I recovered from SPAM folder),
I need to think about it for a bit before I can say anything useful.
