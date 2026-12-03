Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263267;
	b=DlXZTBNp1TI57B7/tX381x4dccYuQyd0dyjThogQq9wQjwYAikn54Y4Xdztv8MZtrgH2
	 iPf5ezHqsL1uaxxGlMSr1yT3fh/84eUfnB1gjiWkyBj47mCrUxe6qNh9qtIU4FsV2qYAM
	 h10NJ7kWdGCVblg6mfP513FjrcroKBNgdq8uLODrRQlS8In1mppgvRDx/RFs/F3IaUxMN
	 L8v+iYYwqORFO+bL3Duw8ChK0E+IyKh9XNvLY8XPfeLpj96ss1Kqfz8CPS9TLZgD5NrWl
	 1fW6J8Ql/FhSVRIoBrJaDGFdXEN4wqUY5SO5AfHwJLXbFXR/OVL4hEzS5OpM5j1lstg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=OQM28vCf4HflrQo7BDAH9tYwbtP9olJQOgK+d/5kvW8=;
	b=ehuUjdkERJUTkm8tWv7kiqop5MjsstRdSv2H4upixPL67KjMeeuhtUhN/y7yZHmIIUGA
	 Q2IaWwEEzOcfw4ZcboJk6Ko7g+DtICJ0jsljfDh54TXpDOeKUb6cLmfuyexo0FrrV7yAE
	 qAipG4ggGb5veu4qXYNvOJ26KJXPwfm5Tl/UoyFaphsdNbUZbKCIrfaf5vnWQ1fvH+DoW
	 tyVT4nzyCfHG4k4DWxsLGb4Q4kwtbbz1XCkeNWo987XFFGtsFzAWY0uqziebZwzCTaxHi
	 2+VxEtZRlQfQ/l8V3vsv2w/2EgYZVaSQCHEptRlYwHbnOQcr44Dqwn2lxgDKikzAzYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Z4K4k9sR;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FA6606A332
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FA6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Z4K4k9sR
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXL4ySbzlfvqC;
	Thu,  3 Dec 2026 02:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263264; x=1798855265; bh=OQM28
	vCf4HflrQo7BDAH9tYwbtP9olJQOgK+d/5kvW8=; b=Z4K4k9sRPvY2nXGjxZ8Gx
	wQhZmed4C+jU3+hEYhLMvItA+hxD4a4XVROYOnflOGMMh0ztA9wgtUwGLFL7GXB1
	cJ1wxfTlXdkyCCM0G4M21aKD3NL5+jpFfvwUgH8oAgiOt5J+ngEBBXAUki/lLtIk
	Y5I3gGGIrpz2bJAEeHQFgwcr22vfhD9alpKVdfxWrgyI/LyxhQQdulIiNFCUr+at
	D63++AoYvZOeXi4Kr3WMHHvvjqkbe9K3XglfZ4cuMamh297c7Jv/K4uiS3Bou8ph
	VBQcCENvuUCA4DxNBCCrqZVnadQThcufyZN+9Uf/Gf138YC4CVIFoqwZ7DRNYxyb
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id RnOk59Cq2Qkx; Thu,  3 Dec 2026 02:01:04 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXH4nv2zlfpMs;
	Thu,  3 Dec 2026 02:01:03 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 19/52] blk-iocost: Pass the ioc pointer to hweight_after_donation()
Date: Wed,  2 Dec 2026 17:59:42 -0800
Message-ID: <46e0ad4f2d62816d3b40ebf0758ee15aa6336d41.1796261587.git.bvanassche@acm.org>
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

Pass the ioc pointer explicitly to hweight_after_donation() instead of
deriving it from iocg->ioc. The only caller, ioc_timer_fn(), holds
ioc->lock. This change prepares for annotating hweight_after_donation()
with __must_hold(&ioc->lock). Clang's context analysis cannot determine
that iocg->ioc->lock and the ioc->lock held by ioc_timer_fn() refer to
the same spinlock.

No functional change is intended since ioc_timer_fn() only passes iocgs
from its ioc->active_iocgs list and since iocg->ioc equals ioc for these
iocgs.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-iocost.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/block/blk-iocost.c b/block/blk-iocost.c
index d4448f335c42..6d348df003a4 100644
--- a/block/blk-iocost.c
+++ b/block/blk-iocost.c
@@ -1823,10 +1823,10 @@ static void iocg_flush_stat(struct list_head *tar=
get_iocgs, struct ioc_now *now)
  * capacity. @hwm is the upper bound and used to signal no donation. Thi=
s
  * function also throws away @iocg's excess budget.
  */
-static u32 hweight_after_donation(struct ioc_gq *iocg, u32 old_hwi, u32 =
hwm,
-				  u32 usage, struct ioc_now *now)
+static u32 hweight_after_donation(struct ioc *ioc, struct ioc_gq *iocg,
+				  u32 old_hwi, u32 hwm, u32 usage,
+				  struct ioc_now *now)
 {
-	struct ioc *ioc =3D iocg->ioc;
 	u64 vtime =3D atomic64_read(&iocg->vtime);
 	s64 excess, delta, target, new_hwi;
=20
@@ -2424,8 +2424,8 @@ static void ioc_timer_fn(struct timer_list *timer)
 			 */
 			current_hweight(iocg, &hwa, &old_hwi);
 			hwm =3D current_hweight_max(iocg);
-			new_hwi =3D hweight_after_donation(iocg, old_hwi, hwm,
-							 usage, &now);
+			new_hwi =3D hweight_after_donation(ioc, iocg, old_hwi,
+							 hwm, usage, &now);
 			/*
 			 * Donation calculation assumes hweight_after_donation
 			 * to be positive, a condition that a donor w/ hwa < 2
