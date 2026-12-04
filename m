Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352929;
	b=v5vsGgDb7oLnEmVvES5JOjQ9VECrVR0IVpuCAeuM9BxiZPI3UB5pb79tnEY/pILdD9uY
	 WkN1IC285WHFGWHUNMmg/TBtxpFVydsPx3IkC24y2Y6RUCIP7sJI6p6T9YiKqkFgsg2rk
	 CgSdw1vpRp6D8DlBomlPCwRSpaA6lXjhvziz7YexpzulbWgQCSe+WYSHnNQytgFhUNvP8
	 teA6vZ/9ovIK4GDUGYnCLX0w6PO+/YIfixpNVaGivu91HHNcihwFIzGC43sjrFwt4eJyY
	 GjnznKoSM4RLADuiYV5m/BwG+9/td8sFqlHrBmbI5LWyNO5ywWl3h0cU4Yra0bsvQJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=qoA3pPf3YTtwZE3KVatgGXhrhwP2vbzOeHkZ7Y655qE=;
	b=K8kg9/pwf5d8wvphElii5nChQ4RBUIWRp/wmTKh1o7Z8hHIjl7PV5KW/NpnNQPhUVU7O
	 bdRmbzi6dJ1vqOzCZ0SujF9osu9bSLfLUsavozFzd9d2rYNYRuZa2zwI8mzILxvyTQfB4
	 XlJEUSvl6osrKkJTuQgsiol7GlV0zPWE0Fe6qbdcENTjvpOI6s6xC14El/N3ary9ofGI1
	 YUxHjqcZ2chTpHZJfnmhlirlKMacQQYqJDYq4E9LYrum4NwV8uStFqiCMr9wdoJ9Vo19m
	 WpeR5DBAVopP4qteFzzX6V3DPMx4Uz1SYrDzw0TwmvTyAMTxnQSumF85JqP+8/EM+qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gCFtUC/X";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA8E606A32C
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 02:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA8E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCFtUC/X
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33c10faf6easo67940eec.0
        for <linux-block@vger.kernel.org>; Thu, 03 Dec 2026 18:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352928; x=1796957728; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qoA3pPf3YTtwZE3KVatgGXhrhwP2vbzOeHkZ7Y655qE=;
        b=gCFtUC/XJON43WNf2mC2IPP9kOIC1hGgoaSLKalbJiDAMCppDCuwb5JlQtfRWgrUQW
         IzF+C0xQ1Kf3ew76YHmzKptgq64eAfAKJc9TzNw60FOntVSKyo9ZfhEyjWZylM18dIGU
         hEOlmC+ak9oYBm46sO9k1jlmrIQRz5c6txisR+CoELehuvJlZZTpeb12gXLWgO34u7C9
         ILabShDoOIoOsnJTkOyhgUOvuiNYxp+v2dX/s1v1SQtYUCSAz0O5cpqxbsm/BiSAyOkZ
         ACNgOi1iwkNjiHnBRdi3VdMwbbe1hLkxdC2HTmMReOSRBmmTw8o5OmtERwdM3S445sXK
         6DlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352928; x=1796957728;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qoA3pPf3YTtwZE3KVatgGXhrhwP2vbzOeHkZ7Y655qE=;
        b=AnPL63GiJ2yxExfio2rB+iwKCr0X3sWaoDxXI58dZpsmanFNE3K7KOgrC5eLLO0IGg
         uhp7Hdr2C4bxxDCXB6Bu6w8dolTsMKdZJhkk2e0HcbXhe4b8hX18zwHWv3hkRodIZFEj
         erlI4TjihcSX0kVgL0S9DGO6/FNVlGtmqbga5+gGA6sjJMdETeXgI3AlOrV3uVzSXnd+
         tlzveHOAcYhIkebGNNblfiOSx+MVheOy6PlhLuCHXqKljLHE+Xokr0mdZOFg5ci+A3n4
         4+n/WuUE48g5W/afu/GVOGqyTmfjRIbqZ2F6DBMyDA3g5SZAeZxkgmHyBMYkGKi2TnfS
         JkJQ==
X-Forwarded-Encrypted: i=1; AL+hErHe77YsudRfU46DMTIhFWWGkQCA5HRHvq3jsD3IPqd+xe0y3huhzfRH/LMQ3YsB8ZpBXa0X3u2pSOBVjA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+AdHtVmWtu0V3aSJ6aIkSAcJSuo3nvO87eBIB7d2JA3hUwtpWm
	1TQBmq1K9mBJ8F9UruzatktOS2KB0aQZlM1v8sga38ZkQmFiWBomUHpz
X-Gm-Gg: AZFdTZc/EJihy2sT0pSamIG9Sgja1a5qQS3h2DvxfwZB+LS/bMpJHSJ1WFSrgO9APH/
	JPKIRBSVnM3nYbfKK9gHFvjCaMJWTmC6zJBqCQ7wTc90aKA7iL9TLqgnz/t03jwOcyzyJf1IzQF
	KrBvC4hX7p3Hh3bs48qOxpFFzy16dnjxhNFScX87qFCbno+qeC4k4GACJYGkUfvLOM4H5ON3iPS
	zv1kxPyFr9zePWsyXnBIHplskgnfX5X7sK9oqNFkl+6oGm6klmz64mnl7lCfAmIMZlSHzZh60em
	Ud/38cWuMI0TaB6MgHje0ept2XVA3+uVs/AaaeV715xdXP5o2Xoy85K7TplePkSBlOzKFPDPSC0
	dwWZMH/OlkgZpF2j7rjWCsj7JgfWrPjdw63gUqyib2f/IesR1Q1KRJOD1ZQ5vfdMiyNlEhMdddo
	7QyF3dRtXQuYNqqFWRRAIfYPLI5ZJhuHxjFmxk5ZAe6w+Z/+khRnkjKPtE5cNmsBN5FgxFWcUEu
	U1SKlM/z+cFO+5O4tkQOtTn5Wle3STyL3WwAnnuW2poMp7Eg332aDyMNhKwcDfnl0YyFI5kx8qO
	i5m5mGvSPYwSIhai/M3fLIbYXCGHTaUu+yClsPBqq0osowJKptJjdxGYY2FMNVg4kqY=
X-Received: by 2002:a05:7022:b1c4:20b0:1b5:d170:5f55 with SMTP id a92af1059eb24-1b5d70a48dcmr1123916c88.1.1796352927192;
        Thu, 03 Dec 2026 18:55:27 -0800 (PST)
Received: from o6.lan ([2602:fce1:44f:115e::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm2845218c88.4.2026.12.03.18.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:55:26 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred
 compaction
From: Xueyuan Chen <xueyuan.chen21@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
 Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
 Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Chengming Zhou <chengming.zhou@linux.dev>, 
 Xueyuan Chen <xueyuan.chen21@gmail.com>, 
 Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, 
 linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
 linux-mm@kvack.org
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
Date: Fri, 04 Dec 2026 10:55:19 +0800
Message-Id: <179635291992.1911544.5833379956441668587.b4-reply@b4>
X-Mailer: b4 0.16.0

On 2026-12-03 19:13 +0900, Sergey Senozhatsky wrote:
> This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> Pixel 6 fragmentation numbers [2].
> 
> Removing the shrinker avoids mid-swap compaction stalls, but without
> any automatic compaction we risk regressing memory footprint on systems
> that do not run a userspace compaction daemon, and on systems that do
> proactive swap-out without hitting memory pressure (no shrinker
> triggers).
> 
> Replace shrinker callbacks (now removed) with deferred threshold-based
> compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> configure or disable it).

Hi Sergey,

I wonder if we could also consider cross-class reuse to reduce the
need for compaction.

In my Pixel 6 Pro workload, I observed that the 2048-byte class
grew by 3.5 MiB within a 2-second window while other size classes
had about 125 MiB of compactable memory.

When a class runs out of free objects, could we try allocating from
an existing zspage in a slightly larger class before allocating
a new zspage?

This would introduce some internal fragmentation, but might reduce
physical page allocations and object migration during compaction,
without changing the existing zspage layout or the allocation fast
path.

What do you think about this trade-off?

> 
> Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
> Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]
> 
> Chris Wiseman (1):
>   mm/zsmalloc: remove shrinker
> 
> Sergey Senozhatsky (3):
>   zsmalloc: introduce lockless zs_class_can_compact()
>   zsmalloc: add deferred threshold compaction
>   zram: add compact_threshold sysfs attribute
> 
>  Documentation/ABI/testing/sysfs-block-zram  |   9 ++
>  Documentation/admin-guide/blockdev/zram.rst |   2 +
>  drivers/block/zram/zram_drv.c               |  45 +++++++
>  drivers/block/zram/zram_drv.h               |   1 +
>  include/linux/zsmalloc.h                    |   3 +
>  mm/zsmalloc.c                               | 136 ++++++++++++--------
>  6 files changed, 142 insertions(+), 54 deletions(-)
> 
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
> 


