Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500019;
	b=DwAF+KabcRnUdN35JnDQyMW77vPE3ViY7g93iXD+OYE6iSv4AWgePr9fCtk+Uyc4K0fZ
	 FAbXXZbCn42wvdnCXlnjxIsTqHSCiKVFkyPxbiGugw4r6lPIXvW07LORu32ponW2atvou
	 RCoXsDfO+fleCkx0bdFSg38Dl4XRDhRLPm10BC30meJ3GjQ5qCuCkvJgz6xa0/NP1q0eF
	 jecKjyPWoX6ShKmfVphBrRisxTpip1xnjNFQSyTgMCanLkaiP6BmLhaAk5+3mvVlFjR4P
	 UWQLjR4VqolgXTz1Rr3lxQklxVTDOM/BU7iyG9QRD5aOMzGIi58tQWl+UmlLzFyz2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=BsN+6A+REnw2o932uLZ/oymLaEjkFSs3K+72wwosTn4=;
	b=dLwrP3zFRYumK/RmQDrmNqGFW7pvW7NP8FQXblxE9eci3NjBvt2w4JzbxHMwD5GaMTJx
	 VCR03xkbm4iJ+CwcfgyHsO14FInlpvkLiJoqZ8N4Hl+URkQHYZWrEdQRJ9Z5En5dMg1nB
	 meM0yM6Ov4W3lc7cGwCPf+faJA5ZOH/e2zJweeFsFJ8X/D5tfjHxQC+xz1DS2onIIX1Q+
	 nFxd9JUOSSgLdupwp0kZn/o4FUqTI9FfvcRT+xa0bxmxB0U9SElufO+tdhIoUJV+nt2HT
	 yw+BPIBZv26q6X0qkznfIHmYUEK5t3WxmxoXyt5hlL7kgAtCTstDySVtleQ2tubh3fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fey927pU;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718D1606A699
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 23:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718D1606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fey927pU
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jyskp5x1nz1XM30r;
	Mon, 28 Dec 2026 23:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1798500014; x=1801092015; bh=BsN+6
	A+REnw2o932uLZ/oymLaEjkFSs3K+72wwosTn4=; b=fey927pUrzxZwChbD2Kbv
	NqoqGZ6rQ4R1Nu0sChnXDUnmkNubho55MECdayjCp19p88gtSqusWMh8kkFOChgk
	RURlImWc+Uv3+HZYBty3Wyqm86ZPFs5QFZt0Mb+nbrydkSe2nbL69oU/2FblxHGS
	NiUHRa4vZ6xAAsK+yP8CHker3atHqNUVunOovT87OI60OwlGba/DZgGKTuYR+Mah
	6ZzICnEU5rxJEdZTqvuURe6BMfXR6m7gej+pmaf2h/9OTMdIA9mbFY8E1ftPUjin
	PxBoCA2VRMEoa4fQhyVRRQvie6TU0J57pE/0M5dov5u4xQrGAO/AgUepTGBMRdjt
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id gdHeP2F1d0D3; Mon, 28 Dec 2026 23:20:14 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyskg1Ppwz1XM6J7;
	Mon, 28 Dec 2026 23:20:11 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	nbd@other.debian.org,
	Josef Bacik <josef@bacik.io>,
	Eric Dumazet <edumazet@kernel.org>,
	Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Wahid Khan <wahidzk0091@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 4/9] nbd: Requeue requests directly in nbd_send_cmd()
Date: Mon, 28 Dec 2026 15:19:53 -0800
Message-ID: <e961d5b3e57e1dfb865e80d464acd6657895205d.1798499051.git.bvanassche@acm.org>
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

Call nbd_requeue_cmd(cmd) and return BLK_STS_OK when sock_xmit() is
interrupted before any bytes have been sent in nbd_send_cmd(), instead of
setting NBD_CMD_REQUEUED and returning BLK_STS_RESOURCE.

nbd_handle_cmd() already calls blk_mq_start_request(req) before invoking
nbd_send_cmd(). Calling nbd_requeue_cmd(cmd) transitions the started
request back to MQ_RQ_IDLE via blk_mq_requeue_request() and ensures
nbd_send_cmd() only returns BLK_STS_OK or BLK_STS_IOERR, which simplifies
deferring request transmission to a workqueue.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/nbd.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index e07de0c7801a..c2037f8cefc4 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -652,8 +652,7 @@ static void nbd_sched_pending_work(struct nbd_device =
*nbd,
 }
=20
 /*
- * Returns BLK_STS_RESOURCE if the caller should retry after a delay.
- * Returns BLK_STS_IOERR if sending failed.
+ * Returns BLK_STS_IOERR if sending failed and cannot be retried.
  */
 static blk_status_t nbd_send_cmd(struct nbd_device *nbd, struct nbd_cmd =
*cmd,
 				 int index)
@@ -730,7 +729,8 @@ static blk_status_t nbd_send_cmd(struct nbd_device *n=
bd, struct nbd_cmd *cmd,
 	trace_nbd_header_sent(req, handle);
 	if (result < 0) {
 		if (was_interrupted(result)) {
-			/* If we haven't sent anything we can just return BUSY,
+			/*
+			 * If we haven't sent anything we can just requeue,
 			 * however if we have sent something we need to make
 			 * sure we only allow this req to be sent until we are
 			 * completely done.
@@ -739,8 +739,8 @@ static blk_status_t nbd_send_cmd(struct nbd_device *n=
bd, struct nbd_cmd *cmd,
 				nbd_sched_pending_work(nbd, nsock, cmd, sent);
 				return BLK_STS_OK;
 			}
-			set_bit(NBD_CMD_REQUEUED, &cmd->flags);
-			return BLK_STS_RESOURCE;
+			nbd_requeue_cmd(cmd);
+			return BLK_STS_OK;
 		}
 		dev_err_ratelimited(disk_to_dev(nbd->disk),
 			"Send control failed (result %d)\n", result);
