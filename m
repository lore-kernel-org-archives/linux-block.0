Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025889;
	b=V1SsfdoffIH4ASi9tC7xD8pg5kTJ4THRakRoo9OwVr1DeyX+GBNFTtavRYAXDLe4WSnB
	 07TjuotTNFbC74vdSHBU4M18Gyjj5bAM2bXViPdwIiZaVqHT+C3lHJB0mzNe3mYpQIIhA
	 +M46RsU4UAIZZ91bHog99N1YntBE7Z+nyO/np8CwaQyCwzmwxhwxSprKkIdYe/n3bWtqQ
	 RmJZDYXk3TPOY6gdokjCtbvd75IoYH1nhDgYzMmaxdSof/x6EZVrkOmD9d3qkTidI02wv
	 4I2I0wsW/JjltP7Prw9L/AoLsfS+fXGwiHCBZpHpAPsCwYQ2L7eHkUTc3+Unjaz/srA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025889;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8KIcHaECIPlSD+cqCXjvg4DUZCWek5XyWs66UQRmJ70=;
	b=uoCAczgP5x2C10gbnqZFkIyP407Hv34xwbzrIIe0vUIttW591/0CUQ/icEAxo4s60vl5
	 19uibZOa6WZ/xVhNEBfQdDYpjqf4mjyeIbfCJ6xKjY1LbKFQXTUlhb9yMjWVVMXmAMKgg
	 xIuULWiBSIZuPr6MZ2cjCUFeM/3ZWdd1K90GrK8W2erhbvWtcpreU28sQ5jGhByja+47D
	 VQsgg6wfI7d7bMUk3e7VHqrvVoc9itx8wrzxOMdP2rC63kcrb18yQ/hR3wXsGBZaC1okS
	 WaHOllyUhxLMlxkpAwqFsLO2lcsh0Fnsf/NWXcTR6c+iA6UEv2v6aoSJOfgQLhiu50w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=bnlR1k9L;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D571E606A31A;
	Wed, 23 Dec 2026 11:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D571E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=bnlR1k9L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798025885; x=1798285085;
	bh=8KIcHaECIPlSD+cqCXjvg4DUZCWek5XyWs66UQRmJ70=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bnlR1k9LY/s1J1dZ7pAusCLX0BbTWoi/3lQo6OlNitQgdIkYPcpBQgaON/ovq0yWY
	 aQ5Srj3GEsQ0n15g1QEPBQLw2e20XbWwjD48ABEY7ikreWyO0Uj8pavOFS1LbsyrLf
	 oiheBNUC57GDFt5RXTAZBaWnO+GgTx6gBz9qJkRa4b42r+M7tuWy0InHzhWAVtmdfp
	 B9hgtM6irG1I1O7pUkwbjcd3K829KQ3MW4uSujfd8qnxR/D/s4xJCcBXb2T9y3Dvtl
	 MiI7U5gQ26q/qd1XaLcc0hwuEoGpM1rE6OXHZP4qYpRl2qkUUblza4ivR7+fOk+Knl
	 goXTMxWlUYumg==
Date: Wed, 23 Dec 2026 11:38:01 +0000
To: Damien Le Moal <dlemoal@kernel.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>, Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] block: handle zone write plug errors when the bio fails
Message-ID: <ACDJR79fcULcgG2wnsiqi4x1OvBstNJxsIOp56SMIlXDy1ntER5LRIrvGqVQtiIf4OYDV45qnH2NmuYgC0Iek4N2ywHZuJmTbTwe2DR2Glc=@raidlab.org>
In-Reply-To: <0dfc5268-7c95-43f3-b491-01ae59677f01@kernel.org>
References: <20261222005327.375214-1-mc@raidlab.org> <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org> <lT6sJ6fbbHibr646e5A1BGTIzxIynMi_v3xUFdsM0SsMbPH121MaFn7NeyykCLiisRpBiLf5mmKiqo2h4gyhCaRklsL3BBpK3gM-OvRq8Ik=@raidlab.org> <b0899082-52f6-4f92-8749-82d7bc68aebf@kernel.org> <HxgdFEj2crbX7zWO4J8jiY4m19TGnN6WLJC9zCw3spXEwZnsIlUKbZ9pCF7yY4lmLFwhWjxEVdViKWymKwbsyV4UDF-Lh6ahdLS8m7A-KVc=@raidlab.org> <0dfc5268-7c95-43f3-b491-01ae59677f01@kernel.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 3f486dce9b9519744f66f34ccaca774f3bb6ff57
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

> Yes, but my comment was only about the new submissions. The modification =
you
> have that sets BLK_ZONE_WPLUG_NEED_WP_UPDATE and aborts the plugged BIOs =
when we
> see a request failing (instead of when we see the BIO failing) is OK to m=
e. That
> would terminate all BIOs, including the one with the elevated bi_remainin=
g as
> all BIOs will complete, no?

Yes, all of them will complete.

> Sure, report zones will not fix anything if it does not see
> BLK_ZONE_WPLUG_NEED_WP_UPDATE. But my point was that this flag does not n=
eed to
> be set if the newly incoming BIO is simply rejected because it is unalign=
ed.
> Since we do not update the soft wp offset in that case, we are still in s=
ync
> with what the drive will give assuming all plugged write are OK. If one o=
f the
> plugged writes fails, then the flag should be set, and report zones will =
then
> recover.

Yes, the flag is not needed for an unaligned write. I will not set it there=
 in
v5.

The case I meant in my last mail is when the first write to an empty
zone starts past the zone capacity. The new plug takes this wrong offset
as its wp_offset, so the zone looks full until a zone reset. Without
this patch, a report zones fixes that. With the patch, but without the
flag, it does not. Should I set the flag for that case?

> Your patch setting the flag in the request completion instead of the
> BIO completion will solve alone the issue, no?

Yes.

Miroslav
