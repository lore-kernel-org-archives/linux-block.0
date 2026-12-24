Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114478;
	b=wpE2IkwxG35mPtGKJKVIqmrV4+s/gEfHKb35nlVqV2QPcRFf+HMA+oFkOD91d+Ri/vgp
	 UY7S5EuxwV5mNS7drAsGogexdXxTv4Zq37SpXVGY8WcW4zM1wq0kM4KnpNXCcM5LXJU6y
	 W//kaJTnapynMq5JnhQtNF6QRxufSDqajAVocePghIUgAX/L5eWdCVK52n8nMU1LWJTSw
	 25tv9WiEpGy7WC276gJSuVt5gGo6xsqwlQJDhqb3ULrAkuYhV97U9TWd6kisMJzno4zwI
	 v1nsRGKSTEYknVnI5pGS7V0JT3AQoO+wA3JOjKbe7mPZNBhb81cP8rlBQ3IkJabkYzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114478;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WiKh5njWj+dM44vRU6ukiI2OhqZcvgeu+zwPG6+bFLE=;
	b=0do7egGU70gollZlPrzTowBKmo80zpqVjC4pJfcLDZs1kC6c6mnG4Erni0t9vIX0C3x/
	 1lcYyi/9xtiC7IyFGXYL0tg0rArAjit6PlQuh2K3XeKPohtIL3X7kH6QDPlrmnNybOLzf
	 ys42kAR5c8jifWg4IbxPspsx4w/R3Ae24AWow9UPrGUjEkeiPEkWT3YdMmUuEMGt58xLt
	 xE7HYoifzs5sO7qZO8Dn41J8NDiOqC+CpzeDIqSTqz6p60vLAwmpx+L8lw1wFSgN6i1QG
	 AlnltvvbBmuCfHfHAnqEfxZIXuHnrxoFS5cYY8BD7xG4s3gXujwukQTspnkGNviB/Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=vRnavkxD;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97292606A31F
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 12:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97292606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=vRnavkxD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798114475; x=1798373675;
	bh=WiKh5njWj+dM44vRU6ukiI2OhqZcvgeu+zwPG6+bFLE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vRnavkxDdX3odYJdweG3vJMQ3S8fc4qs3rFVwALVqBfu61xsKCZoURpMMLSHLRkfp
	 RsePGghXuOAyfUqBQnOrAGUdXQ7LzfbnNULgmDpmWoz3uuiif1hI6hJC1SUxLtSWAH
	 qDtQf5TJmphwfyLbsnZg9ObZWt8b594pyi1qcQDjMUIcWO5MICWP99C8J33HrWYK96
	 wp5dGXCXxn7sY2ccSZyaHbJDESPfIpBcgHc82yjwNFOBCXujNLNftdHi6lQtPz+oi3
	 13CLLpMNrILKGU3QY9aiKALFqHF4vksyyERU1UvPkc73P7uO8HIVfL8lStmywb6N2z
	 UP4iHySkXm6Fg==
Date: Thu, 24 Dec 2026 12:14:28 +0000
To: Damien Le Moal <dlemoal@kernel.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>, Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] block: reject writes past the zone capacity before plugging the zone
Message-ID: <o8pRywLAJZVqD4Irs1Z_vZhcG9FIDMRVw3J3bggnnebVX1UZr7OJ6vXSIE5GqJ6H2DXDmyPvz_HyYk62bX-3RI-1BqVEEuN0ZwOVQbKyx68=@raidlab.org>
In-Reply-To: <f0d79ab0-0a6e-4652-8fcd-0c6e75afa387@kernel.org>
References: <20261223211516.2422186-1-mc@raidlab.org> <20261223211516.2422186-2-mc@raidlab.org> <f0d79ab0-0a6e-4652-8fcd-0c6e75afa387@kernel.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 84ad6ee59c12a5b0dfaab1037b573e514487c84a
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

Hi Damien,

Damien Le Moal <dlemoal@kernel.org> wrote:

> On 12/24/26 06:15, Miroslav Cimerman wrote:
[...]
> > +=09/*
> > +=09 * A new zone write plug takes its write pointer offset from the fi=
rst
> > +=09 * BIO. So fail a BIO that starts past the zone capacity before get=
ting
> > +=09 * a plug.
> > +=09 */
> > +=09if (offset >=3D disk_zone_capacity(disk, sector - offset)) {
>=20
> The "- offset" is not needed here.
>=20
> With that removed, looks good to me.

The helper doesn't do what it says it does in case the last zone is
smaller than the rest:

disk_zone_capacity(disk, sector) {
=09if (sector + zone_sectors >=3D get_capacity(disk))
=09=09return disk->last_zone_capacity;
=09return disk->zone_capacity;
}

A         B (last)
|-16 MiB-||-8 MiB-|

With an offset of 15 MiB into A, it returns B's capacity:
15 + 16 >=3D 24, so we get 8.

So if we removed the "- offset" it would EIO correct I/O.

I'll fix the helper in v6 and drop "- offset".

Miroslav
