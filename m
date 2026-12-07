Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667318;
	b=xJWyrmGMgw/T82lUKNnO385K7it07QQjVrg22rFeFwzTD54pFJMjVYXGvvKY54vmdty0
	 ys4wNSLx55QljqnclHcERbzpldKGhBWAP1egB5rJCrKTQHhHzs4HTcQM3GZrO2YQ6qBEh
	 INuqC72P/hRs8FSkU+ZtQx7N7wuL+GudbIj7Ck1m98MrP/qtroBTJtVjz+a6FurGrFwE8
	 05X87WsTygaDrYHDquVTjY/g3yyszZFN+9ofSYooEeFRRXglg3Ubma5i/KrdhMX4IV5t4
	 hG4oZ6AWsS7vwgOHmnaWZvNmm8qXy8/nQV2lfycHvbRfvyfPofOE7hG4dzY6WRW0S8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
	b=z1Q+FVJL5FYwUp5oYndnBHAPUZMM7PTik9SZeXCmYJXfl7+a+iJEWZW8lwydw/MlhalA
	 PFs5w0pcs7XVfAjpyWcl+BflwarW5ty6BC+3vd38SGJyKvbmXk97mKEibroy1OHhuvt9T
	 yK2Uf3G56yDWHk7TXbTXkQeUmytMHAw/BnN/WVunNmeRuI97v/2nz9fLGNdQsqb5Crilk
	 mR2NNemwmuGmvhvDADL4tTwLexTmYRJIDWdbYUZeXbQ1jCUzaQO++mdPd+gBkzvqNGFYL
	 WLHnTFNpN1bPMvBhONCUz4MgtTZqpuV6rVNUQ+lD0a8zk3e+HsnyCugEMHlRIKI+Umg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16ABA606A338
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 18:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16ABA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949680e6d83so322535685a.3
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 10:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796667317; x=1797272117; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=uELIKIYlHgJoAZoughXMOU0bIO9cTFfLT+9VtltGFKlaCXBxI/BQLAzg3MotodvlNl
         hOVhkWTAJKFxXg7cUPqiRuPYyxii0U2jr4hV91wfezorBMDf2wPk/hcgIFztMfMmeqcp
         lMF5KBanYJN32NYAcVBYOkpdnx87X4lKl0jcE//5bVMwQrWdcmxBlcuQjZlcqMONeFk+
         ZY7xDZuopwu0X38FKRHV5cn8/p3C6/geAsIBnFpJCh6b4dBBllL6x3sOcryOe/X2KSNG
         z8mA3XkPoelzLp1zwlRA+f9d4105a40iNiD0FZrfzJbLApq9UBDY2ljuXDVPI74+unks
         LMNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667317; x=1797272117;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=AGtD7Qo8QDpVmG9UQxYnKMQcLf4YWWWKQjhTNYOoCv6oKbM1pywMUksD4J+f9PrjAI
         R4VmWJlTPzV6hBzhfromyXNCXYwfoY+pjYKHIUoIlCxqzgfIFZXQEUDVFqVhXo20f4TJ
         PhEy4DyjbAOkoe1LnkoDcMqfjFuEUMOylcVTI2xENhBrcRyNvz4zEKo2IpQy6VC7Xsgq
         OkgS7m4WLNKVpkabOrfSSpvCrtMChL1Qrx+TKHPS7alnJhUWugqYmwBPI2HdFGSaE4BR
         sBR8zaiv+e6JT87N+Zp0XlZqc9MCyX/UjFxHzrMpe7MlnwjLMerj+E/3Aht7C+ul+fIi
         07Xg==
X-Forwarded-Encrypted: i=1; AL+hErE0TyDI4wBdjrUQcHINQwYBTKnA4LeRqf5MRnwZv3oDBZ/PVa4Ecqe4ZX5SSmyVAVmdE3p+P5mVKrQdCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mv4MhI06LOmK3Cspt6yz4DHrVF6ZhOWGTn4Dmw5VhB5Q803lP
	PbYYugqGM0TcQ9b5D2mAJjp3eS3IaMz6rl5KBZViDqb02bso8YIOef+FzFfu1Kubdis=
X-Gm-Gg: AZFdTZcMiwkBjOdaVxVP9Ou1OdgpbfisMxsdXP66bKYvgRQWUOFeHPqcoCbDcwpeUMI
	wvHgr4ekri6xdvWIz0CkzoZu8wtqrxNPUsf0/FJnewcfAyizwhfKFTz02SvVCZ9JqA2wwXZ9ws4
	Tr67zVhHikNfZmGozp2qOMqJUC9lEMkQtbE93cT8LioN89SpKzsWgZsAken9XCiIFQQkz4VBNlE
	OERvCcpx8YGRLygLxwwxxHzERsC83Br65P78vzZ2xfb24ex5fh593JQu20GMW8uvBU8qBR1N6ek
	mpeQKFJ6WL+rzAjERFpAF6SDUPvhVfUZyA934uN33K1vEgiFtFhbUFpAxGhTRsSaDP0DhEPVCtK
	oTCVQP1tKyO8FFEnvvGy+/9j65HBFfxbUWSmtAOy2Ez0ckd57jhStc9tQD566KXapc/ND6o59QG
	2fy1n2WSZ0HSA9xMhPjrBQu19SjsutWAZIL59MQ1mULW2TgGTLisUYhoXssUM/iIFzLbFh+4epq
	UEVDlz7Ndz6aSziVuN+GZIqCZ924fXtIUfaG+pyz9142VO2qoB+Pc+zYuP/oqUK7mAEZQ5RsgN5
	GfQD4Hk7k7IPxFshVjtJiJsL7qyiI3BvVH98k9aInt4tYz/1+JtGfDOEzw3ABT0rhTn4RvUPngT
	b+uTHcYs=
X-Received: by 2002:a05:620a:618b:b0:947:8354:c694 with SMTP id af79cd13be357-94a82df5783mr1643579585a.49.1796667316959;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49f2c5sm977321185a.17.2026.12.07.10.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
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
Subject: Re: [PATCH 07/11] ACPI: NUMA: switch acpi_map_pxm_to_node to
 runtime nodemask length
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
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
In-Reply-To: <20261127230128.111933-8-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-8-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 13:15:10 -0500
Message-Id: <179666731037.2841792.15795392216532420375.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking condition.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>  drivers/acpi/numa/srat.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/acpi/numa/srat.c b/drivers/acpi/numa/srat.c
> index f5616830f5a9..d7acb2e973a3 100644
> --- a/drivers/acpi/numa/srat.c
> +++ b/drivers/acpi/numa/srat.c
> @@ -74,7 +74,7 @@ int acpi_map_pxm_to_node(int pxm)
>  
>  	if (node == NUMA_NO_NODE) {
>  		node = first_unset_node(nodes_found_map);
> -		if (node >= MAX_NUMNODES)
> +		if (node >= nr_node_ids)
>  			return NUMA_NO_NODE;
>  		__acpi_map_pxm_to_node(pxm, node);
>  		node_set(node, nodes_found_map);

This code is used during __init to actually fill the nr_node_ids map,
which makes this confusing if you don't know nr_node_ids=MAX_NUMNODES
during __init.

That would have been helpful in the changelog.

I doubt we'll ever allow adding a new PXM at runtime, so this is fine,
but please update the changelog to reflect this nuance.

This is another example of "subtle changes" that aren't laid out in the
changelogs. I agree with Lorenzo that these changelogs are incomplete.

-- 
~Gregory

