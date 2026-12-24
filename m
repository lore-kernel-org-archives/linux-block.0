Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131278;
	b=gWziSpruvotYl05FUxMvpMSbIA5CpqJCFk/6qMrh+Okn5vATZvZM7AmUqjtlKK67hybj
	 R0kqq61h5C+dKeltEuhgX+7QAJEA7UnnAsjGMoN5/h7yLZqJxKkAhEdp6Zpmx9DLBNWg6
	 YP6DO2NjtoOmaWN2p8SCodvkznvmVgy7Rdfam2LffM333nBNnaL6pHp59m9veUHoZy1hd
	 NrPa0R9IEWK2XMrWI1LcDhijGtSCd6rhKU1lJgtnUHv0Vqd1ujPLob9o2qYTMTOVX3ews
	 WfNkAFBO+Ybi95PppL1jIpdufKuiRh3EFINYPYk+slD1U2DDQSHWgMUQqAJrK4b7qvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zJI7G4R3YqBkAaaUylp2YAo3Jzg3sQMQ0auZO0PJbI8=;
	b=1CKPd83n8ibr0CIk8wqxgBqDtopUlD9kUXbfC0HZHmonnTtDea0YWTBT43BMP9kEw8o2
	 NvFi74RXS+IWIhsOSjAKSdtWwbWi+uktLO6NLoH+mg7uPxY077807kQMMI31Hxrc2KNcO
	 5gtkUR1GIPpm4E1cEYGZzMZj6Jy+VSTP1hdUIJDxH+VG9T0Q5jY4qZIdKvZ0GXhjqwTaV
	 +hIgVhSrBlaqS/nLgSkxNsTmi9ow/AbVJzKosIKdJVNmmmflkWIOqUghxkVhPeTpigP1B
	 qOUJRATZjHsFtwdIxXoo34lPwyeaFxkyaDfvb9c39Q23tRW5SjfWs5lDe4R3FdOxNag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6f5dkNX;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99F0606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 16:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B99F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6f5dkNX
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f71f594fb7so5721835ad.0
        for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 08:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131277; x=1798736077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJI7G4R3YqBkAaaUylp2YAo3Jzg3sQMQ0auZO0PJbI8=;
        b=L6f5dkNXnEh5iE9HQnGHtTryWINmYFr/Su8qDwk4E8nA4ekPCvJkV272eoPphxnzwg
         wQIcOxsJZjr9nO/qo9SsqEWX8s13JQnb7/8ckTy7TPA90kP/MaV6iETWpz3iJBmp6DbV
         1bWw1iKRwSdAPI5Vu3d9H5cYrGa9wUZbGJb63BXjp3SeqM7IqD56XA4z8ir7P7ACef8H
         nkjnBRNIv1cC6o38sm+2WPjeiavFrr7Z+Cjlt1KWdTx7i6y1Qn/gnpc08XnTkU3+Xfng
         TLSUIfxLVWd9HQzyBlErhG6fPPeuYmQJj0hNRvqSi7jmbfQ5cG3DZqudb6uojWZGGJIv
         pRVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131277; x=1798736077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJI7G4R3YqBkAaaUylp2YAo3Jzg3sQMQ0auZO0PJbI8=;
        b=mvvBhwGvK1VbQTpGkH2tldTQPyZA98oxBca1Ha9ygATax26e/OGg+Z/8tnaucp4qRV
         DfEUsaYvOWGd8CW4mBztHlTkRHW5Xz4z6tWvE7HaXsekbE4B3Jqur7uhhA7qgGmjAfoj
         A6zPjCUc2ishAg3ovA6jZG5VFlRwhffPmmRcetyMv0hSynnDmdlKrJN5zTu36uN4e8CZ
         AO5dneqX9ItA5RizczW9XM0vFsdF4wjYc1O3W/ZkZrRT77IOtpf1iiI0oPyFEzPRce0f
         19m3vRFGhu/PdIUFnQivNYfSKl3m5FG8yvofVNjeCpVArKVSjXqtm94Qs81QGsJkoQqg
         2WEg==
X-Gm-Message-State: AB4q+uFsQJisX4Zfc8fpB/S4K1EaZX/+7J4Gm/waHctC776b5pIjUyqh
	sHgLhp/MFBifKWYMv4Vx+gDzKcu+UBWLjkiHOS8WmSxgwg8K+1gKJ8RC
X-Gm-Gg: AZFdTZcXlzV8K0r20TVpVZAgS4PnldHe323fKKEin9XHRkE549xKrztAXX84Ve5hHdc
	WC7yWXuQK1tRPi6KiJOQ/3YoZhTLcYb92Oue1O66bZ8tcCZ/YzPCmCmEuNS034uYtOnPD8qDvGo
	tBEFwpg3Jj1ANgaSqzmYe3OA+eipq9xdC4dfkOhgog5uxLKgRLOFsviXVE5CVu+mlA+amhn8OKM
	VD4f7OF0VbjiceB3AWwRMVr0QOJItvv/qlg4l8zJ3GVToTSFRvR8R6PahHhIN6YCjAC7PiIx/PA
	7C8vcFrl4EU1nCxzeeeObZRpQA5o4MwIn+h3Bd2DCEVvmkU/GCxfAeGa9E8jf/Zjr2xENlDe2nl
	PUBBbDEimvutUnJiTWbcAl96p+W2D7YmmutN8HKghrOH0Ez0J1EX8zWk/mP5DPa2ElD7Papjo/1
	GsDoF6oiKedc51ry9YsCNlXgGbjwGQrHNESJ9nNNbd8VNoXbr5JG9K2kMzB8rBqI0bySWkdKKdr
	0w+tfnpmUnsgsXaZllktuqx7v1HYIJtKckzQ+078hShRa2aZCBan4JsoxQWKnNssO5h20iIwWin
	C5Qo5ZJcyz+C1HKy9zfvjOkDizr2myAdwtAQE6kenLJ67m128FpUvOw2aKYosRSjZUnwUoq030d
	ufegLkla1yIEejJERTV72FioK/lDJsiQjDagCz3G626m+aM8UxGBHvlW1kM6YJiHStRPD
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr13697992a91.1.1798131277010;
        Thu, 24 Dec 2026 08:54:37 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (180-177-200-47.dynamic.kbronet.com.tw. [180.177.200.47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm24662238a91.13.2026.12.24.08.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:54:35 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Christoph Hellwig <hch@lst.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH blktests v2] nvme/085: test a file namespace on overlayfs
Date: Fri, 25 Dec 2026 00:54:14 +0800
Message-ID: <20261225-blktests-nvme-085-v2-1-zwwe1f@gmail.com>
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

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Changes in v2:
- Use long options for mkdir, mount, truncate and stat (Shin'ichiro).
- Skip the test without CONFIG_TMPFS, stop when a mount or truncate
  fails, and unmount in a cleanup function too.  When v1 was
  interrupted, both mounts and its temporary directory stayed behind.
  Sashiko's review of v1 pointed these out.
- Rebase on master (bf3b597fb2a5).

What the test checks is the same as in v1, so Soumyadip's Tested-by is
kept.

v1: https://lore.kernel.org/r/20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com

Tested on arm64 in a virtme-ng guest with nvme-loop, on nvme-7.5
(aa83af9da4f6) without and with [1], each with native NVMe multipath
on and off (nvme_core.multipath), 20 runs each.  Without [1] every run
fails:

  the host hides the namespace
  logical block size 512, expected 4096
  size 0, expected 1073741824

Every run with [1] passes.  The guest has the coreutils of Ubuntu
26.04 (uutils); 3 runs per kernel with GNU coreutils end the same way.
A failing mount or truncate, or Ctrl-C while the host is connected,
leaves no mount, temporary directory, subsystem or controller behind.
make check is clean.

Keith's "nvme: test passthrough metadata with mixed memory data
vectors" [2] adds its test as nvme/084, so this one stays nvme/085.

Claude Code (Claude Opus 5.5 for v1, Opus 5.6 for v2, an AI coding
assistant) wrote this test and ran it.  I reviewed it.

[1] https://lore.kernel.org/r/20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261215171524.2631442-1-kbusch@meta.com

 tests/nvme/085     | 92 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/nvme/085.out |  2 +
 2 files changed, 94 insertions(+)
 create mode 100755 tests/nvme/085
 create mode 100644 tests/nvme/085.out

diff --git a/tests/nvme/085 b/tests/nvme/085
new file mode 100755
index 0000000..8846193
--- /dev/null
+++ b/tests/nvme/085
@@ -0,0 +1,92 @@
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
+	_have_kernel_option TMPFS
+	_require_nvme_trtype_is_fabrics
+	_require_kernel_nvme_target
+}
+
+set_conditions() {
+	_set_nvme_trtype "$@"
+}
+
+cleanup_nvmet_overlay() {
+	_cleanup_nvmet
+	umount --quiet "${TMPDIR}/ovl/merged" "${TMPDIR}/ovl/rw"
+}
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	_setup_nvmet
+
+	local dir="${TMPDIR}/ovl"
+	local file opts uuid ns bs lbs size fsize
+
+	# The layers get a tmpfs of their own: TMPDIR may be on a file system
+	# that overlayfs can't use as its upper layer.
+	mkdir --parents "${dir}/rw" "${dir}/merged"
+	_register_test_cleanup cleanup_nvmet_overlay
+	mount --types tmpfs tmpfs "${dir}/rw" || return 1
+	mkdir "${dir}/rw/lower" "${dir}/rw/upper" "${dir}/rw/work"
+	opts="lowerdir=${dir}/rw/lower,upperdir=${dir}/rw/upper"
+	opts+=",workdir=${dir}/rw/work"
+	mount --types overlay --options "${opts}" overlay "${dir}/merged" ||
+		return 1
+	file="${dir}/merged/img"
+	truncate --size="${NVME_IMG_SIZE}" "${file}" || return 1
+	fsize=$(stat --format=%s "${file}")
+
+	# The LBA data size follows st_blksize, capped at 4k.
+	bs=$(stat --format=%o "${file}")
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

base-commit: bf3b597fb2a5e600044e2e8bccfeac84e29406a2
-- 
2.53.0

