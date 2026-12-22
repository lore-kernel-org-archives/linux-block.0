Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923626;
	b=QsNWs9Z/UA7rc/zd3NLhhKAEsR1t0h9W6rI2Qcz1/T2UEWj4g7hZK4lESpjx8KCYqAgU
	 ysahNt9200+RA94JufQhbHCVR+cBoxFCRXv3IeDf27WYaSYQch2TRMmlq2oNE4hWxDSUt
	 yLWJTptCT9hOdxC9wYQRRzUKhI6LaAucXAQzMM6VYlFfseh5cS7SZKrLmkUpeEpQESABv
	 QtHKwDAC5rNCudt6x6ExVoqsav3W6gNOdP93B+lMkCHCUTCFPWZypCashhftrW6EKrTEm
	 +lXHO3SJiUGwxjc2nYC+T1tMHXs1khfRBGZRSQn9bgRub1Jd4KQqNYou99kuVyN2DRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923626;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=72zcoRgxGHVWeSSUGx0HZOUH46xm8VElBDuJz/IcH9c=;
	b=jyygnN9SRmjm27XV+KQ1FfDXUrR6khZ0JZ+fDBffbZVNEuSIGixQbhk5NvM7nyl8BAgj
	 JjlWwTZ2yibtUJ87q80nYT+qSyLKLL3BhVxHi+yPihW1NSKy7XdS2mvhWOtChiYX49PkK
	 cPlilkmy1iE+I8ERAm+QU0s9drO3vx4O5awkKLVySp2L6m/4N2wQ3mKXFW+vqijLmTnmR
	 TsG0hhyIudBge3mk/q+D4a2WhduWRSyKKAc0JDtA92onONioM3AUTOss74Fg8BPMx+AMb
	 pzeSj/b2cqv8X0fjKaiUrnTwTz8bUD6hLZVCVuDQrtLdhhS1MvyH1IBqxsrjvVCbYuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEC3606A334;
	Tue, 22 Dec 2026 07:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDEC3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 642BA68D1C; Tue, 22 Dec 2026 08:13:42 +0100 (CET)
Date: Tue, 22 Dec 2026 08:13:42 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 02/11] blk-mq-dma: don't coalesce integrity mappings
Message-ID: <20261222071342.GB8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-3-kbusch@meta.com>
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
In-Reply-To: <20261217162413.3308252-3-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 17, 2026 at 08:24:04AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> The IOVA path requires every segment after the first to start and end on
> the IOMMU merge boundary. The request's gap mask only describes the data
> segments, so integrity segments that aren't aligned fail to link once
> the data allows coalescing. Map integrity segments directly instead.

And we don't want a metadata gap mask because we don't have space,
and metadata probably isn't chunked up in a way that makes coalescing
very useful given the small sizes.  Maybe expand the comment a bit
with somethign like that?

Otherwise this looks good.
