Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878943;
	b=ndUFGTILz+UZq4hmoxf3DiGwqlYmhlusnWBxZlrUltyEjQ3rBGgvW5Js9xCnKewe7QFi
	 br3g9uEJFFToAga9uD2ryrj5pyOjyJcsXsZwg79GM2iSbq/PKhlWyriqh298nMYNZxb5c
	 ZlxikCWhqNp/OmPVOkLLSLFJ8CbOmjtWrP1MpXjbmBDjFudd3FHgaiplPsOjd26BUP4Hw
	 mJE/16HAYZ99KI7F5O30T8NT+FHXzTA92Ef+Q4VtLRK3P9DhusDp6OI6ZP9NhPXQWRhpK
	 oogyanrOjcacmD80ZxbYTTUYFuVUNMMc9lkhoyNaxaagxVrUIx7pwFK718DIa3EP8FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MvN8sxsTArBspC5RtcqAgpvfaxxkEwrRywyaEpYaJXk=;
	b=vN7toWBDI7fVF7SnknPHdxcVoaCXsHR7rDLkRSKt1sHFeL3LFn454RTWwNJK7llmIiE7
	 Uq1tprbq1VCpSsUOLb3UeT+VQt53BTZf/Ln3B6pBktb0Fsi/mkra8RhmmNcpL+IfnSLvO
	 QEP/vzLo76/KGjTI6TNsOe5HttnZSI/gGTmS4E8mTrNMcVOPOsWbYyBjTmDIiecZgM5Ym
	 n3ycrv5ahhA7O1ZBRvvr2xO5w9Nzcm7J5QMmVDvQ1fZMzj7pNYCGRBUAUBL49SFNDp1ER
	 aQc2ytmbGHqdLCgguCHFJbcdP8Na0g2SiPofqUBWy7SflRW6we8XbNpbgdJwTp6X7ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IHFGyzSe;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BFB606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 05:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7BFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IHFGyzSe
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso356848a91.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 21:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796878942; x=1797483742; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MvN8sxsTArBspC5RtcqAgpvfaxxkEwrRywyaEpYaJXk=;
        b=IHFGyzSeuXwgAlrrYd3ij9mjObaVkun0JtkNZHPDYlzL4W/I5c0LimwbRnBS2ecePi
         I3foNJNcuLNZUkw0OX1++s4W0dRyiB5DuCCaLM0cf3c+dKVfSacRdKcPca4hXqlPw1qW
         jIKbiFiFl5UnHRZrM9W22HzHu79sLv5p5pUXE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878942; x=1797483742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvN8sxsTArBspC5RtcqAgpvfaxxkEwrRywyaEpYaJXk=;
        b=Cnj7X+gHNQ9MC3o/h+ev5GkCl7rsVqabfYkVn44SNujjGGV59oHdAyMcRxgolCvJnW
         GWNLPrW9YW7fku8oMxYJe2QfqRN9c8xjbXxgH6DNDmeJzhspYlri5Md+FwixiGlC1UVt
         KVXS8uBnOnCqgvffqSo76AIRgl9B8+aPBfacBVQ8rWfncpzHmc7AKL8GZ0G+kJCcvdVl
         ArvUSUcosf9beXus3xHSipi7o7kuECahVkdn+OHXvED/187Lz2gQo+FWIEYzVXv9KHW/
         Eiw/1NKKNPLAd0Njvr0w4+gfs356f11BhSNHAEo+TV905aHGG1w73v3dS1+XYMSUylBu
         Ms8w==
X-Forwarded-Encrypted: i=1; AL+hErHMi1Ksjg5Z/2XOT/xz4ukY29DhSAz3jkWSnA+7nsOrnoh5gOtCVq+0JPzw3YNnb197I4dx6jQbvQmDpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIwhP+Ye4H01h/7SHaZYpjfK30w7dCo+hNvs/qQHf6l6hFg2M3
	4iatO9FGsy4dV02XbskZyWiCimRcIQvTA8BLk2rxLUoqDQO0YmeS9QbWIMjnUr8wsg==
X-Gm-Gg: AZFdTZeKqw3ackHNojaToNjwpYXjTcZ1vTq2eyfe8qVHyfHzeC/6e87zWFdQKgYG925
	7BynDlRAjSHpF5yyoeSdSl2KOi8ModRop+V6KxItQHToFPU8+kJvuockKsz4/m9fu4vHjgevsq0
	mNVlSZMoYyLajuM27gzzFHe4vxL8vsmp+IoiddyN6T3j51RSnZUPVaeAw2WPkWIgFHrZTAuC2oy
	kKDw/mpN6220WA7rO4kfKDEKYuXDb5icZ9TWWpch2JzYzLzioI0bS/qBgPAynb9+hCMHtHShl9H
	9pK04MYyUuBgTDgsMdQfNJDTC62pS6EuaAAvSFyL61OGlbUT2j5jmlXzLcBQ7UzINjjJ7d2TOnV
	gVdsF18o5KqKY4eyLn7PqOKi6Fr7CxQCSMAZ/LbgaCRJP5HjB5ciFGAex2omRPKj5y2jiSPEg1c
	+Qn4tZEdKh6f3nYWhSaCmwLPSrJVyB/PI3lngo12vO+0H232Z9OJ4SjdHKw4dhbCgtcpaCBusE7
	9AV50/oUUu8rseh9QXR8jTjW0gI7eBuTy3rZ5OalMfBdrZ/ezAxGItbZccXr3YR8t/PvgN8iXio
	r4b5K+y4EkhdwDL3EzXyuENY1lSRwXqn8n/hA+iqLc4wE7nrQVr3M7MlwJYv+aczC6UyDA==
X-Received: by 2002:a17:90b:2686:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b89d01b40emr827611a91.33.1796878942187;
        Wed, 09 Dec 2026 21:02:22 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d44d02csm2079896a91.14.2026.12.09.21.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:02:21 -0800 (PST)
Date: Thu, 10 Dec 2026 14:02:16 +0900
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
Message-ID: <axoxRzLSxzHvvS8T@google.com>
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

One thing to note is that what this doesn't include is:
a) CPU / battery usage.  I can't imagine deferred compaction not being
   better on that front.
b) Memory wastage stats when system is not below watermarks.  Deferred
   compaction should help here.  Wasted zsmalloc memory could have been
   a page cache memory, for example.

Probably even more dimensions/metrics to consider.
