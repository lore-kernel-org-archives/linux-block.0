Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923541;
	b=31Z6Yz24HXTKVBCuAbahMSfFZXPDQcAd2zh7rvIU55Rejbni3YRROV0yQ2883Nnibwa5
	 tENZo5kS7DRAlnHhG1vCeEiGVYKd97Puwig4Pah62gPo9/GW/IFmZrownQfZajFCjapYp
	 CcrkdWAw0ZCr1EXVzCpk1OBhFyZOEt59dR+azKaLasNSnkAQ9CSUlGh6y0Bgb3ZN4466T
	 bZyDSMABy+KADvxarlgpNR42D2eXtgmTNX7vfrAO6EuoBL/OY/wO0TLRT42rF9c2SghY4
	 CkJkHUr9t4Fby9mc9LXdP9TaWur3NkPHcqeLKT/EwQ3dl33H9hKT4LhdqeC1NoYLIzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923541;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=EhjY/In7Lsj1uuTxQYxKxiIKWs3RuYC7pfXr2c3kGN4=;
	b=hPnvkaa1STa/84a7NnUpLLwcTxchOBuuwjv8Wap9VEXD2Pm1v98khuWjYYkLPKbHcUfO
	 +FK7NnkQdDt8REHLaspN47EfTq5FWdeugWfcm6hHs4nJUWpxZGjlOeBtbMj4Ya6ZaQ8op
	 +MyQJP1xPYyFTWIH4hHFB56sHjDwGtXcw02QPVZ46Wqk92cz9kw02HU/Cnbb99eop7oPD
	 pSXTmaRZGcGsKN6kyFU+F0jUHQlvj90wLF4S9+hDSl2ECLoJ+iwELckx6sywSyc87XdVZ
	 3UuJs3q9RAXw9ZuWEQ9fuwNAxOtsokzvIparlSu7KiaEop7xvo1bWej4Xc1UogT2+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710E9606A31A;
	Tue, 22 Dec 2026 07:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E56C968D1C; Tue, 22 Dec 2026 08:12:15 +0100 (CET)
Date: Tue, 22 Dec 2026 08:12:15 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 01/11] block: stop integrity walks at the end of the
 payload
Message-ID: <20261222071215.GA8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-2-kbusch@meta.com>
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
In-Reply-To: <20261217162413.3308252-2-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 17, 2026 at 08:24:03AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> Passthrough attaches the integrity payload to the first bio only, but
> counting the integrity segments and mapping them for DMA walk the whole
> bio chain and dereference a NULL payload on a second bio. User space can
> build such a request with a vectored command whose buffers have
> different page maps, like system memory followed by p2pmem, since bio
> extraction stops at the pgmap change. Stop the walks at the first bio
> without a payload.

This feels like it is going the wrong way.  Either we need to limit
the passthrough code to a single bio for I/O with metadata, or the
passthrough code needs to ensure the metadata is properly attached to
all bios.  Otherwise we'll have to deal with special cases like this
everywhere.

