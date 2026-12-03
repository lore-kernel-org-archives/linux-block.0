Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263264;
	b=px+5cZ2z3fOtwGC7by2nGG7N7X3yXL/rlddly3ho2QP4pCzhhzE/U5HT/zF8mlvX0ZBi
	 FKDoPA+QLIyvcMJM7lbAnH5a9e0llNAXPS5flGdj+LHS1LMcQ157J6GP/XbTEFf1UERdT
	 o4ILNvTRWXj+LVVnkI6vxAjnKkrtqKF58L7auVolOoHaVveCPpe/+qe3hy7C/ekeW2QtM
	 GqxTrL2pyw/t4BjPF/wutn4m6ZCZk6+N1ACjNiDBFkYnJJ770id1jl5hovrI785YylbJ3
	 IUTdmw79d5i+2U7AOym/o8s0tlMDG1AqP9MR8HLu3rmSENgpT2X3Hv9jP8IkGmQCUDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=b0eW4aNSz5Fkwxa9HK48ImRFYxOuarNzN1thXYzG4qs=;
	b=tGDPSMR8OySJsAhiQzX4kvWli5lrcNRVnO/FiqnN3hjcHzaImg6+d82lNg4ItqJe12dK
	 6UThap0k7r9RlEd185z/cTgQPk5V1y/4jBvkzzxLWmpHLe6k1Qp93whkch8+M1mPVf3Nt
	 n1XjibPuBtdCgnRaoQ5oyfuTh3LKPOfDPcDT+Phhl8zSjGYpD7LoK/ohSV9iHtF/VQum8
	 A+5j1h5jgrz9jL93glNlIZBf8E6J8vKHoJRxg9mZTpZFn5CtDKSTOxT8qGvjH4HJpmsAi
	 WD/QSa9/S2gE8CZPI7zFLMRQmipQuazUbb+V1jstYNsK+Rv/HMWxKP0FTDvy0FQDmMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=uyDiJeVw;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B1E606A336
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B1E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=uyDiJeVw
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXH5wG9zlfl7N;
	Thu,  3 Dec 2026 02:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263261; x=1798855262; bh=b0eW4
	aNSz5Fkwxa9HK48ImRFYxOuarNzN1thXYzG4qs=; b=uyDiJeVwVsSdEqftShEqF
	Y+pvfrOuggW8k53Fb+YokPapEjqKbBAuYIc75xBrQAcYitHRCCevfQ0izO/8+O2T
	3yHjki2NstJw3cHx5l7+NsxqaZlM2rc+xJEawir7diMObYRjrqZEg1wZcDDn8zUZ
	aDJp6cA/lrPv8QwV5ks1cy9pDftO9KSnPqbl4+HQriDApxYD359fp91pEWSmTiEZ
	WbiJJfQzUoIqycTcKWoJLiEImUH2LkD4ph63jOIPX5mpCrFQc8gFmrJG6W7BWfzr
	WylquZ0P6dHiDDcP01lDpCpabuA3ORgWBjLziAAbO8fowT6/p6brvGtyH9cETQZR
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id FIBD4nCreowD; Thu,  3 Dec 2026 02:01:01 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXF2QYmzlfl8f;
	Thu,  3 Dec 2026 02:01:01 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 15/52] blk-crypto: Add lock context annotations
Date: Wed,  2 Dec 2026 17:59:38 -0800
Message-ID: <601ee2246d52e12035a0380e3d50ed1790a7d15e.1796261587.git.bvanassche@acm.org>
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

blk_crypto_find_keyslot() and blk_crypto_find_and_grab_keyslot() are
called either with profile->lock held for reading or with that lock
held for writing via blk_crypto_hw_enter(). Annotate both functions
with __must_hold_shared(&profile->lock).

blk_crypto_fallback_init() is only called with tfms_init_lock held.
Annotate it with __must_hold(&tfms_init_lock).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-crypto-fallback.c | 1 +
 block/blk-crypto-profile.c  | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
index 12e0b487e23a..e06f64b0e9fb 100644
--- a/block/blk-crypto-fallback.c
+++ b/block/blk-crypto-fallback.c
@@ -535,6 +535,7 @@ int blk_crypto_fallback_evict_key(const struct blk_cr=
ypto_key *key)
=20
 static bool blk_crypto_fallback_inited;
 static int blk_crypto_fallback_init(void)
+	__must_hold(&tfms_init_lock)
 {
 	int i;
 	int err;
diff --git a/block/blk-crypto-profile.c b/block/blk-crypto-profile.c
index 53126c091b0b..06e3e79a01c2 100644
--- a/block/blk-crypto-profile.c
+++ b/block/blk-crypto-profile.c
@@ -189,6 +189,7 @@ blk_crypto_remove_slot_from_lru_list(struct blk_crypt=
o_keyslot *slot)
 static struct blk_crypto_keyslot *
 blk_crypto_find_keyslot(struct blk_crypto_profile *profile,
 			const struct blk_crypto_key *key)
+	__must_hold_shared(&profile->lock)
 {
 	const struct hlist_head *head =3D
 		blk_crypto_hash_bucket_for_key(profile, key);
@@ -204,6 +205,7 @@ blk_crypto_find_keyslot(struct blk_crypto_profile *pr=
ofile,
 static struct blk_crypto_keyslot *
 blk_crypto_find_and_grab_keyslot(struct blk_crypto_profile *profile,
 				 const struct blk_crypto_key *key)
+	__must_hold_shared(&profile->lock)
 {
 	struct blk_crypto_keyslot *slot;
=20
