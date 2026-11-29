Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926141;
	b=l2/b9Hk7N8zgQp6ent3amezk/oov1pp+2Npy01qJ6CiJ64jXm9wK3+jop0r8+Zpqw6dE
	 FE/OUPrbblN7Igy43U33yCvWnpexCgNmlQykCxmWL8K4pHhhjEeiyW649Brf8WSiErYUD
	 ibAXKaM/BV1LNKl/NAUQzkJBtEVITTY3ipwBwBAmfD9yxXYd1LvUqduZ/rBsPhP/oIrPW
	 nvjOWvhXcvQX6mu3YTmFFd/AvvZLMNNMw9LEkHfg0pvFf4aXdvx5uVYpXKQFNvfGsftzs
	 z2c8Mg4g7fzwBGWXZZ5Sb/5pn5DDaFFQiNWZ5o/qi/8XRbJFzsC3gdYrf27snufWUXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
	b=ZK4bB6sRlPD+x5zMS2Nf8H81hyFbXiRYdWBo9tAOPQMeWuppqR/HTwli9b3jpZu3Zvfv
	 2EBUQ7I+c9RRZ4daEZ+XFIMSHTHL+1ev7LiAa+Cp8lzBBBWeAlt//M/FfDCbY+mEaGSq3
	 2/+LQZZSJfjIZig/xqak6gGVqhnII4rInXcoVAY0VZRmEo+aHDccFQrqbKBH5NwB56Wqe
	 Ex3bLLUPk0aDKbADqey4AcWlsRtydsQGTRWL1hGQQpdUvAiCLsryAu/iFmF/G/Y8MzOvO
	 49CosAkOlUPOlkWUJfMjnSkB0XBCdLAaNtGCies1Uh9yelbZgJrjDIRMA6g5UgZabCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XRCplFRl;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25435606A31C
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 04:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25435606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XRCplFRl
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c51373ae637so554019766b.3
        for <linux-block@vger.kernel.org>; Sat, 28 Nov 2026 20:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1795926133; x=1796530933; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=XRCplFRloe3ZtqPp5nbHkMmfTB3m4XcBZ5n6HYjmKKPM4qAdDO+EEPrB5AybppzR2z
         GSWwK82uoSNRu3bMpWZt1rMoRbUKS6ChBva8aSB/JNNikWrzSxFevplV4iGHFLWc2cx3
         vXioWAN2FQVEJ6TeOizNCkvOumLb4X2fqQqts=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795926133; x=1796530933;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=Yoca4mdmy+99tLyv+SfZIMnCDd6SfF1/tWVNtYWKvJmcV3/TL8aqHadQVrrI2+5AQE
         4GUC4O8RG6ngW6BfLrs87kRg01TFgVuop6tacu6M42puUSv934lU7gasNpaqaVLgxqpW
         6opDXbwdsVZ8fp9WpH5ZPqTX4NhMGwg9uZKgzYdVijMOdkVWzcQlijgvLVJ9vL0Jb/1B
         nU5NZQMdEpPcx6l0lBjpEYINpiR19s/mfuWNhlL0bgowxbb+vGUNrQzvBKzuUoyUY7F9
         Q/X6OvIBQO/veZB7oMi1RaJjMm7Ji+y5+/mmEmBlIH+NVhxaJykxPl900SLvjW0y7W2q
         MHgA==
X-Forwarded-Encrypted: i=1; AL+hErHniM059COpjamzU8c65x+B3rdTZKFt6f1aVxE0QvECLjeTy9+myohi3O0RxVS6tOM2lNx6mKIXdk/oSQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8MvDKy37Hou9isS7A8p41lymP8/vIm7u6+cQPOjg/XGYSvOb9G
	IAGSjh7iGEnF1oLop2dM1os5I9UeNO0aFQAYhX0Q2LU/oRryjy2nREx8VM8SX/R7SfDIZ1Xm17a
	eXy31YbY=
X-Gm-Gg: AZFdTZeM38f2wZfuk0sEypYRK/PiBr9dajLDFAQ+hftFT7r8MR26rMUBB8UCD+XIJ7s
	jxIF8b03Yg2d8DKza1gwFny24FZpjTIboOB2kKaGH7+9/3BjYT9+QkJqn+yViycNfgaE+xmJEYT
	Dp7op1Z0JN4ofh0YEo3NpyCU4zzVEMT/ffAAqEX/iIpIOyJXTDaE12MWL4nKJyNbCsO7DH5tX7e
	v7oAPyHIvBkwzNspHcIVH0i0K6jn7E9nouAVQBA10JeEC+vMkFI4OEvxkbmSc8TNn6xoNUTtLyW
	MEgLEmhd6wl2lprs8XuKvuyZQgswPh5yocDjqhY4IYP/whGtQTjAJ5yYGt82tFZbS5OemMV+J+Z
	fe9P1MvYI9dCC95r7mt/pQdRdZxbNsaIsPudP+dXoK7DSUMNXuKpHdidwHlT9+IveB4idiaphen
	S7WYrs9YeD9CnFPRiLdqxs9qWagCh2Ew9IjzM4EuJt84PBhKjOhtA99DwY6l0CAEIBhG2tyEGkX
	uTqdWCWI8M/AjW7uBXyfhWS3pi0ObLNVl/DpRfOy69ZYV49M93rcKOT3k05JjRYMJnavfyFjKn7
	j8vgtxXgFJrHDESeZuVyKXiU1ktRP0nb7cP2r4jkmBypdtrePorujMt5t0ajOIaxqWkkizil6UB
	SG4Gu
X-Received: by 2002:a17:906:da0e:b0:c46:a72:e0c3 with SMTP id a640c23a62f3a-c513a84dd04mr1960082466b.16.1795926133487;
        Sat, 28 Nov 2026 20:22:13 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com. [209.85.208.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1027270766b.19.2026.11.28.20.22.13
        for <linux-block@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 20:22:13 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so14620583a12.1
        for <linux-block@vger.kernel.org>; Sat, 28 Nov 2026 20:22:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGUete/UASYLdvfpcgNqsgiHGTafB6saqaM7dcqdjqbsfh3Aimup6Hh5SOKLjYeZQd/uSgqq78tuLGbxQ==@vger.kernel.org
X-Received: by 2002:a05:6402:ea9:b0:6bb:57f0:6912 with SMTP id
 4fb4d7f45d1cf-6bb57f06ee9mr7437147a12.41.1795926133205; Sat, 28 Nov 2026
 20:22:13 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127230128.111933-1-ynorov@nvidia.com> <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury> <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
In-Reply-To: <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 28 Nov 2026 20:21:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
X-Gm-Features: Aa3M54pM1vyMhwS-Ru4hoStPt4tsT8sVqtyni4KzyDf6TMpNajHzoL8nMtDqZ44
Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
	Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 20:20, Andrew Morton <akpm@linux-foundation.org> wrote:
>
> otoh, I'm sure our downstream have considered all this and have good
> reasons for these configurations

LOL. No, I think you're giving them much too much credit.

Their configurations and complete random noise. Some of them used to
just set CONFIG_MAXSMP or something like that.

             Linus
