Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914101;
	b=rl9c9p4Q72X6cj9KeIR8FmY1lBDOzCfQXasm5bM9EXMbOZ4h2vG+3Lh8R+/k08US2obE
	 i/JWCUxNSaPTWJThyQt+rKpSXn+3x3bWiEgNG1C+eI+ZuUgT8Uc5N7HcYflhoN2Q7eOK7
	 zsZdhP6/p8uKjDBhQ3Dr+2dB3HV77NwR5ag/+AlUUJBTb2XZ8OLQYbmTlIkXSKenX7uVy
	 /cwAN26n48f8zMosjSnYZHx5h7DNvd3eIKcIOOlHayTs0xcNnrx2QizVTRQZZCeoYZ9wT
	 G5qvAik78isvFRnX1l9sEnA2LeFvBWv7iCq0YRQILBqD2B9ZIrUPHqYZUklMUCrO9tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914101;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=fKR5diRaN4ZMlmgfaTTtsiNNsnO7e9qmegrLWkYsmKYp6kZpXM6xJzmtE1/iLxrZC8wz
	 sXvb1/ewLQxZR3uc5+WuqVBtYyWeBHcH2UYX+SUMRfl3CyMvyayExNVz7jUbGsW/B0gKx
	 V9ImYTlJQIcKuCt++geJec0kldnYpeetSPlQXpj86cB9GmV6vFEKAAaxHTZ4Jr6TitgW8
	 eIgFVup7oJOn+vT/tyUiUdxCeLpJP6l1hKyqncxoYj9tQM43PG20FAyUp4zvv+WdfMmHc
	 nB+92yng9C073rGaQZebQnCsAZ+MBgQkz8Fk29TJWHPJQgjzH088U8qH8g3paJbRalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA61606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 14:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C6D9F68D0F; Thu, 10 Dec 2026 15:48:17 +0100 (CET)
Date: Thu, 10 Dec 2026 15:48:17 +0100
From: Christoph Hellwig <hch@lst.de>
To: Priyanka Mani <priyankamani2100@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Damien Le Moal <dlemoal@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: Re: [PATCH] zloop: fix NULL pointer dereference when restoring a
 device
Message-ID: <20261210144817.GC6070@lst.de>
References: <e5f0e45be33dc588cd8bb6f1bb02bd79b15775b2.1796880166.git.priyankamani2100@gmail.com>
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
In-Reply-To: <e5f0e45be33dc588cd8bb6f1bb02bd79b15775b2.1796880166.git.priyankamani2100@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

