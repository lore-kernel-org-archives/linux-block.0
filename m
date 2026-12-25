Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224384;
	b=xIrJRE56aSTykhuyHhljwz9z3fdnffgWb/NuTLMccDSrKEaoRgjkbT6Rydq3iyn+XNEd
	 kofgso/BLxA1ZKZ4+jBoSpmgoc21OWTuCJTxSOi88Tn8gRCHA7EuZ3swokTewu5d1yuPp
	 6Ym0v7sJ6eW+0IczBGf9O5JyQ5FGPQKWahjyWPie0ZTfR+LXUpqw82Ca+b4RrDezQGbgk
	 S+M0xked/v8BT81/Y9zsyUxG2WTax7jxLavNrX4bCC4+c0wz8LEw9kTzUlfriMtauXz7u
	 XZYdU7xUV399uJA6v6OogB6R99pcGHVBlW6WfCYdJxwVkgDLuMv39oqS22SHrygxboQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=245qgno82OLruIWGPDwBlXFNJXey2E8AilUa38hZUrU=;
	b=zR2Anq0+aCm1sNm8DnXSDZ2QGYTkk5WXUqjwODrlchGJDMaOjdBjtDVY1q34FqGwZ1ia
	 /OXCq16Gz+5gc8ArZEiwINCC6rbPJKYURbjlqobA5xrL3rBuZQRQNCyMwGKtDok8lA3xn
	 Y9n4hOK9TfXblov58ipJl7Tcz97Tk088SArSKE7JzA2vbcpAtxe7Su8ToFbD2JbFb/gxI
	 X063b4/SI0QDc0R1QX2C0JV6mLbqdergHJeOs24/X233gFj2f20rg8jA0sOyWDCWzKnah
	 MBl0hV2nV2Sz9Go8Ur9YliLCsjGA38u1kcweQSF/ErxQU6+uOdP5fLPchkQyrxaHqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=CwClBkkP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72425606A31A
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 18:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72425606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=CwClBkkP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26184855e9.2
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 10:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798224383; x=1798829183; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=245qgno82OLruIWGPDwBlXFNJXey2E8AilUa38hZUrU=;
        b=CwClBkkPgoZ+jC5FcIhpRdxpTu5mY/c4S4HvZ+IMeLbmJVEH29C5BO61wFQ75QuJjl
         m0DhLw4rzQ6WjafvAXmN5+WOXRGbZUUsvLXdbZkjmebdwc0r2ZKKTYCWDBslJgVwqAVE
         YdXBiUaPS6tccQnu/8SaPK03EukRsLpt5q3zX8tWk/x5qnExBkVc4ij67NxCU8nm02fk
         iKsn9yP7UncMOVMITaKViRZHc0mJYtUrqNrA0ivydtXLtUli4Dcm21mv1F16jTY1aEDj
         bES05mrJar7EVEa5KwKkit+RKA3cUw11TQxPNweE4TzwlZJR1nETu7FZ+CtXHTXe/GZB
         tGpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224383; x=1798829183;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=245qgno82OLruIWGPDwBlXFNJXey2E8AilUa38hZUrU=;
        b=y1QgHbsZlv9tDvpX5CpPR1Zm7JFauquKx6sMPKuZl+fGa4sRLJ3OyZFkiwKPQZf+oj
         jnOHDUDPJisEXdw2nZfBB44kCZwtchUCkELzMtYYAwNigWNqrrWl6EiiLAyidwr6h/Z5
         lIQ2UCNtmO95UsBR3k5cKMznmTJ5s9ZuOveyzVURt1rAN6MaqaaoH7FNV0elU1yVelEd
         5nBhY+h/5vywQTN7e9iZWogWkG5D905MQi8PV3Hv6FRacApY7dU8MYPD/zWsG9kf9jl/
         Th8DZBQ/WJtpV2C7cE5VmAq7EGWh8MV55MjDlvuLpYONx4SULhPK535CMlTVITN5UQoF
         QFMg==
X-Gm-Message-State: AB4q+uH8KRptF0xvYD3O6v1HGRVAnz/mXDYZLHedvVdrLLGRyd0C2lPn
	21bLBh0dKjlwUozqb6BO0HeKxNI8nTqBsjHVW+R+T02rvb5kj99VVXM2tyKSD4eHZ9zVT0bDZVV
	/Eahlu7mVyYN5
X-Gm-Gg: AZFdTZf4uvW5WzY4z15lg4lUwdNYetwuY1n2LlMHXq7cGJuz/9+YIEtJuZUDjZT37Fh
	6BChZl03gkNiEHzxWlWVmQtFbEkcQ69bcxyjFxjn1slj4piHm9T4OThvNG90BaJJUmPZfTJyaFm
	i++YdzwI88umeok5JXQ5v2rnPyr5FiQ37NtL/hGbMQH9vktnBwo61+yKMosV8z3coKGUXR4kvI8
	l/QgjxrNmcf375LLuOgtICglM+/od7wt/FrZxczjA6gwzXGWLn8DgADb5sXb/myD3Sa2Brei1Bj
	xD6MUgqkgxudtRjKUG6edukoNW6jmt+YhQ5/8K+kuOzGN0DBwZR0WMwW0A7HxNYDBzCAbIubORC
	07iYQ4ks2Gt3lFgRYOWFNBGMcEvGdWjLIFO1dR9LZyqlUC1p9FZ12S0L1jI1cdorQSK4XsKyTHo
	UZk6GakrWUTCA3D0csePt5xK9J5eFxtk6ATEKJ83s6CdqHNBA7gwXij2fQr7h233wTVi3mJyuLV
	UweJzHYaNxqH4ANQ5n9vHbjg1lbhkntlr2xeKKDq9vFDEUumJjrUIVo35CsgTXkAqS6VK+1CrQN
	U3RoYnghTnm7M6xY8XP/ZMLK9dGgr/z8O+SPWyoWv0hdF13gfWQ4RHaivXsd5/6MnuGx+wEATt2
	q8pt8IKq1C9swXtdx0NpOaQ==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:c862:b807 with SMTP id 5b1f17b1804b1-4bdcf8ba12emr197997175e9.8.1798224382936;
        Fri, 25 Dec 2026 10:46:22 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm19139192f8f.22.2026.12.25.10.46.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:46:22 -0800 (PST)
Date: Fri, 25 Dec 2026 19:46:21 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: dm-devel@lists.linux.dev
Subject: [RFC PATCH blktests 2/4] dm/004: test SEEK_DATA and SEEK_HOLE on
 device-mapper devices
Message-ID: <0482a12db29c7f70b6532d3b5e83367289573dbc.1798222590.git.lars.ellenberg@linbit.com>
Mail-Followup-To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	dm-devel@lists.linux.dev
References: <cover.1798222590.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798222590.git.lars.ellenberg@linbit.com>

Linear targets over sparse loop devices, with an error target in
between, check the target walk of the dm core: a hole across a target
boundary, SEEK_HOLE past a target without holes, buffered writes,
discard, a stacked dm device, a table reload, a linear target over a
device without hole support (null_blk), zero targets as holes, and a
table without a hole-aware target, which does not support the query.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 tests/dm/004     | 128 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/dm/004.out |  59 ++++++++++++++++++++++
 2 files changed, 187 insertions(+)
 create mode 100755 tests/dm/004
 create mode 100644 tests/dm/004.out

diff --git a/tests/dm/004 b/tests/dm/004
new file mode 100755
index 0000000..27c5880
--- /dev/null
+++ b/tests/dm/004
@@ -0,0 +1,128 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Lars Ellenberg
+#
+# Test lseek(SEEK_DATA) and lseek(SEEK_HOLE) on device-mapper devices. A table
+# of linear targets over sparse loop devices, with an error target in between,
+# reports the holes of the loop devices. A hole continues across a target
+# boundary, a target without hole support is data, and SEEK_HOLE continues
+# into the next target when a target has no hole. The answer follows buffered
+# writes, discards, a stacked dm device and a table reload. A linear target
+# over a device without hole support is data. A zero target is a hole. A
+# table in which no target reports holes does not support the query.
+
+. tests/dm/rc
+. common/null_blk
+
+DESCRIPTION="check SEEK_DATA and SEEK_HOLE on device-mapper devices"
+QUICK=1
+
+requires() {
+	_have_program xfs_io
+	_have_null_blk
+	_have_driver loop
+	_have_driver dm-zero
+}
+
+seek_map() {
+	xfs_io -r -c "seek -a -r 0" "$1" | sed 1d
+}
+
+seek_one() {
+	xfs_io -r -c "seek $2 $3" "$1" | sed 1d
+}
+
+test() {
+	local img_a img_b loop_a loop_b dev=/dev/mapper/blktests-seek
+	local top=/dev/mapper/blktests-seek-top MiB=$((1 << 20))
+
+	echo "Running ${TEST_NAME}"
+
+	if ! _init_null_blk nr_devices=1 gb=1; then
+		return 1
+	fi
+
+	mkdir "$TMPDIR/tmpfs"
+	mount --types tmpfs testfs "$TMPDIR/tmpfs"
+	img_a="$TMPDIR/tmpfs/a"
+	img_b="$TMPDIR/tmpfs/b"
+	truncate -s 16M "$img_a" "$img_b"
+	xfs_io -c "pwrite -q 0 1M" -c "pwrite -q 4M 1M" "$img_a"
+	xfs_io -c "pwrite -q 6M 1M" "$img_b"
+	loop_a="$(losetup -f --show "$img_a")"
+	loop_b="$(losetup -f --show "$img_b")"
+
+	# 0-8M: a[0-8M], 8-16M: b[4-12M], 16-17M: error, 17-21M: a[8-12M]
+	dmsetup create blktests-seek <<-EOT
+		0 16384 linear $loop_a 0
+		16384 16384 linear $loop_b 8192
+		32768 2048 error
+		34816 8192 linear $loop_a 16384
+	EOT
+	udevadm settle
+
+	if xfs_io -r -c "seek -d 0" "$dev" 2>&1 | grep -Eq "Invalid argument|Operation not supported"; then
+		SKIP_REASONS+=("kernel does not support SEEK_DATA on dm devices")
+	else
+		echo "linear targets over loop devices"
+		seek_map "$dev"
+		seek_one "$dev" -d $((5 * MiB + 1))
+		seek_one "$dev" -h $((16 * MiB + 512))
+
+		echo "buffered write at 12M, not written back"
+		xfs_io -c "pwrite -q $((12 * MiB)) 4k" "$dev"
+		seek_map "$dev"
+		sync "$dev"
+
+		echo "discard at 12M"
+		blkdiscard -o $((12 * MiB)) -l "$MiB" "$dev"
+		seek_map "$dev"
+
+		echo "linear over the dm device, offset 4M, length 16M"
+		dmsetup create blktests-seek-top \
+			--table "0 32768 linear $dev 8192"
+		udevadm settle
+		seek_map "$top"
+		dmsetup remove blktests-seek-top
+
+		echo "table reload, 8-16M: b[0-8M]"
+		dmsetup reload blktests-seek <<-EOT
+			0 16384 linear $loop_a 0
+			16384 16384 linear $loop_b 0
+			32768 2048 error
+			34816 8192 linear $loop_a 16384
+		EOT
+		dmsetup resume blktests-seek
+		seek_map "$dev"
+
+		echo "linear over null_blk without hole support"
+		dmsetup reload blktests-seek <<-EOT
+			0 2048 linear $loop_a 2048
+			2048 2048 linear /dev/nullb0 0
+		EOT
+		dmsetup resume blktests-seek
+		seek_map "$dev"
+
+		echo "zero targets, 0-1M: a[3-4M], 2-3M: a[4-5M]"
+		dmsetup reload blktests-seek <<-EOT
+			0 2048 linear $loop_a 6144
+			2048 2048 zero
+			4096 2048 linear $loop_a 8192
+			6144 2048 zero
+		EOT
+		dmsetup resume blktests-seek
+		seek_map "$dev"
+
+		echo "table without a hole-aware target"
+		dmsetup reload blktests-seek --table "0 2048 error"
+		dmsetup resume blktests-seek
+		udevadm settle
+		xfs_io -r -c "seek -d 0" "$dev" 2>&1 | sed 1d
+	fi
+
+	dmsetup remove blktests-seek
+	losetup -d "$loop_a" "$loop_b"
+	umount --lazy "$TMPDIR/tmpfs"
+	_exit_null_blk
+	echo "Test complete"
+}
diff --git a/tests/dm/004.out b/tests/dm/004.out
new file mode 100644
index 0000000..8814828
--- /dev/null
+++ b/tests/dm/004.out
@@ -0,0 +1,59 @@
+Running dm/004
+linear targets over loop devices
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	10485760
+HOLE	11534336
+DATA	16777216
+HOLE	17825792
+DATA	10485760
+HOLE	17825792
+buffered write at 12M, not written back
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	10485760
+HOLE	11534336
+DATA	12582912
+HOLE	12587008
+DATA	16777216
+HOLE	17825792
+discard at 12M
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	10485760
+HOLE	11534336
+DATA	16777216
+HOLE	17825792
+linear over the dm device, offset 4M, length 16M
+DATA	0
+HOLE	1048576
+DATA	6291456
+HOLE	7340032
+DATA	12582912
+HOLE	13631488
+table reload, 8-16M: b[0-8M]
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	5242880
+DATA	14680064
+HOLE	15728640
+DATA	16777216
+HOLE	17825792
+linear over null_blk without hole support
+HOLE	0
+DATA	1048576
+HOLE	2097152
+zero targets, 0-1M: a[3-4M], 2-3M: a[4-5M]
+HOLE	0
+DATA	2097152
+HOLE	3145728
+table without a hole-aware target
+ERR	0	Operation not supported
+Test complete
-- 
2.53.0

