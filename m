Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375770;
	b=V9f9rATIJCKRKeMwVyhQaNlQuis6UUHrXjWndaMPB7GNtvDWLINzLbthboi33JCV4Vp5
	 RJP6MBQKGTzrpnZ+9VbTifKorto+TXbn1Kdnt1sBkQEZ2mZsMjhZQGs8YeyvW0ea5sfON
	 Ozl/YPEWSzkcUiPgATivG9FZzzYDunSTesIALN2EfTjNUh4LVh2Unhk3B5qcNIXyGF3T2
	 Yvs+lcZfAdZ57NVn1tx+bFR+quu26wOl0xF/kM+4NICZKVk+2EGMBSPcl032rlFtO0E6/
	 z6nq48gSXwJmpJpUEjFXr0OAfcGlr2by7MROety9Lt0uKBS91NdXMKH3VCdJ4L5k1og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375770;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=V1nG9/h6L22tUrj7sqmRMLeOayQC50u9Rf1/08AVtmQ=;
	b=j00uq97+ZaicRR84bh0D4KzcWfxpgmWcwFoaNK/dLbuB0y7Mj97ia8pCFNpMoBrzQ/89
	 oOOHhOGiqu5RaJ0KW0pmpvdrGEDDwl0zgGi3fqyM9l2TEGADJlV+w9RuLi1sInBUuRGAE
	 GhPMmaB1WuzdC1nrSe05dME5pLdWIhk785Rxu9dF37hi7vKx5dRxeEdKeDXptBmQcAJam
	 P91vaxqHHjOGkSondUNfvf66cZcknxhuWN2C2R4feGEb+S0nx5rrwbcYLdOLg91EOdPj+
	 tRQ+RMS5JcuTBFpUdBUvBITTMZrXtgFjUWh2BBCNIr8PnjPZHLMjOEJM4h0Gv6T3d0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E64606A322
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 09:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E64606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B0A8668B05; Fri,  4 Dec 2026 10:16:06 +0100 (CET)
Date: Fri, 4 Dec 2026 10:16:06 +0100
From: Christoph Hellwig <hch@lst.de>
To: =?iso-8859-1?Q?J=E1nos_Szathm=E1ry?= <szathmary.janos89@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org, Ming Lei <ming.lei@redhat.com>
Subject: Re: [PATCH] loop: only write back the backing file when direct I/O
 is used
Message-ID: <20261204091606.GA21434@lst.de>
References: <20261130083746.GA10453@lst.de> <20261204091407.81791-1-szathmary.janos89@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204091407.81791-1-szathmary.janos89@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 04, 2026 at 10:14:07AM +0100, János Szathmáry wrote:
> On Mon, Nov 30, 2026 at 09:37:46AM +0100, Christoph Hellwig wrote:
> > Looks good:
> >
> > Reviewed-by: Christoph Hellwig <hch@lst.de>
> 
> Hi Christoph,
> 
> Thanks a lot for the review!
> 
> What are the next steps for this patch?

Wait for Jens to pick it up :)
