Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182926;
	b=qPnTGHR+LwVg/RdyH3CPcFGI3hgfY4SyVhoiz3oCIxVTwIrzzY3wyO/SgUnC+CJU6UYR
	 3HVCYa/nxStYcGPH0iKr9qHtUfu79uPUCatehpiPiDH/akBdPSLo3aZcbMIgnGVmYmUzt
	 FJ1yjmbC1HbkfUkUtHUdmDzk/QEiv7bkPQpXnV2VIOQj/D5+/PeXcNBxbNH1puVLWqZ/U
	 vTJsU05IdDRuPTZ2Dj58vltJq7rHAqABhth1nnuCCt4GnPXLoCWcm0HtNmnElO+kZpDm0
	 egU7zgo2BwANjYZ0OnCNxKyAcdlDkSg0f8AL6Je13XQfGsLh5hnmvfZfiYzUbZoO8SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182926;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=64PwIerAc1cHL0Y1suHe/RIStdHy0Ifb1w3/rLBlLXU=;
	b=jCPVyzs9r0jdkYsbPCTF/ct8j+ahUoe+rl91V10b/dZv3fnP12hyzQsOx6e7MoX1uWqy
	 qCWACs63zcKRYU+gXEFibs1rbvABUXKxXQJyynfLZOZ7BJmC1C4pyy+qGI8CVTNwqb86M
	 /28BO8QDcYl7/H/sGLSGxMSEC9EsEB7Ia8Y3+7wAP80PTrwIUhF/HQ6HcnYHP6Fjtx8EQ
	 56aP6ktiFvG/42Zdvahtoz/f8Pa/BUK/XI3vJ8aONEdodYbNeybXKHe+miM3DVU1yJg73
	 KxVIJYyIGuV1rz2ACSdiUjvkalBc0whsX5dnOb+HRU04YEnsOSjb1YkGGa7zq3KDutA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrGIKyG7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82529606A31A;
	Wed,  2 Dec 2026 03:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrGIKyG7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796182926;
	b=Mbt/4ZZyFFxnC6dwWmtSCtxu5JhWgE0f+Ozlc4QRDFSG1lcomMyEI+1uE3hk8ZbEAVNa
	 RE+DJkb0v+BrudlllXIvt9arA+5hAbSZT+KnhxsBCUUxSBGfYMOwb3tk6UihokUQm+eeO
	 lLnsss6OnF8Za/3uEnJrQ5lDH6fblJkrQH1+62QOmD6mNGBrIh9xKhYnT5NZ1e9fHbIhD
	 QKh4rUV5ofgvZ+/GGldI4mX0+26O/e8h2Yx+GoxL/AzVbKs3nctGUD+Ysti1FVlvdbn0m
	 wQA0xkxzFrkekwLQGe84Yzj3oM7ZqEYbNSQphAt6eLq3tw8zikUELy2vgmHYitRDzMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796182926;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=64PwIerAc1cHL0Y1suHe/RIStdHy0Ifb1w3/rLBlLXU=;
	b=2fk01oNadbtqnBEz+7c2Aq4qG8XMajJRwMTAcubueI9y7ZeO/FvJ2KQwF4PQXSCbO/sY
	 0J6p3jEtDo4VsFuVHZyFtuVOOj4xSZUyaLOSvJAP2d4gF4uMp6RDpiA+mAig9mojk/A2a
	 NRJ50LDBOV+0gPw7kqt0ZGYbKWsLRBn37e8d8HlB7dEESJ9j2p1zxOB3F/aSRxrydmPqd
	 8sJalgFA9EVdItqJRIDVZzHhQEE4uYUXSj/6+h0iH5WwqBlx5iPW2HTIBYNJ3pDQSo2fY
	 kaiQbII8NP3Z2IK6GjY0989DtYbSJntlRdU0GvfK/bMJv46bKUwKOi+Jd0ZD4MR58Kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A3CE1F00893;
	Wed,  2 Dec 2026 03:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182926;
	bh=64PwIerAc1cHL0Y1suHe/RIStdHy0Ifb1w3/rLBlLXU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KrGIKyG7Xbka/sGMppNF1gcCqo+HZsLlNp7A7PlDh60vNOXKQ5ltp2JHSApaUzPdm
	 hvSQQj1tSGzEEP+GWetpSiMvcc0RnTc+ueb0RupaSLB9xP6rJz4pCRaTEWZJUHoIjW
	 3gGLi7T9j/qpDOvyT4TYRGwc6N712TpF0p4rmJpIwVuuBzrvPZAYREYbHzsNfkUWPK
	 Yz/rZesLd/uZyUUyf+IH/BwU23NTy9Ya38nTIyNyBO/TVrdGPXN5Go9EOIMKYxWp9U
	 QgwvAcS2migm94DiGX38xXqXfyGu8BrYJHNn75zvDB9MSsXqlX4uuRuDK3g0lVy+gC
	 PQh0XkmMMix+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05D214F22B;
	Wed,  2 Dec 2026 03:42:05 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 21:42:05 -0600
Subject: [PATCH] nbd: use sysfs_emit() in backend_show()
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-kbug-l951-v1-1-71c8ab366542@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIyTD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3eyk0nTdHEtTQ12ztDTjJPPUVMOU1CQloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loAMiyWkm0AAAA=
X-Change-ID: 20261201-kbug-l951-6ff3b7ee1deb
To: Josef Bacik <josef@toxicpanda.com>, Jens Axboe <axboe@kernel.dk>
Cc: Prasanna Kumar Kalever <prasanna.kalever@redhat.com>, 
 Xiubo Li <xiubli@redhat.com>, Ming Lei <ming.lei@redhat.com>, 
 linux-block@vger.kernel.org, nbd@other.debian.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796182924; l=1770;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=uOHoe6Gztcf900UsUGm+xbVSY229t+GJoZDN3ozOiIk=;
 b=dcYg53Zias9RHCCPDuk4EC5oy8rtASaldeZUEdVAERZP/A4JQMTuhzH7mgrjKlQbzT1nh2XWs
 0IO8CKz59CfB/1hJpkiik67Ig5rDw+Yq30bQuFB3HcJkQ1e1fAXRpz+
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

backend_show() prints nbd->backend into the sysfs buffer with an
unbounded sprintf(). The string is a copy of the
NBD_ATTR_BACKEND_IDENTIFIER netlink attribute made by nla_strdup() in
nbd_genl_connect(), and the attribute policy is a plain NLA_STRING
without a length limit. With an identifier longer than PAGE_SIZE - 2
bytes, each time sysfs formats /sys/block/nbdX/backend by calling
backend_show(), it writes past the end of the PAGE_SIZE buffer that
sysfs passes to the show callback.

Use sysfs_emit(), which bounds the output to PAGE_SIZE.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: 6497ef8df568 ("nbd: provide a way for userspace processes to identify device backends")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): drivers/block/nbd.o; no
  new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/block/nbd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index b2b27f90a7ed..f213ccd69463 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -254,7 +254,7 @@ static ssize_t backend_show(struct device *dev,
 	struct gendisk *disk = dev_to_disk(dev);
 	struct nbd_device *nbd = disk->private_data;
 
-	return sprintf(buf, "%s\n", nbd->backend ?: "");
+	return sysfs_emit(buf, "%s\n", nbd->backend ?: "");
 }
 
 static const struct device_attribute backend_attr = {

---
base-commit: 348d25516523c3edfec477d56abde2b2491dbf9d
change-id: 20261201-kbug-l951-6ff3b7ee1deb

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


