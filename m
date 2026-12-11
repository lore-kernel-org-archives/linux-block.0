Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973352;
	b=gZx92xkFNZykMVTkhGMuhdM0RUYjb2wG/tX8vUYw/lt2EA6cPCHLK9ALewm2607pNvtC
	 8htu9/fsCbIt2PbnvedTM6U/MoAqtPvpqyaBynmiuaWegF+GlBpkgwUwrkRysUtWCFqeg
	 F5/Io3Z3AAFT7f4Qk0ip1TDA3/vCWCAyYqY/fQXc/JYJFdcKw4WB3svZ5AonZ66DVGQrv
	 B7Hsrcfax8v+jqj0dOGPTqtOr+0+iwaPKzcZFS9rU0opXgURdaNtmNWGnr9Dju0e4hFXz
	 1ixoYmSlP6vCUCbvsf9PDzBVK+07R8n6awAFnKwBA0H45vrKom5U5g+17flhCyd2pvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973352;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=oUfS9zPhodYCiOLIX91kA0GdSMzVAxkFp4w4SInAZ/I=;
	b=I/yKjnuhN0juUUVjYrw2xrANRJ1E5QUmDF2NeOcnqtiAjzuO/i3OJF65XtzQH6773J5d
	 AeSLQ7cRE9hdYkfU8RO5HMCMqof94qr+IKFeEx/4njo7UDmJE5KXjU1OV0UP4MKufpbys
	 CMn8z2Iw3w3wL9KzIZzM475C5rVUnRMfoGt+efKBKIXrOceeJPlET3Dho/RL8oNEklz8r
	 Pyofet9SS++iGpKFvNO6cMTBk4B4yDPH3A6pnzr/8cvQUFPpFG2WYBa69l9m7W6GI8xqx
	 f0TpdRIpw4tE1AB78cOML+O4gfJ3ZLKhuQY66g+bULRRL5YFmJI3lOmbHj41FaRg5zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D8D606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id AA1D268BEB; Fri, 11 Dec 2026 08:15:47 +0100 (CET)
Date: Fri, 11 Dec 2026 08:15:47 +0100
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
Subject: Re: [PATCH v5 2/4] blk-cgroup: use a request_queue rhashtable for
 blkg lookup
Message-ID: <20261211071547.GG27516@lst.de>
References: <20261210160412.1005619-1-yukuai@kernel.org> <20261210160412.1005619-3-yukuai@kernel.org>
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
In-Reply-To: <20261210160412.1005619-3-yukuai@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Overall this looks good.

As for the Sashiko comments:  I think keeping all the hashtable
params local and exporting helpers that use it for bfq is probably
the best approach.

