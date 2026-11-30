Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067862;
	b=OCLw17f46zJ4VO2au0XNdJaU1jWz9hKOcZ7Bd2Mi8nCh3luf+RGEsAHG2fL5vlraC8MF
	 MYmGyJ3cK/+g8CaN7o/6CU0w+yZLUr4iBsDIBxZHHpCmClV8paPrKCq6Ib/dD+1W3+Wr2
	 o191BOlhSzmGplk8B37aZplo3eat05p3RH7ctj0ZPPi3cc5pmCL74MtKJTDo4CBTKYZRb
	 W2P64Kkq8Id4lS75L63HSBgDUKFKBvBWBwbPw4CRR8l35hy4Bq1VP5utFNED1kUCmbV5e
	 XAEp/aTG+xb0WhzdJKkAaIskR+B2A79CmLL7oXukMjyzPWS0bdZ18DJ+ynr8MduIS4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
	b=qLOLxe9qFC2bIMUwcfsUe5onf3COiY6nXFSHh6NLo/0mHEiLf84WceI1GCTk+l5BjLVD
	 3s+hGVHtQP3QHTt6u9OMV5hD4tg11KRjlf1fUU5cYW8rReD6oooXgLlDUFcKdF5MVkydP
	 2/vb2a9MfLxYy9TAv49pvtQ9oEsBJK+UJI5JY/lQO5mvvdS/SAWNG4WeXV35QtMbciLDi
	 QyTs8iipscCRylDBk/gn+Ds9i6nv0KH0p9fJj66nCiP0eRkccs/ay2zNWIn5ttbU45qG/
	 j8Cvqfu3kwgKJgzsj2VaFjDRaJ9bna9A+hzFbOdbQcjEkC0GzUpQl/lCBq2lvCnjM8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=koU4ndb4;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6F1606A32E
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 19:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6F1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=koU4ndb4
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92123971d1bso81386756d6.1
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 11:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796067861; x=1796672661; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=koU4ndb4k+B8k88hd9HhWnGJYV60APqA7+gZIFPfVbTmjnrxB9RPqcPizKeLYD/vtq
         QiuGajt48M2TGr6ExdcZtKrS6kipWoAfY10GsYhlhcKw08bLaqEaVT0wljhJmivcJlvs
         vuKJE37tmOxwWp99n4Ikv7zMieBHIuppNRmi6VW32OkV3EikCPd2t9IaTBZ87Dnpm+v8
         h3kxc4nsmF9j2Yaf/MklA/BdgK6kETnN71eBWFNqefqdzvDUedk+ybmDzDPMBPA7pjUY
         2FHpnwPcsiWaPn/5fhyk0LFEMxNFb1RHsHkO3AEk971jr9E0//1hxC+MnIgL07W8L4GV
         NhFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067861; x=1796672661;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=KEUPyoogzli9AtRtulrXt4TYF2exjW0vsx7vReDBe4mbeb29xK4egPmFInAE+C80j6
         LpgHVG55GVe/cGio7YvtpgpkoR0Cr3Y6EzdSR3y6KXzwd8TSHRYVj/n2TiDt9UVBse2O
         kntzL+z9xZHa3zFxIOi34tzH+TvtX1Xg4qK3FED6yFXqSuk/kYdPfmg5JPijOO+NjREV
         X2QN9grYr4oFC+4vhVD/vijP+Lun5tpfOvSyXRZLgJE3ZGl+wAC/Y+QKaCMGAccTqNdG
         vfhCZCkxuk61gE1GRIWf1PWwGO/q68IzO8kYSyQ8Z2nuhexa1e+RA+Q6ORvDs6qkDxeM
         OQGw==
X-Forwarded-Encrypted: i=1; AL+hErGgnUYVoDc0v2sU9imGtOUuwDN5DR17uM0fQASUe+WaqqbFN8CIiquf3dylGgYohGIRxvqyjbn2E0ZxeQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tzGWSBZMwAL/bz8GDUBb46wpfCbDG29xuo+3WoYiqHHVHYThJ
	tElhNJLiaycA8OKrSXcHkwv22iFtVdAp9GncFlPyTrP3rsvzNY5Y4udvvdJyCpyUr5I=
X-Gm-Gg: AZFdTZco04rweFjk1QRBzFjv8lDqk1Mmj05kQhR1wxvhbX75UWivSHj1ODrhVUO1+I4
	hxoAwrDBSrBJ1xsYUhXKX6AprCiDHgx7yT9yn+mNYaPEzlmGjwHaoFXbElGs7VEQqmdldnQhrKF
	ed/bft79B5TeQ628S++aVJV0UFIzcBiddSXp28zkRbW7qxqIFFSf8qaiXAEbViemBytPmuUvvnf
	/SpcgJzrT27qM6lG2ETdGRoDgNgUyL1i4gfX1U7BK7Twb2872pu+mw8n3lS56xT03hFvnWXocpM
	A9FgnweNMzCGqXvJpawkL9qkN5cKdTrrFWWWB+uUbVRzvxoR4zdUwVeF8OQUfgeDYdAzIyCUtAK
	lXyEmyOacrKX/cEHbaSi8zaetChkycXM/n3pedIpWmaMvHVQMuJHyl085FnPFtACBFmXJ3My+P6
	jPjb/CsUrbhSfn+Hf9/B2AUGclASBGJO41WEdYf/dhP0uRSzVqpo1ClAitrWj8WZ+tg2yiaXmm7
	XhQ9q4qD0k8xOUunNiy09ybytoIeJRaMWkiloskJjZ6HUmwH8g4/KSUp6SvWl5Sk3VVoGPZyTSa
	uOMJNmNF7r9YDiIXdepZi5CuGo18djms467j/DsyYikhbgi5B5uP8FJzreozVXJdRAtYrL6ZX9S
	ac1ZGU9phOB/UMutEj6Cny+73Ynha
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr146460876d6.38.1796067861223;
        Mon, 30 Nov 2026 11:44:21 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm300319356d6.9.2026.11.30.11.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:44:20 -0800 (PST)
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
Subject: Re: [PATCH 03/11] mm/mempolicy: reject migrate_pages source IDs
 beyond nr_node_ids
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
In-Reply-To: <20261127230128.111933-4-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-4-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:44:17 -0500
Message-Id: <179606785774.412063.4544398580306436192.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> The runtime nodemask conversion limits source iteration and weight
> calculations in do_migrate_pages() to the runtime node range. Reject
> userspace source masks containing node IDs at or above nr_node_ids
> instead of silently ignoring those bits during migration selection.
>

So previously a migrate_pages() call with:
   nr_node_ids = 2
   possible_nodes = {0,1}
   source_nodes = {0,65}
   dest_nodes = {1}

Would have successfully migrated memory from node0 to node1, and
this change now returns -EINVAL.

> Check the full MAX_NUMNODES-wide mask after copying old_nodes and return
> -EINVAL if any source bit lies outside the runtime range. Keep the
> existing destination permission checks and the do_migrate_pages() API.

Can we just strip those nodes from 'old' instead?  That would keep
userspace behavior the same.

-- 
~Gregory

