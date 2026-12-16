Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400110;
	b=sY5Hjx6yJwUGEflJd/T8b0WKXaBueCn8nKzxouk/8w8of27LjDRrN0bv/ISEE4dQ0K0D
	 m9svWA8cL0pAxcHNz3X48hfVvL4ePbFfb+Vmbuy3MRDvbVrpty1byWUhrr2Kt3zaV75YJ
	 chYaOhSLzcbYVaDRk5fbct8wZQ9tqrLeYBgwZdITQkQm31IAOTRq9gWoBjwKqxxf/Mq2f
	 FyuOLOj318372t4r29Ut5b7rUNQ3UZtb6ngl9tVogkMLvkmVLZdI3+YAseoZJiBZaglQI
	 yTxp2K7ojGasP5jUiIfDuWlfFzgnSfrxQfbZSXuFx3f/v9nirKg7nY+xuFNzTyF1WnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400110;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8ruJGZTKt4y9vKDzismMoRl1vuZhWv+tooS6c86v6pM=;
	b=HDTe289Lta2c1rragXr+4tAzUkHuX+jKw0TxBNElG2ldCPskJun8OuAg8GryVnhv+b8d
	 l2bvedyyA/bK16FWeDnSbKMtEwTyP5YW1mAYomLSmT6aDp/DZxW9osanFh3e7FKboPSMR
	 wc/KvFSldWLqjV1401tZI4psSsnFbyQPuPotW2tjrJQleO9z9g5pqsKP87hpPWT18jCyb
	 eh2OqlMbNfrbWd5poE1FhkXO+YeKpWOtAEpcGdPFp5n8UVR+QlXyhiSa9kkvhOJTqCz+s
	 uS/2DlWFr5/kfRCeN+8an1Ow10UTNQjuaCoMNm2j/42YeoHIboPcRAoWbGCcZPd8sBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECDA606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 05:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ECDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4912168D1C; Wed, 16 Dec 2026 06:48:23 +0100 (CET)
Date: Wed, 16 Dec 2026 06:48:23 +0100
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
Subject: Re: [PATCH v6 2/3] blk-cgroup: use a request_queue rhashtable for
 blkg lookup
Message-ID: <20261216054823.GB19461@lst.de>
References: <20261216031855.937946-1-yukuai@kernel.org> <20261216031855.937946-3-yukuai@kernel.org>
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
In-Reply-To: <20261216031855.937946-3-yukuai@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 16, 2026 at 11:18:54AM +0800, Yu Kuai wrote:
> +static struct blkcg_gq *
> +blkg_lookup_any(struct blkcg *blkcg, struct request_queue *q)
> +	__must_hold_shared(RCU)
> +{
> +	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
> +			 "blkg_lookup_any() requires an RCU read lock");

What's the advantage of this somewhat clunky annotation over
lockdep_assert_in_rcu_read_lock?  Or do we even need any of them,
as rhashtable_lookup surely should assert the rcu usage itself?

> +	if (!list_empty(&blkg->q_node))
> +		WARN_ON_ONCE(rhashtable_remove_fast(&blkg->q->blkg_hash,
> +						    &blkg->q_hash_node,
> +						    blkg_hash_params));

Hiding actualy calls in asserts like WARN_ON is an annoying pattern.
Something like:

	if (!list_empty(&blkg->q_node)) {
		if (rhashtable_remove_fast(&blkg->q->blkg_hash,
				&blkg->q_hash_node, blkg_hash_params))
			WARN_ON_ONCE(1);
	}

would be a bit better.

> +	rcu_read_lock();
>  	blkg = blkg_lookup(blkcg, q);
> +	rcu_read_unlock();

I still don't understand how these lookup without taking a reference
patterns are safe.  But all this is existing code, so not the right
place to complain here..

Otherwise this looks good.
