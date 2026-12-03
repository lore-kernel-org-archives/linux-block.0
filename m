Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263268;
	b=disA8trY6FKANdpwtIhBCPihhqqtvyybYlZ4jbuBRnQ6M/SnXGD61g7MwqKEamzqPvEO
	 rtMSHbrOvradIcUBaOSNjHNUJ9uht0VDrt9pRftBTo8xxj2e1gbFKw19UaQHRMGZOsyds
	 ncG5gqv+OyrRiNg3OD0z25e7ouMEASFvn99VhkCyTEir2l7mevoNdUPROw3GDdb9iscyi
	 T25wZ+YF14Ta0Ukv25owSpQtqE/x9+vl2nu23FQqC8GxeI6ZJek4w7WU2tD9xv+MZxNqN
	 HWmIXTRobsy6OTqK++FA8oeu2vgggw1TsbSEnkqv+5yArjYCEbTTNGpz15wyO3upB6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=+tRTzlTaH46qkgUBL2vasHvMyq+z+ST8DOSuA8WtnqE=;
	b=lnQB4lE/36OK2OdVQs3ZG2pnHxgHB1GXzA/AQJbFDe78DgXyDQQ0/v/ntbX+JJmsm0e/
	 wpJiXolpoPldClKYAFySlCFQHmwCwdxjdnc3tUg36YMcw1qFqoXSMyNtuor8+so/ixUKc
	 i+0Tr9Wa4H8WderP+kTUIrr+eTxQC9xOjGnEfZoG3di92gOVXWsJ1OXI45BedrwCBK1h2
	 fBBvey1ori6mmcseFslJQnGWPdMuH+Axs51ThN7wQ5u7ugtWb0F9h4CMcILjHESTqsoBp
	 F0xQPfwEFAlIvzVhI9pzcwE1Z5xdilf+036p7qQ9mIdedsCN16PRmc4v2O1R3xw2tzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=dBjzRE30;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A179606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A179606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=dBjzRE30
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXN178szlfl7V;
	Thu,  3 Dec 2026 02:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263265; x=1798855266; bh=+tRTz
	lTaH46qkgUBL2vasHvMyq+z+ST8DOSuA8WtnqE=; b=dBjzRE30vXQkBwybW6gWH
	ZY02jPH8R3U/8WM3+XiOs7mL6CklRhDw9ngB2Mggw0seDE46pgsOKAcGSpxLyPqm
	IpnT4py6OPMXfdnWUxt88ST4Si0zXiq1bBTCfcCTGK5gUwO2fBk7JuXbHxctobT5
	IfalbJFv4v6wAQ2bFHBZVGiBkNjwtVWc4CQ4HqjX1n5O/R4NFkzb6soW/EhoaW8X
	att39B1up8hvnJGnYhK/S5uLeKAgnwHW4KOc2HiyzpGAf27oIADVAbq+Gxv45uXq
	Xk0mbBLNNZmvYTmW2xLNm+wVehn9Awu7Q92XFujtZkM6K4bV0cCr8pev4pLnrkrJ
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id XMpzn0Hlj-ug; Thu,  3 Dec 2026 02:01:05 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXK40ydzlfvq4;
	Thu,  3 Dec 2026 02:01:05 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 22/52] blk-iolatency: Use WRITE_ONCE() in iolatency_clear_scaling()
Date: Wed,  2 Dec 2026 17:59:45 -0800
Message-ID: <dce056b8b8d1079c30d673178376930259781774.1796261587.git.bvanassche@acm.org>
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

check_scale_change() reads child_latency_info.scale_lat with
READ_ONCE() and without holding the child_latency_info lock.
iolatency_check_latencies() updates scale_lat with WRITE_ONCE() but
iolatency_clear_scaling() uses a plain store. Use WRITE_ONCE() in
iolatency_clear_scaling() too such that all scale_lat writes that may
race with the lockless read are marked.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-iolatency.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/blk-iolatency.c b/block/blk-iolatency.c
index a6705314453c..9d1b30e89e76 100644
--- a/block/blk-iolatency.c
+++ b/block/blk-iolatency.c
@@ -822,7 +822,7 @@ static void iolatency_clear_scaling(struct blkcg_gq *=
blkg)
 		atomic_set(&lat_info->scale_cookie, DEFAULT_SCALE_COOKIE);
 		lat_info->last_scale_event =3D 0;
 		lat_info->scale_grp =3D NULL;
-		lat_info->scale_lat =3D 0;
+		WRITE_ONCE(lat_info->scale_lat, 0);
 		spin_unlock(&lat_info->lock);
 	}
 }
