Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182880;
	b=KG/B4cXX5mms7XBy6oGmrSuaBpAjtkFM7HHehWp5/VKg2ftj8VjQrqHKJIfCoZJbtD0+
	 BaNtUli2bIz9AFFs62BkKZM7z7Q7uyYItvm+u4HZKFDA9Ov2EgY1N8LtqYmznmuhrZMW5
	 RjfBTUffLbzuOWFl7bSSG/1fhcrsOJ0QXAEFweDOvcUY3DYhIhZSXAICPs9+CdDx2q93A
	 cMQ16a+aIJXCBIzxhRW8c+Embyh6rsF5EoQYsf95/bYfdrUGOizQ3XDE1yCoUtsoyCrQL
	 kdD9ynt9RVfAtofz6HChIghcV8xOkzt2r14c+xF7hXApyg0ojLzzq1331bv6UqtAX2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182880;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8/oXejWy5zCMKlgPcYyqT443qxkmlDY/8E3gFf3SDc=;
	b=dIr/X5Jb1REUL7Ysy5fgcMrO/DXHVWIJ0p4sV+5ydO3ODoMLiPfGtvbH8ryygTgLvZqV
	 GJyQf5A1IZKA9D7vAuvDCU4su8DD5RJ0yc+JFlLCXZaI63CAbTCQw72Udoh2ixlVE+Wfe
	 PVw92v9mdxVc0XtoD+BhlR76vW10ZjQ1xLL8XXQeqvc9CcG+f8ePVRGs1GyKaafqvW62y
	 3zCqPHyHK1NI0w2+3kVTMTQe0HjyJ602t5PZNWcfTpjHR9Ph43J6qIlrabqZCpFAVs4mV
	 JhZuAnNWP9tSjkKoPoHUHULh3SG2XdeLbNS6cwY+gzbvIDI5MQwSBIOYT1pQlXHkfqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4KYpxlm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B7F606A32F;
	Wed,  2 Dec 2026 03:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4KYpxlm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796182880;
	b=OdJEti/SaMggfFDBLiTuoZsN/N/C9IOJbh37MuuFJLg1Ul4hT9fkNod7AWlUjLJozpQO
	 PwRjgbQ7KVb4gDLKVnZ+a9MaUOsjK63NeQNsSwUrVAKKOT9kCed2Wj/Stiq2El47jaPWW
	 faulZYV59TR7LuuiAKp5G8cnL8vPm2ThKLgZLzZrzF4m3sgbx+2mFbqisuAQFobROOWG/
	 +LoWo3+rCjoHoXbpr2HJFu9wJTUtCUZMBXMDHvrkagZnzfNxSEU4fzQUtiLZB3XZgt+EZ
	 LkkguGQPAESzqxSNf78SKIVkd2CRrVnnmYu71v+y0rWZQk+Yar62y3xzCYMIHGkD+eA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796182880;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8/oXejWy5zCMKlgPcYyqT443qxkmlDY/8E3gFf3SDc=;
	b=KomI92glUbKSAmZgTbjX2T5NAssZSm2UmAQTbOTQ+u99HzzieMftMdefoIOBx0rhv2XV
	 CFKmxVN9d6bCGTPhTAqF2PcK2IXh5zxob87L8OIKGxgsTmqtBqrJ4UyxmVjOw2Su66X73
	 QhXBGe9h5+iShyXh8zYtovXIWO1p694flvG0qTQxOxBR+KJycCfIgz2BwXED9spmkrmy+
	 PeOwkLA4a4zX9GbuDcUV1Jgzc4z+L/76HE9J0M8KFA9aBWl7omRs55NPhC7v/nfS7mDfd
	 TX7LzifnH+ySAzyhmnt1L8qOamB6SkFKEI0sq4W0rj7obkbql1LDCAWcex5RGF9sxdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 495491F00897;
	Wed,  2 Dec 2026 03:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182880;
	bh=O8/oXejWy5zCMKlgPcYyqT443qxkmlDY/8E3gFf3SDc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=e4KYpxlm5e6KWBADqoBaP6sp9TTysJ+7rD6bX55reJin1FqVBVQi4PMx4nURWKQyd
	 jtGRROfGOlf4WXJBAuQK3IJdvQYWubQFat9emPqLuDV1/x2F3gwhKR1082MOuqZ71z
	 10qffTmGb/jALcaMJO4/gxoqM6VaFbe58sQqxD7ELG9l2hd6PTw+j2WuiYtv1x16sq
	 x2mX+3vGNCC0QDX/La1YptcKrUYzlbqjB6lO9CMo9G6ln1ZkOXD1ux8CdagL+r1Qmo
	 prRkMMLgA3U9PeQ74n7jF1Ffs85gAh6itkUexa0otIAiRpD/m/KbszON5gAmwqVvX7
	 8CkNcRrQshBfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B26E14F231;
	Wed,  2 Dec 2026 03:41:14 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 21:41:14 -0600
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
Message-Id: <20261201-kbug-l951-v1-1-dd4985088130@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFmTD2sC/yXM0QpAMBSA4VfRubayIxteRS6Mg4PQhpS8u+Hyq
 7//AkeWyUEeXGDpYMfL7CHDAOq+mjsS3HgDRqgkRlKMZu/ElCVSoNax0sakKkbw/Wqp5fN7FeV
 vt5uB6u0dwH0/ZlXejm0AAAA=
X-Change-ID: 20261201-kbug-l951-277367bb8632
To: Josef Bacik <josef@toxicpanda.com>, Jens Axboe <axboe@kernel.dk>
Cc: Prasanna Kumar Kalever <prasanna.kalever@redhat.com>, 
 Xiubo Li <xiubli@redhat.com>, Ming Lei <ming.lei@redhat.com>, 
 linux-block@vger.kernel.org, nbd@other.debian.org, 
 linux-kernel@vger.kernel.org, Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796182874; l=2522;
 i=anhnh.4work@gmail.com; s=20261127; h=from:subject:message-id;
 bh=fZVh1agEffWJ5OHtcoWzNpTYzjhzWNP3CvQbJKpT5AM=;
 b=gSMpOL6tQVrxYZX19MD2HSqFISmptNmlsOhb9yWxJps0bE7eY1kxZCOrR+lHl6147XoIA0Vml
 cLlQ665eW/TABdEESXsIDcLRS3j2G3SgTYkm/Wi8R/j2RjqJNKDs9jn
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=9NJ/0SKqaFZmt1/I5XY11TZSNY2ys6RWB3gvqzrLHmI=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261127 with
 auth_id=1662
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

backend_show() prints nbd->backend into the sysfs buffer with
sprintf(). The string is the NBD_ATTR_BACKEND_IDENTIFIER attribute
that nbd_genl_connect() stores with nla_strdup(), and the netlink
policy for that attribute is NLA_STRING without a maximum length, so
it can be much longer than a page. The sysfs buffer is only PAGE_SIZE
bytes. If a device was connected with an identifier longer than
PAGE_SIZE - 2 bytes, reading /sys/block/nbdX/backend writes past the
end of the buffer.

Use sysfs_emit(), which limits the output to PAGE_SIZE. An identifier
that does not fit is truncated when shown.

Found by an automated code-checking tool. Reproduced with KASAN, which
reports a slab-out-of-bounds write in backend_show() when the attribute
of a device connected with a 7999-byte identifier is read. With this
change the report is gone and the read returns 4095 bytes.

Fixes: 6497ef8df568 ("nbd: provide a way for userspace processes to identify device backends")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
The NBD_ATTR_BACKEND_IDENTIFIER policy is left without a length limit, so
long identifiers are still accepted at connect time and only the sysfs
output is truncated. A .len in nbd_attr_policy could be added separately
if rejecting long identifiers at connect time is preferred.

Runtime test: QEMU, x86_64 defconfig + KASAN + BLK_DEV_NBD, on 348d25516523.
A 7999-byte identifier gives a KASAN slab-out-of-bounds report on read
before the patch, none after; a 12-byte one reads back unchanged in both.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): drivers/block/nbd.o; no
  new warnings.
- checkpatch.pl --strict: no errors or warnings.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).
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
change-id: 20261201-kbug-l951-277367bb8632

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


