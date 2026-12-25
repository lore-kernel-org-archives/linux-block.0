Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224397;
	b=jq2KhJPw6TX3+WT+i4vxKPiMvcH1vhS7yKTKnp3260Lrv/3ydFf+8ZP5WJ8dIqilTXfv
	 /cXJ0cgPesnoEl0z3tzxq9Hm2RQUk3tSt6IWmA6wEw/24UURQFcj1x0smKTWsM/28ojAG
	 8CrqMB/cf4W+vVG+k03S5M+9nDSMIyZ63XZnOCA3AQ0qonE6CLh1pks8bepk4kuB52Dlp
	 wnwD7fbmIBVVCLxymBH2iSOJ+NHaaM84QZmUo1/5y3O8nKN+kV0S4wXWn0iMxKuQ9APz2
	 MFF8Et3+zcsSJuTMsOF3GVjh9ZzpJrhxVLRAZKOMuCBcQx5Fhd8Wan8mEh8Iq0vErKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lG4pipvTEaU9by+QS1KBUymYReWK9XAUcPAWOqYJYIw=;
	b=TXDOKJwD4v9xqBIj5eQZuhA8COI0SPF2hNUDh28RIVBTo4DHC+8zp1eEzTOn4jLJiOaN
	 1yZfXIAVCnaPtJJD7LB7y88fHwk2QIpE9TC2U9R8ax231pEe8PEiRHjXAvuLRBxWfb79E
	 dwKtHCfB/cNp18+HsVUtG2oW3GAarUT3OOcjrtozw2WgeUg/zK45i8c3HcXpw+58IlUo6
	 mchVk3I1dPU7ef+HGbZUDXmdOh+ii6TfIpmD6Gwc+GM78uiDXE/vZQP/ldIr7Xe9XviLT
	 Fb0hrEkJV+JqmtCj+ph2Nye/lKrYrn2zpVvbEddvQBR6++Y48A9mSHe1Ruc4DCopkWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="L7ao/urD";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D58606A31A
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 18:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=L7ao/urD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f14c448f17so858724f8f.1
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 10:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798224395; x=1798829195; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lG4pipvTEaU9by+QS1KBUymYReWK9XAUcPAWOqYJYIw=;
        b=L7ao/urDZtsgFCRaTWY2TUFTZF7aJ/xpPTwUfyyvmT7uHo4h5B6PskwJ3DeXaB0ZUE
         vIJSna89sp30fs5QDXkprSUqztjwwIjCnTisnBKU+9GuzDA0suM55ipZF6R+sEH2lnMx
         EpK4rBqrKir2K8MpAFCYyZqbGotl7nvlp6yFvfBWTmsCdyo/xXlDc4I1X2nZdF94Klld
         OQzrcYn2DlK0fJ/s/XKgoOjeN+cAs38fNn6YHzzMuxzI1TCDJ9CGrlr35oM7nbDhmHrs
         GI3ipzOugYeGsiGJcJYztqXI78+Pu1LRultEmcv5S1mUWXPCqckHzs0RsZhRWzWpQHK0
         OUpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224395; x=1798829195;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lG4pipvTEaU9by+QS1KBUymYReWK9XAUcPAWOqYJYIw=;
        b=Its/dK5HJCSLC0Ruwr/oDDoPP13WzchVkqSoVwZjzzwJQpAlasgyb7jVUVDOizChfq
         ZhvkdyCc1NzQsZC/I5Z0+GxIwMXV0KmC/8+EHbzzwVUtzHEYLT3FSddBKXf2jChgsZzk
         5QDX75Pvm7Vkz5eRJZjeFWTsT8e5XdRc6pfmyuW26QeZIjAmzOCBxxg3YQzv4RM9Rx4/
         RWbovb4ADRy08IoJkva3sWiSRkgHYa3aGpX7fCmIrkr5AbQNU97+/r2eeY9pXYmRim+3
         2cbSRC+KBrcX/0eZhh/2VYqzuErv5fCTU5vPXJMrkyULjq28alpqDXjlW0XaBW4l2d2H
         slNQ==
X-Gm-Message-State: AB4q+uF6hm0qS3QTeck6HCP6+hxjn5Xg1pamujVS4/ue4rC+YvJ/nZHv
	YVFclFXojUlpiJ8CchwD/6fX+oNcfqa+dGWL8Eyh/hh2B6c1koc09gCvvdOBI/dFWBYrpWYqQvj
	TDKNqdUUgGIaE
X-Gm-Gg: AZFdTZe58kFHp2FzrmLDX3M5rQZbPBpTA+kQeHE9tTuBgMwSmqENayPml18poGeYMWh
	Xz1Y3TK53/KFNQBXlEoJTGUYKK1CVNfm9RluVzSDdQKLkhYZwt27JyfvYdi5iixybSXBkmWhPCE
	Yq0QfZPcibTUhhm7PCSBwDP1jSdqn+vD1jJSmPFQ3jRZvtL3LZbUexMt0EITLWirD/dNJTs/X6V
	PW+LhInJIFYiUACUDjCwS704wq76YM+bOS3ZLXBwYaiB4Vwb5ZLNNLRz9e0rE3iA06BogOjXMVx
	gPYsqWbcKedRcjoTkGF5mgWvLFsVtZ53PyuoIlrd9kx2bSatUTznJQJ42YeL1ev4ZGvy3exx5L2
	llyU3nVAZ1ReuYNiMhULorKWFFTaE8+Prl1wbk4UO1loQhpoXkugy2Z+HWNh2mCjP2CDH1rsN6u
	h4utPtnhVECy1TzDLaPHjpwgJBPNCJtVsmdTSQqJSIN0WBxfMLceJpVkTIki9M9w20e7EW9oKFv
	Lkx0hyx9nZUIwuVprtmJ6996MJAV1WAhCpBpObGK1c0kVJM3Rtod1o3rOtIr84AOHSYMLn2ZVkc
	a2cod3DDyFrps9mRZvW3L8IAFfyAY6bPxhh+oN9BVwq0UQJI0EhyRL1Yh18y6hLWo7mrPDe358a
	TcHO/2CFeU/Hu5hkCVEQZVg==
X-Received: by 2002:a05:6000:2994:10b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4eff7c21a04mr18986529f8f.21.1798224394966;
        Fri, 25 Dec 2026 10:46:34 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm18945995f8f.39.2026.12.25.10.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:46:34 -0800 (PST)
Date: Fri, 25 Dec 2026 19:46:34 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: dm-devel@lists.linux.dev
Subject: [RFC PATCH blktests 4/4] block/054: test SEEK_DATA and SEEK_HOLE on
 null_blk devices
Message-ID: <6156c20739c1fa742eab7201b353d00b793ab13b.1798222590.git.lars.ellenberg@linbit.com>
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

Check lseek(SEEK_DATA/SEEK_HOLE) on memory-backed null_blk devices:
written blocks are data, unwritten and discarded blocks are holes, blocks
in the write cache and bad blocks are data. Devices without memory
backing, and zoned devices, return EINVAL or EOPNOTSUPP.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 tests/block/054     | 127 ++++++++++++++++++++++++++++++++++++++++++++
 tests/block/054.out |  45 ++++++++++++++++
 2 files changed, 172 insertions(+)
 create mode 100755 tests/block/054
 create mode 100644 tests/block/054.out

diff --git a/tests/block/054 b/tests/block/054
new file mode 100755
index 0000000..0c71de2
--- /dev/null
+++ b/tests/block/054
@@ -0,0 +1,127 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Lars Ellenberg
+#
+# Test lseek(SEEK_DATA) and lseek(SEEK_HOLE) on memory-backed null_blk
+# devices. Written blocks are data, unwritten and discarded blocks are holes,
+# with 4096 and 512 byte blocks. Blocks in the write cache are data, and bad
+# blocks are data because reads of them fail. Zoned and non-memory-backed
+# devices do not support SEEK_DATA.
+
+. tests/block/rc
+. common/null_blk
+
+DESCRIPTION="check SEEK_DATA and SEEK_HOLE on null_blk devices"
+QUICK=1
+
+requires() {
+	_have_program xfs_io
+	_have_null_blk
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
+seek_unsupported() {
+	if ! xfs_io -r -c "seek -d 0" "$1" 2>&1 |
+			grep -Eq "Invalid argument|Operation not supported"; then
+		echo "$1: SEEK_DATA does not fail with EINVAL or EOPNOTSUPP"
+	fi
+}
+
+# Write $3 bytes at offset $2 to device $1, bypassing the page cache.
+write_direct() {
+	xfs_io -d -c "pwrite -q -b $3 $2 $3" "$1"
+}
+
+test() {
+	local dev=/dev/seek0 KiB=1024 MiB=$((1 << 20))
+
+	echo "Running ${TEST_NAME}"
+
+	_remove_null_blk_devices
+	if ! _configure_null_blk seek0 size=16 memory_backed=1 discard=1 \
+			blocksize=4096 badblocks_once=1 power=1; then
+		return 1
+	fi
+
+	if xfs_io -r -c "seek -d 0" "$dev" 2>&1 | grep -Eq "Invalid argument|Operation not supported"; then
+		SKIP_REASONS+=("kernel does not support SEEK_DATA on null_blk")
+		_exit_null_blk
+		return
+	fi
+
+	echo "empty device"
+	seek_map "$dev"
+
+	echo "writes at 1M and 8M, unaligned offsets"
+	write_direct "$dev" "$MiB" $((4 * KiB))
+	write_direct "$dev" $((8 * MiB)) $((64 * KiB))
+	seek_map "$dev"
+	seek_one "$dev" -d $((MiB + 1))
+	seek_one "$dev" -h $((MiB + 1))
+	seek_one "$dev" -d $((MiB + 4 * KiB))
+
+	echo "discard at 8M"
+	blkdiscard -o $((8 * MiB)) -l $((32 * KiB)) "$dev"
+	seek_map "$dev"
+
+	echo "bad blocks at 2M, before and after a read"
+	echo "+4096-4103" > /sys/kernel/config/nullb/seek0/badblocks
+	seek_map "$dev"
+	seek_one "$dev" -d $((MiB + 4 * KiB))
+	dd if="$dev" of=/dev/null bs=4k skip=512 count=1 iflag=direct \
+		status=none 2>/dev/null
+	seek_map "$dev"
+
+	echo 0 > /sys/kernel/config/nullb/seek0/power
+	rmdir /sys/kernel/config/nullb/seek0
+
+	echo "block size 512"
+	if ! _configure_null_blk seek0 size=16 memory_backed=1 blocksize=512 \
+			power=1; then
+		return 1
+	fi
+	write_direct "$dev" $((3 * MiB)) 512
+	seek_map "$dev"
+	echo 0 > /sys/kernel/config/nullb/seek0/power
+	rmdir /sys/kernel/config/nullb/seek0
+
+	echo "write cache"
+	if ! _configure_null_blk seek0 size=16 memory_backed=1 cache_size=1 \
+			power=1; then
+		return 1
+	fi
+	write_direct "$dev" $((5 * MiB)) $((4 * KiB))
+	seek_map "$dev"
+	xfs_io -c fsync "$dev"
+	seek_map "$dev"
+	echo 0 > /sys/kernel/config/nullb/seek0/power
+	rmdir /sys/kernel/config/nullb/seek0
+
+	echo "not memory-backed, zoned"
+	if ! _configure_null_blk seek0 size=16 power=1; then
+		return 1
+	fi
+	seek_unsupported "$dev"
+	echo 0 > /sys/kernel/config/nullb/seek0/power
+	rmdir /sys/kernel/config/nullb/seek0
+
+	if _check_kernel_option BLK_DEV_ZONED; then
+		if ! _configure_null_blk seek0 size=16 memory_backed=1 \
+				zoned=1 zone_size=4 power=1; then
+			return 1
+		fi
+		seek_unsupported "$dev"
+		echo 0 > /sys/kernel/config/nullb/seek0/power
+		rmdir /sys/kernel/config/nullb/seek0
+	fi
+
+	_exit_null_blk
+	echo "Test complete"
+}
diff --git a/tests/block/054.out b/tests/block/054.out
new file mode 100644
index 0000000..1340f1e
--- /dev/null
+++ b/tests/block/054.out
@@ -0,0 +1,45 @@
+Running block/054
+empty device
+HOLE	0
+writes at 1M and 8M, unaligned offsets
+HOLE	0
+DATA	1048576
+HOLE	1052672
+DATA	8388608
+HOLE	8454144
+DATA	1048577
+HOLE	1052672
+DATA	8388608
+discard at 8M
+HOLE	0
+DATA	1048576
+HOLE	1052672
+DATA	8421376
+HOLE	8454144
+bad blocks at 2M, before and after a read
+HOLE	0
+DATA	1048576
+HOLE	1052672
+DATA	2097152
+HOLE	2101248
+DATA	8421376
+HOLE	8454144
+DATA	2097152
+HOLE	0
+DATA	1048576
+HOLE	1052672
+DATA	8421376
+HOLE	8454144
+block size 512
+HOLE	0
+DATA	3145728
+HOLE	3146240
+write cache
+HOLE	0
+DATA	5242880
+HOLE	5246976
+HOLE	0
+DATA	5242880
+HOLE	5246976
+not memory-backed, zoned
+Test complete
-- 
2.53.0

