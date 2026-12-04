Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422279;
	b=wOegzrXazXL+7zFZ83jdAmk6c1YA7fymB8Bg8XRDvQHkGPGTfGR8RyxYvZWc7O0TUqgz
	 i3FWHJD5oqAz76hBjTCf1/WsllOKWJaDziSqZ38Xmb8ibueULHJe6C9/fiABlN8ADZnaD
	 jyscDiVgckT93GlyINXqGee0wSLRcsSDh68cG7O8/XQ/O6e8dN7Ex3VZ50lCkBp/RS0sp
	 LgJaPC4xXhHpJgozE1fnh71pY+WwvTpkMTl8Y2c73ALsS6px/nTYBHDZf4NwP7Day/LxM
	 YPi+QMPqFMjbx++SyhRb+jh3Q1NYfWsBWXi6tdO96i+MQuthTCGYc6gs3a9EtheHJ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p0N0+Ll/gkSj6QtJjMPFXLxHyaT9Cmt3P01DJGqBJsg=;
	b=Qmi5pULJ9dp3ExhpRRt1HagE8oY4aHWiBzCrPp4KXAGX3ClXkA5D0gd2eMTliYh9ma5j
	 KnkdTUkM/cAVoAiBNLRjvBC+82f2l7kPP+CXoxQYcd4e3n7zRbrMBOEHLq1qzZ4sUPJre
	 3Tc+OQI0aLiBcAjsVfYP/rCX0J1CM01O8uw2HB2L0FqDxz2Gb1k7ev0rhrdz5GLPvtQlE
	 jzSrsmFBbMiaBZkbz8gCFEYs/8fGN8JTe6S6AV3TVyzdhRTguX111gp0cvqiDKL4DfgDH
	 BsVsIzVXiDKPPlQSZw9D4l4kIx/UB1sFQz8MmIx9wm8Vxq92HMwMYx5+wlMV46/tfVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KviPEV0n;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B801C606A322
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 22:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B801C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KviPEV0n
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jh5LG23FNzlfvq7;
	Fri,  4 Dec 2026 22:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1796422276; x=1799014277; bh=p0N0+Ll/gkSj6QtJjMPFXLxHyaT9Cmt3P01
	DJGqBJsg=; b=KviPEV0nIWxvasf07JLNZqii+KMQ+GoXWBSjXuGBsTKyxzYnmvf
	qxyD44CjxpyUhVQSfuWcnQMagfl+kTFjAj0U8CDFgeFkHdoMGjZTxxKajMUEkg8e
	I/A60D7ZkGTF9CVFS0RJCkBL78vqfnK6m99X4bdchnEVOG91N1Pq1ofusGoatb3P
	IjPCSiDjngx+vFTNXv6IWSj5Z1sonzG7wbaZ6n7bJ22GFrlBNTJNnS/wxvxbW8dp
	zNTsJ2obLWV8hI0odCg/7a0cAsnK1tQ1APRdQS5E4b1jIlZhngUzQBKhxjw1Ywgp
	sYCoKMQLp4gmwKN9+rFI4gvGf0mkXxBFySg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id XJnwzKz4oJv3; Fri,  4 Dec 2026 22:11:16 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jh5LD1xd0zlfvps;
	Fri,  4 Dec 2026 22:11:16 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 0/4] Fix sparse warnings in the block layer
Date: Fri,  4 Dec 2026 14:10:58 -0800
Message-ID: <cover.1796422079.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi Jens,

This patch series fixes sparse warnings in the block layer core, in
blk-mq and in the block tracepoints. These warnings are caused by the
__bitwise annotations of blk_opf_t and blk_mq_req_flags_t and by the
__rcu annotation of struct request_queue::queue_hw_ctx. The warnings
fixed by patch 1/4 are only reported by sparse after a pending sparse
change has been merged (I plan to merge that sparse change soon). These
patches do not modify the code generated for x86-64 systems. Please
consider this patch series for the next merge window.

Thanks,

Bart.

Bart Van Assche (4):
  block: Fix sparse warnings in blk_op_str()
  block: Fix a sparse warning in str_to_blk_op()
  blk-mq: Fix sparse warnings in block_rq_tag_wait
  blk-mq: Use RCU helpers when accessing q->queue_hw_ctx

 block/blk-core.c             |  7 ++++---
 block/blk-mq.c               | 22 ++++++++++++++++++----
 include/trace/events/block.h |  2 +-
 3 files changed, 23 insertions(+), 8 deletions(-)

