Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721750;
	b=tiGiv14m4Nc2ksGmEcRqf2/ZFyC86W1P8R2XT0UgKRc3i2GZ+L7D8DbP7/ECjMiWVGkV
	 eBXqgtis9AlpXAoQjl9t7KEQcyACghXaiAKuI8d//IVAZCqbQKNB4UIx7DhlzbPeeqLwO
	 5Z9fvvoHmXSmCpweX5YzvozxToh2Rzv6Zj79h8twXVQzdDsNTS9VPh86aCzd7XLXzLxZc
	 53uk5iaNwflM9Hik15wXRFEFC+x7EgVgGAbwhRnsgjXj/WkTRDmfH3hvq36JR/RoElhqG
	 C9PX0Es09/+LoVBcxQzEVUSfqltdRM2jdQmz+8G7KEmtu14lDvT81FZonHvdaVL2PAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721750;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5MSF4wMeZkfXOmGScMumtlmye720Fb4CryRjioiyZbM=;
	b=LviYGT/MEibypyw4yJcWt8S6FD+eJkGGW7PxhJ1QBtWDU2crF6SjhOAKiOHC4cGQ/JWb
	 hl+xmiajjtKhZ0Jhw9jjf/o5xbYhdpoY1T+yHr233xTapqCUg7NiqJ6rGWuk6dh6NuLAY
	 3JRBYFJMwMhC3kj7XMCubEyONbkIu0Zvm4AIoVGBWY3pYowdFz66VyZuns+ClKsMld48C
	 6QDqz4Iil2+r/TsIIW5JYnDs5kthEEXKUmEbrRmGuTV70VAAIE9oKmwZ5+J2WYyYjjw88
	 MbDY42RFzB3jz/FPlUQK1YaQlCTQoZbixFqOb+bQyZndLoWSmlD8lLSWNasMrAO/mxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Pr+HlQqW;
	arc=none smtp.remote-ip=91.218.175.36
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE4B606A32D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 09:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Pr+HlQqW
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2sM1VjlXMkh53OdSi2MqjQND1G3wMiQZxRakzPJwuVk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721748; v=1; x=1797326548;
 b=Pr+HlQqWOHuz9JILM63FcEaWqnJgXz5RsfVzMSf5gFNfhUKcxr5Vf9O4JAGfTbKfUc4zr5j/
 sdNFfkZCWYQUfRAUFpQMKzuWjx09cCGMJ9PD9Ia0x7CIa+Udp8hMndnNHmwbs7kN2rzrUGHkzHk
 yBXjGWNorSSZ+8w+MNN4+l4A=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12a26268498157a7;
	Tue, 08 Dec 2026 09:22:28 +0000
X-Mizu-Trace-ID: 12a26268498157a7
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Bart Van Assche <bvanassche@acm.org>,
	axboe@kernel.dk
Cc: hch@lst.de,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	cuitao@kylinos.cn,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v12 2/2] loop: report only the first unsupported-fallocate failure of each mode
Date: Tue,  8 Dec 2026 17:22:02 +0800
Message-ID: <20261208092202.618500-3-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208092202.618500-1-cui.tao@linux.dev>
References: <20261126054223.176824-1-cui.tao@linux.dev>
 <20261208092202.618500-1-cui.tao@linux.dev>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Tao Cui <cuitao@kylinos.cn>

A fallocate failure that the backing file does not support is reported
by the block layer when the request completes.  The limits clear is
now deferred to a work item, so concurrent failures can all report
before the first clear commits, while loop/011 expects exactly one
console report.  Count the first failure of each mode as reported and
complete repeats of that mode quietly; the report state resets when
the backing file is detached.

Tested with PROVE_LOCKING enabled: loop/011 stays at exactly one
console report, and the concurrency sweep and the mkfs/unbind stress
run clean.

Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
 drivers/block/loop.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index 44eccc3df9fa..ad43096c1375 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -45,6 +45,11 @@ enum {
 	Lo_deleting,
 };
 
+enum {
+	CLEAR_LIMITS_REPORTED_ZERO_RANGE,
+	CLEAR_LIMITS_REPORTED_PUNCH_HOLE,
+};
+
 struct loop_device {
 	int		lo_number;
 	loff_t		lo_offset;
@@ -67,6 +72,7 @@ struct loop_device {
 	struct list_head        rootcg_cmd_list;
 	struct list_head        idle_worker_list;
 	struct rb_root          worker_tree;
+	unsigned long		clear_limits_reported;
 	struct timer_list       timer;
 	bool			sysfs_inited;
 
@@ -322,8 +328,15 @@ static int lo_fallocate(struct loop_device *lo, struct request *rq, loff_t pos,
 	 * We initially configure the limits in a hope that fallocate is
 	 * supported and clear them here if that turns out not to be true.
 	 */
-	if (unlikely(ret == -EOPNOTSUPP))
+	if (unlikely(ret == -EOPNOTSUPP)) {
+		unsigned int bit = (mode & FALLOC_FL_ZERO_RANGE) ?
+			CLEAR_LIMITS_REPORTED_ZERO_RANGE :
+			CLEAR_LIMITS_REPORTED_PUNCH_HOLE;
+
 		loop_clear_limits(lo, file, mode);
+		if (test_and_set_bit(bit, &lo->clear_limits_reported))
+			rq->rq_flags |= RQF_QUIET;
+	}
 
 	return ret;
 }
@@ -1088,6 +1101,7 @@ static void __loop_clr_fd(struct loop_device *lo)
 	filp = lo->lo_backing_file;
 	lo->lo_backing_file = NULL;
 	spin_unlock_irq(&lo->lo_lock);
+	lo->clear_limits_reported = 0;
 
 	lo->lo_device = NULL;
 	lo->lo_offset = 0;
-- 
2.43.0

