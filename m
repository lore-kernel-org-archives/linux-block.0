Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903848;
	b=fsj1Og3Nx+R5hPfxdvH+ti4uDw1kaTMfCsyT71KruXTtzX7Q9F/+Mhwald9I9iJDeVwt
	 2y3AkmrHHbw+o3+KFmohqCI4pjtjk5StvcHwPhxFcb/uqVFHwkS4wUCRUTO8D23rZTcGw
	 27UUa2eEY6lWyFeuQYhiHV0CG5uaw2uHiPZVwz6c1CAAyFLlzwauZJG3+YHXg27K4XUeF
	 YJT3ZcFQfZiXSvh/Au1L9yQqPtm85WeiT0CpzRxbj0J3WuDQna5Ewq5hl4LE+B5hCtFNt
	 MlUmqufJKORwim908Coj8t4IaUyTdB2K5MC075fiNJ09F8h/vnt5k39yRha4rWp5VFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903848;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Pt6Tg8+/YZors0Gmf0OMRoefyosAwiijna0R2LshX1U=;
	b=10fxleXlgf/3sD8YCPlbWa0PMw+d87A0ZbFQbz9YqTKdURG3+H/+C2DeQGaFaaBF6ZtU
	 gZBdUyAG3l7r1Wny6p3wGiRZl9o53LBKCXhGMZd8rfTjY1oPBSX8a3/j6kH5XWE6zIObJ
	 ZFblbROi/nxSm/f1CdkjPrc/ya5rwLBFrV3JB3wtoD95VivMjN8aHQUd9iCuOGKVHlqjc
	 8cj7iFdvMbJqzq6zfiQ3vELfAtOH4zYZkfdky99HegPHpXMve+yA1srJDL2/HXEagdYHa
	 ++7bx6I364ShNXz8V5aO2py/JO2Hj0ZCmFsgnJzv9EU2E9JzDsyh/+wrS/8cyvyf+eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIurlEFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542C3606A31A;
	Tue, 22 Dec 2026 01:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIurlEFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E331F000D9;
	Tue, 22 Dec 2026 01:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903847;
	bh=Pt6Tg8+/YZors0Gmf0OMRoefyosAwiijna0R2LshX1U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jIurlEFX93viofMy6nooot47SkOGK2CleG2b0nyTXWAHh8QSoinwbZHWKFwNuO+QG
	 vyiqkpeH0S8GZC0HmadtaEUGieb26thHCUDdU9XYrAl4U5THsl2RANlRd5de+Xpui5
	 fbhIg3fXP5BJziW7ssiG7+cLqO1i6oSclei7cE9vIq6HPTJHN1qpqXv31hW62Qh6dW
	 RiZzVr+evqCICHlqX739EEfsqSjTUIx8oEfNOQOiN//Dvb4I6nlXpuwsEK5LrozvEB
	 CR3a8zU3qN0OiZ+EBK3qUxVNm2fhlzqQc8zt6+JUlGj5CeV2HykSW+fMS/pJurpeGA
	 fF2juHtlZWC9Q==
Message-ID: <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org>
Date: Tue, 22 Dec 2026 10:44:04 +0900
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
Subject: Re: [PATCH v4] block: handle zone write plug errors when the bio
 fails
To: Miroslav Cimerman <mc@raidlab.org>, Jens Axboe <axboe@kernel.dk>
Cc: "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>,
 Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222005327.375214-1-mc@raidlab.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261222005327.375214-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 09:53, Miroslav Cimerman wrote:
> A failed zone write aborts the plugged bios and sets
> BLK_ZONE_WPLUG_NEED_WP_UPDATE only when its bio ends. That can be long
> after the failure. For example, the original bio of a btrfs mirrored
> write also waits for its clones.
> 
> On a blk-mq device, the next plugged bio is sent before the failed bio
> ends, even though the zone's write pointer is no longer known. If the
> zone is recovered before the failed bio ends, the late abort fails the
> bios plugged since then, and the zone refuses new writes again.

I do not think that is a good justification for the change. The user (e.g. the
FS) must expect all issued write BIOs queued after a failed one to fail as well.
That is a given with SMR writes. So a well behaved user should do error recovery
only once all issued write BIOs are completed (with or without errors).

The BTRFS case you are considering here is a bit special because BIOs for
different zones on different devices are linked together (clones), but that does
not match your sentence: "the next plugged bio is sent before the failed bio
ends". That should never happen for the write BIOs of single zoned device as
zone write plugging unplugs the zone only once the current in-flight BIO
completes, which in the case of BTRFS may require that write BIOs on other
devices end as well (which is really bad for performance by the way and we
should really do something about that in BTRFS).

So are you referring to "newly issued BIOs" are failed too here ? If that is the
case, that is also kind of expected as a user writing at high QD to a zone is
inherently racy with completion side as far as the state of the zone is
concerned. Kind of expected too.

> Handle the failure when it happens: in blk_update_request(), or in
> blk_zone_wplug_handle_write() if the plug refuses the bio. Keep the
> abort at the end of the bio only for bio-based devices, which have no
> request.

I do not have any problem with this change, but the description justifying it
seems really off to me.

> On a blk-mq device, two failures no longer abort the plugged bios or
> make the zone refuse new writes, because the zone write plug still has
> the correct write pointer:
> - an emulated zone append that completes partly without an error, if
>   the rest is then written
> - a failed postflush
> 
> Found with FuzzyRAID, a fault injection tester for RAID.
> 
> Fixes: dd291d77cc90 ("block: Introduce zone write plugging")
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
> ---
> Changes in v4:
> - Split the error handling out of blk_zone_write_plug_bio_endio() into
>   the new blk_zone_write_plug_bio_failed(), based on Christoph's idea.
> - Handle a bio that the plug refuses in blk_zone_wplug_handle_write().
>   v3 handled it only when the bio ended.
> - On a blk-mq device, do not abort for a partial completion of an
>   emulated zone append without an error, or for a failed postflush.
> - New subject.
> - Dropped Reviewed-by from Bart.
> 
> Changes in v3:
> - New subject (Bart).
> 
> Changes in v2:
> - Call blk_zone_write_plug_bio_endio() when the request completes the
>   bio, instead of a new function in blk_update_request().
> 
> v3: https://lore.kernel.org/linux-block/20261221023009.393071-1-mc@raidlab.org/
> v2: https://lore.kernel.org/linux-block/20261221001533.375825-1-mc@raidlab.org/
> v1: https://lore.kernel.org/linux-block/20261220213724.168533-1-mc@raidlab.org/
> 
>  block/blk-mq.c    | 10 ++++++++-
>  block/blk-zoned.c | 53 ++++++++++++++++++++++++++++++++++++++++++-----
>  block/blk.h       |  4 ++++
>  3 files changed, 61 insertions(+), 6 deletions(-)
> 
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index b6b5012a644b..d507fbda01ec 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -1064,8 +1064,16 @@ bool blk_update_request(struct request *req, blk_status_t error,
>  		struct bio *bio = req->bio;
>  		unsigned bio_bytes = min(bio->bi_iter.bi_size, nr_bytes);
>  
> -		if (unlikely(error))
> +		if (unlikely(error)) {
>  			bio->bi_status = error;
> +			/*
> +			 * After the data write of a flush sequence, no bytes
> +			 * are left. Its failure was already handled, and a
> +			 * failed postflush does not change the write pointer.
> +			 */

This is not correct, or at least may not always be correct. E.g. ACS says for a
flush command that:

...for all open write pointer zones, all zone resources shall become persistent
zone resources before returning command completion without error.

But ACS is silent about what happens to a zone write pointer when the flush
fails, which mean that the drive implementation may chose to rewind the write
pointer to the last know good location. That is what is mandated for deferred
errors:

If an error occurs while the device is writing to the medium in a Sequential
Write Required zone and that error is reported as a deferred error (see ACS-5),
then the device may invalidate cached user data for LBAs in that zone that are
greater than the LBA reported with the deferred error.

A use should treat a failed flush the same way as a failed write: do a report
zones and look at potential differences between the expected WP and the drive
reported WP.

That does not imply changes to your code since the error for a pure flush
(bio_bytes == 0) will be propagated here. But the comment needs to be soften a
liitle.

> +			if (bio_bytes && bio_zone_write_plugging(bio))

Swap the conditions here:

			if (bio_zone_write_plugging(bio) && bio_bytes)

> +				blk_zone_write_plug_bio_failed(bio);
> +		}
>  
>  		if (bio_bytes == bio->bi_iter.bi_size) {
>  			req->bio = bio->bi_next;
> diff --git a/block/blk-zoned.c b/block/blk-zoned.c
> index 587b07997585..d7e3bbc15ab2 100644
> --- a/block/blk-zoned.c
> +++ b/block/blk-zoned.c
> @@ -942,6 +942,18 @@ static void disk_zone_wplug_update_cond(struct gendisk *disk,
>  		zwplug->cond = BLK_ZONE_COND_ACTIVE;
>  }
>  
> +/*
> + * After a failed write, abort all plugged BIOs of a zone write plug and mark
> + * the plug as needing a write pointer update.
> + */
> +static void disk_mark_zone_wplug_need_wp_update(struct blk_zone_wplug *zwplug)
> +{
> +	lockdep_assert_held(&zwplug->lock);
> +
> +	disk_zone_wplug_abort(zwplug);
> +	zwplug->flags |= BLK_ZONE_WPLUG_NEED_WP_UPDATE;
> +}
> +
>  /*
>   * Set a zone write plug write pointer offset to the specified value.
>   * This aborts all plugged BIOs, which is fine as this function is called for
> @@ -1687,7 +1699,15 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
>  		goto queue_bio;
>  
>  	if (!blk_zone_wplug_prepare_bio(zwplug, bio)) {
> +		/*
> +		 * The BIO may end late, after a recovery of the write pointer.
> +		 * Handle the failure now. The BIO did not plug the zone, so
> +		 * detach it from the zone write plug.
> +		 */
> +		disk_mark_zone_wplug_need_wp_update(zwplug);

Why the abort? The BIOs already plugged are *before* the newly received one
being handled. So I do not see why everything already plugged needs to be
aborted. The original code was actually doing an abort in
blk_zone_write_plug_bio_endio() but that function is used for BIOs that were
issued too, and in that case abort is needed. But it should not be needed for a
BIO that has not been issued yet.

Marking the zone as needing a wp update is fine I think as that will force the
user to do recovery to correct its view of the wp.

> +		bio_clear_flag(bio, BIO_ZONE_WRITE_PLUGGING);
>  		spin_unlock_irqrestore(&zwplug->lock, flags);
> +		disk_put_zone_wplug(zwplug);
>  		bio_io_error(bio);
>  		return true;
>  	}
> @@ -1858,6 +1878,27 @@ void blk_zone_append_update_request_bio(struct request *rq, struct bio *bio)
>  	trace_blk_zone_append_update_request_bio(rq);
>  }
>  
> +/*
> + * Handle a write error of a zone write plugged BIO before its request unplugs
> + * the next BIO. The BIO may still wait for other I/O and end later, so leave it
> + * unchanged.
> + */
> +void blk_zone_write_plug_bio_failed(struct bio *bio)
> +{
> +	struct gendisk *disk = bio->bi_bdev->bd_disk;
> +	struct blk_zone_wplug *zwplug =
> +		disk_get_zone_wplug(disk, bio->bi_iter.bi_sector);
> +	unsigned long flags;
> +
> +	if (WARN_ON_ONCE(!zwplug))
> +		return;
> +
> +	spin_lock_irqsave(&zwplug->lock, flags);
> +	disk_mark_zone_wplug_need_wp_update(zwplug);
> +	spin_unlock_irqrestore(&zwplug->lock, flags);
> +	disk_put_zone_wplug(zwplug);
> +}
> +
>  void blk_zone_write_plug_bio_endio(struct bio *bio)
>  {
>  	struct gendisk *disk = bio->bi_bdev->bd_disk;
> @@ -1882,13 +1923,15 @@ void blk_zone_write_plug_bio_endio(struct bio *bio)
>  	}
>  
>  	/*
> -	 * If the BIO failed, abort all plugged BIOs and mark the plug as
> -	 * needing a write pointer update.
> +	 * BIO-based devices have no request, so handle a failure here. For
> +	 * blk-mq devices, blk_update_request() already handled write errors.
> +	 * Handling them again here could abort BIOs that were plugged after a
> +	 * recovery of the write pointer.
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
>  
> diff --git a/block/blk.h b/block/blk.h
> index 851a1baf902b..6bdfe98a2721 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -556,6 +556,7 @@ static inline bool blk_req_bio_is_zone_append(struct request *rq,
>  	       bio_flagged(bio, BIO_EMULATES_ZONE_APPEND);
>  }
>  void blk_zone_write_plug_bio_merged(struct bio *bio);
> +void blk_zone_write_plug_bio_failed(struct bio *bio);
>  void blk_zone_write_plug_init_request(struct request *rq);
>  void blk_zone_append_update_request_bio(struct request *rq, struct bio *bio);
>  void blk_zone_mgmt_bio_endio(struct bio *bio);
> @@ -620,6 +621,9 @@ static inline bool blk_req_bio_is_zone_append(struct request *req,
>  static inline void blk_zone_write_plug_bio_merged(struct bio *bio)
>  {
>  }
> +static inline void blk_zone_write_plug_bio_failed(struct bio *bio)
> +{
> +}
>  static inline void blk_zone_write_plug_init_request(struct request *rq)
>  {
>  }
> 
> base-commit: b4157e095cd34c055d821541deaec9dab2d71209


-- 
Damien Le Moal
Western Digital Research
