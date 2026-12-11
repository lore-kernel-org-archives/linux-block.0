Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973262;
	b=Bczzdn+LEzkjSoMH3051X5uJYkobfalsuJbQpp1Ax1wOEz+QuXUfeQepUOKLDz5+ENQH
	 PVy1pv5/Dkq8tCSs9XRg13ww3TTAZboAYh3ONqV2e4V0Y9HJegzFMVhCb5rUCTMtrSqJX
	 O/YhjDT6q8sxZxIZd7YtONfxJsg0B8zLVXO0nvzzAicwZtiPeJw+2YkXqg3TDOB8n6eFI
	 ohILxjW7mf7rBLHtG4xCQo/HV6TNmavCX8LFqywcnLHoJMhktAjMlbdUddYQSLBKtPSuf
	 +yG0ZfFLLRJzFHy9cg8oEeMOhrruqRnWnUc13Md/jeWPi4obKb+yzIsIp9FvUD2Uffw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973262;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=4g1c5yv1Vta8XwQoMamu2NEn+BICufRk1idejXj4fD0=;
	b=za66YRhYcTnTNCGMIqQ2gfVoh0xbBisUCbiDkQYwGwWqIxFQohkaGwlmVfcWpX/qpdgf
	 S2nMxTcvU4QhX/42L4p0nvJJeXI/GWjSVUBPn2qdQy8h90996+yLGQtfqnESDWEhgCNZy
	 lPOsLUiXdLrqNLYdpjsbonC8fENQXoDnoMtv7cmh62RRhL0pwiwvpxG6HPJ1NVpTAhPTY
	 6JbNxjovCQ245YLKZVvU9JgNflliXxTVtkaWlegMSCH3TesnUC0ok0d+XQI7yA87+Sj0c
	 dXz/fMqyeBE/fw1q+3cJ/cdWluR48yKTHFPpvRemBsuOu3nGH1NEIW/tkV6smpgfX2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A327D606A330
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A327D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 46B7268BEB; Fri, 11 Dec 2026 08:14:15 +0100 (CET)
Date: Fri, 11 Dec 2026 08:14:15 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yu Kuai <yukuai@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, Yu Kuai <yukuai@fygo.io>,
	linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>, Ming Lei <ming.lei@redhat.com>,
	Tao Cui <cui.tao@linux.dev>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Jonathan Corbet <corbet@lwn.net>, Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Song Liu <song@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>
Subject: Re: [PATCH v5 0/4] blk-cgroup: store blkcg in bio before
 blkcg_mutex conversion
Message-ID: <20261211071415.GE27516@lst.de>
References: <20261210160412.1005619-1-yukuai@kernel.org>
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
In-Reply-To: <20261210160412.1005619-1-yukuai@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

FYI, given that the blkcg reduction series looks basically ready,
I'd vote for getting that in ASAP and rebasing on top of that.

