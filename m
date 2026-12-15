Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331610;
	b=PxvuVXaqW/iex1HEpro8CmWJW+JhVSTJvh2kuLDMXjSTDBYtyQ3/6Xu99eJXLmuLUUFQ
	 Z+5s3s87XXK9eTDacvJA8Ks1yZKK584xNfH0xOmkq0oMpc7xKp66p9v6BAnX1iEX+ujEB
	 nfUvok4yAscFQ+w3Kmvn1nEVy0dN2O/2jwbD6F5j0XY/6QEpVwhN5giHqkscXeL78dQcA
	 Yb9iIEGPHNVrKGIRC5fwv3LnBodiND7BUwjA9qtPLLsEoMDuS/1lbFu0lRED1TRlNCbu9
	 cgEtXXAg8eKbV2upJgo4WKMSS834JV3EAlj3unAwNoQN73iNE4nvonB62BFM+oxJ5gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=S6BOpcmRBLktrLZK1CdyMmMzMchsEu6I4iG1gcp4UKE=;
	b=4dHMQYGW+4eGwXfkYfR1DO+uS0w9N0XMNYUXGo/9L7+bmbIoELrvJ7HHP7zS2/uyPpHH
	 nio3bTz/Iv6WJ9s3s23CwhvlnX3LPlwVl4epqsGIjt3Azl1evRCjytOV5o3DwUKjf1DrW
	 8efc+RiwldefLcIlKR/a7QBgReaLikD4vi/A4eW04GIenzIB5b+XMNIol58PAotGFGWzh
	 fn7rK9yblX1BHSpmnf1/PHWvnl0IcnhsJFCibIUp0ilMScXnbRrHT8HFKrdDWDylnyDh+
	 9u1KZodoye52ep0M4JkY8i8PZlKMG8+DRlGLpEko/inGSKqUsSKN4Nc2YO3TZCg61DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=veg0cFfC;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB2F606A31F;
	Tue, 15 Dec 2026 10:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=veg0cFfC
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jpYdL6t8Pz8XrrM;
	Tue, 15 Dec 2026 18:46:46 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797331607;
	bh=xzJSqJCxIrS1I/Vf0rUFXZOUJY4i/7rsd757kjqA2nM=;
	h=Date:From:To:Cc:Subject;
	b=veg0cFfCYTS1FOU+ljBk4/2jKbXInyKOr3WLB4AC92/XUxmX3Qa2u+a440X7p7E5i
	 jc/5VmaTgY60YPmm96ZKwf4gpAKQ+d9a1Cb76cunZDNYHlqxCLo97tIHwzKP5kjxbp
	 2yYU9pr3+GB1D1XRhhsOrGYSYk2bC/eWfsqwpkWuDTqOAbFaQGlBljEhO+08vRHR14
	 Xd1+3PS+p4PS/3uk9XYC2HEd9IxybQWDWqqqPgorF8VKZUkl1GXlOYWyMnSJjiNPXh
	 2cWtIuNjcfZTJQcsl0qbj4XaRznDqTrF+vR3eh16xuxZ+zcAEKAgk10RXV5/fjwzxc
	 VbjmJXs1bbnLA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6BFAkf67087419;
	Tue, 15 Dec 2026 18:46:42 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 15 Dec 2026 18:46:44 +0800 (CST)
X-Zmail-TransId: 2afa6b211a9419d-e3cf9
X-Mailer: Zmail v1.0
Message-ID: <20261215184644721-Buy_p__uAu63yawS9PKP@zte.com.cn>
Date: Tue, 15 Dec 2026 18:46:44 +0800 (CST)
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
Cc: <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBibG9jazogcGFydGl0aW9uczogYXZvaWQgb3ZlcmZsb3cgaW4gdGhlIGVuZC1vZi1kaXNrIGNoZWNr?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BFAkf67087419
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 15 Dec 2026 18:46:47 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B211A96.001/4jpYdL6t8Pz8XrrM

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

Fixes: ac0d86f58095 ("block: sanitize invalid partition table entries")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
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

 block/partitions/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7c..ab9aa8da3b03 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -547,7 +547,7 @@ static bool blk_add_partition(struct gendisk *disk,
 		return true;
 	}
 
-	if (from + size > get_capacity(disk)) {
+	if (size > get_capacity(disk) - from) {
 		printk(KERN_WARNING
 		       "%s: p%d size %llu extends beyond EOD, ",
 		       disk->disk_name, p, (unsigned long long) size);
-- 
2.43.0
