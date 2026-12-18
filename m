Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607010;
	b=QxLeLn3Th0OhNTW+f1QRHbLMdODSp67VKif83jjHiHWF/z/bxueQEKXieKhVufEQ+tsQ
	 NULgKwCEz9f5e+bJf+zWJLsm3Z4As2qmvPm4Phdfa2ddCBwr0416iK8kV26ulwLMu1L1V
	 8MHfCKtNNA10let6W1g+rFavxIIwqrVq/CJrLUifVj4UX4t3ay/lSLadD0S49xGxNL2Rk
	 B9JlKPm8vX3hhL2ZAfywlY4EP5KxD53GbTm5rBrdFo8iVp8rwe+jTLg6GUE857uShNlz3
	 aehnQwOCTN7/d/2nQlHUWuVdQR2yBDPpR7hY9FhEmnSgSuSgS7JoB8IoPoELTbJdz5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cMspiM58+R3LG0AqM06rD6j6/QoRD30JAyEZX8IoUao=;
	b=FweXzio4DVoRG3NirHGMYu0Vep7pOWsRkenzRZtka2v96ip4TPAdi/nYCfESWlH/ZQR3
	 +ZMB5n/z31GqugNdjpbciz3xWgwOtUDq5dyjCfM+LAeiFP4gmabhSoAvIScPSfdtDHV0T
	 0tDOje++SqwBGpM6OxgnoYyntEr5a9BNY4g2NR3ySvGE3x1i8/3r5FbiSV56N3XjFuV4B
	 /WjwwkmGmAZLZLqUVLAXYTRG/BkQ7c1oua1neJ5ZVr7wRoEiRR52Wc7yLI6j/rMf9n89W
	 8n1tut+VwGckRxoDtJmDf6T1Nn0sx0U4Ng4T/kDvmQZUGcklBiSA4K4h4F3yJ4ytrJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1XHh+0x;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD09606A33F
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD09606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1XHh+0x
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71dfc4c7511so671291eaf.0
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607003; x=1798211803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMspiM58+R3LG0AqM06rD6j6/QoRD30JAyEZX8IoUao=;
        b=N1XHh+0xeKvw0iVJJLebAbsf1zpn7Q+pFN8EfioOpiYO7RB14Whip2siHDOv+dgQw1
         jeym/L1T3riRLVO6Q2FvoDWIjKPEHlZe/2gwqahMJefGJFKFoqEZ/lKuuKWGNocxtZI5
         8ydWWJxQy0l/k3WHTzj5c/t6BxgsxoNvv64mBne+/tcJ/l1fEIOzJseN4ebxiNta3Pcp
         Du4/YI0MkoQOBCChsprD7CexqFAngvmF0XFYjeXJqfN4P2bLrcr5LZMBfvDT+vYmvvno
         5snnvZCWz3zE1xYHikoVsv6r/opTuWoNpJ/QEwy0RsRAbZdEem0y8PUzodffYgMLfcdG
         1QJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607003; x=1798211803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cMspiM58+R3LG0AqM06rD6j6/QoRD30JAyEZX8IoUao=;
        b=JI+MEJlc+c93t5DyJwH4hzxLAea9i41wDMjPtnGJanug3c1NxE1Ly27AI1eqfq7ES5
         3LUHVj1pxD0ABl+1IeHV16SoTi9OcDtI6FJqLn2K4g9A8A+eICnrilDjCiyqgI+I17tw
         FVBcHgGbaS85hKdHvlWFvJrg2Bk64LQ9r0/ZEeJlefkl30kQwQJmCtOHYUutNOPIKSs9
         jAaQuDnsj+z59NrSI8S3wfoJTlBuvUaf6AcWc4o4q5HN9Rb80be82sifGoSeUqTRTF+T
         6vwLJyKOmfBp2NfpWTVq3MWp33qxb+6zMzs/4kxn8U0WG8RjAFGPkGklfzO+14R1jlum
         +iyw==
X-Forwarded-Encrypted: i=1; AL+hErEy9+JWt/n6imOC3mcxnHEW437RCf0a2l6nXoHx0MDkgFka7v2gJQ8pmLuZRmT8k4tTg0tbAPH/HEcpag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqNSflcAFxu7JZ6mtvt36M94Vi+gbU5G6nxI2fru1QbXYy6+iJ
	oyYA5/HiGUu0umCAiIXC1hEe848Tl7F79To7fi8NXxUOVFFkq76AWMEaKtbkEgE3wDuuNw==
X-Gm-Gg: AZFdTZehUPtDzDHILKSJVIJCarjj8Wv0FHuwMxdR5cJX/3r1GyArpau7lUeDxyJ3DRG
	1nB0q+wpkPnh+00HT/1dOg9lRC5EQDHyWDMn12Zww/wIYXoX0l5dud4jndPkh1/i2nSjX9m067z
	Aii8jW4huMZ7uolMRllO8PeF0JNBNvMmpwGFP8jsvPkAD9gD3MzEo5prFs16ouSlqq8KCCz9ruw
	Awji2PoYzpy+M2bLJZrxCkP0KzxjcCYrcLMFfz+gvvUEJP/rZHjWSo1ssYmi1kZk9geHhPCae4w
	K27gPiup+FDh/7b21YxA15JVSHmtB2Uv0G/7R59N4/hckOJ1W4WjhsJbWV3Fs1FAKzPqy4IS1wj
	Bzjr9aHB0GzeCXjqUJuAZIRDhFczHWm7UbS2ZQIYSJuskJyC8Kad+olLvTPfEIvtF6QOlw8qvQt
	XrZXkrz4hp0mI0LqVrqG8vE3VdmKemMEmSGNFucyz/6+h7xdtWQm8HJqfLot1r/focgseDQlLbi
	z9jWY/Yv8tcnslXuU+t2HyO+L+4ay2sKX0Se02dWwtwbAE8xNEXyrKnQXfC2RkUcNxI44eQPHwD
	Z1ifFe5q9K3P5NhMdNMjKQrM7ETbkrUWKr+Lx92gcx4FYO1RU6eot75AZhpsDiP4akj+Lpl0aup
	UE0L3Z25xldv2nDykKwAiTj5s8Py+b1ZOF0cnJ/GylBs9l11yq3uwgDTaDZGEwnYN2io4JEMETn
	kNIirWPulK5BApJSX9ZOiR1FfQcX4f6jE9MS/un38=
X-Received: by 2002:a05:6820:7082:10b0:722:5f6e:966b with SMTP id 006d021491bc7-72cfe9d960dmr98816eaf.21.1797607003061;
        Fri, 18 Dec 2026 07:16:43 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:42 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Shao Mingyin <shao.mingyin@zte.com.cn>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH v2 6/7] selftests: ublk: test that QUIESCE_DEV drains ublk server's requests
Date: Fri, 18 Dec 2026 16:24:37 +0100
Message-ID: <b89c01671cbbb1d6662a29083cde6c7a91920626.1797605771.git.tom.leiming@gmail.com>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

Add test_recover_05.sh. Each case issues UBLK_U_CMD_QUIESCE_DEV while
ublk server owns requests:

- delayed_commit: fault_inject target completes a write after 3
  seconds; the write has to complete and the device has to get QUIESCED
- quiesce_get_data, quiesce_held_buf, quiesce_all_busy: a request waits
  for NEED_GET_DATA, a committed request keeps its registered buffer,
  or every tag is busy. A short timeout gives -EBUSY and changes
  nothing; once ublk server is done, every command is aborted
- quiesce_server_exit: ublk server exits during a wait with no timeout
- quiesce_killed: the task issuing QUIESCE_DEV is killed during the wait

The last five drive the io commands by hand from ublk_cancel_ready.c.

Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 tools/testing/selftests/ublk/Makefile         |   1 +
 .../testing/selftests/ublk/test_recover_05.sh |  83 ++++
 .../selftests/ublk/ublk_cancel_ready.c        | 462 +++++++++++++++++-
 3 files changed, 544 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_recover_05.sh

diff --git a/tools/testing/selftests/ublk/Makefile b/tools/testing/selftests/ublk/Makefile
index e3a7712b4d83..181a8a1f4c92 100644
--- a/tools/testing/selftests/ublk/Makefile
+++ b/tools/testing/selftests/ublk/Makefile
@@ -48,6 +48,7 @@ TEST_PROGS += test_recover_01.sh
 TEST_PROGS += test_recover_02.sh
 TEST_PROGS += test_recover_03.sh
 TEST_PROGS += test_recover_04.sh
+TEST_PROGS += test_recover_05.sh
 TEST_PROGS += test_stripe_01.sh
 TEST_PROGS += test_stripe_02.sh
 TEST_PROGS += test_stripe_03.sh
diff --git a/tools/testing/selftests/ublk/test_recover_05.sh b/tools/testing/selftests/ublk/test_recover_05.sh
new file mode 100755
index 000000000000..684fd927c72c
--- /dev/null
+++ b/tools/testing/selftests/ublk/test_recover_05.sh
@@ -0,0 +1,83 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+. "$(cd "$(dirname "$0")" && pwd)"/test_common.sh
+
+ERR_CODE=0
+CANCEL_PROG="$(_ublk_test_top_dir)/ublk_cancel_ready"
+
+_prep_test "recover" "QUIESCE_DEV waits for the requests owned by the server"
+
+if ! _have_feature "QUIESCE"; then
+	_cleanup_test
+	exit "$UBLK_SKIP_CODE"
+fi
+
+# fault_inject completes each request after 3 seconds, so QUIESCE_DEV runs
+# while the server owns the write. The write has to complete and the
+# device has to get QUIESCED without a second QUIESCE_DEV.
+delayed_commit()
+{
+	local id pid state="" busy=0 i ret=255
+
+	id=$(_add_ublk_dev -t fault_inject -q 1 -d 2 -r 1 \
+		--no_auto_part_scan --delay_us 3000000) || return 255
+	timeout 20 dd if=/dev/zero of="/dev/ublkb$id" oflag=direct \
+		bs=4k count=1 > /dev/null 2>&1 &
+	pid=$!
+	for i in $(seq 1 40); do
+		busy=$(awk '{ print $1 + $2 }' "/sys/block/ublkb$id/inflight")
+		[ "$busy" -gt 0 ] && break
+		sleep 0.05
+	done
+	if [ "$busy" -eq 0 ]; then
+		echo "the write did not reach the server"
+	elif ! "$UBLK_PROG" quiesce -n "$id"; then
+		echo "QUIESCE_DEV failed"
+	elif ! wait "$pid"; then
+		echo "the write failed"
+	else
+		for i in $(seq 1 50); do
+			state=$(_get_ublk_dev_state "$id")
+			[ "$state" = "QUIESCED" ] && break
+			sleep 0.1
+		done
+		echo "write done, device $state"
+		[ "$state" = "QUIESCED" ] && ret=0
+	fi
+	kill "$pid" > /dev/null 2>&1
+	"$UBLK_PROG" del -n "$id" > /dev/null 2>&1
+	return "$ret"
+}
+
+# the quiesce_* modes are described in ublk_cancel_ready.c
+for mode in delayed_commit quiesce_get_data quiesce_held_buf \
+		quiesce_all_busy quiesce_server_exit quiesce_killed; do
+	dmesg_before=$(dmesg | wc -l)
+	if [ "$mode" = delayed_commit ]; then
+		delayed_commit > "$UBLK_TMP" 2>&1
+	else
+		timeout 60 "$CANCEL_PROG" "$mode" > "$UBLK_TMP" 2>&1
+	fi
+	res=$?
+	msg=""
+
+	if dmesg | tail -n +"$((dmesg_before + 1))" | \
+			grep -q -e "BUG:" -e "Oops" -e "WARNING:"; then
+		msg="$mode: kernel oops/warning"
+		ERR_CODE=255
+	elif [ "$res" -eq "$UBLK_SKIP_CODE" ]; then
+		[ "$ERR_CODE" -eq 0 ] && ERR_CODE=$UBLK_SKIP_CODE
+	elif [ "$res" -ne 0 ]; then
+		msg="$mode: failed ($res)"
+		ERR_CODE=255
+	fi
+	# the output once: on failure, or always when not quiet
+	[ -n "$msg" ] && echo "$msg"
+	if [ -n "$msg" ] || [ "$UBLK_TEST_QUIET" -eq 0 ]; then
+		cat "$UBLK_TMP"
+	fi
+done
+
+_cleanup_test
+_show_result $TID $ERR_CODE
diff --git a/tools/testing/selftests/ublk/ublk_cancel_ready.c b/tools/testing/selftests/ublk/ublk_cancel_ready.c
index 23071babc0e4..351925a5affb 100644
--- a/tools/testing/selftests/ublk/ublk_cancel_ready.c
+++ b/tools/testing/selftests/ublk/ublk_cancel_ready.c
@@ -236,8 +236,8 @@ static void cleanup(void)
 /* race_async_fetch sets IOSQE_ASYNC on the io commands */
 static int io_cmd_sqe_flags;
 
-static void queue_io_cmd(struct io_uring *ring, __u32 op, int q, int tag,
-			 int res)
+static struct io_uring_sqe *queue_io_cmd(struct io_uring *ring, __u32 op,
+					 int q, int tag, int res)
 {
 	struct io_uring_sqe *sqe = get_sqe(ring);
 	struct ublksrv_io_cmd *cmd = (struct ublksrv_io_cmd *)sqe->cmd;
@@ -252,6 +252,7 @@ static void queue_io_cmd(struct io_uring *ring, __u32 op, int q, int tag,
 	cmd->result = res;
 	cmd->addr = (__u64)(uintptr_t)bufs[q][tag];
 	io_uring_sqe_set_data64(sqe, (q << 16) | tag);
+	return sqe;
 }
 
 struct async_arg {
@@ -911,6 +912,458 @@ static int test_recovery(void)
 	return ret;
 }
 
+/*
+ * QUIESCE_DEV has to wait until the server owns no request before it
+ * cancels the io commands: a command which the server sends afterwards
+ * has no request to complete it and nothing to cancel it, so the server
+ * never gets all its commands back and can't close /dev/ublkcN.
+ *
+ * quiesce_get_data	a request waits for UBLK_IO_NEED_GET_DATA
+ * quiesce_held_buf	a committed request keeps its registered buffer
+ * quiesce_all_busy	every tag of the queue is owned by the server
+ *	QUIESCE_DEV with a short timeout fails with -EBUSY and changes
+ *	nothing: no command is aborted and the I/O completes. Once the
+ *	server is done, QUIESCE_DEV aborts every command.
+ * quiesce_server_exit	the server goes away while QUIESCE_DEV waits with no
+ *			timeout: the wait ends and the device gets QUIESCED
+ * quiesce_killed	the caller of QUIESCE_DEV is killed during the wait: the
+ *			wait ends and nothing is changed
+ */
+struct qtest {
+	struct io_uring ring;	/* the server's io commands */
+	struct io_uring writes;	/* block I/O to /dev/ublkbN */
+	int bfd, nr_writes;
+	void *wbuf;
+	bool ring_live, writes_live, zc;
+};
+
+static struct io_uring_sqe *q_io_cmd(struct qtest *t, __u32 op, int tag,
+				     int res, __u64 addr)
+{
+	struct io_uring_sqe *sqe = queue_io_cmd(&t->ring, op, 0, tag, res);
+
+	((struct ublksrv_io_cmd *)sqe->cmd)->addr = addr;
+	return sqe;
+}
+
+static __u64 q_buf_addr(struct qtest *t, int tag)
+{
+	/* zero copy: no buffer address, and buffer index 0 for the others */
+	return t->zc ? 0 : (__u64)(uintptr_t)bufs[0][tag];
+}
+
+/*
+ * Only the writes of the test are held back. Anything else, like the reads
+ * of udev probing the new disk, is completed at once.
+ */
+static bool q_serve_other(struct qtest *t, int tag, int res)
+{
+	const struct ublksrv_io_desc *iod = &iods[0][tag];
+
+	if (res != UBLK_IO_RES_OK || ublksrv_get_op(iod) == UBLK_IO_OP_WRITE)
+		return false;
+	q_io_cmd(t, UBLK_U_IO_COMMIT_AND_FETCH_REQ, tag, iod->nr_sectors << 9,
+		 q_buf_addr(t, tag));
+	io_uring_submit(&t->ring);
+	return true;
+}
+
+/* the next completed io command: its tag, and its result in @res */
+static int __q_wait_cmd(struct qtest *t, int *res, int timeout_ms)
+{
+	struct __kernel_timespec ts = {
+		.tv_sec = timeout_ms / 1000,
+		.tv_nsec = (timeout_ms % 1000) * 1000000LL,
+	};
+	struct io_uring_cqe *cqe;
+	int tag;
+
+	do {
+		if (io_uring_wait_cqe_timeout(&t->ring, &cqe, &ts))
+			return -1;
+		tag = cqe->user_data & 0xffff;
+		*res = cqe->res;
+		io_uring_cqe_seen(&t->ring, cqe);
+	} while (q_serve_other(t, tag, *res));
+	return tag;
+}
+
+static int q_wait_cmd(struct qtest *t, int *res)
+{
+	int tag = __q_wait_cmd(t, res, 3000);
+
+	if (tag < 0)
+		fprintf(stderr, "no io command completed\n");
+	return tag;
+}
+
+static int q_setup(struct qtest *t, __u64 flags, int nr_writes)
+{
+	char path[64];
+	int res;
+
+	memset(t, 0, sizeof(*t));
+	t->bfd = -1;
+	t->zc = flags & UBLK_F_SUPPORT_ZERO_COPY;
+	if (add_dev(1, UBLK_F_QUIESCE | UBLK_F_USER_RECOVERY |
+		    UBLK_F_USER_RECOVERY_REISSUE | flags))
+		return KSFT_SKIP;
+	if (io_uring_queue_init(DEPTH * 2, &t->ring, 0))
+		return KSFT_FAIL;
+	t->ring_live = true;
+	if (t->zc && io_uring_register_buffers_sparse(&t->ring, 1))
+		return KSFT_FAIL;
+	for (int tag = 0; tag < DEPTH; tag++)
+		q_io_cmd(t, UBLK_U_IO_FETCH_REQ, tag, 0, q_buf_addr(t, tag));
+	if (io_uring_submit(&t->ring) != DEPTH || start_dev())
+		return KSFT_FAIL;
+
+	snprintf(path, sizeof(path), "/dev/ublkb%d", dev_id);
+	for (int i = 0; i < 100 && t->bfd < 0; i++) {
+		t->bfd = open(path, O_RDWR | O_DIRECT);
+		if (t->bfd < 0)
+			usleep(50000);
+	}
+	if (t->bfd < 0 || posix_memalign(&t->wbuf, 4096, DEPTH * 4096) ||
+	    io_uring_queue_init(DEPTH, &t->writes, 0))
+		return KSFT_FAIL;
+	t->writes_live = true;
+	memset(t->wbuf, 0, DEPTH * 4096);
+
+	/* let the probing of the new disk pass */
+	while (__q_wait_cmd(t, &res, 500) >= 0)
+		;
+
+	/* 1MB apart, so that the writes are not merged */
+	t->nr_writes = nr_writes;
+	for (int i = 0; i < nr_writes; i++)
+		io_uring_prep_write(get_sqe(&t->writes), t->bfd,
+				    t->wbuf + i * 4096, 4096, (__u64)i << 20);
+	if (io_uring_submit(&t->writes) != nr_writes)
+		return KSFT_FAIL;
+	return KSFT_PASS;
+}
+
+static int q_expect_cmd(struct qtest *t, int want)
+{
+	int res, tag = q_wait_cmd(t, &res);
+
+	if (tag >= 0 && res != want) {
+		fprintf(stderr, "io command of tag %d: %d, expected %d\n",
+			tag, res, want);
+		return -1;
+	}
+	return tag;
+}
+
+/* all writes have to complete in full within @timeout_ms */
+static int q_writes_done(struct qtest *t, int timeout_ms)
+{
+	struct __kernel_timespec ts = {
+		.tv_sec = timeout_ms / 1000,
+		.tv_nsec = (timeout_ms % 1000) * 1000000LL,
+	};
+	struct io_uring_cqe *cqe;
+
+	while (t->nr_writes) {
+		if (io_uring_wait_cqe_timeout(&t->writes, &cqe, &ts))
+			return KSFT_FAIL;
+		if (cqe->res != 4096) {
+			fprintf(stderr, "write: %d\n", cqe->res);
+			return KSFT_FAIL;
+		}
+		io_uring_cqe_seen(&t->writes, cqe);
+		t->nr_writes--;
+	}
+	return KSFT_PASS;
+}
+
+/* a failed QUIESCE_DEV must not have aborted or completed anything */
+static int q_nothing_changed(struct qtest *t)
+{
+	struct io_uring_cqe *cqe;
+	int res, tag = __q_wait_cmd(t, &res, 0);
+
+	if (tag >= 0) {
+		fprintf(stderr, "failed QUIESCE_DEV completed io command of tag %d: %d\n",
+			tag, res);
+		return KSFT_FAIL;
+	}
+	if (io_uring_peek_cqe(&t->writes, &cqe) != -EAGAIN) {
+		fprintf(stderr, "write completed early: %d\n", cqe->res);
+		return KSFT_FAIL;
+	}
+	return expect_err("state after failed QUIESCE_DEV", dev_state(),
+			  UBLK_S_DEV_LIVE);
+}
+
+static void q_server_exit(struct qtest *t)
+{
+	if (t->ring_live)
+		io_uring_queue_exit(&t->ring);
+	t->ring_live = false;
+	close_cdev();
+}
+
+static int q_wait_state(int want)
+{
+	int state = -1;
+
+	for (int i = 0; i < 50 && state != want; i++) {
+		usleep(100000);
+		state = dev_state();
+	}
+	return expect_err("device state", state, want);
+}
+
+/*
+ * The server owns nothing now: QUIESCE_DEV has to succeed and abort every
+ * command, so the server can go and the device gets QUIESCED. QUIESCE_DEV
+ * on the quiesced device changes nothing.
+ */
+static int q_quiesce_all(struct qtest *t)
+{
+	int aborted, res, ret = -EBUSY;
+
+	/* -EBUSY: a request which isn't from the test came in, serve it */
+	for (int i = 0; i < 5 && ret == -EBUSY; i++) {
+		ret = ublk_ctrl_quiesce_dev(ctrl(), 1000);
+		if (ret == -EBUSY && __q_wait_cmd(t, &res, 0) >= 0)
+			break;
+	}
+	ret = expect_err("QUIESCE_DEV", ret, 0);
+	if (ret)
+		return ret;
+	aborted = reap_aborts(&t->ring, DEPTH);
+	printf("%d/%d commands aborted\n", aborted, DEPTH);
+	if (aborted != DEPTH)
+		return KSFT_FAIL;
+	q_server_exit(t);
+	ret = q_wait_state(UBLK_S_DEV_QUIESCED);
+	for (int i = 0; i < 2 && !ret; i++)
+		ret = expect_err("QUIESCE_DEV when quiesced",
+				 ublk_ctrl_quiesce_dev(ctrl(), 2000), 0);
+	return ret;
+}
+
+static void q_teardown(struct qtest *t)
+{
+	/*
+	 * The server first: STOP_DEV waits for the requests it owns. Then
+	 * STOP_DEV, which fails the writes parked for recovery: closing
+	 * their ring waits for them. And DEL_DEV waits until the block
+	 * device is closed.
+	 */
+	q_server_exit(t);
+	if (dev_id >= 0)
+		ublk_ctrl_stop_dev(ctrl());
+	if (t->writes_live)
+		io_uring_queue_exit(&t->writes);
+	if (t->bfd >= 0)
+		close(t->bfd);
+	cleanup();
+	free(t->wbuf);
+}
+
+static int __test_quiesce_get_data(struct qtest *t)
+{
+	int tag, ret = q_setup(t, UBLK_F_NEED_GET_DATA, 1);
+
+	if (ret)
+		return ret;
+	tag = q_expect_cmd(t, UBLK_IO_RES_NEED_GET_DATA);
+	if (tag < 0)
+		return KSFT_FAIL;
+
+	ret = expect_err("QUIESCE_DEV, request waits for NEED_GET_DATA",
+			 ublk_ctrl_quiesce_dev(ctrl(), 300), -EBUSY) ?:
+		q_nothing_changed(t);
+	if (ret)
+		return ret;
+
+	q_io_cmd(t, UBLK_U_IO_NEED_GET_DATA, tag, 0, q_buf_addr(t, tag));
+	io_uring_submit(&t->ring);
+	if (q_expect_cmd(t, UBLK_IO_RES_OK) != tag)
+		return KSFT_FAIL;
+	q_io_cmd(t, UBLK_U_IO_COMMIT_AND_FETCH_REQ, tag, 4096,
+		 q_buf_addr(t, tag));
+	io_uring_submit(&t->ring);
+	return q_writes_done(t, 3000) ?: q_quiesce_all(t);
+}
+
+static int __test_quiesce_held_buf(struct qtest *t)
+{
+	int tag, ret = q_setup(t, UBLK_F_SUPPORT_ZERO_COPY, 1);
+
+	if (ret)
+		return ret;
+	tag = q_expect_cmd(t, UBLK_IO_RES_OK);
+	if (tag < 0)
+		return KSFT_FAIL;
+
+	q_io_cmd(t, UBLK_U_IO_REGISTER_IO_BUF, tag, 0, 0);
+	io_uring_submit(&t->ring);
+	if (q_expect_cmd(t, 0) != tag)
+		return KSFT_FAIL;
+	/* committed, but the registered buffer keeps the request alive */
+	q_io_cmd(t, UBLK_U_IO_COMMIT_AND_FETCH_REQ, tag, 4096, 0);
+	io_uring_submit(&t->ring);
+
+	ret = expect_err("QUIESCE_DEV, committed request holds its buffer",
+			 ublk_ctrl_quiesce_dev(ctrl(), 300), -EBUSY) ?:
+		q_nothing_changed(t);
+	if (ret)
+		return ret;
+
+	if (io_uring_unregister_buffers(&t->ring))
+		return KSFT_FAIL;
+	return q_writes_done(t, 3000) ?: q_quiesce_all(t);
+}
+
+static int __test_quiesce_all_busy(struct qtest *t)
+{
+	int tags[DEPTH], ret = q_setup(t, 0, DEPTH);
+
+	if (ret)
+		return ret;
+	for (int i = 0; i < DEPTH; i++) {
+		tags[i] = q_expect_cmd(t, UBLK_IO_RES_OK);
+		if (tags[i] < 0)
+			return KSFT_FAIL;
+	}
+
+	ret = expect_err("QUIESCE_DEV, every tag is busy",
+			 ublk_ctrl_quiesce_dev(ctrl(), 300), -EBUSY) ?:
+		q_nothing_changed(t);
+	if (ret)
+		return ret;
+
+	for (int i = 0; i < DEPTH; i++)
+		q_io_cmd(t, UBLK_U_IO_COMMIT_AND_FETCH_REQ, tags[i], 4096,
+			 q_buf_addr(t, tags[i]));
+	io_uring_submit(&t->ring);
+	return q_writes_done(t, 3000) ?: q_quiesce_all(t);
+}
+
+struct quiesce_arg {
+	pthread_barrier_t go;
+	int ret;
+	bool done;
+};
+
+/* QUIESCE_DEV with no timeout: returns when the server is done, or gone */
+static void *quiesce_fn(void *data)
+{
+	struct quiesce_arg *a = data;
+
+	ctrl();
+	pthread_barrier_wait(&a->go);
+	a->ret = ublk_ctrl_quiesce_dev(ctrl(), 0);
+	__atomic_store_n(&a->done, true, __ATOMIC_RELEASE);
+	ctrl_put();
+	return NULL;
+}
+
+/* start QUIESCE_DEV in a thread, and check that it does wait */
+static int quiesce_start(struct quiesce_arg *a, pthread_t *thread)
+{
+	memset(a, 0, sizeof(*a));
+	pthread_barrier_init(&a->go, NULL, 2);
+	pthread_create(thread, NULL, quiesce_fn, a);
+	pthread_barrier_wait(&a->go);
+	usleep(300000);
+	if (__atomic_load_n(&a->done, __ATOMIC_ACQUIRE)) {
+		fprintf(stderr, "QUIESCE_DEV did not wait for the request: %d\n",
+			a->ret);
+		pthread_join(*thread, NULL);
+		return KSFT_FAIL;
+	}
+	return KSFT_PASS;
+}
+
+static int __test_quiesce_server_exit(struct qtest *t)
+{
+	struct quiesce_arg a;
+	pthread_t thread;
+	int ret = q_setup(t, 0, 1);
+
+	if (ret)
+		return ret;
+	if (q_expect_cmd(t, UBLK_IO_RES_OK) < 0)
+		return KSFT_FAIL;
+	ret = quiesce_start(&a, &thread);
+	if (ret)
+		return ret;
+
+	/* the server goes away with the request: its release aborts it */
+	q_server_exit(t);
+	pthread_join(thread, NULL);
+	return expect_err("QUIESCE_DEV, server exited", a.ret, 0) ?:
+		q_wait_state(UBLK_S_DEV_QUIESCED);
+}
+
+static int __test_quiesce_killed(struct qtest *t)
+{
+	int tag, res, status, ret = q_setup(t, 0, 1);
+	pid_t pid;
+
+	if (ret)
+		return ret;
+	tag = q_expect_cmd(t, UBLK_IO_RES_OK);
+	if (tag < 0)
+		return KSFT_FAIL;
+
+	pid = fork();
+	if (pid < 0)
+		return KSFT_FAIL;
+	if (!pid) {
+		/* the parent's control ring is not for us */
+		ctrl_dev = NULL;
+		_exit(ublk_ctrl_quiesce_dev(ctrl(), 0) ? 1 : 0);
+	}
+	usleep(300000);
+	if (waitpid(pid, &status, WNOHANG)) {
+		fprintf(stderr, "QUIESCE_DEV did not wait for the request\n");
+		return KSFT_FAIL;
+	}
+	kill(pid, SIGKILL);
+	waitpid(pid, &status, 0);
+
+	ret = q_nothing_changed(t);
+	if (ret)
+		return ret;
+	q_io_cmd(t, UBLK_U_IO_COMMIT_AND_FETCH_REQ, tag, 4096,
+		 q_buf_addr(t, tag));
+	io_uring_submit(&t->ring);
+	ret = q_writes_done(t, 3000);
+	if (ret)
+		return ret;
+	/* a QUIESCE_DEV which is still waiting would cancel the commands now */
+	tag = __q_wait_cmd(t, &res, 500);
+	if (tag >= 0) {
+		fprintf(stderr, "killed QUIESCE_DEV completed io command of tag %d: %d\n",
+			tag, res);
+		return KSFT_FAIL;
+	}
+	return q_quiesce_all(t);
+}
+
+#define QUIESCE_TEST(name)					\
+static int test_##name(void)					\
+{								\
+	struct qtest t;						\
+	int ret = __test_##name(&t);				\
+								\
+	q_teardown(&t);						\
+	return ret;						\
+}
+
+QUIESCE_TEST(quiesce_get_data)
+QUIESCE_TEST(quiesce_held_buf)
+QUIESCE_TEST(quiesce_all_busy)
+QUIESCE_TEST(quiesce_server_exit)
+QUIESCE_TEST(quiesce_killed)
+
 static const struct {
 	const char *name;
 	int (*fn)(void);
@@ -924,6 +1377,11 @@ static const struct {
 	{ "race_async_fetch",	test_race_async_fetch },
 	{ "stop_attached",	test_stop_attached },
 	{ "stop_live_restart",	test_stop_live_restart },
+	{ "quiesce_get_data",	test_quiesce_get_data },
+	{ "quiesce_held_buf",	test_quiesce_held_buf },
+	{ "quiesce_all_busy",	test_quiesce_all_busy },
+	{ "quiesce_server_exit", test_quiesce_server_exit },
+	{ "quiesce_killed",	test_quiesce_killed },
 };
 
 int main(int argc, char **argv)
-- 
2.56.1

