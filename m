Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263292;
	b=3WCdbrlsQNhLsWgldw0+uafAe0K2qgnNP2LRxWnBskQDvRXjf6XF+kulJt6B/H1ULmI0
	 NK85m16W5wbZGtsv32W52Vmr92cY1TMfNkQGx5PLAKj6BslshUsldBXXkOub9s4rNJ4l3
	 0j2Fcbuv5fFBFyQSvWos/mxviSZpi02RjCRQhjvC+C30jiLf4HDFKkoC8nmhjqUWsB2Vh
	 my4DVDQhVJe07hHcOWUjq4+7AdEAr3ubK2tDrdksmEgK8JsLsB9h8mD+kmvTGgZtCtLIH
	 NnCLbgPAoAV6XiTRCP9SdJWos0ecvXfNSEAwFhjr204L0J8ohxg8PPb6Vy5NVwaRrNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jT43Cr8/Lal1I8nQK+at67Y9Wo4qOsqfrkt/D5pGz1U=;
	b=RKYGuKISzkXIw6ETFFnXpz01wAsM4jfYfhDQOWj71mO4XMx2ijBIGMJKnfkpncbkvZFB
	 FVGkrzsT8TNtkgYsZdsD1ZUdAAAFQf1vPhuMpm9zhrgp59P9Oy0JuNEvQo1f4YYIElR91
	 sHuUnfoP7id6mjdTlTLN9OdG1ijMOBOA4etk77nD0sqf8burRkwESjIOXLxnF7AIVm+Yv
	 zXa/prdFukAVOKFQ6wiJkzusywaduJZfOy4QMNNozyKvst3XIColvIFbtztb7drsBN6Ep
	 FOevLtumzSkawn+KrKJXGb0Qs+YaUvxsTYYhOryBNm/rnG5h2XPxckpWrQIrpwAdb3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=IuXqC27x;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F25606A336
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F25606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=IuXqC27x
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXq5Y6Yzlfl5n;
	Thu,  3 Dec 2026 02:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263289; x=1798855290; bh=jT43C
	r8/Lal1I8nQK+at67Y9Wo4qOsqfrkt/D5pGz1U=; b=IuXqC27xHpqn7tRqM9rI/
	2F7GUcbJVep1fps9UIUJUphYlTqyjfYggDBBTifEskqnsZkAmElHl7cMw8jY1SEG
	CGwAMy5ODQUAQhPqL+86FCWT5vp5OrUHZgf+oFz0LedbKdh68pyDd1gS4ZQY9fCZ
	/iSwtkM4Rky4k4M0M/A2hajjKtsJFdhfJgnj6lMkMkzprjpC2yJskeuWbj2+oAZr
	XJ0Jtt1tC9ywD1jxcMTQwONOrBx04OT3Zd29pbAbUeKKZyI6IXV34Off6y8jNUSY
	FEc9MqIAc2g7Qxvfy4HHaknc2TJur3+q6GdEIjpUei1UZ+LjFbhpctAZfpdffQn6
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3oOm3Gk4sCuv; Thu,  3 Dec 2026 02:01:29 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXn3xLpzlfl6R;
	Thu,  3 Dec 2026 02:01:29 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 50/52] block: partitions: Enable lock context analysis
Date: Wed,  2 Dec 2026 18:00:13 -0800
Message-ID: <daba0c5859c6e53e38dcb78644a03d6fc7fd080b.1796261587.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796261587.git.bvanassche@acm.org>
References: <cover.1796261587.git.bvanassche@acm.org>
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

Enable Clang's lock context analysis for the block/partitions directory
by setting CONTEXT_ANALYSIS :=3D y in block/partitions/Makefile. The
CONTEXT_ANALYSIS setting in block/Makefile does not apply to the
block/partitions subdirectory.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/partitions/Makefile | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/block/partitions/Makefile b/block/partitions/Makefile
index 25d424922c6e..ef09273ba6ac 100644
--- a/block/partitions/Makefile
+++ b/block/partitions/Makefile
@@ -3,6 +3,8 @@
 # Makefile for the linux kernel.
 #
=20
+CONTEXT_ANALYSIS :=3D y
+
 obj-$(CONFIG_BLOCK) +=3D core.o
 obj-$(CONFIG_ACORN_PARTITION) +=3D acorn.o
 obj-$(CONFIG_AMIGA_PARTITION) +=3D amiga.o
