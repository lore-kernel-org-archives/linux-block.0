Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338463;
	b=lhtQ2/5Taw6Mbjd/wB55E5dTPo7+1IKuddV5Mwy+SDTX6t4rt2S2IhlpidKfA3lLR4w+
	 ASdYhNn5eHoK5HL/oFD1XS6B27MohBVWieQpFBEyiHRzkQds8JeyCGostuRNA0Cr70z4o
	 PEV0DQ+sKmz9FLe61RPyIaj5IRLtxahQA7ThHbzKXWHsSNk65vsW2wLwfLc/xz7v4ByTR
	 OgrnfohcdDz3kldY8nykF8Ttkuf4AwvD2xN5EMH62WvheyJ8Etujauvdc8eS7wNtC1fii
	 p+m2VLdrUzaTVR9/EIo78EpkZd5hHp+mDYieTB7WCCB8zl6EkAqLkbHlIeVVo+v1kFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338463;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=Rz1ix74wI25iVn3KymxGsgndR7VSpZLXRYA0tWTMw5c=;
	b=j2Bxut4IVc5Whc8LDxcjuFu1rCBwry2+uLqVz5aTVva7y5XDMJbL//vqo9BeiFlRALw6
	 c2DKudF+Hz3wkS3NOQte2yTr4ptnlKouWd0Y6rNE+KgtavsKXBQirH+nDNUSgHS/JikJA
	 5Vb6/ZAxeOBIMqD7EMIYv/S7DQ4NEdUrlEQBRcPBpXLxuwViJUT/ovban67jK/W/nZp/6
	 5NTGge8YIxkEf23fkjcIhZ0YEcCTXNzeBC4RTNgWhE6DPVpSr+iJOzEQXWwwBCnOOuDN9
	 MSkwInfnEu0qdg9EiLtUeFyACO+SYP+lq/O8PBV2BKUHOXvCN/GacqakhAeD3pTML8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gKPp6HVR;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19470606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 12:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gKPp6HVR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=Rz1ix74wI25iVn3KymxGsgndR7VSpZLXRYA0tWTMw5c=; b=gKPp6HVROGO/OPbFYpZILcSrrT
	jJUjIUvxhw0SmMh6bvGlRNsG1L8+8KwTpz7bLkefA55d3i9caIX8Sb8h6Da85dK4DofmK2zvlbUMJ
	ix0sWRBCWmS+UktRhJTNCicmo7Ze8MJ51B4hh6HSm8umwf0Vm64BOHANfjoG3Unbvmh/SOJo1V14Q
	piytS7UiLeZCQrWLXVC3xgJd15LqzZ9tuD57SyDEtCejUiMxHSaacBuYItc+nRjidejM/na9dv/wN
	eFjwJa+kzzSQ0YGuJGZSN0PHlHpBUhsKSiQAsRL2eJYcbqlXpMDGOn3Tij2bOizX7oVncM25rmhWn
	JcVkJ6eg==;
Received: from [185.104.138.131] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRq0-0000000AWr7-24k6;
	Tue, 15 Dec 2026 12:41:01 +0000
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: support block error injection for more operations v2
Date: Tue, 15 Dec 2026 13:40:07 +0100
Message-ID: <20261215124046.686326-1-hch@lst.de>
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

Changes since v1:
 - fix range-less command matching for ranges up to the end of the device
 - don't match non-write with preflush for flush rules
 - stash away the op to print the correct value for delayed failures

Diffstat:
 error-injection.c |   59 ++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 44 insertions(+), 15 deletions(-)
