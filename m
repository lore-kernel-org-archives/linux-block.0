Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923887;
	b=GM9cEs4Tn1zTLVoOl51nP6oOkv+Fa5u3ZZi1a4O1k03xm8JyaFjpDWZs688QThaXfUnz
	 FBBnOWmfZVD2gS2Ky4TaVzdSP+MjZnEjxROS7AKMFbf1OureDUyvyX+E8u6vyUdAiZ6pV
	 /OTxq4CN0ffec8bHXGQvXBPGaIf5G9laX4NxhnN5osgv0NcHqJ2vl9X71d/8R98mIrP7p
	 KKR46LtDYVR7s5eJpZoWl0xLa1SDfx4eRuw1xD6N8PuW2n9wbGHxsASudz+U5i4DCr3jo
	 raX1Dy1Fg47hulJQY3eIceAAFE/O1ELTJ48cdP/5DYySs8/c4C2kJ/f5XfCvtpFeuVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923887;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=hkT47I/rt3Uyw5iRVPFI8+sdeF3mtgax2OOLgDu1ZHM=;
	b=XBTGiRucqOYveSyfnkfStSwObKqzzgeiLdiQNoA4Z3kbI8ehlVEUAH9gpK7Qwaj2XyEj
	 rYrHxqvwmTW6uxEWp9ZE0qEXo/eWyo2UvER/DkY/YASzgABPY/d/AmEpIiMV+aw/HGgnT
	 ZdFTyXiU9yFla2I5A3ciycVIxdZNBCoFswDMx8QgerItp72UZa44Ur2h9iG5Qianppk7o
	 Q6kIA6lpcYxs9UlEWn5BiLx7wiSuDulIowd3IrQF/JAFOW18NWxkwNAulyguaCb3sRunX
	 FS7S6Hr1FmoXGzWqt827NhQ3lfmJUZj1LwWuaqyaBlHfl5nITEFROGi+oQyXJGXBQ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9FF606A333
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 07:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 707D368D1C; Tue, 22 Dec 2026 08:18:03 +0100 (CET)
Date: Tue, 22 Dec 2026 08:18:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH v2 05/11] block: cache the integrity segment count
Message-ID: <20261222071803.GE8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-6-kbusch@meta.com>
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
In-Reply-To: <20261217162413.3308252-6-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 17, 2026 at 08:24:07AM -0800, Keith Busch wrote:
>  {
>  	struct bio_integrity_payload *bip = bio_integrity(bio);
>  	struct blk_integrity *bi = blk_get_integrity(bio->bi_bdev->bd_disk);
> +	struct request_queue *q = bdev_get_queue(bio->bi_bdev);
>  
>  	bip->bip_iter.bi_size = bio_integrity_bytes(bi, bio_sectors(bio));
> +	/* blk-mq recounts bios remapped from a bio based queue */
> +	if (queue_is_mq(q))
> +		bip->bip_nr_segs = bip_count_segs(q, bip, UINT_MAX, UINT_MAX,
> +						  NULL);
> +	else
> +		bip->bip_nr_segs = 0;

queue_is_mq doesn't belong into generic bio helpers.

Overall I'm not sure I understand what this is trying to do.  For
data we mostly cache the number of segments on-stack and in the request,
why are the metadata segements different from that?

