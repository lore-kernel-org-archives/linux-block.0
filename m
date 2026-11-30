Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056945;
	b=cx84z4GOS6Khwt+UmqFxUced6UtHb4Lpey3EDN2xJEw3yCZTlyc9/OuLCVGGIn47vGf1
	 krS9RdwDil9WVqudc/Xx7EVitweY1+gURbH3iFFYqm/YU+Qt+RD/RTYQn0xh/nL/Ky162
	 1EBDzs66JUJicTnw7+crLYX89Ku7jfiW4yhhJfGnijGfdB/rAnjwb401nLPuPinPkXA2+
	 Hgf82aDaf8gEz1/29rRHE5MWc2fs9RL7Do3C3j7wsoHmNW93d/ZbUYrNf4W3ba+0HMHVD
	 VP78n7x1sMJ747bbanigybemAu6mAkPY0rOL5422IEN/BGYdUrTiSLWxB0Z9URLUNKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056945;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FFFwk5Q6QbvG2GMdSy6yl4FCy+3JeAsUmUmWtlSS6ik=;
	b=ibuDb2O1ZFHqpU7vUWyW/OWW+r7apVHOxHW6Sbnh0dSqtSYsWYlznsMKCW5UOk3MOkr6
	 E/uQqEW4wPDsb7TCOVKVwH9qV1yu8SkrlGyvyWDSmIlhRKSth79czkBjv/aAQXaVPkJKi
	 kVfC2Hjns9oqvzga+SNRTHg0EMi7hcJiOglYLzSPGgn01HRroAWFh+etUkN9avkzfu6hv
	 rbVqqhqS6BjQda32tzC7ILzuUGDOxeQ5YbTYRp2N2yliOlLpqW/udTZCtdB40hvrUsyC+
	 /yvnUE+GGVVbbqoNKyP9gwUxuxiUPd84ZPBl+wMm6K2tebqmgYOkDSv9x74Px8gcApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYTb2xms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E5F606A31C;
	Mon, 30 Nov 2026 16:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYTb2xms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDA231F00897;
	Mon, 30 Nov 2026 16:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056944;
	bh=FFFwk5Q6QbvG2GMdSy6yl4FCy+3JeAsUmUmWtlSS6ik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FYTb2xmsc5W75u2dZw1K04aoFE5YeK6+RXc6wudgQq7+RMnropbPi3BUhLgjt4HUQ
	 LL/tggEMY3HJnbH89o4be47VLFy1Ri6ymugHUloOuYaaJDYIQNZy5yeH+fz9I/W2d9
	 CmK10Pt2/M9aIhf2VbymNQA/9dH31Moi8gO/LTbEObqNy7WCqqcXF9HLcOj74AtVBs
	 Pg4qWw3yL2SEtdSWmW9zPdztnGnAwn5mtzIpqG/qdWbaCXxvIrOsq4VHRIEueg0AKv
	 o4c3zP1viEWtPA2x2fW+aFm1M9puaYqhdLoy5Ea3AeWBk/9ALSPUvMmxol+YsIWDMA
	 FPszSc0/WfKGQ==
Date: Mon, 30 Nov 2026 16:42:12 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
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
Message-ID: <aw2moc5e0bz91uHE@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
 <8e3cd089-308d-426b-a40b-6f5ec545ec7a@kernel.org>
 <aw2lMLz-q4M9kMKU@yury>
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
In-Reply-To: <aw2lMLz-q4M9kMKU@yury>

On Mon, Nov 30, 2026 at 11:32:48AM -0500, Yury Norov wrote:
> > > Thanks, given the current AI-generated fix onslaught I'm not quite sure if we're
> > > looking to take anything non-fixy further this cycle ([0]).
> > >
> > > David, what do you reckon?
> >
> > It's not a lot of churn, so we might just be able to squeeze it in. No guarantees :)
>
> It's not a fix, no need to squeeze it in late RCs. I plan to move it
> myself, and submit PR when the merge window opens.

Err, that was about review resource, not who merges what and where.

Don't merge anything that changes mm code without mm signoff, please.

--
Cheers, Lorenzo
