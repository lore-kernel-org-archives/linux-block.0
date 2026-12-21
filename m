Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832822;
	b=AI3W0x88+AQcdQSO2KtUOGl5sGRIi+4Fq5wM7EMheJtA+7+JezlZ6R41aBaOYfE0eR9u
	 jCXwT9qsgvPMIYPxm+3vXqr5sE4iEOyJOgH/HFP2TfwjV0ylveTW9FEgPfPL/UA1xQA1V
	 03rqakiRJAdxdGIAEDLGtfuIIZr/k9JrMynmoB5tmehO7vadS7EP43UwNpeOSPVvLltYq
	 dnvlEjh840s9Yka7sciGBPi45yUBo4cl8Up+zShNGvzO1KdApKgyQYtVWymaujoemMyLS
	 YsgyfPKZiuUhY/FyRebwKsDTQLc/Mp/cunCb1tTJZirKAmHFPEdvzxRn0WxWD8j5/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832822;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=9yWflwgrSidNccmISbi6gxRwhqN1mqwbf7J9BuGi7pA=;
	b=ErIVKjEZbDH/Y5nIGnIxtuyFmV1Wy3+3qBF2x9xtwOT90f7uVOk9mINf2pbRMt9/WbHs
	 vEWTzgnIjXkeA2JIw0R6cUsrlc7Je0LL8M2mVIMg0oTCGQM7O+KRoS8cAmqspXrWKggAI
	 LLceBXaMF+rH7ulCALksgz6TrNTbNTsBlynhm5D5cfAx4dh34qOxYYzZWNy5Yjxu2xrDV
	 sgnmakbiPISZr+wdavBCfHXM2Gni78XdX2Urnz9AhNkAV73LhxR8GHrzjOOXJsK8sHy9S
	 OqX6FlxIkF0O57bIKA00cmgnLD2yqVbAqOT5BqmleL366eCREPbiUgaYqYgLFvOQX/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hL4AncBH;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971FE606A31A
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 06:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hL4AncBH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=9yWflwgrSidNccmISbi6gxRwhqN1mqwbf7J9BuGi7pA=; b=hL4AncBHDxRCIbCP4G/EOJfFtD
	4RGtYbPuwWb2ayYURz0npkgzbUMh6qAjiONXLVgR/OKmHLI+/pByc2GRDbWG6yBj0I/NW+UwERPen
	/j+B7YnVaKjeNQY2RaJOArfC0amwrprQKwyx+kRsKrVzR/HZNAkhn+STPb4QYsZVMxv+SJNXSb/bG
	1GVwhi5SXNir/RXfZ0ztlVInQt14fmIOKJbuGqbbqoJjX9iXwQ/HwSoGsINsASLGa5YH4x8dZ2OjM
	B0dPtHyT9OhvF0wMs7JG5iKeZsPxVOmDU74BqkIdQntEtbTbfBZ5g4QIgOFdm34kl4GNwHzTx860P
	UccIAVYA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWRZ-00000007Elp-2o6v;
	Mon, 21 Dec 2026 06:00:21 +0000
Date: Sun, 20 Dec 2026 22:00:21 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Damien Le Moal <dlemoal@kernel.org>,
	Bin Luo <luob87709@gmail.com>,
	Peder Bergan <peder.bergan@gmail.com>, linux-block@vger.kernel.org
Subject: Re: [PATCH] null_blk: keep each copy within one logical block
Message-ID: <ayjAdeiC9dW-P_R3@infradead.org>
References: <20261219114650.118780-1-zwwe1f@gmail.com>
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
In-Reply-To: <20261219114650.118780-1-zwwe1f@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Sat, Dec 19, 2026 at 07:46:50PM +0800, Chung-Wei Lan wrote:
> Fixes: 3451cf34f51b ("null_blk: allow byte aligned memory offsets")
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

And we really, really need to get support for testing low-aligned
direct I/O into blktests and xfstests.  Keith, can you do your current
state?  I'll volunteer finishing at least the kernel part for exposing
the alignment information even if I'm way overloaded right now, as we
needs this really badly.

