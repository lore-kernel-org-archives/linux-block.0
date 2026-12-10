Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868952;
	b=5WqB/hiPSekDx2wx2pQJnqLFStZggWjAv5NJY557P+2E49vGG7LVnN1z0w9CIqbuHfDJ
	 ppfVEHWyvcQ5Y2o7Ipg3iGdBflsyZ80mbDWOpS8XP3We9KnMAyyspsDhaA4u0zcek+v7J
	 P5fSZW0FoNivou9zb+LF2r6IkcvovmyQU7gr9kL1MLxstPIAhIsfWxN72AeAaikIOLVyV
	 CScXxM/oHowQTvDMn9fCkyQizAafHn+TG/t2RR24VKjNrt9KH4lVdzJmZCf7sFyus2ugv
	 nRKroHfGBaM2l0y//G0jBaEPKZ559MjVwyIIo80G2NtygiZv/1OHKQrwWBVaVNjgmBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Hh4qHvqExYGPgeGJ/7atbt5a3FN6+emwTB9bgrT6AxY=;
	b=JwezR4Eq3MER1U2c1tII2u88dsKFWwPn9Uw1NyZ/G4lSTLyVrVCYl5w2EcwMzzSJhSE2
	 4q43fu9EDIhfJy4sjH1i7Qz7JLbbWDDAQyYksS3LPkw+UB3rXoSea1V9Qty/5sPhK0BI0
	 /8RM7p9kWdZ46yDtlu3oE0o4+9tyNkHkBFFyjgACh3Jd/rbmMi7WV5XAZBGDRhcxHkHFm
	 I1OXO4uR15qqg3v0Yg9bhg9aPHt9/c0soSi/8eLzSgveBnKWFKB052QjC+oEtLtyhKIXW
	 CBZfumt1Y8C8hL++3arpUwI2INF4DShuq16ZybuGyVSTzxzRlGeuTLBkfQkdBgSNMyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=C2itGj3Q;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134EB606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 02:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 134EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=C2itGj3Q
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03f3631b2so11205055ad.2
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 18:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796868951; x=1797473751; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hh4qHvqExYGPgeGJ/7atbt5a3FN6+emwTB9bgrT6AxY=;
        b=C2itGj3QFQslpTuk951Cm06WGn/RcBpUa8XSJNJLbd/MpEccy6bRj6VEKWT5zD+I8N
         assnYkSt2gwo2qtwPNCBeQawdeImGnWxbKWh/Ug7ndpXNXwR+JOm/Liveq6WPQ4gKEs6
         MsnO8TRK2Fr1yjhd1UsQ0oEmTKmHlwQ6vNm1I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868951; x=1797473751;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hh4qHvqExYGPgeGJ/7atbt5a3FN6+emwTB9bgrT6AxY=;
        b=C3t08lf70/6a+ch4pKdxfC/5m2li36JkT16j4nJhtje+wvwKBhB/qpOCS61/RPOTyv
         TO/AUxOejD9z1++m2OCFdFWGapivCUAzBG5RrkcR4Nw7h+Eg+wBA+UrqgAKYvJPkE3px
         h1K6Xb0RshEIz+gKxScdEHOigDdXDgl+ZlG9nFLelvrKpeaYM1eMqJmEjH0k715M2+73
         SCXL48iQAF/nhD/6X1eEzFt/h9yV8jLpZt9H2w9/HR7NaNSYaH4cTd1TOIqy33ezuxNH
         o+8EUhV7198ufrfihRi6n4Ipy2PpESHkjsW/oBwPw80JNco/sKp1AGLFkiG6Mr4qWOJM
         cVbQ==
X-Forwarded-Encrypted: i=1; AL+hErHURzsr4nlmUx8JPkorCJoMVj/s2Jk/NW0Ov1PcqYyQeGFK60ZotZ3Q3lsP7FOTr/cZsGjYbd6ULqnFww==@vger.kernel.org
X-Gm-Message-State: AB4q+uEW/H9sjLSsuEOO/XVQnWEQLQBpQdl6g0VpHJ1+vw4O9gGj65VD
	w3tT7l98nAvoApl+tRRF30LhNM7QheyBDeLE/sjxHnmKNpc2YZoFVa3OVLGp6WRE44aEJX0LcuY
	k5do=
X-Gm-Gg: AZFdTZfifrBAEi6Y3UF3+io1ApKg/q1Sm6mVFRPg7WTXPxQDIrCVym4QSDdnYkxt+xJ
	Z+DJNh6XPQf16zEaq0ezCIq0C58aundwaNgZJl9tWVn1B+PZTylG1CcAp6ra8FvxeixGffi8ey2
	77MT5ebx013PgUrfv9ipfjJanxDVihBfU5pyNQfIyl4psSlTCDzQxqOSxrj0PHUU+nTQ792IPZE
	dW43C8Zltu7ZTEfivN1jY6PFynvytF7fqyPpRAM813Z7RC4XsU/6fQa5qjr/0412eV7hgxqCgvm
	xehFqmlO+X+vPd8kUwSNwV4MIKTrb7UaKvRGKuPij27KeKc5N4ZT29QLeg7XGwMwP4Nad6e1evB
	kqN+i7GMKy+nwu2KurYSOZP9jekx+AtbV+SMvqSmt9tLt8X6SmvkapZ30oYVUl6yOs+7J3sQdgG
	bWAJOoclYKM29tz6csceT+HVgLBrgblmLSIL7NT4NsIErKtrwwuw7APoDwrvFEmSVeO3aid9vLi
	XDXVnaEnULv/21fSxemRkZB2DLejz0QWziFjfBa7rC3nofXW17380jJVi1SmirLV+aEl7LMSMjQ
	vq1Pp/cqVZh+eftvqEIkhPglihBYeLfs7AqJcIcYgpsKWfwqHErReaZUSY46hantvsUutw==
X-Received: by 2002:a17:903:388d:b0:2f0:3e5f:2a18 with SMTP id d9443c01a7336-2f42c549fa1mr41775025ad.39.1796868951327;
        Wed, 09 Dec 2026 18:15:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm27614435ad.55.2026.12.09.18.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:15:50 -0800 (PST)
Date: Thu, 10 Dec 2026 11:15:45 +0900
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
Message-ID: <axoJq9JDtTD0GraY@google.com>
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
> 
> Once we stop increasing the shift when below the threshold, the tail memory
> waste immediately drops back to the baseline range.
> 
> Here I ask the same [1]:
> 
> 1. Is increasing the delay every time the threshold is not met a bit too
> aggressive?

Will tweak this in the next code drop.  I probably will just dump a big diff,
as a reply, don't want it to become a v5 before we get some confirmation that
we are on the right track.

There are a few other things to consider.  The queuing happens based on
current's class compaction status, while the compaction work attempts
to compact all classes.  There are trade-offs, we cannot check the
entire pool's compaction status on every free.  Need to find the right
balance between the two.

> 2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
> how many pages compaction could free across all size classes? It would be
> updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
> check the pool-wide threshold directly, instead of looking only at the class
> being freed. One possible downside is the extra shared atomic access on the
> zs_free() path, which might cause cache-line contention. Any thoughts on this
> direction?

I'd very much prefer to avoid a global atomic counter.  We just landed a
ptach to zram that did exactly opposite - moved global atomics to pCPU
[1].  As soon as we land pool global atomic Barry and Hongfeng will
start knocking on our doors ;)

[1] https://lore.kernel.org/linux-kernel/20261206052927.2499698-1-senozhatsky@chromium.org
