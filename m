Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719386;
	b=RGDnzsHawwegm0eehzhz0l8/Xe/lCtCOxNdlkR+lne6RQudXplxgBXO4P4yRVeaNasCE
	 u713JaaX1axPz1AG60ZfnecU7TtZo4I1lp/0yATdI05Lsmg/pyEM4fplclifB7dpprSCi
	 VZ+H2OHF3o96bZAF4T7fz2Ldgs7+70y2z2Y2lRo86BIdg9eV2Q/wt9dAubrsBeCegMRzz
	 tgsGq2ZmWmwgg64REGuICPT2jGVQ7GbNi6pbI+qqo5TM5chC2FIPPMNQPZ/BJPABJqdxC
	 dwfX5vk/V8XdeH2swuGDaZEooLeT48JklPRpapy2FGUtCCcgARId4eWmUkPf5VHeNsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719386;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=R4RloKkvg6GOXExq9qF6sLgf7fd/qz6vpLEvvXkFF34=;
	b=JjG12wzQ8Rb0W7xbnKy7XnNY1oVr86dNrDHsKRiFdPGfaTgBuOHtCiaWZhX+Cp3IDSQZ
	 x5W9xVmCl/juWQEfXm9Fu0L5MYEvl5QLe1ccTr19GhXavHWnwLj/HKCh8grSwrgxroFgc
	 G7IW0uud9R0XfJOcyyRGafI1pceU8fHzWgnJorNDqzA5r3sz6SF7kStjvXKtMzaqhBFSH
	 yhB4xrMp52KLdyguMZX3vL+YrNy2DCREthgEnZCTqm/GW8oe9WskwHO7hMgCbjzGphVqY
	 cTcZvyPN7OhCKfRc1fkCKK/FaIdyW6j0EztSBf93ioKatEzzENpzb0o1nx2v1YzGRbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F91606A31D;
	Tue,  8 Dec 2026 08:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 770FB68CFE; Tue,  8 Dec 2026 09:43:01 +0100 (CET)
Date: Tue, 8 Dec 2026 09:43:01 +0100
From: Christoph Hellwig <hch@lst.de>
To: Md Haris Iqbal <haris.iqbal@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH for-rc 1/3] block: fail a delayed bio if its disk was
 removed
Message-ID: <20261208084301.GB31302@lst.de>
References: <20261205141912.37608-1-haris.iqbal@linux.dev> <20261205141912.37608-2-haris.iqbal@linux.dev>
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
In-Reply-To: <20261205141912.37608-2-haris.iqbal@linux.dev>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 05, 2026 at 03:19:10PM +0100, Md Haris Iqbal wrote:
> @@ -66,6 +66,12 @@ static void blk_error_inject_delay_work(struct work_struct *work)
>  
>  	kfree(d);
>  
> +	/* the disk was removed while the bio was delayed */
> +	if (test_bit(GD_DEAD, &bio->bi_bdev->bd_disk->state)) {
> +		bio_io_error(bio);
> +		return;
> +	}

The sashiko comment that GD_DEAD outside of blk/bio_queue_enter is
fundamentally racy is on point.  We'll need some kind of fraining
of the delayed bios around queue unfreezing.

