Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664197;
	b=TecapoRQu/K2jzl0vzPWSJaf5dZA0m9hBSGEPxZgDLUGqy2DbWFkubqkoyYh2XEKIrBW
	 lLAtpu7XDhc5yhD05sL/Yx/dnueof01jp9DPikiE7RN8fvLFqUxRy89DElz0QzVbXCVzd
	 gP5vGR/Gyl6d88D6oN9w0jjYCsQfA5rbOQF2qFtXQSisViV+cj/2sh3hJHM6WhSqf5lCm
	 ZSRjiUsmbpCXhnZRkpPRNNNnLet5hbXfb3ZgQ4mB/piSlTntFbVcaEC1bb+hGd8kTFAth
	 XphNIEhUIHnncfq2ksgRuub++dxcyM1SSUeLsxFg8d0+HuS9zwCaf8xJuFnROjEwS+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tkGJM1dajQPr3QHdgDb1TfDO/F6hR+NDUL0JRpGHYtk=;
	b=G6T166SZqHKKKN9ZIsgkXXAlUo2FyQ6oeEDU0fbXVmoim+d5DVXd3ZVDr2ZkTalmNgJ+
	 UnN1dg7arfnt3/iLA+h1yGjptTqy+bMWAM6axCZOyrhoSd+K/YwtcBGtACcfVj1M3M+H5
	 Kdn8xggq+jGwm5+oCHSX0k4A6J52NpVNy4fdDHgKJsaHeSKRgsn1AzHk7O022EZQeySPg
	 l2VT/0IwBVK3KpsF9Qv/C1vDG/u8bym66CQFVCHCdVBPaRGRNaVq/AT2iqfqlLgodNWdi
	 wFmsI0VxoO9IZvP3hLUWncyOBwaSOubcml/IsK7UXI6puDyOrZP902ZFaUaVRA5/dew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwxIlmTC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E38606A31F;
	Mon,  7 Dec 2026 17:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwxIlmTC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6E01F00A10;
	Mon,  7 Dec 2026 17:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664197;
	bh=tkGJM1dajQPr3QHdgDb1TfDO/F6hR+NDUL0JRpGHYtk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dwxIlmTCBNHdWrSlxF+C2M9g03kazdTSZZoJg6DEk18KN7FjB54eTXUbPIDSpdO9J
	 JjAKbMmQNj9wmzBBep6sB3ZNLYIr+kFwFdXbRzyRiHt63ou0+ncrMRdt/gnOilHw0A
	 +3H92bslBeq0W9ssnIEOm8hnZpVDkTejNIo04I+kiCgKtFNzVooG1q/mZ7YUKhBa73
	 D3NpXX+5pcohibkyzuD+pQ/SvE3f28dQl/SLPdRQLm1qH04WVts+M2jVww57VRHnWR
	 iorcRmENxo01Gc7BBURwOO2j4MiQWsDFG6xpISOZ7O9yTn41ASnPQF3uJGdK0OuBKS
	 nAkKhwqGIY9pw==
Date: Mon, 7 Dec 2026 17:23:07 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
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
Message-ID: <axbnQceV3Z-BsCSf@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw1i4o4RrVpUg3L4@gremlin>
 <aw1lKtNfLdFQpm9b@gremlin>
 <axCEQ6dTrixtVh14@gremlin>
 <axCVcR5O9JY8cQUi@yury>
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
In-Reply-To: <axCVcR5O9JY8cQUi@yury>

On Wed, Dec 02, 2026 at 05:02:25PM -0500, Yury Norov wrote:
> On Wed, Dec 02, 2026 at 08:50:25PM +0000, Lorenzo Stoakes (ARM) wrote:
> > Yuri - you may have missed the below because it was sent as a follow up to
> > original feedback, thanks.
>
> I tried to answer this and some other questions, and summarized it in the
> html here:
>

I guess I wasn't clear :) I was asking - what are the user-visible
i.e. functional _changes_, I didn't ask you to send me a 1.2 MiB HTML
document :)

You make a userspace-visible ABI change here and don't mention it
(cpuset.mems, tmpfs mpol=, 'N'), or how you tested that everything still
_functionally_ works, or why you're doing any of this.

These are basic questions, but I really don't have the time to repeat
myself over + over so I'll leave the review to others. Thanks!

--
Cheers, Lorenzo
