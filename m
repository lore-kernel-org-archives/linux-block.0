Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405134;
	b=SV3RpXc3+a5rOfJ10DLlPNYPbkwAfJiPGPGB51QprEwsfeSNxZHmxN1QThvp4cbTsjOw
	 Aqc4+H7qtV/ZPXlxoz3v2ZU8FcRelJgEaRzbTAJlLGv5iA4gmCXLAFlTfYBhX5CRFJqua
	 Gt8bjKyuXOxlmnaK0ZjFV06TJqVR5jDOgaDODz54qB4A0Li2UUKZyMWGYDKmJA4Gf8gDe
	 TwHUWn7i4bG9yOribQyjXREnGjILNCUUwIGIGOOQzr1QW+dkGJ6NnbJ+8pFo0bYt9AkJ6
	 ejTfghEOumellAy3xmMD/m3FNHdSCKbbUG0EmR4GbFusL8eeIQPyohPb4a3x57u+Umw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wAqKY1jD2uAVMFjA/rHwDs5dWkK2SV6NfI0GBC26upk=;
	b=D1ZTS6ivWXp1GsFb5qskn8S8QykKvqhlXUViZYZKV4zvH0jk/yL+HNgm9mfJAoAE+JA+
	 takP429mUikao+7YrgojN0RzKiskWH9VGtKQhzkqP8QNfkLy/v822DRJfllcV1pZ/cBt9
	 wAnc9Y8bF16mwu3I5eWKVFucWTNMNdL1SmX1qF926meuf8pNeAkDtqAX/mrhLifKPC7bB
	 GL2tpxEM99VjooYoLZCRgfsZUC48Z7iAyO5mT3sjFSZFdBqEZCRVH9yzrHhH9zjpfgEKt
	 XBWPz5vEMtUfi3NKkewOFyR0Wxbr4lLUZjDYbQX292gAOXWARoL7Lm7vACKaupnbcHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=k+NZ6Squ;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A21606A31F
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 20:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=k+NZ6Squ
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jyBdy5Spkzlfl5k;
	Sun, 27 Dec 2026 20:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1798405124; x=1800997125; bh=wAqKY1jD2uAVMFjA/rHwDs5dWkK2SV6NfI0
	GBC26upk=; b=k+NZ6SquFy5oIuLq8baeDiHaD7X9eOCF+6jVy5oyivN8j5GtWSg
	LMqZw9rZzadJv6z8nXgItoE3UfN9heEUjS0ggN1r+xKS0FprMRxFeg2xhq53U6dm
	2ffWMn1ZMy+24P9qkYJhIi6Qy3zYbuYrnrwn36Rj8irvQDYJXf4xb3fwUKN25P3b
	0CFS8PLa72ngs6I5pvwHKofvMXyZ3jitqP6vNh4jnNzcCl+kS49XN4YcevwWwwE0
	4pCLtkTdsYSO0U3MdtipTgmuwtF9DdapVlJGvkCc5XeXstQ4jDjJBrqEBFC978Uu
	qnP8BwrWFro6P5r2cHv1hHiRpGbbEWeW3vg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id IYit7s0nDN9Z; Sun, 27 Dec 2026 20:58:44 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jyBdw1WgXzlfvpH;
	Sun, 27 Dec 2026 20:58:44 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@bacik.io>,
	Yu Kuai <yukuai3@huawei.com>
Subject: [PATCH] blk-cgroup: Unlock bdev->bd_queue->rq_qos_mutex before put
Date: Sun, 27 Dec 2026 12:58:32 -0800
Message-ID: <3ec64dfd2c5d9c705e6d35459400c39c19fdcd1c.1798405031.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Unlock bdev->bd_queue->rq_qos_mutex before calling
blkdev_put_no_open(bdev) on the !disk_live() error path in
blkg_conf_open_bdev().

Because bdev is a whole-disk device (!bdev_is_partition(bdev)),
blkdev_put_no_open() can drop the last device reference on a dead disk
and trigger disk_release() -> blk_put_queue(disk->queue), freeing the
request_queue before mutex_unlock() runs. Unlock the mutex first to avoid
this use-after-free.

Fixes: a13bd91be223 ("block/rq_qos: protect rq_qos apis with a new lock")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-cgroup.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/blk-cgroup.c b/block/blk-cgroup.c
index 7c84c42a0fd4..891c122c3b5b 100644
--- a/block/blk-cgroup.c
+++ b/block/blk-cgroup.c
@@ -828,8 +828,8 @@ int blkg_conf_open_bdev(struct blkg_conf_ctx *ctx)
=20
 	mutex_lock(&bdev->bd_queue->rq_qos_mutex);
 	if (!disk_live(bdev->bd_disk)) {
-		blkdev_put_no_open(bdev);
 		mutex_unlock(&bdev->bd_queue->rq_qos_mutex);
+		blkdev_put_no_open(bdev);
 		return -ENODEV;
 	}
=20
