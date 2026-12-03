Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263268;
	b=a0QOMXZHU7lnUxAQtO/MTcmdYnMk2lNHzUOXbkUUPgqbu7eVtOR1qxShYgmaWwbBa/sT
	 SN2/dZjaEv5DqQqVXw01mGKRw6gHq1hTkO9eRGLY+QXGB0/QFXj24lJQUlKeBYEUJwvqE
	 //5Ek9XdtDTALF0pLqH5H2j83Zx+F66JBPa+q8sSYB0pXzyg4k6/v2uOnDZulFy+0ixOv
	 Ni59S4k5kDLqRB8FqA4EbRJOaqBVefMXPcsoZCtTlfTKoaj294xNBytxEam53a8BpGsII
	 Ea0sukZQfRD5TnsnGlimBmae+On6hAbfs2vaKRT97BbICTsJa/Mnr+d0hsHO0QO7NDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=7xWpCuGzre1e07iGb2N7mCr6AymDD9xgnBQLfyRKyJw=;
	b=bVNX+xuJYx/iWH13sJ1kar0JwxrpLUgbn+b1fUG0SK4EA3bzYF9Czs2S30wl45+VZ88S
	 GwjOBIz5INtRvyWTmKMnZw0Fc/LaV8h/vUh5TdDOUKhD18tH58QNkBJbwy5u7Iiezs7ul
	 3XAdZUJ6RN31B7G2H5t7Rwd8m7cgNE+vfjyK1JUUki+mowmM8i9cnJlDiLz8AfEsmqU6f
	 T+acPUSi+M+YhWIQ70kcha2C/LNr5JXhIFzdOazbDnKbzIOFsabwYBJhN5QI+9TlKtnGx
	 IM7Rcvth4xtgx5ymAlpM80XHxki2eOFldAgg9nnwYVWaPPJLdwKlbzrUfWmFFTujYxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=xe85UYTQ;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06EB606A32D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=xe85UYTQ
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXM46RMzlfl7S;
	Thu,  3 Dec 2026 02:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263265; x=1798855266; bh=7xWpC
	uGzre1e07iGb2N7mCr6AymDD9xgnBQLfyRKyJw=; b=xe85UYTQT9Gs8DMh111Dl
	ZMUvoJbVfib8p+iEUtTa2bOBPle2gyXiHAcpXJuSPMEZEul0Z9L4z+qwWMqaFon4
	XhlAhVrZDuSFxxkEFXp/wbH8BzruMAm/Uy3gspBjYPbppNtW7BgkNyigG/bclPaq
	LIExmQEPpJic0c/ozYGxjD+PhipxllrHbWVgYMObML0ekADCvixQeXPmitiv8cLq
	6x9UkAnaV9YVdfHRHV8h7QdooaSKab5X4jA3Ig3smTLla+mVS6HHo/bZedHcs9Kt
	n9saBvLIwo0CtQWMWyet7dsEsaf4mVjXtFY5swuxjZ/zpZ/NdYtRXF6ts/sWk/1N
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id TbJPy_36QWqE; Thu,  3 Dec 2026 02:01:05 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXJ6fGTzlfwHP;
	Thu,  3 Dec 2026 02:01:04 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 21/52] blk-iolatency: Add a __must_hold() annotation for lat_info->lock
Date: Wed,  2 Dec 2026 17:59:44 -0800
Message-ID: <2633c274985208ef5d9320e21762392092016354.1796261587.git.bvanassche@acm.org>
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

scale_cookie_change() modifies the scale cookie and hence must be
called with lat_info->lock held. All of its callers hold that lock.
Annotate scale_cookie_change() with __must_hold(&lat_info->lock).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-iolatency.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/block/blk-iolatency.c b/block/blk-iolatency.c
index a3bd153c67be..a6705314453c 100644
--- a/block/blk-iolatency.c
+++ b/block/blk-iolatency.c
@@ -329,6 +329,7 @@ static inline unsigned long scale_amount(unsigned lon=
g qd, bool up)
 static void scale_cookie_change(struct blk_iolatency *blkiolat,
 				struct child_latency_info *lat_info,
 				bool up)
+	__must_hold(&lat_info->lock)
 {
 	unsigned long qd =3D blkiolat->rqos.disk->queue->nr_requests;
 	unsigned long scale =3D scale_amount(qd, up);
