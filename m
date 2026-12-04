Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355408;
	b=G6ibu1Vvof9/rPrk0S+lFcc8r5fyLbWtWcIiu0V6V6OKjkfYbyqm/Eq9m2npg7pdO19p
	 n6Qi43pQmsjhpTLRFaQpR3VoLkBAqGh/N+6Lz0sU8VP3zyxJ/xR4iwSqUE+AYBjh/0Z6E
	 0J+vQlNUle2UHbscJI+PRA4jBHQPDHaqRBMwZoIETcSPbX5I9ycK17Vqi31XEV6G2cddV
	 TDIwc2vU2+FHRHkmguQEMB0eJVA2jsJtAmu8yhmbkOFsQpN1+ZLnum/zGeUst7VkzOX1J
	 tq4wHIq6oT6Nhq49ziELNYpiDVBNCCo6N93zYRSybncuzQCHHa2ny/uZxIbfrZCGBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6yLebVXJp/ePLhL0uuPU2fmdYrSuDfYSef8WY/aeNXE=;
	b=Wd7X0xq9PZNXQLAkTj4tuWoaomtUbDfl8JsPGpIk+JVcLgMkYtXFHlM+p6ZoI21xfOig
	 R3y7tZTsjR23pq/H3dW8XELonRyf9+RuBqhQz1RTJ05HJAWOIYcd10h/ayfXb0Cavsjeo
	 8hANrccOBCuZiQnLM0q0wf2rdPfuoukNRPpQY+uD3WcHjJKSMa1+VubaW5LPERHol9ey+
	 UgrAGrnNkJcpAe2jyR7LZJmVNpIZklnLFBbzolldPGmzi165jTFPYs189mhXjGATd6x4I
	 JntDAPD4F9F/jsomD8aKiBNGYEhkypcMJ6mXElMrQltGNGcORK9EIM9Hhv0FVLvFsOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=m13MSw3u;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA686606A680
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 03:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA686606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=m13MSw3u
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94961d90b79so39500185a.3
        for <linux-block@vger.kernel.org>; Thu, 03 Dec 2026 19:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796355407; x=1796960207; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6yLebVXJp/ePLhL0uuPU2fmdYrSuDfYSef8WY/aeNXE=;
        b=m13MSw3uXDlyZRuJYpmDlap8AOOzu1SvH7kSFsUzdFg/klrgA9abskZp1+P4nDPZUk
         OVYTx7xr++NKc+j9xWuR/iKkTLdKEPtmSuHEpU97+eEXr/68GaUjh9f9oIaJYGwtV8Kg
         2xDpCTlrsdwmPHO3Hcphy8ZG6UN3Fy49TaH98NIRGEqHTSH1TCxQX7ydBJdEfwyP7W0I
         3rXPP38/bQaxOJ2YMNjhu9fOibT8BPbcKpBHQV2WO0ZcpPSQWzsvhUwDCzOvmPxcI2lq
         4WSo3MS7lX21q4seS/u+ZHRr+hoqoOnlnNwYMFYJahx88Utj26QHez+2fVfNR51KnyZv
         W3Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355407; x=1796960207;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yLebVXJp/ePLhL0uuPU2fmdYrSuDfYSef8WY/aeNXE=;
        b=IUnW0XgpA5RP26Oe2ERZ8ojHdshPOELDg2TeugWvw3A9TePRSCWxVNJmkqXDIeMUNc
         J3Pqo8BheEPHbrqFOSz+AdWdf7zBjLayFOFH/VCpxBLfNpxX8oVDaOfxw/RDRnHbNf7Y
         A6+RYN38gKIw9+HeqWc0qj21cu9kPhYvE5pGC36hAT7MCRF/AThdO2RGZF56XFdOn6Hz
         pIg0UyOOT2f5tncUfl3FlYFguGCqNt9rAl04e7HhAioq4FqWO6nFe/JiBWm+0FrHAS/9
         cRfBPNtpYDjl5tep+71Xbv9w4woYRfk0Nrb2mGs3nyMI4E4qNbFm9nD1DqfaQz9aGp3N
         UoUA==
X-Forwarded-Encrypted: i=1; AL+hErFmXBMeI2LEr3zj8KuuPQPyJ6YeA32fTewHr3yzlntePQw9SQ4ygrGeAaA8HsVRv9q1CC55/yWe3AyI7w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8DdntkctF2MRcBiEKURzgJ/1D3FsHdFRS5BzJzmCQyZub6Bjc0
	csja0f6PJ1Zr/ikL9tmt9zjnecdHDmbtdWdGiLK0Kw2/dfNbt1QlVyk3hOhm8/+/LWA=
X-Gm-Gg: AZFdTZfDkUYUG8ZN5ECbHQ+jqwjp03PjHrMmiRhF1Osgu8v20Y3QBaLBN1SYVT5JZK9
	BkgO1g8c2ZGm8MB9xBqj1lYaqXz6gN95YRCpei2AYxLCHpfEHUr5D5lwZdvJuIAqGTzSxiOr1fZ
	IR6KiGUQqaUPebnIV0gQ2na/BOy/zNTA3BlW01IBuA6tYUpk+ZSa0VfJ2E2ki54W4wZoLAvK5Gz
	R4koXhS3lrvFpFF8DT2na2lfuQk1TGHSwxfeMwT/vzYQwQndfCCv8DjbXOV+IDTdq6qF8YNc5QJ
	V3y2XyGGe19k0ksUd2EyHviG0udv2Gz0NJOOVM2U2GAMfYg/OxXy3cE+Bmj3xO2gDSIZMNiBv21
	kISemCy9x+CFx89mcvifW0BkNuchyJ0M86R3z3Z/YhKiG9ANOyMKRgb4+q+iEnXWyl4FHUHbuG+
	4ZwPijLsdMuyRYeZ2hM3xmyIxyEFS7Y+lW5lmg0gdO/N3220Wr9hwoQukKdcfS4VzSzgZjLT5kv
	l3zkN0hkWZWJIaXlauYKQKW+2sY8Kqc91hG3vXoZInOFhEYuyNFpX6JQ7+zKpJCmzSzimWZofK2
	aXtjR+yMPEBRYdsEge/AwzUhVADt2HuAOLecGsiPo/ZH0OIZcrBT3R2l9Tw798nXpICl+6yGJgj
	EEIzwhsE=
X-Received: by 2002:a05:620a:4889:b0:93c:a191:88fe with SMTP id af79cd13be357-94a82690380mr117680885a.8.1796355406678;
        Thu, 03 Dec 2026 19:36:46 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5166c5sm131422285a.37.2026.12.03.19.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:36:46 -0800 (PST)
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
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size
 bounds
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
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
In-Reply-To: <aw9f3BAkEtF3-4TF@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
 <179606877701.412063.14508847057119050581.b4-reply@b4>
 <aw9f3BAkEtF3-4TF@yury>
Date: Thu, 03 Dec 2026 22:36:45 -0500
Message-Id: <179635540504.2841792.2005044088717378533.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 19:01 -0500, Yury Norov wrote:
> > This breaks cpuset.mems :
> > 
> > 2 node host - {0,1}
> > 
> > echo 0-3:1/4 > cpuset.mems 
> > before: succeeds - result: {0}
> > now: ERANGE
> 
> Here user explicitly refers non-existing nodes 2 and 3. So, as for the
> patch #3, it's unclear, do we erroneously accept the invalid input? 
>

You assume they're non-existing.  They're not presently hotplugged.

cpuset.mems can contain valid but empty nodes, and this is allowed.

> Any example with explicit boundaries is vulnerable. The above 0-3:1/4
> would work fine for 2-node machine with MAX_NUMNODES == 1024. But if I
> will recompile my kernel with MAX_NUMNODES == 2, it will return ERANGE.
> It already happens on master, and nobody complains. 
> 
> > echo 0-1:1/_ > cpuset.mems
> > before: succeeds - result: {0}
> > now: {0,1}
> 
> Did you mean 0-1:1/N? 
> 
> I'm one of those who invented that N notation, and I'm pretty
> confident that "2 nodes and 0-1:1/N" simply means all node".
>

Before the patch, cpuset.mems parsed range endpoints against
MAX_NUMNODES, then checked which nodes the pattern actually selected.

After the patch, it rejects anything in [nr_node_ids, MAX_NUMNODES)
before applying the pattern.

For example MAX_NUMNODES=1024 and nr_node_ids=2, 0-3:1/4 used to succeed
and selected only {0}.  Now it fails with ERANGE because the endpoint on
the range is 3.

Maybe we want that, maybe we don't.  We should be open about the change.

Another scan, this can also affect the tmpfs mpol= mount option.

At the very least, please note this in the changelog and make it
obvious. I will likely test this all a bit further.

> I asked AI to find an example of using N in the group part of nodelist
> description, and it found nothing deployed. I asked to check all distros
> and major apps that would immediately observe this switch to runtime
> nr_node_ids, and it found nothing again.
>

"clanker says this breaks nothing in distro code" is not good evidence
because we don't know else is using these interfaces.

It's good data, but not itself an argument to go forcefully changing the
ABI without discussion.

I'm otherwise ok with the overall direction of this, I just don't want
to overlook these rough edges.

-- 
~Gregory

