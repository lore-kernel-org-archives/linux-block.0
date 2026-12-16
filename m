Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400235;
	b=OZlbuZ2tOrLUnJdw9vec5mipDG2z+Ucx5D2fMyZdP04TE/9+aaxXlCDwKiC13hVFweAU
	 vh+INVRCp+KK08vE6uLns6HV05+3LFHgOfr/jj7xYEnJm4DUmpTt8yshgeUeyk4VZy2nr
	 0KVEPoeYrluoakq7dxX/chR3Fy8T6PrWzWc7JuBVClKMuDvNiPZCW/WEmafkZlzol6ZMx
	 1QFBy0/hswT3GWa7zbN29MJ3vXMcK4p7VFoWEQw52zjEGcCiD4kSbr5pNqVO5koCT93EH
	 kqh73fA8ONl4LRs/W2zUKitSOIsgAo0GZd+y3M8m5xxo2sqXiMg1f1sjWTIlIzlYbVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400235;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=HaXr8AA9skzpQ5HL7dtWxi1xhBHOPBlEvlv3lsPdTfg=;
	b=VT83zfcclcWK6gNcdxxlvYA5XbME2/qyb4p7I1ETehuT+jDuFZjFCLbRNfJJnMvg3BfS
	 vnBaIJvTo69AA/qB7kcT1y0JWH8fnjXP+NOoD7u5B0YcPKuylneVw9FfhA7/LSX9yiH5O
	 bPnH+jwYeAOsH4GGu8u9H/LDs8AIt4T63uaMfS6YMOCEF680v7ZfdX/e0vYdTbrcszuLC
	 iczPHr2o6pLeUbL7O3Yw/Ax1nvZIAyMYYEB9CnUtq1OM2GcM7buxHkoqACNe7WyLPZepf
	 Mrde5S+qUM9gq3uRStnESCWOirbEkVBkpv04lE0iz4mV3QZZqYBJ0kA/ZCaQXUSim9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E73606A324
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 05:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E73606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D42E068D1C; Wed, 16 Dec 2026 06:50:27 +0100 (CET)
Date: Wed, 16 Dec 2026 06:50:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yu Kuai <yukuai@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, Yu Kuai <yukuai@fygo.io>,
	linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>, Tao Cui <cui.tao@linux.dev>,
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
Subject: Re: [PATCH v6 3/3] blk-cgroup: store blkcg in bio instead of blkg
Message-ID: <20261216055027.GC19461@lst.de>
References: <20261216031855.937946-1-yukuai@kernel.org> <20261216031855.937946-4-yukuai@kernel.org>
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
In-Reply-To: <20261216031855.937946-4-yukuai@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

I don't think the Sashiko comment about two critical sections for
a non-root blkcg make sense - the current optimizations are all
about non-cgroup I/O, with cgroups we've got bigger fishy to fry.

The other comments do look sensible, especially the get/put for
bio-based drivers looks like some potential for both optimizing
performance and making the code nicer.

