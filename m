Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263278;
	b=U+9PDICQUPVMFe24lSBV9RoQJzOn+FCV6c+DGWTK18NxZ8Kdr020v1hqgaupNkf6pggF
	 CQxlskGsEXICQIRkGnOStiPlIOox3FE+m2MzFg9dDdEaJF75o3d3YM2g2YSqS60UPoEoE
	 MfoKzKfQ67bGiku+dRmgZzgpzFZZ12FvphxaARjVfcctCBEWlMA1PC7aqmC2CS6xAJO5h
	 wfxcfzH7XDzdBFLtrX7HO0NS1qWGRHLStJKeJ5QMZTBM0dYV3NebcWmAPGSv6mvmQCMLI
	 cUYRx2vzvb9OUgmO6BV3/imHl7DuF2g37b08wTactNnNkEKyqKJBL/X7pIORiI0Sk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=GxQuKylbQwELWTLv9C6EVWc7gcyd83mrULyYjMRpF+8=;
	b=MenFetLeiinfFLFCVpphimOKJPC7i1zscUEruItLZuQSpJRyV9J0G+aFobX7+oW+VWk8
	 YXK5fzioX5FXjqCJso69dqEFVZ8XKGNR2JGii+k5o5NDBL9QbtF7HXzAesZVWelLptKLL
	 sed/5YT37EGaF/8QcvyEPKMN64LElGFbfTKS1JdO9kKd/EDP2J50r+yf6M0wGUoxQtwGf
	 cHtskapFkZJpTUzSwiXBnh7JOGORopypQ6socD64FIJC1nG8JEmFtiIMYqjdHkbFceQbV
	 qHv7qvCFjF2nUF5UqszrtzctqhH1F/6beUnhyLgHeS4NWuwb61BxEqFSeKRyjF16uqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=YkBKouwq;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06217606A33D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06217606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=YkBKouwq
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXY5jRWzlfl6P;
	Thu,  3 Dec 2026 02:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263276; x=1798855277; bh=GxQuK
	ylbQwELWTLv9C6EVWc7gcyd83mrULyYjMRpF+8=; b=YkBKouwqi0S0hwrwHUrT/
	wy8JInFAeuTEqmvHJ+J7MK0fqBP55ilmd+iSWqk2FWv4MJcOGqqGAspeJCC+aM03
	RezL+xRD7w4L0t81A5KbSnsIZuGSEy/wGo8neeVAtDx/70w/jjYh8I10sD2Gnnlr
	uKGpNjMLaEKk8eblsdeJZCF7Cjhkuas2T9sXGrsdNmMtDnuqJ4KxzS+TKgMqYoZ4
	FHeDFZLV4n3KcqIgYBCPvqwRcQe018CvwdEI4mEJZjzWUZckMkWI8QYvnttxE6DK
	x2Z7OC9VOKlXLXkV3E9q0D8WIeNlxq+652H7qRT7W7d8lglYj3aPQ9+/iAYiVM+r
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id n_1f4wdwgq2M; Thu,  3 Dec 2026 02:01:16 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXW6V5czlfl6G;
	Thu,  3 Dec 2026 02:01:15 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 39/52] block: Add a __must_hold() annotation for blk_holder_mutex
Date: Wed,  2 Dec 2026 18:00:02 -0800
Message-ID: <21e2eea539d45e7a2fb79253589a4796fb864b47.1796261587.git.bvanassche@acm.org>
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

bd_find_holder_disk() iterates over the disk->slave_bdevs list. That
list is protected by blk_holder_mutex and both callers of this function
hold blk_holder_mutex. Annotate bd_find_holder_disk() with
__must_hold(&blk_holder_mutex) such that Clang verifies this.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/holder.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/block/holder.c b/block/holder.c
index 267beb3dc7a7..75a2ca150bd0 100644
--- a/block/holder.c
+++ b/block/holder.c
@@ -12,6 +12,7 @@ static DEFINE_MUTEX(blk_holder_mutex);
=20
 static struct bd_holder_disk *bd_find_holder_disk(struct block_device *b=
dev,
 						  struct gendisk *disk)
+	__must_hold(&blk_holder_mutex)
 {
 	struct bd_holder_disk *holder;
=20
