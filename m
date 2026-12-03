Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263275;
	b=H8ZR1hSjWWBwdOf+dFTMQDd/HTTWSJXpJ+/laMki4+O9EEA9MozBdkzqiFVObDZkv0Vb
	 goqNyUzT8tq6Hs55kYsPOcXCh2qJovm95N5YBubNA22J8VMGblgKhn8Qm+Sq937iiJzih
	 whrooStUnqhGHj5ouQjn4ESbqgqDAo+XuEQYaODMD8hLjnObvIcoOXoHRchCfmQUkAdZ8
	 77vuARWvDyG35lzkJ5fzWJnOnPfg9zk+ZKE7ia7LqsOQBM8N7GzPgW7HW9OmwT4FxffLb
	 EFuOFWwHCLOmHujj3t+TO87yBso+M/W0JSxWnaKqPzxjTabd8uhpWzzN4K8tNz0pjAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kr7223erzIpvlIt41KBaxwuG7vkUzP3m/fUp7+jyE1k=;
	b=WUEEU6ZLqW1mkChXo2PuW8XMX87UhylKAWbs03tP/4IjIGpRvDy+9hadpUUFSF45AOjm
	 dQ8oaqdOT3CdAh7qZA6UhD3dufs7wI+fY2Pe3AeGs9j8XprvDZin/CieOjMGz0vFsL4op
	 FHoFf5rIWn+7iV7kvNIO3WlSDQenouwoXNcIHRHVnpeYMeg8+54yWNrNK2Lbnz+4Hm02K
	 buHfhAfnE02aYXYA68pUIl2taBlA1sQq2mzFiVpBel9GSZYSfaCEvuJXFDHD3rzeVb30Y
	 HT7Wd6UYoqAY5GUt74FzeJxXK+xSODlSYUU0sRzoO1ZaS9wks99W4EebxCyXlriewQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=VvIKtElq;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D230606A333
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D230606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=VvIKtElq
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXV4V7Gzlfl8j;
	Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263272; x=1798855273; bh=kr722
	3erzIpvlIt41KBaxwuG7vkUzP3m/fUp7+jyE1k=; b=VvIKtElq3LWkbCQ+xEUvR
	zC57l2FwaW5jDSlYWijFkLwi+hTfcrAFkq+TkHda6BXexSr6m/Z77Q4FtGPjKCeA
	rXSa3mFeT8AzxTHiN/HOBIhR/L68hZOQwqvT+jJXdGLvsKRg5zAgFcumELD6hhRj
	3OwAHEKqCfSOhjzI6o9rvgcsmWVvejfRRL+k6rxKL1o/2xQU4GiszuNwOj87KJ/r
	lFMCaJ8GlyaAw9clwp/jT8QQpooOtXAhkfpR0YNCHy+UWJwtGmDrHE3bAEUMPz4r
	g41eQrAl0zn18xOJ75y9u+y+vPum6zLKQ0YXAvMwt96/Bdswaq2/Vy1ubaoK/3zE
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id YxYLyXX_0101; Thu,  3 Dec 2026 02:01:12 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXS3yV1zlfl7m;
	Thu,  3 Dec 2026 02:01:12 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 33/52] block: Annotate the block_device_operations open and release callbacks
Date: Wed,  2 Dec 2026 17:59:56 -0800
Message-ID: <e5cf7ffe15b06988b7888a30f156be1caca1c948.1796261587.git.bvanassche@acm.org>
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

The block layer calls the ->open() and ->release() callbacks of struct
block_device_operations with disk->open_mutex held, from
blkdev_get_whole() and blkdev_put_whole() respectively. Document this
requirement by annotating both callback declarations with
__must_hold(&disk->open_mutex). This requirement is also documented in
Documentation/filesystems/locking.rst.

Clang's context analysis verifies this annotation at the two call sites
in block/bdev.c. The ->open() and ->release() implementations are not
checked against it since Clang does not propagate function pointer
annotations to the functions that are assigned to these pointers.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 include/linux/blkdev.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 63c6e43ecdda..558918349888 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1639,8 +1639,10 @@ struct block_device_operations {
 	void (*submit_bio)(struct bio *bio);
 	int (*poll_bio)(struct bio *bio, struct io_comp_batch *iob,
 			unsigned int flags);
-	int (*open)(struct gendisk *disk, blk_mode_t mode);
-	void (*release)(struct gendisk *disk);
+	int (*open)(struct gendisk *disk, blk_mode_t mode)
+		__must_hold(&disk->open_mutex);
+	void (*release)(struct gendisk *disk)
+		__must_hold(&disk->open_mutex);
 	int (*ioctl)(struct block_device *bdev, blk_mode_t mode,
 			unsigned cmd, unsigned long arg);
 	int (*compat_ioctl)(struct block_device *bdev, blk_mode_t mode,
