Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093143;
	b=OIIwfa4/RUDl29hVnK15CEaNGZyf1qzA0kHIBFR5hvV4HEjtuN0w29FVpgz2UjyM+h6M
	 8F7F8j6Nvg9AywrbBkomeCAmP75c7/KQF21u6pkVE6s9Sgs8Ml3hfxCFEI5kKfb1Y86yF
	 LeDs9NDssx/Y8EWEflovHGDWURHFUQpKU5JEk/2uhtXVkOEjuKCwnk7lBbRfLxHBCw9AU
	 0yC0F0SpfTbTMHdz3XkCPHcXJq0JDTise/p3F+rnI8v84Mc1ihxJWCYuIqLy+woKH60Gr
	 QUA3+PdKLUs5DpOF7EOUS/gagZHVBP/ForvBOU24tXPlpaeRDRQeBT40u/zTwUPaRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093143;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=c18o8W+LC9QhhhKnrtfdgqPh0l2wKtjnyuy1LMIwV14=;
	b=r43Dha0gFoGev17W7wSGYssOBY24KqkGU76q5pBG8rnbkdM4chcPyXmbo5mTlJ19nsQU
	 t6JYvYu3hT+tmZ4mwC9wqh23an41syfFWFcrtjUEyJ00jGXQ87zerKiIZAB6QYmYdzpVy
	 2F2PTTjs5qRyxBi+r2+rWP/D6MwNBtgyAjjeL7GZk1vY04vub/bgUG7RYlRcOEhdwZSzD
	 BFgvAt/DqamikEWfmHl+3mAkB4vB2/vSp+ppilfe7tSubwFbTY7ZeBo5a+XA9207HGTrG
	 rAx+UDr39D/utu4q/qPVUe9AcreBNaFvWpdxXXWwmR50JOHf9L860VbzTxfmnyWOSag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIwmoHG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2404606A31A;
	Thu, 24 Dec 2026 06:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIwmoHG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334501F000D9;
	Thu, 24 Dec 2026 06:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798093143;
	bh=c18o8W+LC9QhhhKnrtfdgqPh0l2wKtjnyuy1LMIwV14=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oIwmoHG05rb8YpiGRbxAzMz80D0gDD8OMa72pca3fopYcwxt7flYgDKb94pmeodOU
	 eaouJa7nuRPsRS1jaBGxHltV7UjQOjy8r69xPFOp7snvfraKHCnvJh+K4XEjAbLOBt
	 aQsQbPtmAHn2IhTKTWMAO1+TVC396IrYsGn4+qGl4neHqofPbeQXGRSGak64fi8KUd
	 1XJ2UHgbhERRvVSVmNkoY7fCKszozuAPKtHLS1lYiwagqYXzfQZuHmQH6iz9DOXAeU
	 Rw5GS0HA1sO4Caz01i64gwob18gMXu9SF61qbpRLAywrt34/NrNLLj8UHr6cDdiySf
	 Mo2Q2DFw+rqhQ==
Message-ID: <ca9b4508-2a6e-49aa-b46b-cadf03f4cfe8@kernel.org>
Date: Thu, 24 Dec 2026 15:19:00 +0900
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] block: handle zone write plug errors when the bio
 fails
To: Miroslav Cimerman <mc@raidlab.org>, Jens Axboe <axboe@kernel.dk>
Cc: "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>,
 Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223211516.2422186-1-mc@raidlab.org>
 <20261223211516.2422186-3-mc@raidlab.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261223211516.2422186-3-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/24/26 06:15, Miroslav Cimerman wrote:
> A failed zone write aborts the plugged bios and sets
> BLK_ZONE_WPLUG_NEED_WP_UPDATE only when its bio ends. On a blk-mq
> device, the zone is already unplugged when the request ends. If the
> failed bio still waits for other work, the plugged bios are sent to the
> device after the failure, and the device rejects them.
> 
> This happens with btrfs in two cases:
> - With RAID1, because the original bio waits for its clone.
> - On a single device that needs zone append emulation, because the bio
>   waits for its data checksum.
> 
> With RAID1 on two zoned null_blk devices, 12 more writes were sent to
> the zone after the failed one.
> 
> Handle the failure in blk_update_request(), before the request unplugs
> the next bio. Keep handling it at the end of the bio only for bio-based
> devices, which have no request.
> 
> If the plug rejects a bio, do not set the flag. The bio never reaches
> the device, so the write pointer does not change.
> 
> An emulated zone append that the device completes in parts still ends
> with an error, but on blk-mq the next writes to the zone no longer fail.
> All its data was written, so the write pointer offset is correct.
> 
> Found with FuzzyRAID, a fault injection tester for RAID.
> 
> Fixes: dd291d77cc90 ("block: Introduce zone write plugging")
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>

[...]

>  void blk_zone_write_plug_bio_endio(struct bio *bio)
>  {
>  	struct gendisk *disk = bio->bi_bdev->bd_disk;
> @@ -1893,13 +1927,13 @@ void blk_zone_write_plug_bio_endio(struct bio *bio)
>  	}
>  
>  	/*
> -	 * If the BIO failed, abort all plugged BIOs and mark the plug as
> -	 * needing a write pointer update.
> +	 * BIO-based devices have no request, so handle a failed write here. For
> +	 * blk-mq devices, blk_update_request() already handled it.

Maybe change this last part to something clearer, e.g.

	For blk-mq devices, blk_update_request() already handled it with
	blk_zone_write_plug_bio_failed().

>  	 */
> -	if (bio->bi_status != BLK_STS_OK) {
> +	if (bio->bi_status != BLK_STS_OK &&
> +	    bdev_test_flag(bio->bi_bdev, BD_HAS_SUBMIT_BIO)) {
>  		spin_lock_irqsave(&zwplug->lock, flags);
> -		disk_zone_wplug_abort(zwplug);
> -		zwplug->flags |= BLK_ZONE_WPLUG_NEED_WP_UPDATE;
> +		disk_mark_zone_wplug_need_wp_update(zwplug);
>  		spin_unlock_irqrestore(&zwplug->lock, flags);
>  	}

With this nit fixed, feel free to add:

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research
