Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924077;
	b=5I9nWS0EGkImXSU8mT4rvgJnUNvBY6w2Z7EIbiGilGvotjk5Eu+4o5pLXA+6dTwCVdJ+
	 yESLOjnU0WphKr1noE7HYYNGeF3ZNufgISro40+zZfcrchzMmvQaw1bhz6dujG8SXQMJJ
	 0pYICWpEIH/+w/r3hYxJ4Pab/AtRdODmeB9jP+z0WibcRLUutZMRULHvGz3aVOkab18IY
	 Bx2SCW4xicFGLC9ARTBadMMzX+96pC1zWom1xwCtjZyRpZiMCWd7mPuBo3VXNOFAtxrVH
	 QZrY1ukLfPOec5digjcfpYGZ1EgJUNUS0xMf9xl6wahnZJOgk+XTCMwIDwaLcJaOQVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924077;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=dBHGxuW1BccBq1mtrq2mehd9TsbXQLPBfFGEgJZkFCk=;
	b=OjXYHB/c12+tpLZ6wZ30081BXm17PC4GhDB1wlKer9w3Rk1GYrd9jeoK5Z3MuPD+UrT8
	 NXWhvIZvYDr7zRxcJ28QWcUloo/aUC2vMxYXXQUKWhwk28D1ODmtOXfDbMIunUrUkVKi1
	 kGpZ7I7EZaz/3DVyYvjUOMcMz65I/BaTMxuBBRz0M+6fB1/A2tRML6ZAaq1uuIQ4vqbyO
	 fk2609gNJwvFaBQS4k3QZSg4cs+DCQhRbV8GGjuQddKV8oZjQFjrfUxBdz9c1CA0i1KwA
	 azTHySA07T6jkAYK2EUZrH5EC25IHFGjTlsBdjJ6iIhbSoRmv5a7DA5+Ur0d8XExgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8A0606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 07:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id F268C68D1C; Tue, 22 Dec 2026 08:21:13 +0100 (CET)
Date: Tue, 22 Dec 2026 08:21:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH v2 09/11] block: cap direct I/O bios to the mappable
 integrity size
Message-ID: <20261222072113.GH8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-10-kbusch@meta.com>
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
In-Reply-To: <20261217162413.3308252-10-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 17, 2026 at 08:24:11AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> bio_integrity_map_user() can map at most BIO_MAX_VECS pages of user
> integrity, which a large direct I/O can exceed with registered buffers
> or multi-page bvecs. Limit each bio to the data whose integrity fits.
> 
> A capped bvec or dma-buf bio no longer consumes the whole iterator, and
> bio_iov_vecs_to_alloc() returns 0 for those, so end the submission loop
> on an empty iterator instead.

Does this need a Fixes tag?

