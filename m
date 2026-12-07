Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664424;
	b=0yhy1ilP533Vxmugprq8FVy2cvorcxUa/QExDZbnsvrHy81brOnuMpELOeVJEnlQAVrG
	 DlEBsqa6Zw7OWpQaDo6PmYwP/O2oDFaBmuJeAiREmh4ZO/zQVk/nOVckwQAhXbcTVdsYU
	 EpTj4vEYBbmFtPuQCy/4yeWL+DKA8KaF0zuOPS92W9JfieaqIO6NmYVaEbdNIe2YjDHXh
	 qo75zChZA+xeK2UWj4lQu8xGglX5bM8ecDQ+S3v8fGdQFfGpCHhUW5OL/QP3cRAGtLhKG
	 u5/e/Fo7T2ETcYXZPuz5mVoSaTCmwZeh6MzIAQZNyDPTD+ARlqseBpOY5g0bA7uGsoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664424;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+T57HEfalLrZ9ngUdBvn2zGazgK6C5Be+KYf9fGjfEk=;
	b=GTD5Le/++rtGQibzE63srDSylGNAXwez3vHOQZDm1ICxok1BFiWIvnlqV3md1+945UHf
	 4cx/D9oLeGwPYw9UZTkmj4F8pWhyVr73s7WmtObzBRmIPB/mxNChEclXjxQCeLF539xyI
	 Mp4/ikMeSBtX4Pw/Durg6W6mdQJreWSOGzRrlnvZnrhOg029lIKTqsrLh/O2+2YbLZr/r
	 rKOe+SVQNHFW4hBdsPBCXOwHM0uNIzfMTo4ykkUJ0xIkVm9+5gl/iVBjWgHt9RsNYQBVw
	 +ke+AQ/dAh998QF1ZV0mdPhZRrTpMHe1ESn3UKDubKOn6kYEErTHsLm2qpvPIvGW2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9u1kUR8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D76606A322;
	Mon,  7 Dec 2026 17:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9u1kUR8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB721F00A07;
	Mon,  7 Dec 2026 17:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664424;
	bh=+T57HEfalLrZ9ngUdBvn2zGazgK6C5Be+KYf9fGjfEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m9u1kUR8/KvcoAR1HLLBs4+oFaWzyEHQ89lu1w5d0oqJcp6i/p6RXrjZbMLFqWPHA
	 Kut8ecU4RivQ7ni7zcuSSDi6irRWfxe94jKiTaILfUdIXwR1lkW4XgFKPlzSe0P3vJ
	 pFs9pghcvcjdBWC1fVWHZKpH1ueNLhwYViVUI9hEqEp5ZrIOdOgva3uMzoijHI4QXP
	 l69br1ssoedxuidMQODM3IzdoARov37Fw5MbzEwXz0z3uMTzPiQ2xltaszr5XOAg5L
	 GRO2+9A1i+dsMp4jxqKpF4HgatfkIAnZKLJbUJ5AlG5SArsUgeaQBHK3po2HIIbnFD
	 MHxQ2N6f5jhNw==
Date: Mon, 7 Dec 2026 17:26:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <axbrjpKhfsZ--lQL@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury>
 <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury>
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
In-Reply-To: <axbL5UqJuopSuMZ1@yury>

On Mon, Dec 07, 2026 at 11:12:10AM -0500, Yury Norov wrote:
> Lorenzo asked if this change has visible userspace effect, so I
> demonstrated that with the most obvious syscall. I'm sorry it's
> not a hot path in your workload.

Just to clarify (my mail client highlights callouts like this...), I was
asking Yury to actually mention the user-visible ABI changes here and
explain why he's doing this change + how they were tested :)

Gregory, if you feel any of this is unreasonable do let me know! I will
send you a nice HTML document with an apology in it ;)

--
Cheers, Lorenzo
