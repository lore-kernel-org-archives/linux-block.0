Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263264;
	b=SPZ3I8ahiGiRlITmQqgFbR1ZW7ApercxNGL0j+AmZkIFFYtYi3vCue6twY4oNq4SwmO3
	 djcsEVPaafFqBY7wht/vWSX35wkQXhts+XHEtWGylep4aGkadtcuqzP2WA6CvqCu1iL8i
	 fBV/LgbE58RSA3lfrD/vKhTpFsLWaRMw/zlKzM8/fvofCV9O63gN1ykb+UeXk/JPMXC5Z
	 SmYG9ghh1kKNH00q1UlG8hiie9EF8lfaKYjnBqCVKpMupmoQnJa/Yccre+CqfL49/PVNg
	 KzR2HSgaem2wL46u1iZEaT/CY+3anhWDI7qAFtXWtarhp8RHwZxCC2hAzECrDvy7q9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=yg4rdQqwQbyGx7pKrQNo3Oe6TJFN4qz0GAayNtBqkyc=;
	b=h2ko1+QT3YCojCC/xK+i3puFu+zhm/gf4pb7dlr/eYfvfAHNv2DxjrCLyYhtUrRx//q2
	 4zBTcrFbFcr713P4GEwv3EU1oVARevvUSRdwZCwue9CAaWlwriE64rOmvslKMBS++lojA
	 4P2AIt/Lc5VHeJuF6RhR3DybTYqjRrGQ7kGxhMxAVPyCA8rMfaUOg48B3ZR5EuAgxIBwz
	 nz3Hyq9Mh153OM9Jt6CEc/9VrmYR/pgyU+ElrhDPjOxPBK5z134XbPD4Oqi2QAeiAMrer
	 UOdERGEThudXuqphwsE3V4RUnIXF0soCT1wL8K2XE+jG0ypnU4lE9Yv8bp0rfEq2mUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=q7i5yCe9;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAAA606A334
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAAA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=q7i5yCe9
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXH2ypPzlfl8b;
	Thu,  3 Dec 2026 02:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263260; x=1798855261; bh=yg4rd
	QqwQbyGx7pKrQNo3Oe6TJFN4qz0GAayNtBqkyc=; b=q7i5yCe93tAn43hT139DI
	SMGAxbtsl0l2fnUb62P8SpwjIO0mpRp2qW7NsKm3LZF/MW8r8WQl/NbzKikEceXS
	hx+fws5dU4xi8iv4QY1rDi1NUgl8t5YcRcAbdhmB1HdqThODsEBJyj82geZlCGr+
	bKvphjbjqKCtJbRDV8+Vfxyx3PXjycPGjXbpDpkagGupkV1VuNn0/iCvZtwOXrag
	/h8qKjrVn9I61ZjEYQ0xr5cGdjF7HSi8wJhMGbRwV80NrczWte8V/5qNmpHmkKc7
	DUlY5hLtDB4xFl6W06Tq4IULzciiFeFBNSHQwIBAOkksfF4qI84/H6g2IITdSxIm
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id u6DAUkojY5qk; Thu,  3 Dec 2026 02:01:00 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXD05PJzlfpMs;
	Thu,  3 Dec 2026 02:00:59 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 13/52] blk-cgroup: Add lock context annotations
Date: Wed,  2 Dec 2026 17:59:36 -0800
Message-ID: <a509d551f02d69a1626a60a76a82d63fc86b415b.1796261587.git.bvanassche@acm.org>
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

Annotate the following functions with __must_hold() such that Clang's
context analysis verifies that all callers hold the required lock:
- blkg_create() and blkg_lookup_create() require q->queue_lock.
- blkcg_iostat_update() requires blkg_stat_lock.
- blkcg_policy_teardown_pds() requires q->queue_lock.
- blkcg_free_all_cpd() requires blkcg_pol_mutex.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-cgroup.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 453c03d78caa..19e21e057a4b 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -393,6 +393,7 @@ static struct blkcg_gq *blkg_alloc(struct blkcg *blkc=
g, struct gendisk *disk,
 static struct blkcg_gq *blkg_create(struct blkcg *blkcg, struct gendisk =
*disk,
 				    struct request_queue *q,
 				    struct blkcg_gq *new_blkg)
+	__must_hold(&q->queue_lock)
 {
 	struct blkcg_gq *blkg;
 	int i, ret;
@@ -482,6 +483,7 @@ static struct blkcg_gq *blkg_create(struct blkcg *blk=
cg, struct gendisk *disk,
  */
 static struct blkcg_gq *blkg_lookup_create(struct blkcg *blkcg,
 		struct gendisk *disk, struct request_queue *q)
+	__must_hold(&q->queue_lock)
 {
 	struct blkcg_gq *blkg;
=20
@@ -1000,6 +1002,7 @@ static void blkg_iostat_sub(struct blkg_iostat *dst=
, struct blkg_iostat *src)
=20
 static void blkcg_iostat_update(struct blkcg_gq *blkg, struct blkg_iosta=
t *cur,
 				struct blkg_iostat *last)
+	__must_hold(&blkg_stat_lock)
 {
 	struct blkg_iostat delta;
 	unsigned long flags;
@@ -1570,6 +1573,7 @@ EXPORT_SYMBOL_GPL(io_cgrp_subsys);
  */
 static void blkcg_policy_teardown_pds(struct request_queue *q,
 				      const struct blkcg_policy *pol)
+	__must_hold(&q->queue_lock)
 {
 	struct blkcg_gq *blkg;
=20
@@ -1747,6 +1751,7 @@ void blkcg_deactivate_policy(struct gendisk *disk,
 EXPORT_SYMBOL_GPL(blkcg_deactivate_policy);
=20
 static void blkcg_free_all_cpd(struct blkcg_policy *pol)
+	__must_hold(&blkcg_pol_mutex)
 {
 	struct blkcg *blkcg;
=20
