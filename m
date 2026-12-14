Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258077;
	b=pmtniAJJF3xK6P3phZ8p+gOA1PtE1zMxzHJCsKyUR6asI9RM/qpQ6xJtk9nzXOFNpSZu
	 jvd7TXQxcVpA5qcrgPLT8VOcBJNRF5CFBre6gQFu/EfX1FOLwxIMqgIfe/KH/mOYwxoFO
	 TQduV1jEaEgqmBTjcRam1Rwlg9lyS5a9/9U37xmsPJVx0FAmePbLe0njXMPQ8Hi3g/IsS
	 fqWvV5CYwsYG4oBOspSbxzLAUsE0xLidJtevN1va5q70A0OrTqbO7QXulYVf/Z3gMiRto
	 a74QvR0JNLWtvEVr9mGLqYvRT1SkzRMD280IMvSMWnlrs6FEqvM5hKRWedrUgumu9Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258077;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=ZLbIx8isa695bJ4Et23+BfN9SXsGmOh/1C7WE7Ifds8=;
	b=HZ8/tDPI77iDV8afGhsg/xLHyeZaghB6EnQ0FuPEmL46x7HXfYC6xprv+2yOwD7JNEip
	 zucaEp0qvumig/cqMVqRTfaNhUL65UJgZ+Ru6jGWzuMhFTALBcIkVx++iDQ8pGEaWsU3B
	 PZ6vEY4TC4m9SH8y9QIaNPuaN9SSRGS9bWlfvvRCGbkxfiD/85Km1LKVoAV7XVNwNOxOm
	 pjB043JeKWXfHE+D9+5Bj0PsNeceiqTyGj4TgLp2Qg1PfGmEGIJ980sKDHzwhbcyMvORR
	 bdeD+uB5fjgyPCZBZgB9g0mtyQstW2Cu7LBHM+h3n/1tFZ/HFb/R+Bj55H+RwRNeQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="YXQJ/GZa";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD16606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 14:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YXQJ/GZa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=ZLbIx8isa695bJ4Et23+BfN9SXsGmOh/1C7WE7Ifds8=; b=YXQJ/GZaB7uFD0T2+oYPS5Jjqd
	Lej9JGBW3XaT3/HnIpzcNj8TNbJ3ED1CwF/zupb4POu+Ha+ZDUDKKVNYt0k/aHDXWJAM8SEqJ/8iG
	Xa2tA3cLc+qKYTow3DJtlS17VkbQtNNoPp6UuZmOI02Ovhwe7ej7rUXusERa3jcApyZRWWLN5je8f
	vOsNcA3jtAQ3jW1SVAVZ+kMxfLWnqnf4mOxzfeN5VXumBtE14yZvKO6z34ibnf6wjFu2NDQVvmAQe
	iboHGfDKfZ/xtL+8TrHS5G8qpxhT2xJtVFWHXqj4EtWoKcTsYQQ6IPLX1hRjCKo2IIpC8znaNGNOI
	mP5Svx0Q==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6vT-00000007oOF-2H4j;
	Mon, 14 Dec 2026 14:21:15 +0000
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: support block error injection for more operations
Date: Mon, 14 Dec 2026 15:20:56 +0100
Message-ID: <20261214142111.405613-1-hch@lst.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Hi Jens,

this series adds support to inject errors for zoned management and flush
operations.  Because the delay support is only in the 7.4 branch it
is against your for-next branch and would have to got into a post-merge
branch.

Diffstat:
 error-injection.c |   58 ++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 43 insertions(+), 15 deletions(-)
