Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422281;
	b=HGdgJ81eV6Ehsd6WSa5OBNgl+lR6UvaLFsAbtYLN1b+uOOeLdMPw/Bxu+CX5zqDTOdGB
	 gm0hEK2xoqrBmHOqhxf+4hSH5f4x8wycAbMpDSqT9FVKEacwQCHbZpzvKos8rG/jkxqUN
	 3bcz/QBbOPTyJZT0F0QT4DxBJ7hAQGp+31rhVMeG7yM1icjiUORBzUOiT10QDxK9ZyPMG
	 amYelEtFilX67nqlYIGQ+jNrL6xKSZb9R8EtHJ03dpl6jDZKwRLGAjsyID8e8aJ25Qj0O
	 ygiCCfoFo8vM52FudUkqV2zSnYTyPwujq31EE7vDcDfY9qf3Ch4DiS4FYCwrXR2CURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hYCSvx2MXHdrhvfZdjgMHSqt822edW59+jIrzZC8J54=;
	b=F4yL4K9LrQbYPSrTeHtyoZ9dswmAl/L7Qmyd+mAds7QY0bv4RULIekqZqwTByeFgXN7r
	 fV4JrGHmojyh6p/AvK5fszA/EJdv5jiRtSWvBjsVqiUJUGV5Tk/5l8EJcA2W4RxgOT9TC
	 7CSq3TWV6b3DZNURuc4hLSlxgQMJKrrKfLVBMngQxH0q4ic2m2SKUdzzYDT5+kGE8sh2D
	 BbQ8oJstABO9BFFYHH9rQclOlYW7vHrLfiEJTgHUaQuP6C/NKF128i1LahPwgYOfF8IJV
	 bCgoTHTueS2MFmkxjNcr9WsVBOV6ikM/OMd8SAPNxvzo2UaRVrJ9tscHOncrXbDx9DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="p4/pzvDt";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7780606A322
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 22:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7780606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=p4/pzvDt
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jh5LJ1Yyyzlfvq0;
	Fri,  4 Dec 2026 22:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796422278; x=1799014279; bh=hYCSv
	x2MXHdrhvfZdjgMHSqt822edW59+jIrzZC8J54=; b=p4/pzvDtaSOZizptavx9W
	1izTKVJDZSEjRDpY7FXMFqRtZFsXetw9Sl5PuBSvZv8w+sjPMCtEfiZev2M5zXXf
	jDtNisFszE4K+acprD/WiojeiRAhosj1F7EV83oySmT5aRaed3Fkn6fVX3Q3ByYI
	uxkEo/Vix1J3ahLpFzcLJ9jW+Qokw+hiYPY84Fy6ODtCroCIOxkhFKmaeesDvFjA
	kv9D8LnosdYpSNwRis06O0sjmbrd+etx9ocmviUS41tCljWooZ3EJWu5DnvvKtqZ
	KnsuC1GGg2FTwmmcV6uZj4czu1yy/lXbmxtwUpzF30/w4Ho0Zj+zUESgrq/rzo08
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id lrJeb1l1WD7A; Fri,  4 Dec 2026 22:11:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jh5LF29kVzlfvq4;
	Fri,  4 Dec 2026 22:11:17 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 2/4] block: Fix a sparse warning in str_to_blk_op()
Date: Fri,  4 Dec 2026 14:11:00 -0800
Message-ID: <09256a78fe73e2a7569d2a8c9d2e3c70ca9c8d47.1796422079.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <cover.1796422079.git.bvanassche@acm.org>
References: <cover.1796422079.git.bvanassche@acm.org>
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

Add the __force qualifier to the (enum req_op) cast in str_to_blk_op()
when returning the matching index into blk_op_name[].

Because the enumerators of enum req_op are defined with (__force blk_opf_=
t)
and blk_opf_t is a __bitwise type, sparse treats enum req_op as a
restricted bitwise type and warns when casting a plain int to enum req_op
without __force. Match the (__force blk_status_t) casts used in
errno_to_blk_status() and tag_to_blk_status().

This fixes the following sparse warning:

block/blk-core.c:144:33: warning: cast to restricted blk_opf_t

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/blk-core.c b/block/blk-core.c
index 6802f4d88ec8..7f74d76ce0c7 100644
--- a/block/blk-core.c
+++ b/block/blk-core.c
@@ -141,7 +141,7 @@ enum req_op str_to_blk_op(const char *op)
=20
 	for (i =3D 0; i < ARRAY_SIZE(blk_op_name); i++)
 		if (blk_op_name[i] && !strcmp(blk_op_name[i], op))
-			return (enum req_op)i;
+			return (__force enum req_op)i;
 	return REQ_OP_LAST;
 }
=20
