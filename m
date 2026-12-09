Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838788;
	b=VSucYnHr9TFZHNm0zthVvvvkdQnYHoxPx5NDP1+NTR9RKkth4F85VH5LITwXPJQS+SJ1
	 Y2OLLpkNE5RCmm36PBKj20YZRNazc7jXXbOC2dba7VX7h/zzpsvrE/tbl7trjJMWSE/iG
	 zhIgzoLGLs6awX9pPxEl0RBOZqVHUtg7RhE6OL8cRNpZrKIi/09fkhQ+2Mh9TY02gnrDO
	 OSJ0bAu3JXg7zHEhGuVFBZ3H8cj/B9niDxWHqq/bvYJGXoGtqYxHzMfpmhuLQWOiECamV
	 oISSri1nmB6G9/TX+1jb4vmTSG1aeH0D3BA+G+BDjHPonu6MciL5g0d3fLUy6YseNOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838788;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PsuYM8N19Ez8hHOAhrPrn9l/5hmR1x60+XqNPIVfN+g=;
	b=uYBlS/Ak8yRBSrpoBzCLRz+V6bIG7Gc7E7G6FO4uEIs0xQJQijgVT0+typ2SX1seDp9F
	 j3NpaCd6X8SiM4+FIbTa40uZRPX9AFsxYgl9MPnSTuT4cwcINxN5nlY0PrUp+ydW/Q8Dd
	 XR/Ut4YnoDIx0UePMyosZqK2LeF5m+ySxOJcl/TzcyHBHbmC4eJUGnRq2acXDFevkDNUC
	 9xmsDXB92uMHLcxIGNXtL5nsoyBpH7ojLrjfowfNtkHLQo2OZkBPoamt16eYCpJWblI08
	 cgng2JAPXB/Bu+oFw7jwPgpUZIlCkMNV3/E6HivfaxdUmMw1nGKUylz8ycNprJzoNSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jKAYnh06;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63144606A32A
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 17:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63144606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jKAYnh06
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ps
	uYM8N19Ez8hHOAhrPrn9l/5hmR1x60+XqNPIVfN+g=; b=jKAYnh067Zp2tjQkik
	s3JEUAwgHHx3YseyDZPek+9fDYIYRP51iTvO6B87diP9mMS4t/sXutaZKu4eZzAM
	5m0DcdLCV78ck/ErBmnKDMrJ+n6OgW6z8PfI/iBmFyQbDLs94UHqCGAh7z+uItV1
	JxKZzrNyf6Cl2f77D6F8TswLk=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAHVaR2lRlr7MlUKw--.50311S2;
	Thu, 10 Dec 2026 01:52:55 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Forest Huang <foresthhys@163.com>
Subject: [PATCH RESEND] block: validate discard_max_bytes using modulus
Date: Thu, 10 Dec 2026 01:52:54 +0800
Message-ID: <20261209175254.845810-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:QCgvCgAHVaR2lRlr7MlUKw--.50311S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WryUWw45Ar4kKrW3Xw18Zrb_yoW7Cr4kpF
	W5AFW5t3yjgF4UAwn29a4xWa4FgrWUJw45GFZ5Wr4kuw429FZxuFn0y3Wavw1qkrZ5GF43
	Zw4Fgr9xA34kuaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziGXd8UUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8hejqmsZlXdk1gAA3O

queue_max_discard_sectors_store() validates discard_max_bytes with x &
(granularity - 1). That expression is an alignment test only when
granularity is a power of two, but the block layer permits values such
as dm-thin's 192 KiB data block.

With granularity 196608, the sysfs interface rejects 196608 and 393216
with EINVAL while accepting 262144, which is not a granularity multiple.

Affected version:
  HEAD: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
  Tree: v7.4-rc5-103-gd06ce6f1eb5e
  Compiler: GCC 14.2.0 (builds performed out of tree)

Impact:
The root-writable discard_max_bytes sysfs validator rejects valid
sector-aligned multiples of a non-power-of-two discard_granularity and
can accept and advertise a non-multiple. Block-layer discard splitting
uses modulo arithmetic, so the defect is confined to administrative
policy.

Trigger:
Create a dm-thin pool with 384 sectors (192 KiB) per block, create a
thin device, then write 196608, 393216, 262144 and 786432 to its
discard_max_bytes attribute.

Reproduction:
Complete reproduction material:
console output: https://gist.githubusercontent.com/ForestHYS/d41597d14665e622b96bdf3e14831dc6/raw/ae8a3698a9bf3e97208b5d7cc963600e3dd2162c/console-output.txt
kernel config:  https://gist.githubusercontent.com/ForestHYS/d41597d14665e622b96bdf3e14831dc6/raw/ae8a3698a9bf3e97208b5d7cc963600e3dd2162c/kernel-config.txt
reproducer:     https://gist.githubusercontent.com/ForestHYS/d41597d14665e622b96bdf3e14831dc6/raw/ae8a3698a9bf3e97208b5d7cc963600e3dd2162c/poc.c
helper:         https://gist.githubusercontent.com/ForestHYS/d41597d14665e622b96bdf3e14831dc6/raw/ae8a3698a9bf3e97208b5d7cc963600e3dd2162c/poc.sh (poc.sh)

Build and run:
KSRC=${KSRC:-$PWD/linux}
K=${K:-$PWD/kbuild}
make -C "$KSRC" O="$K" defconfig
"$KSRC/scripts/config" --file "$K/.config" \
  -e BLK_DEV_DM -e DM_THIN_PROVISIONING -e BLK_DEV_LOOP \
  -e VIRTIO_BLK -e VIRTIO_PCI -e DEVTMPFS -e PROC_FS -e SYSFS -e TMPFS
make -C "$KSRC" O="$K" olddefconfig
make -C "$KSRC" O="$K" -j"$(nproc)" bzImage

gcc -static -O2 -Wall -Wextra -o sysfs_write poc.c
# Place sysfs_write and poc.sh in /bin of a BusyBox initramfs,
# together with dmsetup and its shared libraries.
(cd initramfs && find . -print0 | cpio --null -o -H newc | gzip -9) > initrd.gz

qemu-system-x86_64 -m 2048 -smp 2 -nographic -no-reboot \
  -kernel "$K/arch/x86/boot/bzImage" -initrd initrd.gz \
  -append "console=ttyS0 rdinit=/init panic=-1" \
  -drive file=meta-pow2.img,format=raw,if=virtio \
  -drive file=data-pow2.img,format=raw,if=virtio \
  -drive file=meta-odd.img,format=raw,if=virtio \
  -drive file=data-odd.img,format=raw,if=virtio,discard=unmap

# Run as root in the guest:
/bin/poc.sh

Observed result:
odd_granularity=196608
sysfs_write value=196608 ret=-1 errno=22 (Invalid argument)
sysfs_write value=393216 ret=-1 errno=22 (Invalid argument)
sysfs_write value=262144 ret=7 errno=0 (OK)
invalid_odd_262144_readback=262144
sysfs_write value=786432 ret=7 errno=0 (OK)
pow2_valid_2097152_rc=0
RESULT: BUG CONFIRMED

Controls:
A 2 MiB power-of-two granularity accepts its exact multiple and rejects
a non-multiple. A plain virtio-blk disk with granularity 512 accepts
4096 and rejects 513. 786432 succeeds because it is divisible by both
196608 and 262144. Two fresh boots and fresh dm-thin images produce the
same matrix.

Root cause:
The sysfs validator uses a power-of-two bit mask, but
discard_granularity is allowed to be an arbitrary sector-aligned value
such as the 192 KiB dm-thin granularity.

Fix:
Replace the power-of-two mask with an explicit sector-size alignment
check and a real modulus against discard_granularity. Reject zero
granularity before taking the modulus, while preserving zero as an
accepted max_discard_bytes value. This validates both power-of-two and
arbitrary sector-aligned granularities, including dm-thin's 192 KiB
block size.

Validation:
The unpatched kernel rejected valid values 196608 and 393216 with EINVAL
and accepted 262144. After the patch, both valid values were accepted
with matching readback, 262144 was rejected, and the controls passed.
The PoC's UNEXPECTED STATE on the fixed kernel is expected because its
assertions encode the bug. The patch applies and passes strict
checkpatch cleanly.

Fixes: 0034af036554 ("block: make /sys/block/<dev>/queue/discard_max_bytes writeable")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 520972676..156f3417b 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -277,13 +277,17 @@ static int queue_max_discard_sectors_store(struct gendisk *disk,
 		const char *page, size_t count, struct queue_limits *lim)
 {
 	unsigned long max_discard_bytes;
+	unsigned int granularity;
 	ssize_t ret;
 
 	ret = queue_var_store(&max_discard_bytes, page, count);
 	if (ret < 0)
 		return ret;
 
-	if (max_discard_bytes & (disk->queue->limits.discard_granularity - 1))
+	granularity = disk->queue->limits.discard_granularity;
+	if (max_discard_bytes &&
+	    (!IS_ALIGNED(max_discard_bytes, SECTOR_SIZE) ||
+	     !granularity || max_discard_bytes % granularity))
 		return -EINVAL;
 
 	if ((max_discard_bytes >> SECTOR_SHIFT) > UINT_MAX)

