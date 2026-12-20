Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804236;
	b=Z+hvjWAIV+c0OsyifX8Mm+r1dG7HzrdV/LguNb8q3F42K9DbV2zBhv2v28wbliWz+8os
	 S108x1zg4sFKNLVafQO7xNQM+U5nxvAj+TAk//VARP5oiSC5f3TzLQMBNL1x8R45/9aG6
	 EAG0Nz10L4s8M+gLZQjG/VPtlxgbI0bFIyLyia/z0/Hs2+S71hef2zrqgcmasAOr0Cxpg
	 0n4cKTz6cMpyJaj12QN5+69nkmmoqPce77gC5X9rEXuq+GIcroqdg9Ne7YSm81+MPKO7+
	 GJpxHXnlrGET2NCddXB1helNnvBw79cTrKMbxsiQE3shPUM4xCf75MMPJ7GF44eMt1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0UJVSu2OzOUZa9r6vY100JsICSY3+uWp9JTemzp6xi0=;
	b=3IdH+1y/V7ubNu5BYaMX505QFhS3qqFCjIX2rOeXa9MDyYC4aTDotDbCm3kWZwyBqSi6
	 N217ybIqt2Ui/Bj4yolLTw4EVa66UWNPvi8A5VLAVr8ezxNomuRuKMaquRiwZ9GKeeg3h
	 uobGAmnkBJGhlCUVw2YZTTTQfEHF+5ETlUoV7q9ZUSetnDaqc3r/Y+BZYtLxQmV8ZW8HP
	 RVBkLWQqNAQM7S70GlcPvUGGDRwrEedW5K30gZQRRI4p/lIMcJ9SX6EZgwLtRzZti7z1M
	 glSfZN994IjmWl9CpAeNIva/x5CRv9sQ4P8yG5PddGbiVRQjBBd1hIyOum6dmqmfmiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="mmec8/uM";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75594606A31A;
	Sun, 20 Dec 2026 22:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75594606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=mmec8/uM
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jswQG2qLVzlfvpH;
	Sun, 20 Dec 2026 22:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797804227; x=1800396228; bh=0UJVSu2OzOUZa9r6vY100JsI
	CSY3+uWp9JTemzp6xi0=; b=mmec8/uMvfKWxanKFkijZbtLMnjQWb36qCsOzquw
	lVGzHOITXKcXnRh3T6zaSyxubgIjD1kISKDACFqOOfw2jkqviZv8/NPXRxwAI8GJ
	meMmdenIybUgR0uBlGclgwanjIEvHeMATOIqf4h1KOXn2iTyECOvLG+dpof/Q7WR
	OyswFATBfj/10OEfE8mrm7wTD+/JcEY7Tx98OcIw2kzfAJq6tNWLcsfQ4qfSYk0E
	4s20zzm+xQ34Ji4Uzbeoy+HPOX+pzMDBrm1xN1oYFIdFn6fSmvNHB3OfXlR7HGJC
	CB2x0W4CHAXS8dsccv3wiYGEjLNKXp2nElkUMXc4BReWtg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id N48l7QH-TsAU; Sun, 20 Dec 2026 22:03:47 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jswQB6f4LzlfvpW;
	Sun, 20 Dec 2026 22:03:46 +0000 (UTC)
Message-ID: <b70fc3a6-1fbd-494c-a1e0-35d09feac1f4@acm.org>
Date: Sun, 20 Dec 2026 14:03:42 -0800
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
Subject: Re: [PATCH] block: handle a failed zone write in blk_update_request()
To: Miroslav Cimerman <mc@raidlab.org>, Jens Axboe <axboe@kernel.dk>,
 Damien Le Moal <dlemoal@kernel.org>
Cc: Hannes Reinecke <hare@suse.de>, "Martin K. Petersen" <mkp@kernel.org>,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220213724.168533-1-mc@raidlab.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261220213724.168533-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 12/20/26 1:37 PM, Miroslav Cimerman wrote:
 > diff --git a/block/blk-mq.c b/block/blk-mq.c
 > index b6b5012a644b..772fbd122604 100644
 > --- a/block/blk-mq.c
 > +++ b/block/blk-mq.c
 > @@ -1057,6 +1057,9 @@ bool blk_update_request(struct request *req,=20
blk_status_t error,
 >  		trace_block_rq_error(req, error, nr_bytes);
 >  	}
 >
 > +	if (unlikely(error))
 > +		blk_zone_fail_request(req);
 > +
 >  	blk_account_io_completion(req, nr_bytes);

This approach doesn't seem ideal to me. My concerns are as follows:

1. Delayed/duplicate error handling in blk_zone_write_plug_bio_endio():

    After blk_zone_write_plug_fail_request() aborts plugged bios and sets
    BLK_ZONE_WPLUG_NEED_WP_UPDATE, blk_zone_write_plug_finish_request()
    unplugs the zone while the original bio (with raised __bi_remaining)
    still has BIO_ZONE_WRITE_PLUGGING set, bi_status !=3D BLK_STS_OK, and
    holds a reference on zwplug.

    If the zone is recovered before the sibling bio completes (via report
    zones, zone reset, or zone finish =E2=80=94 note that even after a zo=
ne reset,
    zwplug remains hashed while the bio holds its reference and
    disk_check_zone_wplug_dead() revives that same plug for new writes),
    the delayed blk_zone_write_plug_bio_endio() will run once
    __bi_remaining reaches 0 and execute disk_zone_wplug_abort() and set
    BLK_ZONE_WPLUG_NEED_WP_UPDATE a second time, aborting newly plugged
    writes and invalidating the recovered write pointer tracking.

    In the common non-chained case (__bi_remaining =3D=3D 1), every faile=
d
    plugged write request also does the hash lookup, zwplug->lock
    acquisition, disk_zone_wplug_abort(), and flag update twice in a row.

2. Missed failure cases with `if (unlikely(error))`:

    - Partial completion of an emulated zone append
      (BIO_EMULATES_ZONE_APPEND) with error =3D=3D BLK_STS_OK: a few line=
s
      below in blk_update_request(), `bio_is_zone_append(bio) &&
      error =3D=3D BLK_STS_OK` sets `bio->bi_status =3D BLK_STS_IOERR` wi=
thout
      `error` being non-zero, so blk_zone_fail_request() is not called.
    - Post-flush failure on a REQ_FUA write (RQF_FLUSH_SEQ):
      blk_zone_write_plug_finish_request() clears RQF_ZONE_WRITE_PLUGGING
      when the DATA phase finishes, so if the subsequent POSTFLUSH fails,
      blk_zone_fail_request() will not run on the final
      blk_update_request().

Instead of adding blk_zone_fail_request(), how about calling
blk_zone_write_plug_bio_endio() (guarded by bio_zone_write_plugging(bio))
directly when a request finishes a bio, right before bio_endio(bio):

- In blk_update_request(), inside `if (!bio->bi_iter.bi_size)` when
   `!is_flush || bio->bi_status !=3D BLK_STS_OK`.
- In blk_complete_request(), inside `if (!is_flush)`.

That way:

- blk_zone_write_plug_bio_endio() runs immediately when the request
   finishes the bio, regardless of __bi_remaining and before
   blk_zone_write_plug_finish_request() unplugs the zone.
- It clears BIO_ZONE_WRITE_PLUGGING and drops the bio's zwplug reference
   right away, so blk_zone_bio_endio() in bio_endio() becomes a no-op
   (no duplicate work on the normal path, no stale second abort/flag set
   when a sibling bio finishes later, and the plug is no longer pinned
   while waiting on another device).
- Partial emulated zone append failures (bio->bi_status =3D=3D BLK_STS_IO=
ERR)
   and both DATA and POSTFLUSH failures of RQF_FLUSH_SEQ requests are
   handled automatically.
- blk_zone_bio_endio() in bio_endio() remains in place for BIO-based
   zoned devices (DM), zone management BIOs, and BIOs failed before
   request creation.

Thanks,

Bart.
