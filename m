Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924135;
	b=zu/ocI1WBB9Dw1c0aS4IjAgGCQLis8pnHvVdPTvd8MAjv68430HPxHb8OVmv0KJOfISC
	 TPWYFTU8SSUhvTR852IPD8nmVWWPD5f5dXLaF+3FxrwISLCr+mO9558z1GAsz9wpm2TRo
	 x0/eS8nSjgxpp5QcXEmjZfS+mzeZzlk74WsgjaVeY3J3TTl/qQTNCVkd43LK7yqtH2G+k
	 hs9VK7lqW93bJ3+wM2p1bFzj2PfWrpkEilLQaYr7cJzsmGKu5Oipf8zvCvQPwYyp4kHSw
	 smafHIjI5+w8yTFVne0m4u00/eVINvYd6+unL1pmgnXJ9XAE2RABARRFJ6YSJNX9y7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924135;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=T2iS7v5AmanFL1AEshUqZSXU1Ali/ECcPA08138u2eM=;
	b=zfFoX7EmTljxmvgJi9nqnGCftZpPSbzkmkaVdFxweB52MuFtXOON4PkhH82WT6FbWZZ8
	 VcgECR35p+hxN2qqauIpCvyJK469ESvV0dERNxF+RBXST4+TMCXbowRQ2IAlr3CrjP1AU
	 W2cCgRsl5it7mZKBVdg04n3q1/gPq4K2/aiJLuML8FzOTnyNeW4nW+6oIJTZ+uSumxSX7
	 byB9+qck9gjNblBYN3BTvJUbBZ59Ey/GfiGhgqu8uaunEKeuIwvjrAOPC7ecoV3nfTGLp
	 DZmkEXAYWsa/QRSGucxe2nM2uJd2Y1P9L5sFLy3Rll0QD85NlSFMD9Pi4/8nwmfNtsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE64606A69B
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 07:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE64606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8073568D1C; Tue, 22 Dec 2026 08:22:12 +0100 (CET)
Date: Tue, 22 Dec 2026 08:22:12 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH v2 10/11] block: cache the integrity segment gaps
Message-ID: <20261222072212.GI8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-11-kbusch@meta.com>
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
In-Reply-To: <20261217162413.3308252-11-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 17, 2026 at 08:24:12AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> Record the lowest set bit of the gaps between integrity segments, and of
> the payload's end offset, while counting the segments. DMA mapping can
> use these to decide if the integrity payload may be coalesced without
> walking it again.
> 
> The new fields fill the rest of the hole in bio_integrity_payload, so
> the struct size doesn't change.

Hmm, so we're actually getting the segments gaps here?

Is the earlier patch intended as a backportable fix only?

It might be worth to just get the important fixes into a separate
series for the next round and try to push them in.

