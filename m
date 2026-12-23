Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026878;
	b=Wan27keIe1hVPsOnimrVhW27Dofwih1aRPFUtEbyTxu6C/x93ymp/SGADiZmyippGHSB
	 BpfaoSyZO92r5TrkZZWx1E6e04sAINyPpKg6Izo2XsBwbgAh487t2NGEm0rGf5PEArPec
	 AIZxRuMaKggtL11kQT+cc2rLjW7zzjd5doqTTgmI1yOAtyFokpH31FcUkSKP2dLxy83EA
	 0DbKDHZeMg390xCOYAwbCkTnrn0QbQmdlQIyuY3Iz+z1wf3Q4i2JCh69Ly0o71lmYlBeY
	 udklCoXOLD/pr9J/2iS2sj04uuj80st13uG4H/83tWt0L+Zg+x8GrzshV7m5Km+kLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026878;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=w7zishNEUfB7nPGXZEGe/OK/WmfFcrnRZndZW4WHhBY=;
	b=5tD8zDfSxpoq5JKdj3aby79uatNLoW1KfjzZksBTs4/kP6W/TVQ+u86inUogvH7rPXfU
	 gbPbcF/zEDkW/uH2gdJ3sL814ueuG4yss4+XwkUgW8Nehitgtxjg6IcMmfuu8PSF/qgBl
	 cDGKHjNysfgx0cEULQkPU1nuL4KbxgWfR07yDR6Ko3cU25dxC4b3thbJP3wbeH0GBisBH
	 Y2AS3WRoQ/7zacmOad9lUpXjfW8GmlZsC9YpC4lC7iAAHCD3vUHqQP0FfS0WTjrtSCqXG
	 0uU7yADnboaNtG+CE8RXpqNHhmtCQYlT8sSNZHV4j9SLzh6usAXlAhBROToZjMSXUfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=EMn7kX4T;
	arc=none smtp.remote-ip=185.70.43.99
Received: from mail-4399.protonmail.ch (mail-4399.protonmail.ch [185.70.43.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D044C606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 11:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D044C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=EMn7kX4T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798026875; x=1798286075;
	bh=w7zishNEUfB7nPGXZEGe/OK/WmfFcrnRZndZW4WHhBY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=EMn7kX4Tdk9sTXldjN5sJtWVIl+kzhcyRrTaWPQuhcpxe9s3uhQvXKejrUyp5PCt8
	 X5SrG/Wi1mJ++J68vHw3SiHg/1Hpx+mssk+9pm9ve8+VDSXwvewXvlhASx/VEgWyg+
	 s/5jsraw+GPvPP7wlgEFFCq9c7eVa2f4jV5I7HwleEiVC0fzLdGdK4brrmUXBnTEI+
	 Am9Qwfq0WX/dea7RcE9LQG7mf3h2r1m4V845VBUQnktWddjf+VF1nSzq938dvbJ7jD
	 n/BGjqcKqNjGWWQOujrDzJkY32PMOm+N0DQ7DOSfVBEJd9yO3SNaVFTjSbF46sBknE
	 PV317MST050KA==
Date: Wed, 23 Dec 2026 11:54:29 +0000
To: Damien Le Moal <dlemoal@kernel.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>, Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] block: handle zone write plug errors when the bio fails
Message-ID: <iE-M0UM7ehq_d_hm7gq7CgQ8kVBMB_FDeFPW6MrzZbr3eVntHSKg4gODB6fDOfW2ATQ5isHlAdBaAioebNREI80xTa3XSGRVgSaDUsWSA8E=@raidlab.org>
In-Reply-To: <67c984d2-cda4-47d6-aba4-e50cafa54626@kernel.org>
References: <20261222005327.375214-1-mc@raidlab.org> <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org> <lT6sJ6fbbHibr646e5A1BGTIzxIynMi_v3xUFdsM0SsMbPH121MaFn7NeyykCLiisRpBiLf5mmKiqo2h4gyhCaRklsL3BBpK3gM-OvRq8Ik=@raidlab.org> <b0899082-52f6-4f92-8749-82d7bc68aebf@kernel.org> <HxgdFEj2crbX7zWO4J8jiY4m19TGnN6WLJC9zCw3spXEwZnsIlUKbZ9pCF7yY4lmLFwhWjxEVdViKWymKwbsyV4UDF-Lh6ahdLS8m7A-KVc=@raidlab.org> <0dfc5268-7c95-43f3-b491-01ae59677f01@kernel.org> <ACDJR79fcULcgG2wnsiqi4x1OvBstNJxsIOp56SMIlXDy1ntER5LRIrvGqVQtiIf4OYDV45qnH2NmuYgC0Iek4N2ywHZuJmTbTwe2DR2Glc=@raidlab.org> <67c984d2-cda4-47d6-aba4-e50cafa54626@kernel.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: f1ea0870600a9661a541375d31445c842a1ff6f8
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

> That should be easy to catch before allocating and adding such buggy plug=
. We
> can just reject the BIO that does that and not add the plug with the bad =
value.
> Then nothing to fix. zone capacity is known.

I will do it like this in v5, thanks.

> And if we do not have a plug, we
> should assume that we are going to write to an empty zone, so that first =
BIO
> offset should always be aligned to the zone start.

Checking only the capacity would make more sense, because a zone that
was partially written with native zone append has no plug and then a
normal write does not necessarily need to be aligned to the zone start.

Miroslav
