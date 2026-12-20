Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785623;
	b=14kbvkAdBehN0BVVaQyHAc/vW1U7Ehn6rU/3WYhlmsXy9Cr4EEZ0Fwrdt+/beJb/3M2s
	 J4xIFhlkkoA5SW1dfUBCtIWB5R9lS7ud0GeIaHkI21tA9tCiXsr8t526Tt1k57DYl1YZg
	 khRREu5YswEubEZ65KVANNgli7BJIwOb2fIINX9wYwpsaCxfKspK9RizJwtm6roHpqQp5
	 zlBhvrSM29qh26fX35wmkH9yzow2ufGo49ByLZnJqfvgii6h5ltq0p2Vg4gJ41Ki9s2ci
	 gcAb6UT/MXjz2KCXRNhE0Hdt6g9BDoICoodf28GzhgA80ogLS2wdOsPAcUMgy2jsoIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z59w4IzWvACk9gLCDtOvZD1X/0uY1fPtdekZ2aEq4fY=;
	b=ZezjOpWFDuZVMPaisS+KbZ/0VNUjjEx1rrmVr4OJeZPGtbDsa4x3ZtdsChtWaRhY6gQ0
	 0y8Y2BK82eVxUdwdxHuaOqCUOZBW1AsOIuY84GDXf6W4ZEEKN8kdgNZkS0b9kZKYFPNeZ
	 UK7eQpI+8+6Da33p3UPzzyGoEgZBiOFrTozlnkdpI2aSIao2PzBuCzIFlo1/coCvE9s/m
	 sZ7pWKUdG9uNCwGeoC/l32MRCy/rGMFN7T2Nkd03+U2GJJgwxChIzT1CMsPgxZ/Ot3Cuk
	 ynY/nJy8SWODqH76huWdr/X+WZ7a6Z6jVIZ50EnwOpCdiumqTwdi8IGWsP0jYds4A5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPfUNJSa;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F48606A31A
	for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 16:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPfUNJSa
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f732d3cfc3so147905ad.3
        for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 08:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785622; x=1798390422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z59w4IzWvACk9gLCDtOvZD1X/0uY1fPtdekZ2aEq4fY=;
        b=MPfUNJSanlqbVaUdfn0Kv2ZPaS+kHSPuK3zXK0sEDAeaEv03MLNX7MI5wn/+i6ApaI
         3OlsZL2uVg4WU8JeyoRcSnXbOGq//Jz4CbrR0HsPfJMCK4+OFCvvbBSZO/BKCW2Msnsq
         /V1rID7vWF5pLBz5yNTXSwD++TRK2rsc+ROxFb929E0ZTYjSU0obdtVbaU3Fydb6aDdY
         fmRqVv2Ng1uxpoS9seuJCI+jzwfSCpVXOGiZYL6mKis4pfFcz+BHsS+wlKsGedS9ArTT
         1qfQn8NTmLiyCua5ploglHoHt9aRza3bdqRiV3CWZKq7dScGWOhMJPnAdKt4lVjF354Q
         0t1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785622; x=1798390422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z59w4IzWvACk9gLCDtOvZD1X/0uY1fPtdekZ2aEq4fY=;
        b=ibgP/gWdYQdwjp+PPNRxNHOUjp9W8PZXPZRgy7mulEurl2xkC0GfvSa3DyNOiPlwud
         WqbiyNbgtD4sWWQyR0vqIDLcX2EhAtaS2C2tp7dFHbo/HoXl+QlBahSlSM3wAyMTuSGk
         tPDDwfs+11WsfU4w9myUXK2e39vDBy7H2BwWxG14D6H11ESFMHetK2x+dNNhdi0GEZLA
         JmaOHA0x+bQr+wFPuHRAnDKUO1gFxQ2ajpAXMrVDwvr9ZnWkoGvf58Q2cl3ne2A/MJWh
         mY9AxbM2SBPzZ9fW1cJZm4jiIJg3c+MMWDVeMgW+OjFzngQs4GKyWIJlISb80wZBBXjp
         EI0Q==
X-Gm-Message-State: AB4q+uG8M4xZjK2m1ad/2kn7Dt2xF9ktUw7Afep0EpM8w1fQ7rFgxNQ7
	m7QgRhEmZS8Xuya1m18w8/9kg3l3Vx+Ryd+41ntm0q+ibgUKveQTR1jNE5kxTw==
X-Gm-Gg: AZFdTZfu+KEg2pr/zgsOXX7QedakHReGQ9rJOS9EH7SF8dBNeDrA/QgTSRPGLigUeFJ
	4pACb2XIpxbYjSjcBd2iLjZoZugpuVHMQftTRnvhdnuyr0gdzAyq9johH1uhjYNC/do8bAdt5Px
	kcsH/nP7IEYNLG4PS/0v97dlyVLl2IQbZPohotzVF5BF3ZPm5xUyyI5lPXsqlwxBSq+7n8Henjb
	r1fkwgvWHIZ6KcM14lZye6q5XTcijeeoMUHwfVuqly3psQLHQVa2WD0yVMHzWvU3iysWLQ70uOq
	ttbsdSgh1dGVAIYLxht8HTF1pT5RgE8N9cQTbd+mKYxSgjFyeVrxFr+mdOeH4RM4HmZgLy/ZKYo
	NK4e8hSJNZxtR6OgVlSnY33T+2CJ98GbpwXoj525SWnboZCM2gmbpU+E9eAqJZBQ4uBVLDjq8Wt
	h1CFoMzZMlRnNyYYbAn/dhD3e6rISxGWHLr8WlCU58IJCS1axiB4p+KIsA88B1lprEHf0ZKw0bS
	lZXZylR4+PxiARms7nvuheCcpixt9FxvWOKa7D2xDOWuc9DdNsmGr9gbtZ8mTDQCA/HF8uUd8A7
	Bp95/4/mF3DvGcPeL5ewv4rTVyvfKfJaOV6DDFV7omfkdbxfkFcnxhj1142hnc9eX9sDKNclPLw
	I6u/qA32UAuP2bPQK4z9C2tW5gAHGxMrLBU+1
X-Received: by 2002:a17:90b:3850:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b9b3ac1c2dmr6421708a91.2.1797785622405;
        Sun, 20 Dec 2026 08:53:42 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143aa9sm3651060a12.13.2026.12.20.08.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:53:41 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Christoph Hellwig <hch@lst.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH blktests] nvme/085: test a file namespace on overlayfs
Date: Mon, 21 Dec 2026 00:53:22 +0800
Message-ID: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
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

overlayfs leaves the i_blkbits of its inodes at 0.  A target that takes
the block size of a file namespace from the inode reports an LBA data
size of 0 for a file on overlayfs, and the host hides the namespace:

  nvme nvme0: invalid LBA data size 0, skipping namespace

Back a namespace with a file on overlayfs and check that the host shows
it, with the size of the file and a logical block size of st_blksize,
capped at 4k.  The kernel fix is "nvmet: use vfs_getattr_nosec() for the
size and block size of file-ns".

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Tested on arm64 in a virtme-ng guest with nvme-loop, on nvme-7.5
(aa83af9da4f6) without and with [1], each with native NVMe multipath
on and off (nvme_core.multipath), 20 runs each.  Without [1] every run
fails:

  the host hides the namespace
  logical block size 512, expected 4096
  size 0, expected 1073741824

and the host logs "invalid LBA data size 0, skipping namespace".  Every
run with [1] passes.  make check is clean.

The test adds the namespace before connecting, as nvme/058 does, so
that the host finds it in its first scan.  Added after connecting, as
nvme/052 does, the namespace runs into the race that Nilay's fix [2]
closes: with [1], 18 of 40 such runs failed with "namespace ... not
created within 5 seconds", and with [2] on top, none of 40.

Keith's "nvme: test passthrough metadata with mixed memory data
vectors" [3] adds its test as nvme/084, so this one is nvme/085.

Claude Code (Claude Opus 5.5, an AI coding assistant) wrote this test
and ran it.  I reviewed it.

[1] https://lore.kernel.org/r/20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261002070249.338225-1-nilay@linux.ibm.com
[3] https://lore.kernel.org/r/20261215171524.2631442-1-kbusch@meta.com

 tests/nvme/085     | 84 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/nvme/085.out |  2 ++
 2 files changed, 86 insertions(+)
 create mode 100755 tests/nvme/085
 create mode 100644 tests/nvme/085.out

diff --git a/tests/nvme/085 b/tests/nvme/085
new file mode 100755
index 0000000..8151cdc
--- /dev/null
+++ b/tests/nvme/085
@@ -0,0 +1,84 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Chung-Wei Lan
+#
+# Test a namespace backed by a file on overlayfs. overlayfs leaves the
+# i_blkbits of its inodes at 0, so a target that takes the block size from
+# the inode reports an LBA data size of 0 and the host hides the namespace.
+# The target has to ask the file system, with getattr, for the size and the
+# block size.
+#
+# Regression test for patch "nvmet: use vfs_getattr_nosec() for the size and
+# block size of file-ns".
+
+. tests/nvme/rc
+
+DESCRIPTION="test a file namespace on overlayfs"
+QUICK=1
+
+requires() {
+	_nvme_requires
+	_have_driver overlay
+	_require_nvme_trtype_is_fabrics
+	_require_kernel_nvme_target
+}
+
+set_conditions() {
+	_set_nvme_trtype "$@"
+}
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	_setup_nvmet
+
+	local dir="${TMPDIR}/ovl"
+	local file uuid ns bs lbs size fsize
+
+	# The layers get a tmpfs of their own: TMPDIR may be on a file system
+	# that overlayfs can't use as its upper layer.
+	mkdir -p "${dir}/rw" "${dir}/merged"
+	mount -t tmpfs tmpfs "${dir}/rw"
+	mkdir "${dir}/rw/lower" "${dir}/rw/upper" "${dir}/rw/work"
+	mount -t overlay overlay \
+		-o "lowerdir=${dir}/rw/lower,upperdir=${dir}/rw/upper,workdir=${dir}/rw/work" \
+		"${dir}/merged"
+	file="${dir}/merged/img"
+	truncate -s "${NVME_IMG_SIZE}" "${file}"
+	fsize=$(stat -c %s "${file}")
+
+	# The LBA data size follows st_blksize, capped at 4k.
+	bs=$(stat -c %o "${file}")
+	if ((bs > 4096)); then
+		bs=4096
+	fi
+
+	# Add the namespace before connecting, so that the host finds it in its
+	# first scan. --no-wait-ns: a hidden namespace has no device node to
+	# wait for.
+	_nvmet_target_setup --blkdev none
+	uuid=$(_create_nvmet_ns --blkdev "${file}")
+	_nvme_connect_subsys --no-wait-ns
+
+	if _nvmf_wait_for_ns "${uuid}" created; then
+		ns=$(_find_nvme_ns "${uuid}")
+		if [[ "$(cat "/sys/block/${ns}/hidden")" != 0 ]]; then
+			echo "the host hides the namespace"
+		fi
+		lbs=$(cat "/sys/block/${ns}/queue/logical_block_size")
+		if ((lbs != bs)); then
+			echo "logical block size ${lbs}, expected ${bs}"
+		fi
+		size=$(($(cat "/sys/block/${ns}/size") * 512))
+		if ((size != fsize)); then
+			echo "size ${size}, expected ${fsize}"
+		fi
+	fi
+
+	_nvme_disconnect_subsys >> "${FULL}" 2>&1
+	_nvmet_target_cleanup
+
+	umount "${dir}/merged" "${dir}/rw"
+
+	echo "Test complete"
+}
diff --git a/tests/nvme/085.out b/tests/nvme/085.out
new file mode 100644
index 0000000..373fbd2
--- /dev/null
+++ b/tests/nvme/085.out
@@ -0,0 +1,2 @@
+Running nvme/085
+Test complete

base-commit: 3b78362fd99ca775730bbb1d575896af94d1dfd9
-- 
2.53.0

