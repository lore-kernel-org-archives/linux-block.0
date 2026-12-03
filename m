Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263261;
	b=QNysDRzqZ2tu2rymsQ6dUIkWDTIUYioTa20MUsos7MTFArhboHhfM56QaoJsro3GU9sU
	 KbN/pRlXTngmEE/YWIuslbwW1pTnHP0h8OkOmzf31aNxxCR4iOR+9HyHw8wQK6iBmtwPe
	 f3aSvCjCcfNtV8iF4JT5vQa4MYtaCPBmNVJR7GBwiPbKGyIRRkrt8u386MMV4KrRN8p5Y
	 X9sa1/xlHEUSOKXdX5Uxicp+QztIL/hq6K/SJf4/RogdoRP2ILSw5IP/1jV6rFx3fDw5B
	 AxB+Wbn7Ynri1ndw1ua+R00165b8aOjeDcoTNXsfjkUFsLoIfdd0k5RU6JjKCNgXLHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Ervh5Q9G7CHuxeV7gFFbcQ68gBs5SBY/XnkOT+jbq2Y=;
	b=hIAqc2cQ2NObRLvLL1/omHfEAj9QmeWw1YXpQuxwY2nmg+5FagJVhU6AFAKexW0khTy4
	 N34C+9mo7Sm2NETHbm0guE/RjncAs57HT/6JobjwDDQmaJT8J/+RRRQLe9Rg8bHU7gH2S
	 Pf1igOOAIbP8Ian91mFW9NbEWOS1H2Ei6R56PsTs69XyRO7ZAda9D5SZCoAJW8CzuyOwn
	 jK/yH7m8JxQ3WJvx/pG/IV6sINyAThFjPy41P3997vZcGal+RLGi4CvWNlfDaSt8zG1uz
	 wNbs0A12zawsjxYZriXGO/72H1o7rcJfFZuEfqjIywUbbGixaZbtW4u56rpISGQKOvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=s10m2EG7;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFDC606A32C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFDC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=s10m2EG7
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXD675bzlfwH7;
	Thu,  3 Dec 2026 02:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263258; x=1798855259; bh=Ervh5
	Q9G7CHuxeV7gFFbcQ68gBs5SBY/XnkOT+jbq2Y=; b=s10m2EG7z+6fO3RAIG39S
	0BLoXbgh3MaSwKO1mnC4Q9S4AonNPecAfjY6i7gd+8DrpRyuMX20p4p1/TIcgKEy
	w+X+50rhDVgRzPdA5GpRuLK1x4dhcAXwiKbJC9u3Nu3j6L6ut40RXkPiHrWNzy0i
	6OMrYRY0EAkn4lGLJpLBF4Q/cR+jMuJHAbIzgKcgAaSPqxPWi117k7rq7qO15VNH
	1hOdJuFe+lcnPBxBANMy7Vd9GdIuucCZnUmSeGXkthsYneDSlppO/l6wluhgHIjA
	a8Pb/nAkWZhUQZG/wyG7qL0u/mIy5xLv1OBmdifjbqQuuz7wEnw8qKm2YH1MtctH
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 53ZYR3UKhe_A; Thu,  3 Dec 2026 02:00:58 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyX90cZPzlfvpx;
	Thu,  3 Dec 2026 02:00:57 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Yu Kuai <yukuai@fygo.io>
Subject: [PATCH 09/52] block, bfq: Fold _bfq_exit_icq() into bfq_exit_icq()
Date: Wed,  2 Dec 2026 17:59:32 -0800
Message-ID: <beb6f3cc20c6affedd8e806c978a019049dc5998.1796261587.git.bvanassche@acm.org>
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

_bfq_exit_icq() was originally split out from bfq_exit_icq() to
silence a sparse warning caused by conditionally acquiring bfqd->lock.
Now that bfq_exit_icq() unconditionally acquires bfqd->lock and is the
sole caller of _bfq_exit_icq(), fold _bfq_exit_icq() back into
bfq_exit_icq() and drop the redundant num_actuators helper parameter.

No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bfq-iosched.c | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
index d9db66b0b650..20a473c43fba 100644
--- a/block/bfq-iosched.c
+++ b/block/bfq-iosched.c
@@ -5461,31 +5461,25 @@ static void bfq_exit_icq_bfqq(struct bfq_io_cq *b=
ic, bool is_sync,
 	}
 }
=20
-static void _bfq_exit_icq(struct bfq_io_cq *bic, unsigned int num_actuat=
ors)
-{
-	struct bfq_iocq_bfqq_data *bfqq_data =3D bic->bfqq_data;
-	unsigned int act_idx;
-
-	for (act_idx =3D 0; act_idx < num_actuators; act_idx++) {
-		if (bfqq_data[act_idx].stable_merge_bfqq)
-			bfq_put_stable_ref(bfqq_data[act_idx].stable_merge_bfqq);
-
-		bfq_exit_icq_bfqq(bic, true, act_idx);
-		bfq_exit_icq_bfqq(bic, false, act_idx);
-	}
-}
-
 static void bfq_exit_icq(struct io_cq *icq)
 {
 	struct bfq_io_cq *bic =3D icq_to_bic(icq);
 	struct bfq_data *bfqd =3D bic_to_bfqd(bic);
+	struct bfq_iocq_bfqq_data *bfqq_data =3D bic->bfqq_data;
 	unsigned long flags;
+	unsigned int act_idx;
=20
 	if (WARN_ON_ONCE(!bfqd))
 		return;
=20
 	spin_lock_irqsave(&bfqd->lock, flags);
-	_bfq_exit_icq(bic, bfqd->num_actuators);
+	for (act_idx =3D 0; act_idx < bfqd->num_actuators; act_idx++) {
+		if (bfqq_data[act_idx].stable_merge_bfqq)
+			bfq_put_stable_ref(bfqq_data[act_idx].stable_merge_bfqq);
+
+		bfq_exit_icq_bfqq(bic, true, act_idx);
+		bfq_exit_icq_bfqq(bic, false, act_idx);
+	}
 	spin_unlock_irqrestore(&bfqd->lock, flags);
 }
=20
