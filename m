Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426055;
	b=YqI3T5ZfiqT9xevlx/4npJKsE+CCJYv52XWDYNUBb148NWSZEd06SvgBCRJMizMs53A7
	 vVQLpSEyc4DkNCllU0/Z2brJKdZ6GPJi7lWXo7zmZwt+lAPaYkvZP/UJ4N6ORn3HBxoFM
	 FGBID3pxJDHmfWDrg86xZK86xV2BH47gN64QCdVLfUBXyUftgsgstByC1rDwgAVa/DwV0
	 Zvd8/WmoJnDVVwZc2UAgZ5sicvIH+ncw9kAq2tqAoex16vcxen8oLoX1Aybctubbgm8yQ
	 HudzCejUYV1VncWu7c8Ao5wEpSktvN7gwrq8y2ahEwWN4ITIdq7MwdNNCvUzZ1LDHTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426055;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=uqrVb67JpuTm0fnD2IrHdrUoCVxOZYi1vr7pnn4VQsA=;
	b=ha4m/yq/IxOd9zZ9Ox7cZ6/r778cskL/NGJww/tGXKCVP9riSV2Td4PzaSIFMLtWSxQi
	 yiz4qUFp4qm/1swaDdHNRbc1rh2UHi2Frt1LXKczmLxmxeT7MvRgWhIskC8MFvTRoyUBq
	 M/Dd5PwlKWSxd9VqhuTEHlBdXWP5jDDXewXXw0LKAGYCXRl7fzOF0FU5/K30vVVCRQxTV
	 WQ5M4wKS/4ftfFoNEaMIv8vjyWh7h4VF/EjLH3BGdRQpzi4g+60oVynIyezR3NdgqXLQd
	 azK7R9yazRvJjSXVg2CgnploFolbB+Juijh81XWAXLm0/wBpVz3Cyjk8uk8//Iw7/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P6J4FKo2;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2041606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 13:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2041606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P6J4FKo2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=uqrVb67JpuTm0fnD2IrHdrUoCVxOZYi1vr7pnn4VQsA=; b=P6J4FKo2EV79FDBD/v9NCaAjhK
	tlzCww3j7+D8mmglSLpw/RXR0ObyGAfRw3M6EKafL0ycgc/Z5zZlpyNQbMb43C7Edvhqw9LNMO8Eg
	BxOvWg3vuX+RUdfmcPx9ayGZGxVciB003vXirkEmyk/jMpJ0IwBQZ4GiBRmryajMjsYqTpqj6XAk0
	wzl2/NrVv2hrfy+M4toyRNKHyz2Dq5CtJE3HdBOD7Q2UgpMGyq1U0kNBZjvTe2Dj8cyA0Pt086SA2
	GRUpmxW7qCwZAwLPrpDHbwqmzqonVPERV9GQGJmV9aDvaq8JMHuRcM9VfJ2QTal+YXVKiQknLE7QH
	m/kE9ZYQ==;
Received: from [2a02:8108:9781:7300:7c08:be4b:c4cc:c822] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoco-0000000DnV8-0jsq;
	Wed, 16 Dec 2026 13:00:54 +0000
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: support block error injection for more operations v2
Date: Wed, 16 Dec 2026 14:00:42 +0100
Message-ID: <20261216130050.826558-1-hch@lst.de>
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

Changes since v2:
 - actually initialize blk_error_inject_delay.op

Changes since v1:
 - fix range-less command matching for ranges up to the end of the device
 - don't match non-write with preflush for flush rules
 - stash away the op to print the correct value for delayed failures

Diffstat:
 error-injection.c |   59 ++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 44 insertions(+), 15 deletions(-)
