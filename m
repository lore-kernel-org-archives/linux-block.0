Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664273;
	b=4laSe+Ot/fF7DEQXQqrlxGptEFtOJjSnZcky7Rg5X9+GlLNfghs+1auy07WI/mmXGdlb
	 fN8CdvO6l4C5T2Cc+hFR+2RsOcLu2M1fqNgasde2blhIF7KCu45qro6go7iJjir5AD+j+
	 beKaLIqRd5DoWBoI3eC/pgHZBaQOcUYI5v0ysOlTxEd3dSVDIxn1VGxypmwclCAwcLSo4
	 8/y4cYlInCKpUD7LJ2eu5Trj1fWyhHKpZGAD80sCLUzkhKZ2KCCyHTm8pdmvoQGulY3ZT
	 1tnfEKkEUreAi6xoGzYp3yZdJEp/mgvs5hymhA40fnlXpDb1hvxesG6OfwvHxXeXX/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
	b=X4zTeUJwzAM6X9c+VWZs9GlYgXuWhwWnvw8vDcwhKax4gC4bDq9WtZ2xAmdN9PIfQXRX
	 v2wBA0qa91x/JVKrjVA2P/fJDwRG7WaZ72JEuw/cX4m4WY/bpr8jIt25MGk00VOBGZ7v+
	 eiK0tm7F78dxQgjigsdMuFrHByZwaB5H6xudGO/YhJpc2t1NfU7aogMzYG1w9EDaH13sz
	 pFfchSLMpkK5xVQKllqcGnltpEObAxw+VKLDs+5XCWcxrJ6mubBegZq/6DHCJLM8/DIe6
	 q9rQ6Y3gWeXLqeUSl3zqog7xkut7Ruic8gVzq9inX0oNwoZIwFt+BdQSi937oKrQceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uwKEx7Z+;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2DF606A322
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 17:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uwKEx7Z+
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d360ca878so27461151cf.2
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 09:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796664272; x=1797269072; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=uwKEx7Z+o29TuGVSSWd7irQZ9sg8M6q3vQBtVc55JjtIJRG+TRNo/SC0K33GHEFG+3
         uEtgjS8r6eWr1Pj9aY1spWkz+IafbJlMYYfb85+MpOvwittJ4u1s9gNQUSUcp+kCAmTe
         qIG+dSbku0+XawEZgYjbVO6Tt5dA+heBiAXl0VZnfJFgBK+5YemUa+kyBVBL/9KWfkpf
         RUxfOc4N9fVSn7aRv9s9a2poYud7BCue2lmU1uTKYZt8ipm3NLJdP0q+ysCU+8yKQfOb
         cGW5VNjaT2Cpz9EQx8AvzQNiNx/zV+mUQYcViRsTUxqUDrj/aNSfSXKLASmW3rdCQXrk
         RYeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664272; x=1797269072;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=CNDkVEgMEc9HBFodsz2QdVE/C+mg4mgz4SnFw+ybUbSQBlrzcUl1I5zb6q1fqOWbk7
         j+mI8n/+OOgGyASWpXoMCF8MUC4RBalMVx/znQRsZBwHebJlADWYjAdq5nOV8oeGnGf7
         tDsyMVryEVPA7Xe8M9STDWXO4QdkU4i6/09Tl9P5MzO7ugw+cwIK0iE48AeqfpDbmFI+
         9BWpREhorOGJwN9OqMGB/buOj3nNURdzdD5uw0vRIIW46YSDX566dPqPSGq46Vf8i6LC
         rTlhx1S6QNVChsVKUo8kDYRNzWdQ0/SM/woAldT3PBY0Wqvnx/lIY22+J3AhJ19ssEKI
         xotQ==
X-Forwarded-Encrypted: i=1; AL+hErGbUMJAQTISeMFMtupqQHL9C/cSUDMhDugrVMuL/vCQ89E75ufUiO1EEkzX1YLbRZBc0sHI9+3KxhaoVg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9onziC3ORr5ZF5dNvjEQ6oev97spjcd48UlM+LM33v8tN0903i
	iDVv5YNn9kHglY5oMcIMUHEibSAZJpe/RBoS72jk/Jq3O1MQZojt9XcqFdhvd9/J4gY=
X-Gm-Gg: AZFdTZdrV2b7RNKrU2Z7KyvMJ+VFBUJ5YwcCppPk4JjQo+9J22VYA/pOBDecaW8ilhE
	IXCcEDrpC4XHPm0EgRNFaqZhTGDUrvnO65KlDykGVCafHNSiEUwTyo77PftIlJc9dHOwV7iNU3h
	gyZjwo/WRmy+16D7FEewAGLpT+AuSHRjG7Rfk9QRaYRKef8Lr8hX2+/DZPxFumvv2G6QtF2pkZX
	VZI6JvONfuF6aj3w7yw5ZcFkoholYTiMQtL4nCiUmkJ6q4+llUQli1/4nyvcA0SmY8UxyTDc5IK
	9KyqG9Q4nrW3ie//CpHQL1AO7hJedIkX0iWP1AOA27VJasa9u73anRp/Wn5fKZ4t1Nns8D4kgAy
	h4X03zNUzjY5i4vLWN+x0IwM0GilcNfKCgf/XrbDB7xQ1HxBQxdC6IMayfZroplgJc72JJEU4hY
	Fc7cZveHD79jg0bkrYxl8s8cwce0pwep1QfspR6TbDi1JSM5C9Q4Okp82D/rIXzPB9AqjU0rD94
	+kMyN2RSrtBM5l8/NhHATjzS7aZdRbZxySGpqC6t2LHgpP8OjQiLUmU8XEF79ZE8tAD5COtNyDq
	k6+Iukds4xj6yw/jjFZr/AIRxUMEPx3gOmzLw1uGGJ2Xw7WZ6oGwKxA89Ysnm011OH3Hpw1LQFw
	9wfU/hyaf
X-Received: by 2002:a05:622a:4017:b0:536:5696:165e with SMTP id d75a77b69052e-55e384a3896mr169053781cf.2.1796664271440;
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm96458761cf.4.2026.12.07.09.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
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
In-Reply-To: <axbL5UqJuopSuMZ1@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury>
Date: Mon, 07 Dec 2026 12:24:29 -0500
Message-Id: <179666426957.2841792.12489590114591138616.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 11:12 -0500, Yury Norov wrote:
> On Fri, Dec 04, 2026 at 12:53:03PM -0500, Gregory Price (Meta) wrote:
> 
> > if so, calling set_mempolicy() is not particularly hot-path behavior so
> > this isn't really useful data.
> 
> Lorenzo asked if this change has visible userspace effect, so I
> demonstrated that with the most obvious syscall. I'm sorry it's
> not a hot path in your workload.
> 

set_mempolicy and mbind are not hotpath in any reasonable workload.

generally people aren't changing mempolicies at incredible speed,
and if they are they're likely migrating memory around and that's
the primary overhead.

Patch 5 has a lot of runtime hotpath changes but they were using
MAX_NUMNODES as a terminator which was likely being returned by
helper functions when nr_node_ids was already reached anyway.

the answer can be "mostly there's no real observable change", and
that's fine.  However:

> Nodemask_and() measures like this:
> 
>  Configuration  Unpatched        Patched 
>  1 CPU, 1 node  0.2567 ± 0.0043  0.2580 ± 0.0046
>  MAXSMP         3.4804 ± 0.0408  1.0016 ± 0.0073
> 
> Now you see, the patched kernel uses runtime nr_node_ids, which is 1
> vs MAX_NUMNODES, which is 1024, and it makes nodemask_and() 3.5x faster.

Seems great.  I imagine there are some hotpath uses of the ops that
will benefit.

Don't see a reason not to go take this as long as the uapi pieces
are dealt with.

> In the HTML attached, you'll find more data points for different
> NR_CPUS and MAX_NUMNODES combinations. The overall conclusion is:
> switching to runtime number of nodes would accelerate most nodemask
> ops 3-4 times with this series, and switching to the sane configs
> would save another 4x.

There is no HTML attached and I don't open attachments from the list.

-- 
~Gregory

