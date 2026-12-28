Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500019;
	b=Qmlb/qR+oYtFIC/Z7qSqNaVnVxVgRG/y63adHaEnuts4F/M/9Yh7K/4DvlHO8G3w7dbz
	 HZqVQo+4KpvnaiH4Sj1Wuez710G+jbONQ3brthepEiGXNRJY/TskhBRYAc5kFAzw9SfjV
	 30lAdLjmCdfjyBJfWkWgAWPgRbTh8rLyXpussHfCzZKUHg1LtXDCquPsiJsw+NFJ8fKtP
	 a4yHix1IjcbKRg8QEDqWjohGsNPWpKgqxROMmKBHXzjULLsu+FeflClsRr+hN2KCN0rjS
	 6cl1AcDQXZaYzueMMRSXw8fki/6yZQFEI0r6aEvjHEcCwvistXCNcmHSVXHfLYhGJdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jVSfUR8Wye/d3vNJI+JxgjPOk96mh/wmGZuCMMrTBzg=;
	b=KezlPWnlzrGC2Q6zTjyF3fYgIZnmTdfopj7MqYneaSAHaoBsJimA9/wvGCEWAA5EohcL
	 H5O9vDQHE6jhnBh5fESnrxT26dCajzn4ic5eQ1uPH5yWhUqf+H1yy3qrwnAKyMEkZmSAL
	 dVTqYxZ8n4rsh6AU0pdMbOzi9xaVkttXuq+B1XC/pgnvIiHqxRCvoMXm56+nyiEfsHOYq
	 fOaUtt/IFqiUeLagfDfwWnYzluUy9brljj8AV2ldcFzQI4HxQYXNBZhszBcC3NH/srIEz
	 2+TDtW4D+vl9Ym1tPJ1At0ogDbH2Tr0S986MJgWPeVgRdUwAxjJe4GBvKJqBIyIY8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CDw4WoKz;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2894606A697
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2894606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CDw4WoKz
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jyskp4rSvz1XM6JF;
	Mon, 28 Dec 2026 23:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1798500014; x=1801092015; bh=jVSfU
	R8Wye/d3vNJI+JxgjPOk96mh/wmGZuCMMrTBzg=; b=CDw4WoKzzG/KeBkYX+/gg
	jTtqK6mNPYTTIKMkSOE4slr8Ducv9xrjk3BfCGCzYZiRa2wiLNbeZ/R5MU+M2dUB
	uStqBavHyG7+zww6Op/ka68C0l8dSirsGDMSTmfnOHd/bYsLY+ZLrSY+PwAJbb2s
	6OQUelz0gUJeBhyXzMTTTqYnt+HnzE6Dv82ZT7JWDgKVlEkMOLeMPI6R4va+RU+a
	6nE2OeXyJqhSIW67+5YcfMSQtcv4b6HQguXWYQKdcXRrUeWewsG4Gbv/doRbA7VX
	PyKrdtavQxsatawf8E37Zhe6onzLeZDXW7bgdgZziKDciW1x490O28cw/wBB8AsH
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id eHT6f5t3sa5c; Mon, 28 Dec 2026 23:20:14 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskf66h4z1XM30r;
	Mon, 28 Dec 2026 23:20:10 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 3/9] nbd: Enable context analysis
Date: Mon, 28 Dec 2026 15:19:52 -0800
Message-ID: <31f5e964217537f24c645ec99e037ce75b1f0d1b.1798499051.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <cover.1798499051.git.bvanassche@acm.org>
References: <cover.1798499051.git.bvanassche@acm.org>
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

Annotate __nbd_ioctl(), nbd_start_device() and nbd_start_device_ioctl()
with __must_hold(&nbd->config_lock) and enable context analysis for the
nbd driver.

These functions must be called with nbd->config_lock held. Two of them
temporarily release that mutex, which the compiler can only verify if the
locking requirement is part of the function declaration. Enabling context
analysis makes Clang verify locking annotations in this driver at compile
time if CONFIG_WARN_CONTEXT_ANALYSIS=3Dy.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/Makefile | 2 ++
 drivers/block/nbd.c    | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/block/Makefile b/drivers/block/Makefile
index 2d8096eb8cdf..d040436dbe1a 100644
--- a/drivers/block/Makefile
+++ b/drivers/block/Makefile
@@ -6,6 +6,8 @@
 # Rewritten to use lists instead of if-statements.
 #=20
=20
+CONTEXT_ANALYSIS_nbd.o :=3D y
+
 # needed for trace events
 ccflags-y				+=3D -I$(src)
=20
diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index 41a1eb6ff19c..e07de0c7801a 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1520,6 +1520,7 @@ static void nbd_config_put(struct nbd_device *nbd)
 }
=20
 static int nbd_start_device(struct nbd_device *nbd)
+	__must_hold(&nbd->config_lock)
 {
 	struct nbd_config *config =3D nbd->config;
 	int num_connections =3D config->num_connections;
@@ -1593,6 +1594,7 @@ static int nbd_start_device(struct nbd_device *nbd)
 }
=20
 static int nbd_start_device_ioctl(struct nbd_device *nbd)
+	__must_hold(&nbd->config_lock)
 {
 	struct nbd_config *config =3D nbd->config;
 	int ret;
@@ -1654,9 +1656,9 @@ static void nbd_set_cmd_timeout(struct nbd_device *=
nbd, u64 timeout)
 		blk_queue_rq_timeout(nbd->disk->queue, 30 * HZ);
 }
=20
-/* Must be called with config_lock held */
 static int __nbd_ioctl(struct block_device *bdev, struct nbd_device *nbd=
,
 		       unsigned int cmd, unsigned long arg)
+	__must_hold(&nbd->config_lock)
 {
 	struct nbd_config *config =3D nbd->config;
 	loff_t bytesize;
