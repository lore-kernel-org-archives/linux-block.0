Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607015;
	b=j3Hp2Lv9wEqp6ra7AdVJUuLRhhEqwoAakCPgiDlLSsrZvolvGnQ+vdoaJsMr5mZAFv7p
	 NXb0lUCHpNC2TjNreQgGceIGXDobm7Jo8PezBCM4a1HLqH+VobGVntPVFgn4otLmkw6Lz
	 2FhCTQdZOt19zG4zT79f5oVHXOtNPH3Oex2ve7Ihi9l8Ds683T8OIDlybY3qMlRzR06Hi
	 CN2anpeiumsrDx1OaTGdx29ammP4ZGamrLkLiaLB8jRLVjn6QLdMH23x0aCNrnGnM73QX
	 AMICHXRC2vXzTD+o6sLlFQq77iPeYgcBz7xDberKVgvqK4qZCKuyDCxKLEHTR9y3nrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9rM0rzUcOcV9G+AgPbxk9jgxlqXa4vMKQYyHn3z++3g=;
	b=OXTaEPjHopZY/ydAiwZtIXKHM1rUql3FRKg4lz2ThtMngVLzgPijnFQftzDCDk4cJvuT
	 IVzTrF21DAAG3SN8nFMn5vUzV6SZ6jRNTFdpzWHjkpT7OjA7fpVs/mhACjW4MMFOaLWis
	 Dn/4jBUiOfFIR0vADbjmarguiIQI8BCfiuj2Doaeyk6eH2nLToMcTgfcssQyGcEVLtpag
	 qgn/IdHxlkL5rMqX9IsQzKMeyALf3StxIc533qhptSEmYCaKXBO7aK8I0EH77DoBHdCCg
	 XxzVG/xeBPDVDRgwJ8buKE6NzyfJ4tKFvQ+XmO9KsIROWETPFnHa12vskVhFFXOX4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+VmOJ7I;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369AD606A68D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369AD606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+VmOJ7I
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-866259bd6eeso1319092a34.0
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607009; x=1798211809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rM0rzUcOcV9G+AgPbxk9jgxlqXa4vMKQYyHn3z++3g=;
        b=H+VmOJ7IogLSPkWvzBfkSBoxpkaqw1VVW4OmkTVPwKdjI91uUQMmPgub5bjOOcrhli
         p69+5+owXFb+uDb4lrKgd48DYsrAH9V6XUnXc7WxOIhmqgIIFfkfD6xc90xnuYBWMmHq
         sUUsmLKwZIb/SGupV05ITeVERVq8/noEcyhNu7z8MkqgvzdOqbuR+ZfDvCBq38O02A8O
         eL1hf2f4UbXwIyRLzMZf4mzYnKk26lNRI5z0HyCe/5eu6egG2fq6QnKKgmc5UIruFNTZ
         zx+iybka7KQaQhhGF9Z6Xt6Ixpa6whQ/SorSW06+O9ERC7oxlqMRO//DvjomWpsW4wMi
         qBwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607009; x=1798211809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9rM0rzUcOcV9G+AgPbxk9jgxlqXa4vMKQYyHn3z++3g=;
        b=a+5/dgJL3sOsnzUwA28lj4N5NLUXPkqtAxu+oZfYGV21lrOMp9R0J0vP3926uHrUaZ
         mf+FT+7KmAE3xTKspUA6FSu9d00VYGL5lBr0K+Y/bjB4oM1Hki0NgmT7j+uFqTdY+UMr
         KSMOrQoC9dtliCMbv8KP8SnXh+5bHWci8zRs7p4J5W6doTPRSm4w6w+3g6FYjHa0MC33
         MGB/j83hKATN5ckuSrydAUxk3c55Ex7Imecs1qWFKgrEyVwXjGPqgExyvCEVtkDYOdKH
         HI9hZkWCTWwtM4JZTGqm6qnIEoCska4zf0qdeF2LxI2fWRBiZXyzxYDL/8TeQA8e0a+y
         S3Rg==
X-Forwarded-Encrypted: i=1; AL+hErEtkxr7bYsT1udybOrlx9Yj1I8xrRyG2YL2VvlJpdiZ075UPRB5DZChXUjunIh+U5b90r1desXNQS3XSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfV9WfvrsSOEua8ewt8veLS6obwH120xQgWGILUb6oVzD5qoW1
	5xdh1AYwhI2W66zOlwV+nlqUvCkaieyJsyYyyVmCoL79f7ZoVtKlds8NnBvpgqwmZztI1g==
X-Gm-Gg: AZFdTZc8Wc4wBtkOik3Es14B+cZWh+8c0KsOmMFBxbMrlPsqLuSI8Z/PhSabdr9FbSy
	Ecx0KmVV5QlBKkTjc/sZ1n1O+kjGo7BYfVH3rY/g9hciCnAz+yyyrHRBrlEJFsxZUoCpvJlHcEc
	OWaQOftiRQvWRw8ng9uBV0ZzKpvNoo8w3pnmiTQHmRWxQaMtKWvN7W/Gb6f4n80VGq5YX2DWRCt
	4I58y8jrTCjrNPJZwCJD9vSscGAip66EKGizkpewCR2/uq+k4OodciGI1wpFkGvRE1t1/xVHNIS
	V7OSjw4fjKtWzz86UsMewDeZx2QdLacRq0ajMmFssoLUOdFM+/Ac3aNELkPzPeEBhv7rK1d6C5b
	MU9QEMwhjRXprL9MJ0n5WTkbUJXu/CG7JgypWISmb+H0Usrom9RARxaNgSN0VtlWFYHYXbeKjcQ
	E1fKu16yjUwJtMScXNW1W94x3XVP05OJixzVFajqB0X6xjpiRxwSa0WKkDb0b2RBICJx9t/Awq/
	44Xx8JzqU7EoqJ4K+sTtamc52EIEL3oIAJzBiTUfphoBqcEC9KbTPkRtGePUfVlKv1YWP7egwVp
	kRqlr7f8Xv2+mA9Xo+fdvtFyPbG00hgZ0NrnB8opswcTWbnb1exNhXEi3dzueZ2k+sK0U2ZGT/W
	eZNNwbep20i45RGJApDa7JXl/bzRYpfyqnOYRBIOl3mA6eAyW1t5FcKv5Qa5NCn8nxS7Hn8GLRm
	BPDfNDG3Rmlf17OfnycCXAr91wVUCNb/ZDmsg9lKs=
X-Received: by 2002:a05:6830:2696:b0:862:a48e:24c5 with SMTP id 46e09a7af769-8663049a75dmr4605551a34.7.1797607009128;
        Fri, 18 Dec 2026 07:16:49 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:48 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>
Subject: [PATCH v2 7/7] selftests: ublk: test STOP_DEV, QUIESCE_DEV and kill with emulated FUA writes
Date: Fri, 18 Dec 2026 16:24:38 +0100
Message-ID: <ebb8b0c82c068aaff490b0ecf384db6def6ef1de.1797605771.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797605771.git.tom.leiming@gmail.com>
References: <cover.1797605771.git.tom.leiming@gmail.com>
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

Add test_recover_06.sh, made from Josef Bacik's reproducer: a recoverable
loop target, which has volatile cache but no FUA, no I/O scheduler, and
O_DSYNC direct writes from fio, so each write is done as the data, then
a post-flush. Then STOP_DEV, or QUIESCE_DEV, or kill ublk server, three
times each. After the last two the device has to get QUIESCED, and is
recovered by a new server.

A write waiting for its post-flush used to hang STOP_DEV for ever, make
QUIESCE_DEV fail with -EBUSY, and keep the commands of a killed server
from being canceled. A hang is reported after 30 seconds.

Link: https://lore.kernel.org/linux-block/1797484374.ab37f673ca09@bacik.io/
Link: https://lore.kernel.org/linux-block/50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 tools/testing/selftests/ublk/Makefile         |   1 +
 .../testing/selftests/ublk/test_recover_06.sh | 128 ++++++++++++++++++
 2 files changed, 129 insertions(+)
 create mode 100755 tools/testing/selftests/ublk/test_recover_06.sh

diff --git a/tools/testing/selftests/ublk/Makefile b/tools/testing/selftests/ublk/Makefile
index 181a8a1f4c92..8e1bb4ec0c43 100644
--- a/tools/testing/selftests/ublk/Makefile
+++ b/tools/testing/selftests/ublk/Makefile
@@ -49,6 +49,7 @@ TEST_PROGS += test_recover_02.sh
 TEST_PROGS += test_recover_03.sh
 TEST_PROGS += test_recover_04.sh
 TEST_PROGS += test_recover_05.sh
+TEST_PROGS += test_recover_06.sh
 TEST_PROGS += test_stripe_01.sh
 TEST_PROGS += test_stripe_02.sh
 TEST_PROGS += test_stripe_03.sh
diff --git a/tools/testing/selftests/ublk/test_recover_06.sh b/tools/testing/selftests/ublk/test_recover_06.sh
new file mode 100755
index 000000000000..36c47e094b15
--- /dev/null
+++ b/tools/testing/selftests/ublk/test_recover_06.sh
@@ -0,0 +1,128 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# STOP_DEV, QUIESCE_DEV and killing ublk server while the block layer
+# emulates FUA writes.
+#
+# The loop target has volatile cache but no FUA, so an O_DSYNC direct
+# write is done as the data, then a post-flush. Without I/O scheduler the
+# write keeps its tag after ublk ends the data, and the post-flush can't be
+# dispatched while the queue is quiesced. STOP_DEV must not wait for such
+# a write, and QUIESCE_DEV must not time out on it. ublk server may have
+# fetched the tag of such a write again, and that command has to be
+# canceled when the server is killed. A quiesced device is recovered by a
+# new server before it is deleted.
+
+. "$(cd "$(dirname "$0")" && pwd)"/test_common.sh
+
+ERR_CODE=0
+
+if ! _have_program fio || ! fio --enghelp=io_uring > /dev/null 2>&1; then
+	exit "$UBLK_SKIP_CODE"
+fi
+
+_prep_test "recover" "stop, quiesce and kill with emulated FUA writes in flight"
+
+_create_backfile 0 256M
+ADD_ARGS=(-t loop -r 1 "${UBLK_BACKFILES[0]}")
+
+# return 0 on success, 1 on failure, 2 on a hang, 4 to skip
+stop_with_fua_writes()
+{
+	local mode=$1
+	local id=$2
+	local q=/sys/block/ublkb"$id"/queue
+	local fio_pid pid state i busy ret=0
+
+	if [ "$(cat "$q"/write_cache)" != "write back" ] || \
+			[ "$(cat "$q"/fua)" != 0 ]; then
+		return 4
+	fi
+	echo none > "$q"/scheduler
+
+	fio --name=fua --filename=/dev/ublkb"$id" --rw=randwrite --bs=4k \
+		--direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
+		--time_based --runtime=60 > /dev/null 2>&1 &
+	fio_pid=$!
+	for i in $(seq 1 50); do
+		busy=$(awk '{ print $1 + $2 }' /sys/block/ublkb"$id"/inflight)
+		[ "$busy" -gt 0 ] && break
+		sleep 0.1
+	done
+	sleep 0.5
+
+	if [ "$mode" = kill ]; then
+		kill -9 "$(_get_ublk_daemon_pid "$id")"
+	else
+		# output to a file: a hung kublk must not hold the test's stdout
+		"$UBLK_PROG" "$mode" -n "$id" > "$UBLK_TMP" 2>&1 &
+		pid=$!
+		for i in $(seq 1 300); do
+			kill -0 "$pid" 2> /dev/null || break
+			sleep 0.1
+		done
+		if kill -0 "$pid" 2> /dev/null; then
+			echo "$mode: still blocked after 30 seconds"
+			kill "$fio_pid" 2> /dev/null
+			return 2
+		fi
+		if ! wait "$pid"; then
+			echo "$mode failed"
+			cat "$UBLK_TMP"
+			ret=1
+		fi
+	fi
+
+	if [ "$ret" -eq 0 ] && [ "$mode" != stop ]; then
+		for i in $(seq 1 300); do
+			state=$(_get_ublk_dev_state "$id")
+			[ "$state" = "QUIESCED" ] && break
+			sleep 0.1
+		done
+		if [ "$state" != "QUIESCED" ] && [ "$mode" = kill ]; then
+			echo "kill: device still $state after 30 seconds"
+			kill "$fio_pid" 2> /dev/null
+			return 2
+		elif [ "$state" != "QUIESCED" ]; then
+			echo "quiesce left the device $state"
+			ret=1
+		else
+			state=$(_recover_ublk_dev -n "$id" "${ADD_ARGS[@]}")
+			if [ "$state" != "LIVE" ]; then
+				echo "recovery left the device $state"
+				ret=1
+			fi
+		fi
+	fi
+
+	kill "$fio_pid" 2> /dev/null
+	_ublk_del_dev "$id" > /dev/null 2>&1
+	wait "$fio_pid" 2> /dev/null
+	return "$ret"
+}
+
+for mode in stop quiesce kill; do
+	if [ "$mode" = quiesce ] && ! _have_feature "QUIESCE"; then
+		continue
+	fi
+	for i in 1 2 3; do
+		dev_id=$(_add_ublk_dev "${ADD_ARGS[@]}")
+		_check_add_dev "$TID" $?
+
+		stop_with_fua_writes "$mode" "$dev_id"
+		res=$?
+		if [ "$res" -eq 4 ]; then
+			_ublk_del_dev "$dev_id"
+			_cleanup_test
+			exit "$UBLK_SKIP_CODE"
+		elif [ "$res" -eq 2 ]; then
+			# the device can't be deleted any more, exit right away
+			_show_result "$TID" 255
+		elif [ "$res" -ne 0 ]; then
+			ERR_CODE=255
+		fi
+	done
+done
+
+_cleanup_test
+_show_result "$TID" "$ERR_CODE"
-- 
2.56.1

