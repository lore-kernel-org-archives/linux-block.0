Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354957;
	b=DYvg8m136imvShGzBO2MgsnLhAkpkCujZvH5ruOPHpwul0BYx1Z3arAonGCdMuQKNFrn
	 QCExON+wUc4YW2cy2NJwKUa4Mxff1EZrnW+G8Q5Eh0lgDOoe0xJw7UZ5+fNJXFIa8oY9q
	 0wtS4tAl0UhIOVBDRbddPSpyKzGMpGt8cBUaWvGmQnuSFWZGjqOrORve5kOczbq4oyFNQ
	 wAwc4Qo7OPu5D/Ibtb7HVkL/Ceyy7xOsD+U6pjs16JSVmhDJFwV8EzeP1RBwebCXhF3rI
	 JhKUjqZkThuriEBZ0iWr3cTtRADAGobH24kBLvglqkzoY1AjstloR7/P0zCvRXPs+UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354957;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=0JTozREpwrQRBOOA5MxEokehGfg6txch48R2h3k9fUk=;
	b=lt/Ztjgfn4Qj7xY2LCr6SjXOKOup9zSph6cq8EbAGKHU51RABdbB/cYMeZDlWyGIH7Bj
	 TxFERI7KewUD2yA4eauzmK7JSdw28oI70ZWl6RPtt0ahRJQWNay7nK1AcR6c1G1Jwt/PM
	 QAkvbT8C//QrLoVPE+RofFLXJwEW13em3utJD2wTAMmcaROnKr3hiIiQTG5TZJ/uUPgl5
	 AJSNgHkvb/dtpniKLdCrGgjESo8A+kZue1uMZeSZ1lxxu0eNXwDNTt4TRy1z0llxdTVb3
	 gIeRJOLGC5RttEDMHX+ROecyTHxhoTYzFzVjmmNj0lC0DQBWEN+G/lS/aMv3emb1gmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=b++SIi0n;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF06606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 17:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=b++SIi0n
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwPg31882476
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 09:15:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=0JTozREpw
	rQRBOOA5MxEokehGfg6txch48R2h3k9fUk=; b=b++SIi0ngyI0vEWKWjqEXnsBF
	iUWSa71+AYN1hYosiJjm4+EhuFSP1wjYyiHzxPcHtTid0Q2FIK6FsxjeFkvOokVU
	TFYo+iY2PUXVfuCzNKz5TELxp9kULipuZ/ZjRTZXceXZAYvClCvVvhKeM4OK0m43
	ffjqELUhjAxKFcJxypjB9700FYWMlpep5IH0lurtmDu0AN5U1JHc0nunIp30xPPK
	F8WOoqLAEZ1qU1FH43l63tFlb7ADOCK0f3z+6EfV10ZaVbLjtTXf/oiUkVteB6f6
	rAcD/LMR0/R47U33kgr40R5uvk55dRlJdbSU3YOch8NP+p8HZ4Cs2C8jJ70SA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk6dp1jy0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 09:15:55 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 15 Dec 2026 17:15:54 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id A1CF030BB15DF; Tue, 15 Dec 2026 09:15:38 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <shinichiro.kawasaki@wdc.com>
CC: <linux-nvme@lists.infradead.org>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH] nvme: test passthrough metadata with mixed memory data vectors
Date: Tue, 15 Dec 2026 09:15:24 -0800
Message-ID: <20261215171524.2631442-1-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: CZaioLgv7uoDQtWgyd30hMv-hjN9cT_u
X-Authority-Analysis: v=2.4 cv=a6+lZkSF c=1 sm=1 tr=0 ts=6b2175cb cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=4h92JMTCafKA-fb_NiOh:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=Y8YAiFCVZIUOrIAiQeUA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: CZaioLgv7uoDQtWgyd30hMv-hjN9cT_u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX4VLf2mu1JYuE
 yeTwOraz49EarwQiC3SlJyHcHQj5ShqhdJTpD2va82aTBhQMtAIKAoSLEVuf1Bm5AjoDYafBwNS
 FSSZxL+XCD16talzw4bEBXprU1f2k/L4MH1pCJS0CqjHSWR0KzGBV4/veoEw8rhFKip+of16jOp
 Nj5cHsdGJQPy5PQiB0URmVzXd2fuTi5tktbFBUJPUzOOVzzOEFyGENkxFQaAMqytPiLigcQ+5C6
 JKoUPO8KcXzm/pYBUbCG9RHAZoIoApndCG0sjVBjb6ZeuJMSCfJRgQVzREdSwLHdWdufEwoEIwN
 NH5ZO8vQcrUbOSX5y0XqXa5k1AKCquzXf7AvLdSQ5c+pjUyCxhpbvj8wtJdIqeu/0454L0GtXxK
 FwFD4rrN8oxyZwP11rnawxxG5wR9EUGTEgxDS+NAk+g+xsQASPNfstBV3/J+AJHMi0xmqvy14Sd
 TGA88xmGCaOiv0xYU8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX0ouvZ7//HuQV
 NRNtYEDvOnQp7sDy4rH3QRlgnEtQ05J4SHnMA5fc9QGJW88JFfa490CTgNS5IIC1jBApV9YVYnP
 TIOC5dPebxz3Uel92nW4yTasXFjKtTo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

Passthrough attaches the integrity payload to the first bio of a request
only. The data can still need more than one bio: bio extraction stops at
a change of page map, so a vectored command with system memory followed
by the controller's p2pmem gets a second bio without a payload. Kernels
that walk the integrity of every bio in the request dereference NULL:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:blk_rq_count_integrity_sg+0x5c/0x240
  Call Trace:
   <TASK>
   blk_rq_integrity_map_user+0x72/0xb0
   nvme_map_user_request+0xcd/0x140
   nvme_submit_user_cmd+0x6e/0x110
   nvme_user_cmd64+0x1c3/0x250
   blkdev_ioctl+0x2e1/0x13e0
   __x64_sys_ioctl+0x49f/0xb60
   do_syscall_64+0xc2/0x640
   entry_SYSCALL_64_after_hwframe+0x76/0x7e

Add a test that sends such a command with a separate metadata buffer.
It needs a PCI namespace formatted with separate metadata on a
controller with a CMB. QEMU NVMe emulation can do this with
"cmb_size_mb=3D16" on the controller and "ms=3D64" on the namespace. The
command status is not checked since a controller may not accept its own
CMB as a data buffer; the test passes if the kernel doesn't crash.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
I posted a fix for this issue here:

  https://lore.kernel.org/linux-block/20261214175152.2978421-2-kbusch@met=
a.com/

But I thought it was only theoretical and not actually possible to hit
it. Turns out it fixes a real crash, so I'll be updating the commit
message for stable in the next version after addressing all the other
sashiko feedback from the series.

 src/.gitignore                |   1 +
 src/Makefile                  |   1 +
 src/nvme-passthrough-p2pmem.c | 116 ++++++++++++++++++++++++++++++++++
 tests/nvme/084                |  42 ++++++++++++
 tests/nvme/084.out            |   2 +
 5 files changed, 162 insertions(+)
 create mode 100644 src/nvme-passthrough-p2pmem.c
 create mode 100755 tests/nvme/084
 create mode 100644 tests/nvme/084.out

diff --git a/src/.gitignore b/src/.gitignore
index 9eecd0f..a3642e8 100644
--- a/src/.gitignore
+++ b/src/.gitignore
@@ -19,6 +19,7 @@
 /zbdioctl
 /miniublk
 /nvme-passthrough-meta
+/nvme-passthrough-p2pmem
 /ioctl-lbmd-query
 /nvme-passthru-admin-uring
 /nvme-delay-ioctl
diff --git a/src/Makefile b/src/Makefile
index fd054b8..d710bc3 100644
--- a/src/Makefile
+++ b/src/Makefile
@@ -24,6 +24,7 @@ C_TARGETS :=3D \
 	mount_clear_sock \
 	nvme-delay-ioctl \
 	nvme-passthrough-meta \
+	nvme-passthrough-p2pmem \
 	nvme-ana-log \
 	nvme-sentinel-read \
 	nvme-zone-report \
diff --git a/src/nvme-passthrough-p2pmem.c b/src/nvme-passthrough-p2pmem.=
c
new file mode 100644
index 0000000..dc6da44
--- /dev/null
+++ b/src/nvme-passthrough-p2pmem.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-3.0+
+// Copyright (C) 2026 Keith Busch
+
+/*
+ * Vectored nvme passthrough write and read with a separate metadata buf=
fer,
+ * where the data is one page of system memory followed by one page of t=
he
+ * controller's p2pmem. The pgmap change splits the data into two bios.
+ *
+ * usage: nvme-passthrough-p2pmem <nvmeXnY> <p2pmem/allocate> <metadata =
size>
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <sys/uio.h>
+#include <linux/nvme_ioctl.h>
+
+int main(int argc, char **argv)
+{
+	unsigned long page =3D sysconf(_SC_PAGESIZE), lbs, ms, nlb;
+	struct nvme_passthru_cmd64 cmd;
+	struct iovec iov[2];
+	struct statx stx;
+	void *meta;
+	int fd, pfd, nsid, ret;
+
+	if (argc < 4) {
+		fprintf(stderr, "usage: %s <dev> <p2pmem allocate> <ms>\n",
+			argv[0]);
+		return EINVAL;
+	}
+
+	/* a block device reports its logical block size as the dio offset */
+	if (statx(AT_FDCWD, argv[1], 0, STATX_DIOALIGN, &stx) < 0) {
+		perror("statx");
+		return errno;
+	}
+	if (!(stx.stx_mask & STATX_DIOALIGN)) {
+		fprintf(stderr, "no dio alignment for %s\n", argv[1]);
+		return EINVAL;
+	}
+	lbs =3D stx.stx_dio_offset_align;
+	ms =3D strtoul(argv[3], NULL, 0);
+	if (!lbs || lbs > page || !ms) {
+		fprintf(stderr, "unsupported format: lbs %lu ms %lu\n", lbs, ms);
+		return EINVAL;
+	}
+
+	fd =3D open(argv[1], O_RDWR);
+	if (fd < 0) {
+		perror("open");
+		return errno;
+	}
+	nsid =3D ioctl(fd, NVME_IOCTL_ID);
+	if (nsid < 0) {
+		perror("namespace id");
+		return errno;
+	}
+	pfd =3D open(argv[2], O_RDWR);
+	if (pfd < 0) {
+		perror("open p2pmem");
+		return errno;
+	}
+
+	/* full pages so the vectors don't need a bounce buffer */
+	iov[0].iov_base =3D mmap(NULL, page, PROT_READ | PROT_WRITE,
+			       MAP_PRIVATE | MAP_ANONYMOUS | MAP_POPULATE, -1, 0);
+	iov[1].iov_base =3D mmap(NULL, page, PROT_READ | PROT_WRITE, MAP_SHARED=
,
+			       pfd, 0);
+	if (iov[0].iov_base =3D=3D MAP_FAILED || iov[1].iov_base =3D=3D MAP_FAI=
LED) {
+		perror("mmap");
+		return errno;
+	}
+	iov[0].iov_len =3D iov[1].iov_len =3D page;
+
+	nlb =3D 2 * page / lbs;
+	meta =3D calloc(nlb, ms);
+	if (!meta)
+		return ENOMEM;
+
+	cmd =3D (struct nvme_passthru_cmd64) {
+		.opcode		=3D 1,
+		.nsid		=3D nsid,
+		.addr		=3D (uintptr_t)iov,
+		.vec_cnt	=3D 2,
+		.metadata	=3D (uintptr_t)meta,
+		.metadata_len	=3D nlb * ms,
+		.cdw12		=3D nlb - 1,
+	};
+
+	/*
+	 * Only the kernel's handling of the request matters here, not the
+	 * command status: emulated controllers may not accept their own CMB
+	 * as a data buffer.
+	 */
+	ret =3D ioctl(fd, NVME_IOCTL_IO64_CMD_VEC, &cmd);
+	if (ret < 0) {
+		perror("nvme-write");
+		return errno;
+	}
+
+	cmd.opcode =3D 2;
+	ret =3D ioctl(fd, NVME_IOCTL_IO64_CMD_VEC, &cmd);
+	if (ret < 0) {
+		perror("nvme-read");
+		return errno;
+	}
+	return 0;
+}
diff --git a/tests/nvme/084 b/tests/nvme/084
new file mode 100755
index 0000000..569562a
--- /dev/null
+++ b/tests/nvme/084
@@ -0,0 +1,42 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Keith Busch <kbusch@kernel.org>
+#
+# Vectored passthrough with metadata, where the data vectors come from s=
ystem
+# memory and the controller's p2pmem. The pgmap change splits the data i=
nto
+# two bios, but only the first carries the metadata. This is a regressio=
n test
+# for the kernel commit "block: stop integrity walks at the end of the
+# payload". Requires TEST_DEV as a PCI namespace formatted with separate
+# metadata on a controller with a CMB, such as QEMU NVMe emulation with
+# "cmb_size_mb=3D16" on the controller and "ms=3D64" on the namespace.
+
+. tests/nvme/rc
+
+DESCRIPTION=3D"vectored passthrough metadata with system memory and p2pm=
em"
+QUICK=3D1
+
+requires() {
+	_nvme_requires
+}
+
+device_requires() {
+	_require_test_dev_is_nvme_pci
+	_require_test_dev_is_not_nvme_multipath
+	_test_dev_has_metadata
+	_test_dev_disables_extended_lba
+	if [[ ! -e "${TEST_DEV_SYSFS}/device/device/p2pmem/allocate" ]]; then
+		SKIP_REASONS+=3D("$TEST_DEV controller has no p2pmem")
+	fi
+}
+
+test_device() {
+	echo "Running ${TEST_NAME}"
+
+	if ! src/nvme-passthrough-p2pmem "${TEST_DEV}" \
+		"${TEST_DEV_SYSFS}/device/device/p2pmem/allocate" \
+		"$(<"${TEST_DEV_SYSFS}/metadata_bytes")"; then
+		echo "src/nvme-passthrough-p2pmem failed"
+	fi
+
+	echo "Test complete"
+}
diff --git a/tests/nvme/084.out b/tests/nvme/084.out
new file mode 100644
index 0000000..1d6b274
--- /dev/null
+++ b/tests/nvme/084.out
@@ -0,0 +1,2 @@
+Running nvme/084
+Test complete
--=20
2.52.1


