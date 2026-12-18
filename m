Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568561;
	b=p21azI1cqwwmaF7a3+2JrGpBOJrfKGTjhRQzm0AxWpNNYkw58OrTffOUTYCYo3HpQjsr
	 Q0AExQ3SCMBhhclBVmepy6AjAfPasJIwsGaHXrKHxNTvd8zm5pRvjcF4Ip2/gL46gOZ8B
	 j/YmXFYCdfi+g04i+21c/7qgTUIqglJMxWnSuhIXE4rG5SzlEuyDjhI9ICMtnD99FYzFh
	 05gfXHg6MWXspgqFORxCxxBcZx9TluPnuWpi246RloRsi1X15t2cM+FfUj98dgQCrVRfs
	 jbk8O+oAm/6B72yz/odlbIjqbb6TL33e3jR0z4dtUZYwnuyPR5POCpHXQvav+xlSXpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8qC7YA76+x0RMR8jicroswJ7/SW6lOZba482oxj4fvg=;
	b=1ukaKNIsfsxo8nF18jW7Yx7ccv0zzkghB5S1oGfRhk72I9XKOcmrxvp3SWyGy4fdSI0m
	 r2JajZ069xYrPENDhElRnSJe4FpVyqGDW6iHALybKlp9VW1yBaR9s8ftFfvnqLiBpFlWz
	 LO65+uT4QVfyjMrM/7N+Ypa+pUhK8dA1utxodU0KgDpjViBnm9RcHkO+vzKcUKy9dEZSJ
	 QhowhKpWSluHzW+W5QljUZfN9nVaQmdve8hpnBthb5h2ZPAORvE/9C6JWI5kY0d8bu3RE
	 1uOnPpVOVnQYYpUrNlXK1S1vW5TJ/Ri4PNz5/x2okegVRn2YMQYoqApoOkBo1rv2MVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obg0FnT+;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C01606A32C
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 04:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C01606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obg0FnT+
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-50e67eba848so431960fac.3
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568560; x=1798173360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qC7YA76+x0RMR8jicroswJ7/SW6lOZba482oxj4fvg=;
        b=obg0FnT+LcZkYCu1eUGKbHcEfPlZkwGGTL+eNQWhq3dp/DmL+aFkyCS4kja+zk7mwR
         bVsN2RvxT5UwI4RNkM2wCnBZ/o6CpGW6Wdrg4Je29TRAiDlji0OPrFZJDq5QQ8fl8jmm
         XX0yCHnR+dpwyDn2QXyc17udZStZghlVR0EXXAlEvOoZ495zI3wMgJEth1rD2cEiXrw3
         4RyflYbNa8SLNyMMPf3TbTrLDIOnUrKW8baLIveGLlpRFozWv0ursaBDTEStqEf3IpYP
         Pyelhbww0L+eqMF9oo4UFI7hqWnonUdW5KffkWp9ZpBLEAaswSWRnAC2LNxG3eWsF5hk
         di5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568560; x=1798173360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qC7YA76+x0RMR8jicroswJ7/SW6lOZba482oxj4fvg=;
        b=sC++g/K0xmgJUR6yJmR8oBm0EvNnbNdq+NDPo5PNdF/m8T1Ev/gk3hrBgfqlytWn/q
         NU+7b9Osxzn2F/7vdZRFj9rbw4Q2u0vI/wrcoJcg8hgNQPZgJvadsezF7fKo5lSEbKcg
         2+u6Ut6rrAVWgtmcszQ18bCG8YH7upasc1bUltax3hI+tk+NywneNp5dMAJeXGZF0vri
         27XQx4P7DalrQtAIpSWcdlp4eOV1zDnBUxlv+dUbi8iYBUdP9P4+oWCa9kkEOEZRnfpj
         1LfDhnBcgwyFjYlr0B5JhcpueAp087Dw7M17EBzNHZzx4+eWmoQJUnzKiTFSD146Ljqu
         G4IA==
X-Forwarded-Encrypted: i=1; AL+hErFgHv4NJ0E3mMMHRM1Sh17GKpMT5qm+i/l5M/8Wknis04Lx3cNj0rMT6gLpc8AfaFfUNarMX7MwkPyEMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLGsOa4kGB6S3pQwHH05dXj8KWpeytZtXiCdgiZJhvwW+H6lFR
	kiGP8NHHrgjjXcVAAxr5pfFXDmVnhHmnsPJkmipjPpmQbdpoXWgPeFRd
X-Gm-Gg: AZFdTZeBco0yVpfYHKsbCCeCK5lxbIUOHoEG7Ulyp5ReIM5G0FI8BETAboCDhAI1+86
	5+ote4KV3YQQcZH7Dw800iPsDIjTkdDmjqcR//3gVDzeuq5QStAcPLNxoCpp6IgY8zP0kfEla2h
	cHkUHCpCKsgOQOc4sBmebOLXr/cxM99VfTIS3jj7/R6Udh+pI5xMIBGWzbb0cjf6fLpBZQZrCaf
	9hu7zVC/QQVJxOK8SFx0DBt4WcMoFNouG2ypTQ1YGnHzaxlTSraDwzeqrDyeV6J6HvTtrwYOdK4
	arAzJtfvIsgu0qOHCStAhnG3zMmrQOmMlICtV4/LdOoB/38rs9gSw4WmD2kicPZm/NjaqWXC4zo
	kYRLv5ewz2Ca2lRxyI6KqUfEu4awUVTQUxVMzdDHODlsFmzBh2Llc1s3d6S5BkNNbJky8Yj10Pa
	0An35pysaT3OztJLkHNxFD59uK7C/g41gvZiOzF0Al9b3ktx/vjNDrZLdj0wlBoFyoSsX8OWyVn
	I0GjhYMMXMNGcgWRalJklz5LNrpDHxqgFI1t8By/ZIPxts9TpDvz11T7SfHc1kP9rmepszmyVBr
	3zsCATbkNTSBCMXeFkJZrBBzF0P8RjSOW9riPSoqCaK8fiZxZcCFToA0A6ArGLLZ3x6993HUWpM
	s5JYB3hnhkga34Z8HZnrFohWQFWh1/sLDMKaXPpPl3Y3vFvbS2ixi0NDfpAVnppAbvL8oFSLpVn
	fHPL7FwqAdJwI5V2JMzl8KubTibml4EiN20CP5TEE=
X-Received: by 2002:a05:6870:468f:b0:49d:c3f6:4195 with SMTP id 586e51a60fabf-50f1d873963mr802217fac.47.1797568559506;
        Thu, 17 Dec 2026 20:35:59 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm9485476fac.6.2026.12.17.20.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:35:59 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>
Subject: [PATCH 6/6] selftests: ublk: test STOP_DEV and QUIESCE_DEV with emulated FUA writes
Date: Fri, 18 Dec 2026 05:35:11 +0100
Message-ID: <8dad434edea22abdab229bfe8e5a66d0dbc4f7dd.1797567835.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797567835.git.tom.leiming@gmail.com>
References: <cover.1797567835.git.tom.leiming@gmail.com>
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
a post-flush. Then STOP_DEV, or QUIESCE_DEV and recovery by a new server,
three times each.

A write waiting for its post-flush used to hang STOP_DEV for ever, and
make QUIESCE_DEV fail with -EBUSY. A hang is reported after 30 seconds.

Link: https://lore.kernel.org/linux-block/1797484374.ab37f673ca09@bacik.io/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 tools/testing/selftests/ublk/Makefile         |   1 +
 .../testing/selftests/ublk/test_recover_06.sh | 116 ++++++++++++++++++
 2 files changed, 117 insertions(+)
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
index 000000000000..988d3c39e206
--- /dev/null
+++ b/tools/testing/selftests/ublk/test_recover_06.sh
@@ -0,0 +1,116 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# STOP_DEV and QUIESCE_DEV while the block layer emulates FUA writes.
+#
+# The loop target has volatile cache but no FUA, so an O_DSYNC direct
+# write is done as the data, then a post-flush. Without I/O scheduler the
+# write keeps its tag after ublk ends the data, and the post-flush can't be
+# dispatched while the queue is quiesced. STOP_DEV must not wait for such
+# a write, and QUIESCE_DEV must not time out on it. A quiesced device is
+# recovered by a new server before it is deleted.
+
+. "$(cd "$(dirname "$0")" && pwd)"/test_common.sh
+
+ERR_CODE=0
+
+if ! _have_program fio || ! fio --enghelp=io_uring > /dev/null 2>&1; then
+	exit "$UBLK_SKIP_CODE"
+fi
+
+_prep_test "recover" "stop and quiesce with emulated FUA writes in flight"
+
+_create_backfile 0 256M
+ADD_ARGS=(-t loop -r 1 "${UBLK_BACKFILES[0]}")
+
+# return 0 on success, 1 on failure, 2 if the command hangs, 4 to skip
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
+	# output to a file: a hung kublk must not hold the test's stdout
+	"$UBLK_PROG" "$mode" -n "$id" > "$UBLK_TMP" 2>&1 &
+	pid=$!
+	for i in $(seq 1 300); do
+		kill -0 "$pid" 2> /dev/null || break
+		sleep 0.1
+	done
+	if kill -0 "$pid" 2> /dev/null; then
+		echo "$mode: still blocked after 30 seconds"
+		kill "$fio_pid" 2> /dev/null
+		return 2
+	fi
+
+	if ! wait "$pid"; then
+		echo "$mode failed"
+		cat "$UBLK_TMP"
+		ret=1
+	elif [ "$mode" = quiesce ]; then
+		for i in $(seq 1 50); do
+			state=$(_get_ublk_dev_state "$id")
+			[ "$state" = "QUIESCED" ] && break
+			sleep 0.1
+		done
+		if [ "$state" != "QUIESCED" ]; then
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
+for mode in stop quiesce; do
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

