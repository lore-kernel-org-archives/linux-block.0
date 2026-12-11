Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973288;
	b=pN67OnHkJoszkYhrK1ROxk4aFACyYItHGj6+g8/8Dlu6w5TvV/YifuC8gnXjbe/5upsA
	 eBVnFKUAkfYmI07LYb/mC3wM4ZjbICqZE9+vKjRinISbmCixvGfdjrJjja+Hkw9dEYOPZ
	 FUmiRF2r0y16CFEZtMoExbOCy5FLcrxvegwGdxu2vAQoKCV55XM/jKa6flgPeVuS5bQnC
	 6bq/cvY8MU204oSLPAVWM8kDxkYFGCebXB4razGwrAZzWaD5TWLcEAntNxjfR8R32jwnF
	 THZd7TtBO5iyB51/UClHPwfRv2s04F7/Lkz2HRodYkk6KcW2ZqZMyyerR+FwfA92mRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973288;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=3Hk5cDwtpOzxw3hIeukQFwlTBqmHvQkOFlNUkOmMtWQ=;
	b=Vj9qdP5tIZQLsFYOVzsXppT3/RS8BndYb8Ir/2Oksnbv7B6OdG83Pe8OhvO3o7c2hxSB
	 PeDZXTCsx3oDnAwqgcIyCRzxLeG6XfD88kCaXNqZpa2Ixp0YZNdDhaqPdCjidMozW/0Qy
	 3PaxFoWdEiX3nnm+30cLaF4mgW6jMgX0groEGqCn8J4+KUxOzTDI1NbCr9EPsMvXO4Gni
	 f2s3cpD5hxZoNZHMLkYPoAJUgNAUc44GOSgCL0iHXzegAbepEYPvB+/Bz2VcC7lRhwVrx
	 HYYBduIo6uxkSuAl9DcYnmxJiOrtPvN4Jdw5WZsdQpD6ZyZ4cBYWO9WY5w/bReFC9ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29099606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29099606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E9DFC68BEB; Fri, 11 Dec 2026 08:14:43 +0100 (CET)
Date: Fri, 11 Dec 2026 08:14:43 +0100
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
Subject: Re: [PATCH v5 1/4] blk-cgroup: wait for old blkgs to leave queue
 before disk rebind
Message-ID: <20261211071443.GF27516@lst.de>
References: <20261210160412.1005619-1-yukuai@kernel.org> <20261210160412.1005619-2-yukuai@kernel.org>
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
In-Reply-To: <20261210160412.1005619-2-yukuai@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

The Sashiko comment about the wakeup looks real, but otherwise this
looks good to me.

