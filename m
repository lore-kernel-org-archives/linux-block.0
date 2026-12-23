Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024099;
	b=PZ6rQ/XMCW85T4BXVzmYeVNgp4FLNsB1ifpWVHE8+Bx0Bq/Zc/K83VupHLXenGU/3bl8
	 FQoHN4oKY+2OTCPWEwrfq2c2axZYuQYm7mojUQACGGghLf/Sjas3SPfY96/yAhS7rO6tq
	 XUn8r/PmZEnYYsPJnI5b028j4CXGNMY7kYy0Dx/BuZL6JkwmaNdoPEwqiofzapskoQH0u
	 l96m7cb9FlVh5uCDLsq9+Id7SeeCEqyv+Hwztae8WClwtb9MwY5ad+zhsHg6rtqASUqdH
	 6oG0Fsm/6lDXM6rVaFjWZ5Qthz0ZOB/eWMTOMCr6ybDqbYcLWA/Sp+dxwkJ4TY1xHZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024099;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WL7BL9LPFDl4J4MoV027fdtN2gPXonJ4m25Qm/Qgqf8=;
	b=OwD+OByXoe9C424CWfUuF3qJ3Ax0Ars1o6KdgFjCaNWWkfDSnox9uIFiLTutZNKmZ2aI
	 RDSL7fxyLb6YaAp3rd9niG7CduR/DRwTqjgrERND4Qn9m5gs4vYDTlyPl9s7JKaRIn5li
	 TgJQoDuyaGoma7yW0Gk0gVexXYjznZhWZIShV99tDgS3hPQF+DSdGJlHZ1rN0DmKOqqvX
	 VR+mTt5orb+sMSdXagsIzJZ6ozCXahvOTlduY5pBT8VV5ucM/MR2b9adKBua3fYqWJN+h
	 V3Atqu95IfMI9PUkWCH9dDy3lJefdYx/Rgt0ayvFTerzryUEl3u1uq7qIA066GISS0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b="K/Fbna/6";
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286C3606A31A;
	Wed, 23 Dec 2026 11:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=K/Fbna/6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798024094; x=1798283294;
	bh=WL7BL9LPFDl4J4MoV027fdtN2gPXonJ4m25Qm/Qgqf8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=K/Fbna/6bm7j+G6Kh6FfDmC9PAjRc30MclfH3L+dkXAhZEW4hURd4Qa5U0/C01GYs
	 WIidOx/F4G5P/zAnRpOTik94EFahK9L6PXl1DDKXjNpEJLmtSDu4pkgiaNORBLJgqB
	 9/lengsFD55dSwQItek9GiT/reclDzXfOEggyQeUZv3futgTWpDBdym8SH516KefhO
	 jHwQg2q967DhvV52EIMjIAIDl8bH5ER9rx52L2YeJ4I6FGsl7vZrmbgKLSvNsKdDPb
	 lFMk9a1LJBEnIDCw/deYyA78/O+ADhsdwoKh3Ti24wWy5D9J3pwmiJRSu9nrX+RzpZ
	 jD6uglGZWLebw==
Date: Wed, 23 Dec 2026 11:08:08 +0000
To: Damien Le Moal <dlemoal@kernel.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>, Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] block: handle zone write plug errors when the bio fails
Message-ID: <HxgdFEj2crbX7zWO4J8jiY4m19TGnN6WLJC9zCw3spXEwZnsIlUKbZ9pCF7yY4lmLFwhWjxEVdViKWymKwbsyV4UDF-Lh6ahdLS8m7A-KVc=@raidlab.org>
In-Reply-To: <b0899082-52f6-4f92-8749-82d7bc68aebf@kernel.org>
References: <20261222005327.375214-1-mc@raidlab.org> <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org> <lT6sJ6fbbHibr646e5A1BGTIzxIynMi_v3xUFdsM0SsMbPH121MaFn7NeyykCLiisRpBiLf5mmKiqo2h4gyhCaRklsL3BBpK3gM-OvRq8Ik=@raidlab.org> <b0899082-52f6-4f92-8749-82d7bc68aebf@kernel.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 7538e8d2f32a4c7f893b0088b74869fa068b3509
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Damien Le Moal <dlemoal@kernel.org> wrote:

> Got it.
> This case is still a problem one as we have the control of one zone write=
 plug
> of one device depend on what is happening on another device. Zone write p=
lugging
> was never designed for that. The (abuse) of the BIO chaining for BIOs goi=
ng to
> different devices is the problem here. Nothing in the zone write plug cod=
e
> handles that, and I do not see how to cleanly deal with it.
>
> Well, I am still not sure if we actually need to fix anything at all. Sur=
e, it
> is not great that the error handling takes some time, but optimizing for =
the
> slow error path is not that important. I would rather look at btrfs and s=
ee how
> we can remove the use of the bi_remaining count for BIOs being issued to
> different devices. Likely, it may be because there is only one clone+orig=
 BIO
> for the mirror case. Using 2 clones (one per mirror) + the original BIO b=
eing
> completed once the 2 clones complete should solve the issue. That way, th=
ere is
> no dependency between the clones. Or something like that.

I tried the btrfs idea ("Using 2 clones + the original BIO completed
once the 2 clones complete"), and it solves the issue for the RAID1
case.

But it also happens on a single device that has no native zone append.
btrfs_csum_one_bio() does bio_inc_remaining() for each data write and
calculates the checksum in a workqueue. If the write fails before the
checksum is done, the bio does not end, and the plugged writes are sent.
Reproduced on null_blk in a VM on an overloaded machine. If you think
this is misbehaving as well, I can look into it in the btrfs part, and
drop this patch altogether. But I still like that it does not send out
I/O known to fail, and that it fixes both cases.

I also tried what you asked in your other mail, only clearing the flag
and doing the put for a refused bio. It is not enough. A zone can get
stuck, because report zones does not correct the write pointer of the
plug without BLK_ZONE_WPLUG_NEED_WP_UPDATE.

Miroslav
