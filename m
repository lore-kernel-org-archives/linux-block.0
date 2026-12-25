Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195209;
	b=2vW0ZHBVHuTDM6k4HzG31BrJkO45eOzwuUF0ZgojcOKHTAxwSALVpUdthgOHK9lJ6jR+
	 +d7uQENPsvVcQHZxe9+FeN054+qR9yNdoZoyRjfvgDyPbY/KcLx2zN4jW7IRg9b+Yb91p
	 1IpxY6UTsV//XGp9EUxBdPbE8zFqXdYBP6OdEleCm51UDJyoQD7DP6lDaSx422PacUMTL
	 +ETCx6qOzuKYbvAGUxNYpZnfE7xGPMWjOahcb0mIBF4OrV1utDlDfuiijzzC9qlaAvByg
	 5hIckJUE1bVM1wBceo/oG+FBLjAclaVe5vnfU3bJtETSDH3wpHiQ1JpUtoG3a3gL80g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195209;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I24Y08LBBEaHbWnVCdSJvHL022kFPDAKj0cMJf6RP2k=;
	b=T9lzYyTSnpkc7riQQ8pJz7RFjGLP5fH9HLJnOU38yjcFOuuIBGsDq43/AhG8zwAAYYG4
	 D1XIY+YHepOm7cGVLyj/G1Pbjm43lLEz9xAzEsITj+BbHaAJUSH4x0k0qkP5nm+fREb7P
	 5W5ECkd7CxB9MEvfhJl9CYF93/1kdHxQCmmZ6WNe5KArmAxeQmg9n3go6gFxtQc45AnZs
	 PT0mdSRjsOgmQnVJxzmOfajZPd7ikFgqFgFRcrYqojI6Yk8OPCcupMVeImg2ifrk/72I7
	 xxJWkdePQizV6xl3SjObX5AQGxk/X/71n0dlyVsxocAt85HBbovT4xsZOuCoFUxOvGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FA0606A31A;
	Fri, 25 Dec 2026 10:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0743626|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00260087-0.000634367-0.996765;FP=2821067595355590457|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=chenliming@kaihong.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kVwPzle_1798195126;
Received: from ubuntu.example.org(mailfrom:chenliming@kaihong.com fp:SMTPD_---.kVwPzle_1798195126 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 18:39:56 +0800
From: chenliming <chenliming@kaihong.com>
To: axboe@kernel.dk
Cc: linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	john.g.garry@linux.dev,
	Chen Liming <chenliming@kaihong.com>
Subject: [PATCH] null_blk: reject invalid blocksize in configfs
Date: Fri, 25 Dec 2026 10:38:13 +0000
Message-Id: <20261225103813.1913953-1-chenliming@kaihong.com>
X-Mailer: git-send-email 2.34.1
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

From: Chen Liming <chenliming@kaihong.com>

Problem: null_validate_conf() never validated dev->blocksize.  configfs
accepts any unsigned value, including 0.  With memory_backed enabled,
powering on such a device is unsafe:

 - null_add_dev() passes dev->blocksize into queue_limits; when it is 0,
   blk_validate_limits() treats logical_block_size as unset and defaults
   the exported queue limit to 512 bytes (block/blk-settings.c).
 - The driver nevertheless keeps dev->blocksize == 0 in copy_to_nullb(),
   copy_from_nullb(), and null_handle_discard(), so min3(dev->blocksize,
   ...) is always 0, the loops never advance, and the CPU spins with
   nullb->lock held and interrupts disabled in null_handle_data_transfer().

This regressed when commit addc3a68de85 ("null_blk: Don't bother validating
blocksize") removed driver-side checks in favour of the block layer, which
does not reject zero (it upgrades the queue view to 512 only).

Fix: reject invalid blocksize with blk_validate_block_size() in
null_validate_conf() so power-on fails before add_disk().  Default module
parameter bs to SECTOR_SIZE at init when invalid, same spirit as the
existing bs > PAGE_SIZE clamp in null_init().

Test environment: QEMU Standard PC (i440FX + PIIX), x86_64, 2 vCPUs, 2 GiB
RAM.  BusyBox initramfs with configfs and dd.  CONFIG_BLK_DEV_NULL_BLK=y,
CONFIG_CONFIGFS_FS=y.

Example QEMU:

 qemu-system-x86_64 -m 2G -smp 2 \\
   -kernel arch/x86/boot/bzImage \\
   -initrd /path/to/initramfs.cpio.gz \\
   -append "console=ttyS0 rdinit=/init nokaslr" \\
   -nographic -no-reboot

Kernel versions tested:
 Bug kernel: 7.4.0-17106-g204d9a62039b (hang reproduced).
 Fix kernel: 7.4.0-17107-ga1ecdab600c2 after rebuilding bzImage.

Test steps:

1) Unpatched bug kernel:

 mount -t configfs none /sys/kernel/config
 mkdir /sys/kernel/config/nullb/nb0
 echo 1 > /sys/kernel/config/nullb/nb0/memory_backed
 echo 0 > /sys/kernel/config/nullb/nb0/blocksize
 echo 1 > /sys/kernel/config/nullb/nb0/power

 Observed: shell hangs during disk setup or first read; CPU spins in
 copy_from_nullb().  If the disk appears, logical_block_size sysfs reads
 512 while "dd if=/dev/nb0 of=/dev/null bs=512 count=1" hangs.

2) Patched fix kernel (repeat mkdir/memory_backed/blocksize=0, then):

 echo 1 > /sys/kernel/config/nullb/nb0/power

 Observed: power fails; dmesg shows "invalid block size value".  Then set
 blocksize=512, power=1, and dd completes.

Fixes: addc3a68de85 ("null_blk: Don't bother validating blocksize")
Cc: stable@vger.kernel.org
Tested-by: Chen Liming <chenliming@kaihong.com>
Signed-off-by: Chen Liming <chenliming@kaihong.com>
---
 drivers/block/null_blk/main.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d3eef8d3bc46..d10c6ae0dbbf 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1932,6 +1932,11 @@ static int null_validate_conf(struct nullb_device *dev)
 		return -EINVAL;
 	}
 
+	if (blk_validate_block_size(dev->blocksize)) {
+		pr_err("invalid block size value\n");
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
@@ -2138,7 +2143,11 @@ static int __init null_init(void)
 	unsigned int i;
 	struct nullb *nullb;
 
-	if (g_bs > PAGE_SIZE) {
+	if (blk_validate_block_size(g_bs)) {
+		pr_warn("invalid block size\n");
+		pr_warn("defaults block size to %u\n", SECTOR_SIZE);
+		g_bs = SECTOR_SIZE;
+	} else if (g_bs > PAGE_SIZE) {
 		pr_warn("invalid block size\n");
 		pr_warn("defaults block size to %lu\n", PAGE_SIZE);
 		g_bs = PAGE_SIZE;
-- 
2.34.1

