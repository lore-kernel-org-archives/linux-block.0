Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224391;
	b=GuuCpbPMSKtFqIS9bllEbc3mrfBdaYdFek/m4XkSUtkDPzN3UknNygGqTwvGfgn3fIbH
	 kHTmsgUOu3FbTF6DsD7thfMY/D2X8chz7h7UbScn6EadOk+8NU/gUYp0JbhXzqBDndSan
	 kRm4FSDlcKq1wSVXXPfQd8Av8yXfu3LSgOMnTLQPRY7IYpylZRjFqeHyA147oIQthDaq8
	 eNxYr55X6c/J1oJOwKSpTOBZdcf2saGhpWhyW464xTsxKU7p5rdg1kgclX0ArKazOUerx
	 H6vMH7R5+mi50+wpuuF42j4srjNYY4l/5G3ZxslElYC992imfyW34KT/WYGdJ8OcwQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YyYI9pMTk9trsfbqzNWcwp5uxoIx8W3gj4oA0jqaDhU=;
	b=0cSVELQFdFtwvrFv4PGxtYW35C2JfCgl0LhYqWEQNbdLZhQp4TBLfiVdCTzgJBir2fOe
	 +6LFSGv+iyuiLpIIeBD+RdfKupZe7ZVwRirat0nHzd5ffX7Y4uN7z8KE/Ccpv5lJS8IRf
	 PSb10EA1a/nHr519bswYogTauag01jRJ5FEU4MihDeRi19v33OvteuoYqF/JQ3t5cvgRC
	 2wjsiWp1Hcr4a/31nXTHrBE2Wqk1WR8femZj5/m9U8OfTGmDsNjjIY0Hetgs7jZor2V6F
	 1Vx6eVMRYNZF/rkRpWACbNEHenetYlzqo3kcY330l0k6LbuSier9YAwj0/T4ccyyl+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=bZlEwOlU;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C840606A31F
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 18:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C840606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=bZlEwOlU
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so33394345e9.1
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 10:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798224389; x=1798829189; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyYI9pMTk9trsfbqzNWcwp5uxoIx8W3gj4oA0jqaDhU=;
        b=bZlEwOlUOhoN4Ukn4XGo7cC8N9IZCo5f8NgPRkX1r7Cmu/Kb1RKjkTyvm7Sb60qVlN
         x3Mu0I9uahDMcm4Hf3ODf1BX8XD7od7jJ/fCAAvo1/CSDwgi9vQ2fTBWyHq6cd1Jerff
         xschfBWrd701JAMIqn0hURnBD5i1N/zG4I56JQCd09sZ/rglFZnxQdMY1zlxGR+F/JUo
         bNZLUYMfcwJI2bOciEM6+YpvIpmHC/n686/FHBP4MYBFc9pH2iJSg9UMSTgS96T4go/U
         9/DsKer8OmLxMK4Dbz1YBizkjktZwZTQehcZRSNOfrmfGZ78c+FFiIsNP5rYDah60Zjb
         H5zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224389; x=1798829189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YyYI9pMTk9trsfbqzNWcwp5uxoIx8W3gj4oA0jqaDhU=;
        b=YA98dzsd5UTKtVXw4lkQAWvqQ9N+mRO4xSx135pkKkHJp6nwyl9c4if6B7uXaoPq5W
         XXgn+E0VEnLtjeh+ubK5uOChLJ9Htpvqd/6uptXSjHmIydDZAW2fOlnx3Q1+tBjCjWsK
         SEZVYpHDvvEkmf7t0Dgx8YPPLggn1QEPO/zMeqEfkMcVtQYB84Tk/u3EsB5xG60jD75m
         ZKkB9hG6vIM7v6PbeQe0gHRtoEhDMlh9eKoxE8F7Fb3G0bA1lvMSxUG7JElLKR1YEfMD
         1J05yWzYljoIwK1ZkEqA9LwMHcnUZBG9U2usoMV+a9Kpmi+krU/Vu+lSwMBulGRpZtxZ
         B3fQ==
X-Gm-Message-State: AB4q+uHUUjO5fIteG0kCumQ1FNYsQjBZZ+5KYa1XS44PtjneI/laBvrF
	4kLzR5Xqh4lkEvGihVJwxVoSCT1zIugcoVJvBxlIyZBIyd0t0pJdjoX6RuJkoeTempFo40Tn/Ci
	WSSYRVqmkNzUA
X-Gm-Gg: AZFdTZdmBUckQLEDOYgNeOgk/R54gUO7RFgVdyHRS6X1GDmGqj8ZJ2HItLNO9EpZgNa
	d/N2qhJ4H0eZRZJ+VGMf4BFEmzkQqYPlg82u9f0vV4z+sMH4Y2PtDaLmt6YKt9kJw2gmSiPxaKT
	5qVQnKu35j35S6ofZDUwkesz6fYHI9Jf+HrFSnzfVI9IarZoPStJ04DEBexqE946E5nh4pGsKmy
	bS3krw7Qss4TDxZ7UVkmXdZ5AdVILPRQxNjbuRcscbeU5Q78HmosXdm5iwIqnT2FXEdpZFFj3Z9
	yL3YAevOwxGsWrSh0prBF+DC3InONX5t+CO/rZsM4F+nCbc+eEt+1rLRjOd3iMvrY7PtLknREwb
	EK7ZtjetkjYq6bB60Kd+sASCazUNf/c6u5GI1Swx4C/C8oUnJBZjJrT37v4AF6iPHJ1hENDL6ZF
	vbBV026IS5WiIbL8qQnv1N8jZwZoezzLBmsLff+Yx2mUK1RY1tMrUzODkQwQmWjhOyr3AtVh0t6
	255ZRuTycYj0ahdeKAEF4smnVfM9xxQool09AYplUf89XWwx3RouEYDRzYH44CFj77tw0iconcg
	1pKjj1IFCwmNfPNAOTkxozDsrL6QUCbQfBuxIX1ZovdtJjDll1x5fBxZIuzRezMJGL8A0cDIEJD
	vPVHhK8gRCghHZl0hY73rxQ==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr191366135e9.23.1798224388765;
        Fri, 25 Dec 2026 10:46:28 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm45426674f8f.56.2026.12.25.10.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:46:28 -0800 (PST)
Date: Fri, 25 Dec 2026 19:46:27 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: linux-block@vger.kernel.org,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: dm-devel@lists.linux.dev
Subject: [RFC PATCH blktests 3/4] dm/005: test SEEK_DATA and SEEK_HOLE on
 dm-thin devices
Message-ID: <05cc6b2dfdd67971f395c2ac2ca3ff6a276a782d.1798222590.git.lars.ellenberg@linbit.com>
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

A thin device over loop devices on tmpfs: an empty device, partial block
writes, a mapped range across several btree leaves, buffered writes,
discard, a snapshot, and an external origin whose holes show through
unmapped blocks.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 tests/dm/005     | 104 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/dm/005.out |  49 ++++++++++++++++++++++
 2 files changed, 153 insertions(+)
 create mode 100755 tests/dm/005
 create mode 100644 tests/dm/005.out

diff --git a/tests/dm/005 b/tests/dm/005
new file mode 100755
index 0000000..77dd1dd
--- /dev/null
+++ b/tests/dm/005
@@ -0,0 +1,104 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Lars Ellenberg
+#
+# Test lseek(SEEK_DATA) and lseek(SEEK_HOLE) on dm-thin devices. Unmapped
+# thin blocks are holes, mapped blocks are data. The test covers partial
+# block writes, a mapped range that spans several btree leaves, buffered
+# writes, discard, a snapshot, and an external origin whose holes show
+# through unmapped blocks.
+
+. tests/dm/rc
+
+DESCRIPTION="check SEEK_DATA and SEEK_HOLE on dm-thin devices"
+QUICK=1
+
+requires() {
+	_have_program xfs_io
+	_have_driver dm-thin-pool
+	_have_driver loop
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
+	local dir="$TMPDIR/tmpfs" meta data origin pool=/dev/mapper/blktests-pool
+	local thin=/dev/mapper/blktests-thin MiB=$((1 << 20))
+
+	echo "Running ${TEST_NAME}"
+
+	mkdir "$dir"
+	mount --types tmpfs testfs "$dir"
+	truncate -s 4M "$dir/meta"
+	truncate -s 128M "$dir/data"
+	truncate -s 8M "$dir/origin"
+	xfs_io -c "pwrite -q 0 1M" "$dir/origin"
+	meta="$(losetup -f --show "$dir/meta")"
+	data="$(losetup -f --show "$dir/data")"
+	origin="$(losetup -f --show "$dir/origin")"
+
+	# 64 KiB thin blocks
+	dmsetup create blktests-pool \
+		--table "0 262144 thin-pool $meta $data 128 0"
+	dmsetup message "$pool" 0 "create_thin 0"
+	dmsetup create blktests-thin0 --table "0 131072 thin $pool 0"
+	udevadm settle
+
+	if xfs_io -r -c "seek -d 0" "${thin}0" 2>&1 |
+			grep -Eq "Invalid argument|Operation not supported"; then
+		SKIP_REASONS+=("kernel does not support SEEK_DATA on dm-thin")
+	else
+		echo "empty thin device"
+		seek_map "${thin}0"
+
+		echo "direct writes at 1M, 3M+100K, and 32M at 16M"
+		xfs_io -d -c "pwrite -q $MiB 4k" \
+			-c "pwrite -q $((3 * MiB + 100 * 1024)) 8k" \
+			-c "pwrite -q -b 1M $((16 * MiB)) 32M" "${thin}0"
+		seek_map "${thin}0"
+		seek_one "${thin}0" -h $((16 * MiB + 12345))
+		seek_one "${thin}0" -d $((MiB + 64 * 1024 + 1))
+
+		echo "buffered write at 56M, not written back"
+		xfs_io -c "pwrite -q $((56 * MiB)) 4k" "${thin}0"
+		seek_map "${thin}0"
+		sync "${thin}0"
+
+		echo "discard of the block at 1M"
+		blkdiscard -o "$MiB" -l 64K "${thin}0"
+		seek_map "${thin}0"
+
+		echo "snapshot"
+		dmsetup suspend blktests-thin0
+		dmsetup message "$pool" 0 "create_snap 1 0"
+		dmsetup resume blktests-thin0
+		dmsetup create blktests-thin1 --table "0 131072 thin $pool 1"
+		seek_map "${thin}1"
+		udevadm settle
+		dmsetup remove blktests-thin1
+
+		echo "external origin, data at 0-1M, size 8M; writes at 4M, 12M"
+		dmsetup message "$pool" 0 "create_thin 2"
+		dmsetup create blktests-thin2 \
+			--table "0 32768 thin $pool 2 $origin"
+		seek_map "${thin}2"
+		xfs_io -d -c "pwrite -q $((4 * MiB)) 64k" \
+			-c "pwrite -q $((12 * MiB)) 64k" "${thin}2"
+		seek_map "${thin}2"
+		udevadm settle
+		dmsetup remove blktests-thin2
+	fi
+
+	udevadm settle
+	dmsetup remove blktests-thin0
+	dmsetup remove blktests-pool
+	losetup -d "$meta" "$data" "$origin"
+	umount --lazy "$dir"
+	echo "Test complete"
+}
diff --git a/tests/dm/005.out b/tests/dm/005.out
new file mode 100644
index 0000000..287912b
--- /dev/null
+++ b/tests/dm/005.out
@@ -0,0 +1,49 @@
+Running dm/005
+empty thin device
+HOLE	0
+direct writes at 1M, 3M+100K, and 32M at 16M
+HOLE	0
+DATA	1048576
+HOLE	1114112
+DATA	3211264
+HOLE	3276800
+DATA	16777216
+HOLE	50331648
+HOLE	50331648
+DATA	3211264
+buffered write at 56M, not written back
+HOLE	0
+DATA	1048576
+HOLE	1114112
+DATA	3211264
+HOLE	3276800
+DATA	16777216
+HOLE	50331648
+DATA	58720256
+HOLE	58785792
+discard of the block at 1M
+HOLE	0
+DATA	3211264
+HOLE	3276800
+DATA	16777216
+HOLE	50331648
+DATA	58720256
+HOLE	58785792
+snapshot
+HOLE	0
+DATA	3211264
+HOLE	3276800
+DATA	16777216
+HOLE	50331648
+DATA	58720256
+HOLE	58785792
+external origin, data at 0-1M, size 8M; writes at 4M, 12M
+DATA	0
+HOLE	1048576
+DATA	0
+HOLE	1048576
+DATA	4194304
+HOLE	4259840
+DATA	12582912
+HOLE	12648448
+Test complete
-- 
2.53.0

