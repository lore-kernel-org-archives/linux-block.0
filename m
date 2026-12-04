Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422280;
	b=z13b5jSEkupWgr3bkomIp4of+jZrUfoCPaP36o6ak9XtTn8jzW11CpBMd2L9rr5un0l3
	 MRCY6y2SoURRRMgaOObA2GAPFqx8qVh+7Ff8b96lf+pw4h1XqpYQ31FWsb84jc5uDGAuG
	 VIaTtNRVBJJsgj11Q8ujQz+WSm1K2NlDZjuByxLtmS/ugFfAv/bb9Bfa10Z3zIRn1ubB4
	 Oh14DbRAAX3wviHJtpQO8zh8nq8egQ+WurhRHR/djD0FI0kAYVSFzBUh12iPbHXU/adBJ
	 LgmYZvyUYOgM2+x1wq585cEF0PIz/ue1310si/Gk2oluAC/jKPzMtuzaWL4qqnUqz9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=v/1Xz7iBKQiC4uttMG7D2b09kl6Zv03eGjSsf3RGjMk=;
	b=eKJ7C3SjqP86HOJOG5pDvFa7S+0SNO5PjqnAa9sK4NBd3gQA7RdohFdbW3CCFX1TE4Z4
	 duSjp3pHLI6u8Ls1Mvlie8g2xvEFCKVQSo4yXE+c0E/8UBWesgGtO0/bnDp0Ta1vUyXsQ
	 qxlSPTNgRs9aXI/e31Md54k7ZRaNZ0Tp89JRcDAPd5rlDBcC8a0ekb6Mp1WAVfWqBzD11
	 0ypPpP2+GDhSus+2/s7kS/tEbydC7yyg6wA+Tbi0qkJCjKhIsRQvZr9F1JoLslVYkHYys
	 D2RXs8FzfU/t8WBtGCDVeZp5vmAd9GxgJblGrXKO8CyVE577lflV2uPdqJs3ofQ3l5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vGXovr57;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AA1606A332
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 22:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AA1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=vGXovr57
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jh5LH24lBzlfvps;
	Fri,  4 Dec 2026 22:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796422277; x=1799014278; bh=v/1Xz
	7iBKQiC4uttMG7D2b09kl6Zv03eGjSsf3RGjMk=; b=vGXovr57e/WlmQ8laudI9
	1ZVKWj3JonHiYO0d3IY+fzNtqCbharWNd6qTUPz41qK5M6bJnVzPVI1TY2jL1Dbv
	8D9rtyb+vZYI4fbunlLpKytPiU9HWCyI3ktNy65tdsL3JpChun6QpS+NMv6bcpA8
	LRAmTA8+XkyZUvv5qJ/WETf8v6MBpZuGG5RJZqsvORKuH7RkmaXmnSXz8kxuuSxZ
	Pj9x/DqOeLcXsqbgfn+apvjN3QYS6AE3sSBW/beaBbO0lOnmnnRnOS39VoeOoDP3
	q0ZzVNMc5Icd+uDB7E4mLFchsdQE5rURa4BXiL7W1VmT0YcFmHuI3YMQX7f8MoIa
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id W5qYk1wZ_-Lb; Fri,  4 Dec 2026 22:11:17 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jh5LD5d8fzlfvq0;
	Fri,  4 Dec 2026 22:11:16 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 1/4] block: Fix sparse warnings in blk_op_str()
Date: Fri,  4 Dec 2026 14:10:59 -0800
Message-ID: <8285f63d6352fca8669900b083b2f643f0567462.1796422079.git.bvanassche@acm.org>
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

Convert the op argument of blk_op_str() to a local unsigned int variable
using (__force unsigned int) before comparing it against
ARRAY_SIZE(blk_op_name) and indexing blk_op_name[].

Because the enumerators of enum req_op are defined with (__force blk_opf_=
t)
and blk_opf_t is a __bitwise type, sparse treats enum req_op as a
restricted bitwise type. Hence, an enum req_op value must neither be
compared directly against ARRAY_SIZE(blk_op_name) nor be used directly as
an array subscript.

Sparse does not yet report this because blk_op_str() is an inline functio=
n
that is exported but that is not called from block/blk-core.c, and becaus=
e
sparse skips the body of inline functions that have no caller. A sparse
change is pending that makes sparse check the body of exported inline
functions that have no caller in their translation unit. With that change
applied, sparse reports the following warnings:

block/blk-core.c:130:13: warning: restricted blk_opf_t degrades to intege=
r
block/blk-core.c:130:57: warning: restricted blk_opf_t degrades to intege=
r
block/blk-core.c:131:38: warning: restricted blk_opf_t degrades to intege=
r

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/block/blk-core.c b/block/blk-core.c
index 2ee079c1ce15..6802f4d88ec8 100644
--- a/block/blk-core.c
+++ b/block/blk-core.c
@@ -126,9 +126,10 @@ static const char *const blk_op_name[] =3D {
 inline const char *blk_op_str(enum req_op op)
 {
 	const char *op_str =3D "UNKNOWN";
+	unsigned int uint_op =3D (__force unsigned int)op;
=20
-	if (op < ARRAY_SIZE(blk_op_name) && blk_op_name[op])
-		op_str =3D blk_op_name[op];
+	if (uint_op < ARRAY_SIZE(blk_op_name) && blk_op_name[uint_op])
+		op_str =3D blk_op_name[uint_op];
=20
 	return op_str;
 }
