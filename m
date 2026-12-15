Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318413;
	b=tiq81tnY89m4DBPVuEKsL3d8kd91lgv+4f+AWGCFvBcUujFBz7q0xatnjxUCxIsygNo4
	 JrULLs7AxgzeJ/2/ciBm+kCVoe1kp6Q9mQDsfMDOB+Ssa8HCEdLaJv2w7djYWd1IwEF5Z
	 OVl57WllKHSe0rip6rVEzdGPMutAJkFl8tqpE2ICGiD+BcqQVetTs2zoyhjHmmGkLp/mu
	 RGCWtn4hqkZ+FlmpghMgpDOGgamRDS7WJccJA89e1tVsQj5u2RdoED3LXS38oDWJwIIK0
	 79v9SnVo1ZnDMQOWbNQPDzuj3RwPP8peJa4Ih92A0y4pF4z/1s5N+k1qJgyX7Wi7S2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=o738OrGlV4MR2zio+ujcHZKijAkgXGX3Cq7yozehOt8=;
	b=vIVFbid6gs3W2UPAJhyk3dOqtQVxt3KWN/Y9kF4+7vZ84rD28S0wkwaDDcjuuihr7lH/
	 aeFokVYydDBq5KmM/2kmwa2VnBW3a0gdu7+zEetqSmZyO/ao/HT/CrTaXJ5NzamwhKsgu
	 xbWHVvIPkzGaciPmgA+/1hBUJmh3u8TFCmHMzBACoQcw5i5saUmfjiDiIAhktiv1BQ2PC
	 4nygGb3Wn07bSojXS/6BrmldUhOgh0fhVUuO3g6XQftS4Bub7UdRdkzhY4iwhqb8+XuKS
	 2wUf89O7jap3I52bqIFkQHZbKG3thPFP7euXrqBT/jsayLO2Ri5byfrI9mJCNQUS7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=UqkNhH0P;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D5F606A31D;
	Tue, 15 Dec 2026 07:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=UqkNhH0P
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jpSlT0V7Wz5HKfn;
	Tue, 15 Dec 2026 15:06:45 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797318405;
	bh=E+8MNW5umGQlTksAQz744Aj/c8IZdN7ipY/JJFQFuag=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=UqkNhH0PRRHBZtD+Aex2MMo57C7WdCD8ID1ySRaBE/bFF9lhutV84yzMcsoFWjrp9
	 edRhyaDzWUp+SJDJyl3pzc/6c6UcYjcryZFXTsqXpGtnWKqA0Z0b6aJDt3uzMPKM6N
	 p99j4IzeSIMBsbOqOuVpsxb1WNA4PNYT7gm3ZjWZh+QHusI6XTtZQ7ACCqA8RGQdQi
	 cv8IdZ05yC/6XLORb+o3Xxk2yyYBoTUWd0v0wQPSthVx9l8I03PYlacK/YukzAvvL5
	 yX1JZ1aaIUzA0DgKlorGjRb2Ae4JX9UkKFbvxKEMhOXmgXC5z875wGNelWGX77APko
	 avb7umOb3VYmw==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BF76d1O090929;
	Tue, 15 Dec 2026 15:06:39 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 15 Dec 2026 15:06:41 +0800 (CST)
X-Zmail-TransId: 2afc6b20e7018ed-395f3
X-Mailer: Zmail v1.0
Message-ID: <20261215150641083TjMdTGpzBPsy1lc5i1-Fs@zte.com.cn>
In-Reply-To: <202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn>
References: 202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn
Date: Tue, 15 Dec 2026 15:06:41 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <tom.leiming@gmail.com>, <axboe@kernel.dk>
Cc: <linux-block@vger.kernel.org>, <shuah@kernel.org>,
        <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDIvMl0gc2VsZnRlc3RzOiB1YmxrOiBleGVyY2lzZSBjYW5jZWxsYXRpb24gZHVyaW5nIHJlY292ZXJ5?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BF76d1O090929
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 15 Dec 2026 15:06:45 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B20E705.000/4jpSlT0V7Wz5HKfn

From: Shao Mingyin <shao.mingyin@zte.com.cn>

Exercise three ways a server command can be left behind by the quiesce
cancellation scan. Delay a direct write with the fault_inject target
and quiesce while the request is in flight. Then submit a
NEED_GET_DATA whose buffer cannot be mapped and a COMMIT that still
holds a registered request buffer when quiesce starts.

Require an ABORT for every tag in the two command tests, and require
the device to reach QUIESCED before a cleanup scan can change the
result. Submit writes on a separate io_uring instance so the state
assertions do not depend on the server ring retaining the block file.

The delayed COMMIT already passes after b79225a8965f. On that code the
other two scenarios abort only three of four commands. All three pass
with the accompanying driver change.

Suggested-by: Ming Lei <tom.leiming@gmail.com>
Link: https://lore.kernel.org/r/avkYMF-_bBaIfBly@fedora-laptop
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
This is the companion selftest of the two-patch follow-up on top of
b79225a8965f.  It was built and run on 29beb21 (next-20261204) in a
4-vCPU QEMU/TCG guest.  unpatched is that tree with only b79225a8965f;
patched adds the companion driver change.  Both kernels use the same
initramfs and no kernel hook.

                            unpatched              patched
  delayed COMMIT            write done, QUIESCED   write done, QUIESCED
  late NEED_GET_DATA        3/4 ABORT             4/4 ABORT
  held COMMIT               3/4 ABORT             4/4 ABORT
  stop_restart              8/8 reads             8/8 reads
  stop_live_restart         8/8 reads             8/8 reads

On patched both command scenarios reach QUIESCED and the held COMMIT
write completes.  On unpatched the fourth tag in each returns no ABORT
within the 3 s wait, so the two command tests fail there.  The test
ran twice per kernel with the same results.  It covers these three
arrival patterns only; concurrent buffer registration and
unregistration, other buffer modes, and weak-memory architectures were
not exercised.

 tools/testing/selftests/ublk/Makefile         |   1 +
 .../testing/selftests/ublk/test_recover_05.sh |  71 +++++++
 .../selftests/ublk/ublk_cancel_ready.c        | 176 +++++++++++++++++-
 3 files changed, 246 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_recover_05.sh

diff --git a/tools/testing/selftests/ublk/Makefile b/tools/testing/selftests/ublk/Makefile
index 8fc3291eaed947b67181c98a960cdc54ac90d5e7..ab0f1f3009e53c6cbece945a2b541a775a4d0622 100644
--- a/tools/testing/selftests/ublk/Makefile
+++ b/tools/testing/selftests/ublk/Makefile
@@ -47,6 +47,7 @@ TEST_PROGS += test_recover_01.sh
 TEST_PROGS += test_recover_02.sh
 TEST_PROGS += test_recover_03.sh
 TEST_PROGS += test_recover_04.sh
+TEST_PROGS += test_recover_05.sh
 TEST_PROGS += test_stripe_01.sh
 TEST_PROGS += test_stripe_02.sh
 TEST_PROGS += test_stripe_03.sh
diff --git a/tools/testing/selftests/ublk/test_recover_05.sh b/tools/testing/selftests/ublk/test_recover_05.sh
new file mode 100755
index 0000000000000000000000000000000000000000..8f3ca692176f817635d451afe8b8edbef60059d5
--- /dev/null
+++ b/tools/testing/selftests/ublk/test_recover_05.sh
@@ -0,0 +1,71 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+. "$(cd "$(dirname "$0")" && pwd)"/test_common.sh
+
+ERR_CODE=0
+CANCEL_PROG="$(_ublk_test_top_dir)/ublk_cancel_ready"
+
+if ! _have_feature "QUIESCE"; then
+	exit "$UBLK_SKIP_CODE"
+fi
+
+_prep_test "recover" "cancel commands arriving after the quiesce scan"
+
+late_commit()
+{
+	local id pid state busy i ret=255
+
+	id=$(_add_ublk_dev -t fault_inject -q 1 -d 2 -r 1 \
+		--no_auto_part_scan --delay_us 3000000) || return $?
+	# One busy tag and one idle FETCH let QUIESCE_DEV finish its scan
+	# while fault_inject is still delaying the first I/O's COMMIT.
+	timeout 15 dd if=/dev/zero of="/dev/ublkb$id" oflag=direct \
+		bs=4k count=1 > "$UBLK_TMP" 2>&1 &
+	pid=$!
+	for ((i = 0; i < 40; i++)); do
+		busy=$(awk '{ print $1 + $2 }' "/sys/block/ublkb$id/inflight")
+		[ "$busy" -gt 0 ] && break
+		kill -0 "$pid" 2>/dev/null || break
+		sleep 0.05
+	done
+	if [ "$busy" -gt 0 ] && kill -0 "$pid" 2>/dev/null && \
+		"$UBLK_PROG" quiesce -n "$id"; then
+		if wait "$pid"; then
+			pid=""
+			for ((i = 0; i < 50; i++)); do
+				state=$(_get_ublk_dev_state "$id")
+				[ "$state" = "QUIESCED" ] && break
+				sleep 0.1
+			done
+			if [ "$state" = "QUIESCED" ]; then
+				echo "delayed COMMIT: write completed, device QUIESCED"
+				ret=0
+			else
+				echo "delayed COMMIT left device $state"
+			fi
+		fi
+	else
+		echo "could not quiesce while the delayed write was in flight"
+	fi
+	if [ -n "$pid" ]; then
+		kill "$pid" 2>/dev/null
+		wait "$pid" 2>/dev/null
+	fi
+	[ "$ret" -eq 0 ] || cat "$UBLK_TMP"
+	# Do not let cleanup's second cancel scan satisfy the assertion above.
+	"$UBLK_PROG" del -n "$id" >/dev/null 2>&1
+	return "$ret"
+}
+
+late_commit || ERR_CODE=255
+if _have_feature "NEED_GET_DATA"; then
+	timeout 20 "$CANCEL_PROG" late_get_data || ERR_CODE=255
+fi
+
+if _have_feature "ZERO_COPY"; then
+	timeout 20 "$CANCEL_PROG" held_commit || ERR_CODE=255
+fi
+
+_cleanup_test
+_show_result "$TID" "$ERR_CODE"
diff --git a/tools/testing/selftests/ublk/ublk_cancel_ready.c b/tools/testing/selftests/ublk/ublk_cancel_ready.c
index 23071babc0e4c52e5ed27b90b8a1522a045065ac..8dc87e8f3c2fdbd67ced38b31fd76f86c4e976ef 100644
--- a/tools/testing/selftests/ublk/ublk_cancel_ready.c
+++ b/tools/testing/selftests/ublk/ublk_cancel_ready.c
@@ -236,8 +236,8 @@ static void cleanup(void)
 /* race_async_fetch sets IOSQE_ASYNC on the io commands */
 static int io_cmd_sqe_flags;
 
-static void queue_io_cmd(struct io_uring *ring, __u32 op, int q, int tag,
-			 int res)
+static struct io_uring_sqe *
+queue_io_cmd(struct io_uring *ring, __u32 op, int q, int tag, int res)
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
@@ -911,6 +912,175 @@ static int test_recovery(void)
 	return ret;
 }
 
+/* Exercise late publication and a committed request retaining a buffer. */
+static int test_late_command(bool hold_buffer)
+{
+	const __u64 write_cookie = ~0ULL;
+	struct __kernel_timespec ts = { .tv_sec = 3 };
+	struct io_uring_sqe *sqe;
+	struct io_uring_cqe *cqe;
+	struct ublksrv_io_cmd *cmd;
+	struct io_uring ring, writes;
+	unsigned int aborted_tags = 0;
+	bool ring_live = true, writes_live = false;
+	void *buf = NULL;
+	char path[64];
+	int fd = -1, tag, state = -1, aborted = 0, ret = KSFT_FAIL;
+
+	if (add_dev(1, UBLK_F_QUIESCE | UBLK_F_USER_RECOVERY |
+		    UBLK_F_USER_RECOVERY_REISSUE |
+		    (hold_buffer ? UBLK_F_SUPPORT_ZERO_COPY : UBLK_F_NEED_GET_DATA)))
+		return KSFT_FAIL;
+	if (io_uring_queue_init(DEPTH + 4, &ring, 0))
+		return KSFT_FAIL;
+
+	if (hold_buffer && io_uring_register_buffers_sparse(&ring, 1))
+		goto out;
+	for (tag = 0; tag < DEPTH; tag++) {
+		sqe = queue_io_cmd(&ring, UBLK_U_IO_FETCH_REQ, 0, tag, 0);
+		if (hold_buffer) {
+			cmd = (struct ublksrv_io_cmd *)sqe->cmd;
+			cmd->addr = 0;
+		}
+	}
+	if (io_uring_submit(&ring) != DEPTH || start_dev())
+		goto out;
+
+	snprintf(path, sizeof(path), "/dev/ublkb%d", dev_id);
+	fd = open(path, O_RDWR | O_DIRECT);
+	if (fd < 0 || posix_memalign(&buf, getpagesize(), 4096))
+		goto out;
+	memset(buf, 0, 4096);
+	if (io_uring_queue_init(2, &writes, 0))
+		goto out;
+	writes_live = true;
+	sqe = get_sqe(&writes);
+	io_uring_prep_write(sqe, fd, buf, 4096, 0);
+	io_uring_sqe_set_data64(sqe, write_cookie);
+	if (io_uring_submit(&writes) != 1 ||
+	    io_uring_wait_cqe_timeout(&ring, &cqe, &ts))
+		goto out;
+	if (cqe->user_data >= DEPTH ||
+	    cqe->res != (hold_buffer ? UBLK_IO_RES_OK : UBLK_IO_RES_NEED_GET_DATA)) {
+		fprintf(stderr, "unexpected FETCH result %d\n", cqe->res);
+		io_uring_cqe_seen(&ring, cqe);
+		goto out;
+	}
+	tag = cqe->user_data;
+	io_uring_cqe_seen(&ring, cqe);
+
+	if (hold_buffer) {
+		sqe = queue_io_cmd(&ring, UBLK_U_IO_REGISTER_IO_BUF, 0, tag, 0);
+		cmd = (struct ublksrv_io_cmd *)sqe->cmd;
+		cmd->addr = 0;	/* index in the sparse buffer table */
+		if (io_uring_submit(&ring) != 1 ||
+		    io_uring_wait_cqe_timeout(&ring, &cqe, &ts))
+			goto out;
+		if (cqe->res || cqe->user_data != tag) {
+			fprintf(stderr, "buffer registration failed: %d\n", cqe->res);
+			io_uring_cqe_seen(&ring, cqe);
+			goto out;
+		}
+		io_uring_cqe_seen(&ring, cqe);
+		sqe = queue_io_cmd(&ring, UBLK_U_IO_COMMIT_AND_FETCH_REQ, 0, tag, 4096);
+		cmd = (struct ublksrv_io_cmd *)sqe->cmd;
+		cmd->addr = 0;
+		if (io_uring_submit(&ring) != 1)
+			goto out;
+		/* COMMIT has run, but the registered buffer keeps its write alive. */
+		if (io_uring_peek_cqe(&writes, &cqe) != -EAGAIN) {
+			fprintf(stderr, "write did not retain its buffer reference\n");
+			goto out;
+		}
+	}
+	/* The other tags are idle, so the control scan can finish now. */
+	if (ublk_ctrl_quiesce_dev(ctrl(), 1000))
+		goto out;
+	if (!hold_buffer) {
+		sqe = queue_io_cmd(&ring, UBLK_U_IO_NEED_GET_DATA, 0, tag, 0);
+		cmd = (struct ublksrv_io_cmd *)sqe->cmd;
+		/* No mapped buffer: ublk_start_io() must requeue the write. */
+		cmd->addr = ~0ULL;
+		if (io_uring_submit(&ring) != 1)
+			goto out;
+	}
+
+	while (aborted < DEPTH) {
+		if (io_uring_wait_cqe_timeout(&ring, &cqe, &ts)) {
+			fprintf(stderr, "%sonly %d/%d commands aborted\n",
+				hold_buffer ? "held COMMIT: " : "", aborted, DEPTH);
+			goto out;
+		}
+		if (cqe->user_data >= DEPTH || cqe->res != UBLK_IO_RES_ABORT) {
+			fprintf(stderr, "unexpected completion %llu: %d\n",
+				(unsigned long long)cqe->user_data, cqe->res);
+			io_uring_cqe_seen(&ring, cqe);
+			goto out;
+		}
+		if (aborted_tags & (1U << cqe->user_data)) {
+			fprintf(stderr, "duplicate ABORT completion\n");
+			io_uring_cqe_seen(&ring, cqe);
+			goto out;
+		}
+		aborted_tags |= 1U << cqe->user_data;
+		aborted++;
+		io_uring_cqe_seen(&ring, cqe);
+	}
+	/* Release the server ring's file references before closing /dev/ublkcN. */
+	io_uring_queue_exit(&ring);
+	ring_live = false;
+	close_cdev();
+	for (int i = 0; i < 30; i++) {
+		state = dev_state();
+		if (state == UBLK_S_DEV_QUIESCED)
+			break;
+		usleep(100000);
+	}
+	if (state != UBLK_S_DEV_QUIESCED) {
+		fprintf(stderr, "device did not quiesce after command cancellation\n");
+		goto out;
+	}
+	if (hold_buffer) {
+		if (io_uring_wait_cqe_timeout(&writes, &cqe, &ts))
+			goto out;
+		if (cqe->user_data != write_cookie || cqe->res != 4096) {
+			fprintf(stderr, "committed write failed: %d\n", cqe->res);
+			io_uring_cqe_seen(&writes, cqe);
+			goto out;
+		}
+		io_uring_cqe_seen(&writes, cqe);
+		printf("held COMMIT: %d aborts, write completed, device QUIESCED\n",
+		       aborted);
+	} else {
+		printf("late NEED_GET_DATA: %d aborts, device QUIESCED\n", aborted);
+	}
+	ret = KSFT_PASS;
+out:
+	/* A second scan is cleanup only, never part of the success condition. */
+	if (hold_buffer && ring_live)
+		io_uring_unregister_buffers(&ring);
+	ublk_ctrl_stop_dev(ctrl());
+	close_cdev();
+	if (ring_live)
+		io_uring_queue_exit(&ring);
+	if (writes_live)
+		io_uring_queue_exit(&writes);
+	if (fd >= 0)
+		close(fd);
+	free(buf);
+	return ret;
+}
+
+static int test_late_get_data(void)
+{
+	return test_late_command(false);
+}
+
+static int test_held_commit(void)
+{
+	return test_late_command(true);
+}
+
 static const struct {
 	const char *name;
 	int (*fn)(void);
@@ -924,6 +1094,8 @@ static const struct {
 	{ "race_async_fetch",	test_race_async_fetch },
 	{ "stop_attached",	test_stop_attached },
 	{ "stop_live_restart",	test_stop_live_restart },
+	{ "late_get_data",	test_late_get_data },
+	{ "held_commit",		test_held_commit },
 };
 
 int main(int argc, char **argv)
-- 
2.43.0
