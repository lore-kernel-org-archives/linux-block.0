Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406790;
	b=rdtLL9imyetBN6JAAYoUvEy2m1J2tT3vSoDK3Sz7LSzOv0UeNJ72SelpxKxY3gt0FjOE
	 qG4d601QjfgIEW17h/0T+cm8wFx5TdwejanQtYtzgMOjWfwqW4XNOx2euL47z67gohJY2
	 +FNi9K8zbYMu8qzP8CGT2heORloeoiKR4dQQfaOY98sy0oyencysU0KzgsKHbOaIpS6dG
	 JfOaX/zFXIZ6xYVbA/S03S1ejHlQShpufqpCosrCwTZD8NMdhRSZtQYtGw5YQVEPw3CRH
	 IT6Wb1e8jAKo2k88YcmTWr3SWZ8dfCXiq6y+/WIM8ADYiFWzCJZB7IqkcpqdYDT4XfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
	b=3LQ9R9sWhLsqfpmEhrW5aZQkU46u5xgNnjQPIS8C9oiI4p/owNvWYB9QeS91HqVr6rjN
	 Dwrp1QhV217vCU7MhSXSZqFfa7o20X5kKSIoSpb7csSFx29hv3R8ST0f2QfKyu1FHspvt
	 i9BkojNSQDP0bDX8YAFgfmFB2DblCwGlpOMPUE3ZFtGsukzIGyv9IVjv/psF4MynX6LcD
	 g+X1MfPl4lYuUQFqTDKjs1S/UL0Kbe1wfSFC2N1TwCWe9ecMiG26iEEcn5Io56ZFZF24U
	 ZhUijcPpSblTkSDxRYPXKEjcXdhVuh9IuZbDfSif3sfln2NPRkiC29ijFoWJ06hpA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="D/gdCxwf";
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655A1606A32C
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 17:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655A1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=D/gdCxwf
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921e7e4b493so9901906d6.1
        for <linux-block@vger.kernel.org>; Fri, 04 Dec 2026 09:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796406789; x=1797011589; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=D/gdCxwfQt1nm1pLaG+lThpd8BO5yvXQ3B7IpqhyL8IhqLW7SB+ttoad4s0bWIXx7W
         fw8boH04FM/y16SaCSlmLFNHbOjM3LjgjmrAgSR2/fzIQpUe+pHVu5hYUb3lVhBgOiWn
         7rWXy+MxJ9xuDUX1ipY6OZFQJKA8/x/63q6AU2yqhlhI6Yt2StF0KVZulxj+1spUV/8T
         TFs29eN6PRiPN+CCLwhmu8Le4nT7qO6y5OYvhUYWPjB9HpDbAS9eu1c/BcA6ys9FzAYu
         R9D1hxp2FYESk+h2s5q9aDlzNDDKFpJxaXnHC2+AQhEDBAtwmpW+0qPoFY3/IonAzlOU
         C+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406789; x=1797011589;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=DN6HpQL6Z/IZ8iQNsAx2ckYKeoOHrIi9o0VBug7KM9cr7azxdSvOIM+E2lb7payS0X
         xHnBAAemkBbvSL2j5s01PAObL9TRo1/HvhFuOyOhALPAe1D7h2oQZ242C1+zlOtZjjTQ
         hbqHigtFS4LplguoBAJ2KicWyO+Y0wV61oNf2G3KipIKULYYBWLdDNKzgs849XLcQ82F
         1meoe+NIAUk57XRlKA5FOTG4J3DlvZzQ4INbzB4WnMYkwbSG/zEW9cFRew9cKIBGSqfH
         jepn7h3wXL8uZ+/BNZ971VFTNUvh52NtCMWppe8ixQhZHb7bcmE1t9Tg27thEoJQ+CP/
         ZFjA==
X-Forwarded-Encrypted: i=1; AL+hErHjF3esawy8Gg+deS1ozDFU3OCep87tgPxG8hl4II2jckb7elHLNiDmtSB7GdChb0q9qdVsC0JVc0rVQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFM4f7M0c1GvvozgBUkQQfQOdqk9sHkftUSADWQzj4NcmaThNy
	g7jLIt3ifkqbOktSLxfHdGUkGC/CC4t8NdeyWdRdV8ld+tic5pOtVJFnmZIEy8mQCeg=
X-Gm-Gg: AZFdTZedTlbw7wW6Kkzd5TzTGhKOOYT3L02qOGcNGz50aFdwdEFPy6eyUwKE0QGm1Z6
	8kgoaV50Kc5msVHxdHXOn+SC/kcSTieHspwmvF72eL9N/Mo6qqIeKOviVVMhPSowP1jRg0WQpb9
	7OR0NsQ14+T3tpHcDTYOcxToZuLwvmGTWXq8wWzhUL0s39sEonP8jmeuwkMDPVmL9gThd2QzPS7
	C7R32RiiaWM1PuQIyIg2gU6wtRLx1F9nO4Eks0+Rkp9VjJgNNaKMIO9DDZoFHesehOhJ8aaG0eo
	1yS5MB358eCK/EN/51eMqgwEIl2JsbBtQm6sGtjqmtt7qogksCcz+hAOaa0oVp3gclpdy28x3nj
	CEGNTLeYGwf3Jwh4ovexIVjm38OS4GW2cdhoj7MQqMq7XAruFybS2LZwpxWOty8+t1VfRC5DOFJ
	j4GVh4sbhBzWOR46Hz1g8KwXA5azngvJ04/GxQZQy5skXq8RbBwSBR9SznSrdkKdcB6ebOHSh6V
	w0bpnb2g543CWNjA0UXS9xIAoiNX+rtHdyNm0qakXeQFjy0n7gqPBcgAfpJ87eAmzx8HXs5UfuD
	b+MY2VxxMpwCPfzaYf4ge+WOXdXj6yCr6R5ZJ9ZerjlhwoyRg2z8vzhLCaUqaIpdfrGbQ2nGqXn
	os1ZBeeA=
X-Received: by 2002:a05:6214:2b81:b0:921:1ac1:34e2 with SMTP id 6a1803df08f44-921e269d0e2mr46847126d6.24.1796406789293;
        Fri, 04 Dec 2026 09:53:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627efsm27335736d6.15.2026.12.04.09.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:53:08 -0800 (PST)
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
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <aw8XThqaTZg_yJWR@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
Date: Fri, 04 Dec 2026 12:53:03 -0500
Message-Id: <179640678376.2841792.12783333256826172134.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 13:52 -0500, Yury Norov wrote:
> 
> set_mempolicy(MPOL_BIND) is 5% faster with this series for MAXSMP.
> 

just for additional context, you're saying calling the set_mempolicy()
syscall is 5% faster, or some other operation associated with the bind
after it's put in place?

if so, calling set_mempolicy() is not particularly hot-path behavior so
this isn't really useful data.

> Performance: MAXSMP vs 1 cpu x 1 node
> 
> Baseline:
>  - cpumasks basic ops are 3-10x slower;
>  - nodemask basic ops are 10-32x slower;
> 
> This series:
> 
>  - cpumasks basic ops are 3-10x slower;
>  - nodemasks basic ops are 3-10x slower;
> 
> Before/after:
>  - cpumasks: no significant change;
>  - nodemasks: 70-75% faster;

This data is confusing.

Baseline vs This Series are both slower? slower than what?

How can the baseline be slower?

Before/after what?  The series?

Please help me understand.

-- 
~Gregory

