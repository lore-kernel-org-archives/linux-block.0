Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420314;
	b=bidEGnXAoHXoGlbV19SSY5tDK9a+7UCoQazi3KGRr8wUMTOubTZMevMzz6nA9ME8b/HO
	 FQLptZn4yF3L0IR0y3cP3pihQOvwSFQ3DGgw2Ji0xvUcJBEz4acp9UJqRN0x3BL1wflA/
	 2yhNbiPruuzhOPvjqS6F7EnOfNRnRHf2QKFJ5rBaU0xpOPHxD+GQle0yKSXQVWlDywHgG
	 JlZZH3FkkT5bgXVzvKcIek7VX0d2rPfxG0HjcH9LVe7kvVLN0dM5P3JAXU5eAJg+bIrpn
	 65DfOTGZi0HmE9l8tqk51pUAI/6s6AUeWToJKsRD7XNAQr4g6gFGQPlvC9NdlRypH7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=bWoBoOQaznLBGp1cVz++xNKpcOpT3n39ApdfE2UXdJc=;
	b=SXrVdo123Oj+p69ECgfXg7Fi6phRcBz942QRTLWKEudoa8qcpUweoy6LMQ4KhThASxIg
	 DthZbTo0QPdVOUgO4oNFoVQvBivn5kDnvayh45BgwNlwVyMGgdByERtRubaXsdJAFnKHi
	 9lFoEbrqU06f1/cNr0yUjfTPdLJyI4GWlFFhDqC4Fuesfjlg0fS4SBOmGrQxjlPjtgu3O
	 gHA6KgvPbtV/utysAxzgcKgWVFBo4/CYKvcJZfCawDVosq+7YUcW/XCclPiEjBX74kWne
	 CG+L5GRCyXyK2orOU+7ZZxyCGUtAquB04j6KgMyddlS9CFA6a1dENW7ZcMSdfGk6zkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="bYNk/7uk";
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F57606A31D;
	Wed, 16 Dec 2026 11:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=bYNk/7uk
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jqBR20CPbz5B1Jc;
	Wed, 16 Dec 2026 19:25:02 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797420302;
	bh=PVY4kqPLy10jZlOL9ojCWv8QPkyLPelVlGHRwc3sl3o=;
	h=Date:From:To:Cc:Subject;
	b=bYNk/7ukxXxYJoB5Jt81dhgdxFfzWQPUolN4TDgqLEgy4Dl2PFGiAkQu42DiKvIFN
	 RooDXbSadygWCHyoif8JPb+1F6mWE8ev7bmhxPAZSDCOfE5nvEbJ+zYF2+slGkVdBO
	 ul0Lh4e+niH1PNQr/LpRkJoBh7IlibnvDQUrAx6g0sDoGZBkouCBDJZAlhAlcnWxmF
	 CO9+RTnjqLI4akTZa2xq3FxThoHn84DA2QX+MuGlILD2bW4bPW9Muh4JQQXSEukm3+
	 qqUJBrj4iFQTIsDcCj4sW3MfNYJ8brETgBLz86qoZ9eOL81KwUNveiQlkFVCH5O4W/
	 3UnHtccApM5dw==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BGBOvVI016125;
	Wed, 16 Dec 2026 19:24:57 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 16 Dec 2026 19:24:59 +0800 (CST)
X-Zmail-TransId: 2afc6b22750ba22-35d35
X-Mailer: Zmail v1.0
Message-ID: <20261216192459908wGDJ2aNYdERp5r7GmcsGG@zte.com.cn>
Date: Wed, 16 Dec 2026 19:24:59 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
Cc: <bvanassche@acm.org>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyXSBibG9jazogcGFydGl0aW9uczogYXZvaWQgb3ZlcmZsb3cgaW4gdGhlIGVuZC1vZi1kaXNrIGNoZWNr?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BGBOvVI016125
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 16 Dec 2026 19:25:02 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B22750E.000/4jqBR20CPbz5B1Jc

From: Shao Mingyin <shao.mingyin@zte.com.cn>

blk_add_partition() limits a partition to the end of the disk, but the
check computes the sum of the partition start and size in sector_t. A
parser that reports a sector count close to the end of the address
space can make that sum wrap, which skips the limit.

For example, the EESOX parser derives each partition size from the
difference to the next table entry, so descending starts underflow to a
huge count. The partition is then created with that count, and
bdev_set_nr_sectors() stores the shifted value in a signed i_size that
turns negative. Reads on the partition return EOF, writes fail with
-ENOSPC and lseek fails with -EINVAL.

Compare the size with the capacity remaining after the partition start
instead. The preceding check rejects a start beyond the end of the disk,
so the subtraction cannot underflow, and the existing warning and
truncation still apply. A parser check would cover EESOX only; the
end-of-disk limit should not depend on every parser validating its
input.

Read the capacity once and use it for the start check, the size check
and the truncation, so that a concurrent capacity change cannot make the
subtraction underflow.

Fixes: ac0d86f58095 ("block: sanitize invalid partition table entries")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v2:
- Read the disk capacity once instead of calling get_capacity() for the
  start check, the size check and the truncation.

v1: https://lore.kernel.org/all/20261215184644721-Buy_p__uAu63yawS9PKP@zte.com.cn/

Tested on 7.4.0-rc5-next-20261130 (253f86660c1f) with an x86_64 QEMU
guest and CONFIG_ACORN_PARTITION_EESOX=y.  The 8 MiB virtio-blk image
has an XOR-encoded EESOX table at sector 7; its first entry starts at
sector 4096 and the second at 1024, so the size of the first partition
underflows.  The unpatched and patched kernels are separate builds of
the same commit and configuration, use the same initramfs, and differ
only by this diff.  A static probe opens /dev/vda1, reads 512 bytes at
offset 0, seeks to offset 512, and writes 512 bytes.

                            unpatched              patched
  vda1 size (sectors)       18446744073709548544   12288
  read 512 B (bytes)        0                      512
  lseek to 512 (offset)     -1 (EINVAL)            512
  write 512 B (bytes)       -1 (ENOSPC)            512
  vda2 size (sectors)       15360                  15360

The patched kernel logs "vda: p1 size 18446744073709548544 extends
beyond EOD, truncated"; neither kernel oopses or hangs.
---
 block/partitions/core.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7c..8dd97cb3d64c 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -533,12 +533,13 @@ static bool blk_add_partition(struct gendisk *disk,
 {
 	sector_t size = state->parts[p].size;
 	sector_t from = state->parts[p].from;
+	sector_t capacity = get_capacity(disk);
 	struct block_device *part;
 
 	if (!size)
 		return true;
 
-	if (from >= get_capacity(disk)) {
+	if (from >= capacity) {
 		printk(KERN_WARNING
 		       "%s: p%d start %llu is beyond EOD, ",
 		       disk->disk_name, p, (unsigned long long) from);
@@ -547,7 +548,7 @@ static bool blk_add_partition(struct gendisk *disk,
 		return true;
 	}
 
-	if (from + size > get_capacity(disk)) {
+	if (size > capacity - from) {
 		printk(KERN_WARNING
 		       "%s: p%d size %llu extends beyond EOD, ",
 		       disk->disk_name, p, (unsigned long long) size);
@@ -560,7 +561,7 @@ static bool blk_add_partition(struct gendisk *disk,
 		 * example camera firmware, but we limit them to the end of the
 		 * disk to avoid creating invalid block devices.
 		 */
-		size = get_capacity(disk) - from;
+		size = capacity - from;
 	}
 
 	part = add_partition(disk, p, from, size, state->parts[p].flags,
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.27.0
