Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263277;
	b=ctCJo4P0jFT65q3yX2CZ3Cqe/zAaKPnPlxPX3nicgEbTvwwDo2OZbFuGX9LF2RANDPw9
	 1REaPTsVmPL5VgQhM9eWrj+le62usapzV5WFnoBswwJ+NtJ3Y0RP9Op0+otkewwlsZiYB
	 8whaJXSquIPyWkX8D795xBgU8PQ1CK/22hKLHcTAYBTvN9f3eNCkwJjV6tlMqZC2xTMf2
	 WLIvyY4ErK5+lEkv6QC7XcpnPgKS+BUSsv1LMC3JmUVQxrkCHcp+HEHOyzSQbW3Mgq9bv
	 jYwKzaHCxLeL7TMrXdp2u+YkyqFmxM8Q1fbSkvbWxGEZrGDfbRhxj6X6eeXn1dZbC/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=G2nEDqWV4cIiue+acFwKF9Z/smuEjUv88LNt76zZH50=;
	b=KTbVWKq0JMgW8BB6f6aLLKfH7xYjGvNaQv+9zjRg4faY7+0EqQNNHyjMel2sOY2ol0el
	 XU5RCWdw7lkHLL1FVzKkrszFqDXaiaPjM9l1TcMLSeEzsGda5EH76sPqRlItgvG/1I1Pp
	 SCTUfNxuKSKH6jsKTo5VvZkCqyRywuJiXwJ2TkkoszVmA33WlVb1DSAzGtVcc+lEJhZLh
	 adwE6QwN3vHov3VHu+GjogOG0tpns/mRsYasClR3VNxCvlzGPHrANdbrGUJS6xncQja3o
	 a0cqmnd1NLwr0jnpAc+VMb0rbRGNLZ4Lj7aC9wD857QrxTuxVAN8dvWLX8p6dLkGndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Lcf9Dq0y;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E280606A33C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E280606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Lcf9Dq0y
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXX5fL1zlfl7w;
	Thu,  3 Dec 2026 02:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263274; x=1798855275; bh=G2nED
	qWV4cIiue+acFwKF9Z/smuEjUv88LNt76zZH50=; b=Lcf9Dq0ynUVf/cttFvbuI
	Bg28AVr9CPF3AvYwWiJRMoxHjrRaP+OjxzX2Zoa+EVgPTsNqwSBHuxW5f50q42Cv
	9hr9o+KD4CcDMy+6RQJrdayehcZ2rmbuSDhD5cJYLtZDtCPfCBpHSGfUTmuNqThs
	sIsdyetyhOxFBMgawD8hgRYUjv0rnpshLJw0rYW9uFinBs18f+UxXlyx9ad3SPsj
	XvmDXpqroBw0Hr42pbXlqBXl9VmNGkt+ja89uoTEki7iwjWpJO6SDBIQ1LhEolfM
	seXV9fckQqm5K5AfS6IHPIRWEWwdtsGwGSMViND6ox+brb3NNvfsxawF3p/2PPFt
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 0auTZy06P2Nm; Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXV5SKNzlfwHP;
	Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 37/52] block: Annotate the queue_limits_*() definitions in blk-settings.c
Date: Wed,  2 Dec 2026 18:00:00 -0800
Message-ID: <14d9667b564206c16374c32c4a2a9ead4d292ad6.1796261587.git.bvanassche@acm.org>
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

The declarations of queue_limits_commit_update() and
queue_limits_commit_update_frozen() in <linux/blkdev.h> have a
__releases(&q->limits_lock) annotation since these functions release
the lock acquired by queue_limits_start_update(), and the declaration
of queue_limits_set() has a __must_not_hold(&q->limits_lock)
annotation. Add the same annotations to the definitions of these
functions such that the declarations and the definitions are
consistent.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-settings.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/block/blk-settings.c b/block/blk-settings.c
index 1f5ee2453269..8c02fdae0f40 100644
--- a/block/blk-settings.c
+++ b/block/blk-settings.c
@@ -552,6 +552,7 @@ int blk_set_default_limits(struct queue_limits *lim)
  */
 int queue_limits_commit_update(struct request_queue *q,
 		struct queue_limits *lim)
+	__releases(&q->limits_lock)
 {
 	int error;
=20
@@ -591,6 +592,7 @@ EXPORT_SYMBOL_GPL(queue_limits_commit_update);
  */
 int queue_limits_commit_update_frozen(struct request_queue *q,
 		struct queue_limits *lim)
+	__releases(&q->limits_lock)
 {
 	unsigned int memflags;
 	int ret;
@@ -615,6 +617,7 @@ EXPORT_SYMBOL_GPL(queue_limits_commit_update_frozen);
  * Returns 0 if successful, else a negative error code.
  */
 int queue_limits_set(struct request_queue *q, struct queue_limits *lim)
+	__must_not_hold(&q->limits_lock)
 {
 	mutex_lock(&q->limits_lock);
 	return queue_limits_commit_update(q, lim);
