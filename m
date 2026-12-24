Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102774;
	b=vsd6pkJC46Ruf6oY8oqXWOD5VIijPKRaTDpIY0Nogv8n4HWkxVQVQpViZTszjgAHf5/U
	 092hKSnZv2nYPdO7zpn5yIumyUOKQAD/qKyjTTJ51xm9bHazh+JnzxHmdGCHf15ICX8xN
	 I7r6FiMyydOsO/hRImaIo5Q8f3IsFbaupRx1YMfQgMsCC7ViqvVqDsfkfrKW4MJbFeFNe
	 wVbzXGPw2sA6VdDIs655dEF0YWzAWUJQUbiHo1Q2R+zHUZB9j4DljKu0bXHdMOwVd8fZc
	 +SmfqrPvet8DOcxDYWe0J7BnAxreSvOdNRbomU155lWpnitBZwIYqLp4bISRmbqRpDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102774;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:Sender:X-CM-SenderInfo;
	bh=TNqc8Ms+/pJ0gjP7Z4AovVq4Lc8e36W/vSFoVMAfRY4=;
	b=rh1Rh5OXMoDcYCe+PZeY/rDGS32I5vgafnTq1C5P/V2o8fWOaHbunX/BbWYCM78jFQ3+
	 74niu1BzlZ0vWjbYmzDqvlbJ0P8pABNK81zLD05HT7ubOOmcmzyKxw4Bwt5uIksX8gik1
	 zdW97kCefLWDe2AhIexVWx2WNxFW2a2ph/Zpy/PLBkOA0rL9anBx81xYeB/3Hlhqi6C8c
	 Gx105Nf/jyjGMoUdOmETzFTQYkf07F36LWa+/NWZRKSwFhUSc0j1A6TZd1DXIOp9c6Cwk
	 UmJkAwx7b+fnIMpaMkVcgp1JLmBEmjj0FK8lvCmwyObaZ6gOPWmFI94Q4wajU3ibmfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HoRQDAke;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA818606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 08:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA818606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HoRQDAke
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=TN
	qc8Ms+/pJ0gjP7Z4AovVq4Lc8e36W/vSFoVMAfRY4=; b=HoRQDAkeGY42J48kzF
	COjUerdakWR/SLPns5wanqIkCrTTe5g4GSTgwbkRav6xFdRQuSqg915Mi1OZshnL
	/vS2irKCkLyay5bd9cn7wfnDsdqB3gSPJq2ko4nGSbklV8S40qCDy2TaQnWEuoQE
	w9SNkwz5aptmBIi+lMTKZqcoQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3r2Dk3ixrOFzfQg--.32878S2;
	Thu, 24 Dec 2026 16:59:17 +0800 (CST)
From: Yang Xiuwei <yangxiuwei@kylinos.cn>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: Christoph Hellwig <hch@lst.de>,
	linux-block@vger.kernel.org,
	Yang Xiuwei <yangxiuwei@kylinos.cn>
Subject: [PATCH blktests] block/049: accept polled PI I/O that fits in one bio
Date: Thu, 24 Dec 2026 16:59:14 +0800
Message-Id: <20261224085914.475579-1-yangxiuwei@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3r2Dk3ixrOFzfQg--.32878S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3KFW7WrW5Gr4UCF4rKr1fXrb_yoWDAF15pr
	WFq34qvFWUKr43G393Ar45CF9xCw45Aw47WrZxC340yr13ZFnIvF4xKF1YqF4kKrZ7WFyU
	GrsFqa90kr4DXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UUrchUUUUU=
Sender: yangxiuwei2025@163.com
X-CM-SenderInfo: p1dqw55lxzvxisqskqqrwthudrp/xtbC6QfWZ2ss3uczLQAA3-

block/049 currently expects every IOPOLL request with a PI attribute
to fail with -EOPNOTSUPP. Kernels that map user PI on the async path
can complete a request that fits in one bio, so that expectation is
too strict.

Allow the single-bio write and read to succeed, and check that the
returned data and PI match. Keep requiring -EOPNOTSUPP for a PI
request larger than one bio, and for kernels that still reject the
combination.

Signed-off-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
---
Kernel patch:
https://lore.kernel.org/linux-block/20261224024238.4123964-1-yangxiuwei@kylinos.cn/

 src/metadata-iopoll.c | 281 ++++++++++++++++++++++++++++++++++--------
 tests/block/049       |  21 ++--
 2 files changed, 245 insertions(+), 57 deletions(-)

diff --git a/src/metadata-iopoll.c b/src/metadata-iopoll.c
index a452b04..be7eb81 100644
--- a/src/metadata-iopoll.c
+++ b/src/metadata-iopoll.c
@@ -1,16 +1,28 @@
 // SPDX-License-Identifier: GPL-3.0+
 // Copyright (C) 2026 Yang Xiuwei <yangxiuwei@kylinos.cn>
 /*
- * IOPOLL direct read with a PI attribute. The fixed kernel completes it
- * with -EOPNOTSUPP.
+ * Issue io_uring IOPOLL I/O with user PI metadata on a block device.
+ * The device must have 512-byte sectors and 8-byte T10 PI.
+ *
+ * A PI request that fits in one bio may complete or return -EOPNOTSUPP.
+ * A PI request larger than one bio must return -EOPNOTSUPP.
+ *
+ * usage: metadata-iopoll <blockdev>
+ *
+ * exit:  0 = the requests completed as expected
+ *        1 = unexpected completion, data or PI mismatch, timeout, or a
+ *            setup error
+ *        2 = the kernel has no IORING_FEAT_RW_ATTR
  */
 #include <errno.h>
 #include <fcntl.h>
 #include <signal.h>
+#include <stdint.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
 #include <unistd.h>
+#include <linux/fs.h>
 #include <liburing.h>
 
 #ifndef IORING_RW_ATTR_FLAG_PI
@@ -27,16 +39,20 @@ struct io_uring_attr_pi {
 #endif
 
 #ifndef IO_INTEGRITY_CHK_GUARD
-#define IO_INTEGRITY_CHK_GUARD  (1U << 0)
-#define IO_INTEGRITY_CHK_REFTAG (1U << 1)
+#define IO_INTEGRITY_CHK_GUARD	(1U << 0)
+#define IO_INTEGRITY_CHK_REFTAG	(1U << 1)
 #endif
 
 #ifndef IORING_FEAT_RW_ATTR
 #define IORING_FEAT_RW_ATTR	(1U << 16)
 #endif
 
-#define DATA_LEN 4096
-#define META_LEN 64
+#define LBA_SIZE	512
+#define PI_SIZE		8
+#define DATA_LEN	4096
+#define META_LEN	((DATA_LEN / LBA_SIZE) * PI_SIZE)
+#define BIO_MAX_VECS	256
+#define PI_FLAGS	(IO_INTEGRITY_CHK_GUARD | IO_INTEGRITY_CHK_REFTAG)
 
 static void on_alarm(int sig)
 {
@@ -45,68 +61,235 @@ static void on_alarm(int sig)
 	_exit(1);
 }
 
-int main(int argc, char **argv)
+static unsigned short crc_t10dif(const unsigned char *data, unsigned int len)
 {
-	struct io_uring ring;
-	struct io_uring_sqe *sqe;
-	struct io_uring_cqe *cqe;
-	struct io_uring_attr_pi pi = {
-		.flags = IO_INTEGRITY_CHK_GUARD | IO_INTEGRITY_CHK_REFTAG,
-		.len = META_LEN,
-		.seed = 1,
-	};
-	void *data, *meta;
-	int fd, ret;
+	unsigned short crc = 0;
+	unsigned int i, j;
 
-	if (argc != 2)
-		return 1;
+	for (i = 0; i < len; i++) {
+		crc ^= (unsigned short)data[i] << 8;
+		for (j = 0; j < 8; j++) {
+			if (crc & 0x8000)
+				crc = (crc << 1) ^ 0x8bb7;
+			else
+				crc <<= 1;
+		}
+	}
+	return crc;
+}
 
-	signal(SIGALRM, on_alarm);
-	alarm(10);
+static void fill_pi(const unsigned char *data, unsigned char *meta,
+		    unsigned int len, unsigned int seed)
+{
+	unsigned int i;
 
-	fd = open(argv[1], O_RDONLY | O_DIRECT);
-	if (fd < 0) {
-		perror("open");
-		return 1;
-	}
-	if (posix_memalign(&data, 4096, DATA_LEN) ||
-	    posix_memalign(&meta, 4096, META_LEN)) {
-		perror("posix_memalign");
-		return 1;
-	}
-	pi.addr = (__u64)(uintptr_t)meta;
+	for (i = 0; i < len / LBA_SIZE; i++) {
+		unsigned char *p = meta + i * PI_SIZE;
+		unsigned short crc = crc_t10dif(data + i * LBA_SIZE, LBA_SIZE);
+		unsigned int ref = seed + i;
 
-	ret = io_uring_queue_init(8, &ring, IORING_SETUP_IOPOLL);
-	if (ret < 0) {
-		fprintf(stderr, "queue_init: %s\n", strerror(-ret));
-		return 1;
+		p[0] = crc >> 8;
+		p[1] = crc;
+		p[2] = 0;
+		p[3] = 0;
+		p[4] = ref >> 24;
+		p[5] = ref >> 16;
+		p[6] = ref >> 8;
+		p[7] = ref;
 	}
-	if (!(ring.features & IORING_FEAT_RW_ATTR))
-		return 2;
-	sqe = io_uring_get_sqe(&ring);
+}
+
+static int submit_pi_rw(struct io_uring *ring, int write, int fd, void *data,
+			unsigned int len, struct io_uring_attr_pi *pi)
+{
+	struct io_uring_sqe *sqe;
+	struct io_uring_cqe *cqe;
+	int ret;
+
+	sqe = io_uring_get_sqe(ring);
 	if (!sqe)
-		return 1;
-	io_uring_prep_read(sqe, fd, data, DATA_LEN, 0);
+		return -ENOMEM;
+
+	if (write)
+		io_uring_prep_write(sqe, fd, data, len, 0);
+	else
+		io_uring_prep_read(sqe, fd, data, len, 0);
 #ifdef PI_URING_COMPAT
 	sqe->__pad2[0] = IORING_RW_ATTR_FLAG_PI;
-	sqe->addr3 = (__u64)&pi;
+	sqe->addr3 = (__u64)(uintptr_t)pi;
 #else
 	sqe->attr_type_mask = IORING_RW_ATTR_FLAG_PI;
-	sqe->attr_ptr = (__u64)&pi;
+	sqe->attr_ptr = (__u64)(uintptr_t)pi;
 #endif
-	ret = io_uring_submit(&ring);
+
+	ret = io_uring_submit(ring);
 	if (ret < 1) {
 		fprintf(stderr, "submit: %d\n", ret);
-		return 1;
+		return ret;
 	}
-	ret = io_uring_wait_cqe(&ring, &cqe);
+	ret = io_uring_wait_cqe(ring, &cqe);
 	if (ret < 0) {
 		fprintf(stderr, "wait: %s\n", strerror(-ret));
+		return ret;
+	}
+	ret = cqe->res;
+	io_uring_cqe_seen(ring, cqe);
+	return ret;
+}
+
+static int init_ring(struct io_uring *ring)
+{
+	int ret;
+
+	ret = io_uring_queue_init(8, ring, IORING_SETUP_IOPOLL);
+	if (ret < 0) {
+		fprintf(stderr, "queue_init: %s\n", strerror(-ret));
+		return -1;
+	}
+	if (!(ring->features & IORING_FEAT_RW_ATTR)) {
+		io_uring_queue_exit(ring);
+		return 2;
+	}
+	return 0;
+}
+
+static int run_iopoll(int fd)
+{
+	struct io_uring ring;
+	struct io_uring_attr_pi pi = {
+		.flags = PI_FLAGS,
+		.len = META_LEN,
+		.seed = 0,
+	};
+	unsigned char *data = NULL, *meta = NULL;
+	unsigned char *verify = NULL, *meta_rd = NULL;
+	int ret = 1;
+
+	if (posix_memalign((void **)&data, 4096, DATA_LEN) ||
+	    posix_memalign((void **)&meta, 4096, META_LEN) ||
+	    posix_memalign((void **)&verify, 4096, DATA_LEN) ||
+	    posix_memalign((void **)&meta_rd, 4096, META_LEN)) {
+		perror("posix_memalign");
+		goto out_free;
+	}
+
+	ret = init_ring(&ring);
+	if (ret)
+		goto out_free;
+
+	memset(data, 0xaa, DATA_LEN);
+	fill_pi(data, meta, DATA_LEN, pi.seed);
+	pi.addr = (__u64)(uintptr_t)meta;
+
+	ret = submit_pi_rw(&ring, 1, fd, data, DATA_LEN, &pi);
+	if (ret == -EOPNOTSUPP) {
+		ret = 0;
+		goto out;
+	}
+	if (ret != DATA_LEN) {
+		fprintf(stderr, "write cqe %d\n", ret);
+		ret = 1;
+		goto out;
+	}
+
+	memset(verify, 0, DATA_LEN);
+	memset(meta_rd, 0, META_LEN);
+	pi.addr = (__u64)(uintptr_t)meta_rd;
+	ret = submit_pi_rw(&ring, 0, fd, verify, DATA_LEN, &pi);
+	if (ret != DATA_LEN) {
+		fprintf(stderr, "read cqe %d\n", ret);
+		ret = 1;
+		goto out;
+	}
+	if (memcmp(data, verify, DATA_LEN)) {
+		fprintf(stderr, "data mismatch\n");
+		ret = 1;
+		goto out;
+	}
+	if (memcmp(meta, meta_rd, META_LEN)) {
+		fprintf(stderr, "pi mismatch\n");
+		ret = 1;
+		goto out;
+	}
+	ret = 0;
+out:
+	io_uring_queue_exit(&ring);
+out_free:
+	free(data);
+	free(meta);
+	free(verify);
+	free(meta_rd);
+	return ret;
+}
+
+static int run_large_iopoll(int fd)
+{
+	struct io_uring ring;
+	struct io_uring_attr_pi pi = {
+		.flags = PI_FLAGS,
+		.seed = 0,
+	};
+	unsigned char *data = NULL, *meta = NULL;
+	unsigned int len, meta_len;
+	long pagesize;
+	int ret = 1;
+
+	pagesize = sysconf(_SC_PAGESIZE);
+	if (pagesize <= 0)
 		return 1;
+	len = pagesize * (BIO_MAX_VECS + 1);
+	meta_len = (len / LBA_SIZE) * PI_SIZE;
+
+	if (posix_memalign((void **)&data, pagesize, len) ||
+	    posix_memalign((void **)&meta, pagesize, meta_len)) {
+		perror("posix_memalign");
+		goto out_free;
+	}
+
+	ret = init_ring(&ring);
+	if (ret)
+		goto out_free;
+
+	memset(data, 0xaa, len);
+	fill_pi(data, meta, len, pi.seed);
+	pi.addr = (__u64)(uintptr_t)meta;
+	pi.len = meta_len;
+
+	ret = submit_pi_rw(&ring, 0, fd, data, len, &pi);
+	if (ret != -EOPNOTSUPP) {
+		fprintf(stderr, "large read cqe %d\n", ret);
+		ret = 1;
+		goto out;
 	}
-	if (cqe->res != -EOPNOTSUPP) {
-		fprintf(stderr, "cqe %d\n", cqe->res);
+	ret = 0;
+out:
+	io_uring_queue_exit(&ring);
+out_free:
+	free(data);
+	free(meta);
+	return ret;
+}
+
+int main(int argc, char **argv)
+{
+	int fd, ret;
+
+	if (argc != 2)
+		return 1;
+
+	signal(SIGALRM, on_alarm);
+	alarm(10);
+
+	fd = open(argv[1], O_RDWR | O_DIRECT);
+	if (fd < 0) {
+		perror("open");
 		return 1;
 	}
-	return 0;
+
+	ret = run_iopoll(fd);
+	if (!ret)
+		ret = run_large_iopoll(fd);
+
+	close(fd);
+	return ret;
 }
diff --git a/tests/block/049 b/tests/block/049
index 5ceefbe..f336645 100755
--- a/tests/block/049
+++ b/tests/block/049
@@ -2,19 +2,24 @@
 # SPDX-License-Identifier: GPL-3.0+
 # Copyright (C) 2026 Yang Xiuwei <yangxiuwei@kylinos.cn>
 #
-# IOPOLL combined with a PI attribute used to oops in bio_poll(). The kernel
-# rejects that combination with -EOPNOTSUPP.
+# Issue io_uring IOPOLL I/O with user PI metadata.
 #
-# Regression test for kernel commit 2a42e6fe1293 ("block: reject polled dio
-# with user integrity metadata").
+# IOPOLL with a PI attribute used to oops in bio_poll(). Commit 2a42e6fe1293
+# ("block: reject polled dio with user integrity metadata") stopped the oops
+# by returning -EOPNOTSUPP. Later kernels may complete a PI request that
+# fits in one bio.
 #
-# Kernels without IORING_FEAT_RW_ATTR are skipped. Kernels that advertise the
-# feature but lack 2a42e6fe1293 oops in bio_poll().
+# The test accepts both results, so the same case can run on kernels that
+# only have the reject fix and on kernels that allow polled PI I/O:
+# - a PI request that fits in one bio may return -EOPNOTSUPP, or succeed
+#   with matching data and PI
+# - a PI request larger than one bio must return -EOPNOTSUPP
+# - kernels without IORING_FEAT_RW_ATTR are skipped
 
 . tests/block/rc
 . common/scsi_debug
 
-DESCRIPTION="iopoll dio with user PI metadata returns -EOPNOTSUPP"
+DESCRIPTION="iopoll dio with user PI metadata"
 QUICK=1
 
 requires() {
@@ -28,7 +33,7 @@ test() {
 	echo "Running ${TEST_NAME}"
 
 	if ! _init_scsi_debug dif=1 dix=1 dev_size_mb=64 sector_size=512 \
-			submit_queues=2 poll_queues=1; then
+			delay=0 submit_queues=2 poll_queues=1; then
 		return 1
 	fi
 
-- 
2.25.1

