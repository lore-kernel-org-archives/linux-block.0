Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.154.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633196;
	b=AYOuUngcZezpmrjhQNAdnL7z7IaUNyfHj2s5jlkN3TJOHim8ptnhQcXXJvyeKSTn3Nzf
	 rMAMyXHctSTkIDozN+bsn/y278pz+WD0sHrwMGUZFOYdI/Tp5smPF+wCzuNuEufnUdzCK
	 VamwhLLrHtq3/qQ21gycC/b1excDMhlAlThE3lzl/1HVEoF/kxG75gji8sCERbbg1FTAS
	 V1SW6gI12iZpNqAbpdWSCN6tDMk/d29Ai5a3LOj9MKcP249TVl0yOnGghvrGpQ9WmEbnL
	 NJV177nSCVbM4DryoiOdCWdGY0fd5S47pKJMIfOiBitLWdVgl/PqhAlCIohV9WNgBcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633196;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5orWadGhO4A1vslg/MJehTByqWfEnS0DL+c6hhMn2UI=;
	b=z+pi58rkM98nvkTk0Nyff0wjy6lARvLqTRhH1DMJxlCxegV8TOO4X2UkAoZZeZJhnsdn
	 08bWmsptKRMlzQbCpZtiTiBmmDiXTgp6Fe+3C6qId9UUhf2YLiLwqUEGHWhXQoh1T23oo
	 xZ7rk+O8xJAxNlfbiDBNEw5TdbaGIYMh79GnGW3KO05eaEGGre0jTL23P6LhSRzxLpxf0
	 fq3sCqtbzKzbHkTFu/h9EbIgLoXIT1bbdpPtCbo+LGSEc2WG08ZaxsRrF/s8I+XfFn6hM
	 R6sqXrkQyyu3+NIk6KGhYE6SMHHsbxr0wVVEybfuTwh3dppX7i/8uji9gDYOpWYG5rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ktW4+Puh;
	arc=none smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED57606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 12:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ktW4+Puh
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798633195; x=1830169195;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=QYVgbmJBqQEivjYZmshJon9x5eY5LoQSEe/YiR9OdSM=;
  b=ktW4+PuhwfXp0i23QzveQGCCYfAkekXbTflg2gAdTE+dcoxgmFZMBmX5
   zML5roLAnYingTh3s84H507YLYV5mC7wP4yhfO+s0LgblPoVuDSZWzPQK
   MMgNvwhLUe3FHC4W2fhn4oDDYXMzxEOk2RD0Qhc2vxS91Z4ZUibOJSX0r
   71AFXcs19vrKWjgM8F4nW+aiNX+I+6tIZM27QHoc/r5wJhKlU1bvDz5Yd
   OYNr1eLtd9jfS33YsF0LpeL7uNLjbt55a2x87hSSXoykndatjX6xqvwfT
   YYIWwDc5XyPfJA6GAc01ByDRIqsrWvgZvcGN7ganHApDP8+ibAPMHEfkv
   w==;
X-CSE-ConnectionGUID: vwg7yd61Q5S5ozB1k9mUDA==
X-CSE-MsgGUID: /LRBAMCvSVa0Q91n3ZDZgg==
X-IronPort-AV: E=Sophos;i="6.29,136,1794844800"; 
   d="scan'208";a="160317381"
Received: from uls-op-cesaip01.wdc.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 30 Dec 2026 20:19:49 +0800
X-CSE-ConnectionGUID: mtJWJXTUR82u5OllIq3Syg==
X-CSE-MsgGUID: Bbhl3mK9Qbqcj7+OLqF36A==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Dec 2026 04:19:49 -0800
X-CSE-ConnectionGUID: PRhNCH0sQxmtxg5zwFjjTw==
X-CSE-MsgGUID: 09dX56vBSz+rh/E/jDuwag==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 30 Dec 2026 04:19:49 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-block@vger.kernel.org
Cc: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH blktests] contrib: add scripts to run blktests with virtme-ng
Date: Wed, 30 Dec 2026 21:19:48 +0900
Message-ID: <20261230121948.636169-1-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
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

It takes rather long time to run blktests repeatedly for debug target
kernels because of the time to install the test target kernel to the
test target system. To reduce the turn around time, virtme-ng [1] is
useful. Add helper scripts to run blktests using virtme-ng per
suggestion by Johannes [2].

After building a kernel in ~/linux, the command line below will run
blktests on the built kernel. With this, kernel installation step is no
longer required.

 $ KDIR=~/linux contrib/run-vng loop/001
 ...
 loop/001 (scan loop device partitions)                       [passed]
     runtime    ...  14.610s
 Run logs: /tmp/results

When run-vng is executed without arguments, it shows its usage. If the
config file exists in the blktests root directory, it is used for the
blktests run in the guest.

To run tests for block devices, specify them with the TEST_DEVS
environment variable. They are attached to the guest as virtio-blk disks
and set as TEST_DEVS of the blktests run in the guest. TEST_DEVS in the
config file is overridden.

 $ KDIR=~/linux TEST_DEVS="/dev/sdb /dev/sdc" contrib/run-vng block/001

When I ran the script on my Fedora 44 testnode for some test groups, I
observed hangs at nvme/010 and loop/010. Also I observed a failure at
nvme/012. Some fixes will be required in blktests and kernel to run the
new script in stable manner.

[1] https://github.com/arighi/virtme-ng
[2] https://lore.kernel.org/linux-block/ae47ef06-3f66-4aab-b4ab-f3ae2b634f87@wdc.com/

Suggested-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 contrib/run-blktests |  57 ++++++++++++++++++++++++
 contrib/run-vng      | 103 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 160 insertions(+)
 create mode 100755 contrib/run-blktests
 create mode 100755 contrib/run-vng

diff --git a/contrib/run-blktests b/contrib/run-blktests
new file mode 100755
index 0000000..49d407f
--- /dev/null
+++ b/contrib/run-blktests
@@ -0,0 +1,57 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Western Digital Corporation or its affiliates.
+#
+# Script file to run on virtme-ng VM to kick start blktests run.
+
+declare DIR LOGDIR BLKTESTS_DIR serial serial_file dev found status
+declare -a TEST_DEVS
+
+DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
+BLKTESTS_DIR="${DIR}/.."
+
+LOGDIR="/tmp/results"
+
+if [[ -e $LOGDIR ]]; then
+	echo "Clean up ${LOGDIR} ..."
+	rm -rf $LOGDIR
+fi
+mkdir -p "$LOGDIR"
+
+cd "$BLKTESTS_DIR" || exit
+
+make -j"$(nproc)"
+
+for serial in ${BLKTESTS_SERIALS:-}; do
+	found=
+	for serial_file in /sys/block/*/serial; do
+		[[ -r $serial_file ]] || continue
+		if [[ $(<"$serial_file") == "$serial" ]]; then
+			dev=${serial_file%/serial}
+			TEST_DEVS+=("/dev/${dev##*/}")
+			found=1
+			break
+		fi
+	done
+	if [[ -z $found ]]; then
+		echo "$serial: block device not found, skip" >&2
+	fi
+done
+
+if [[ -e config ]]; then
+	cp config "$LOGDIR/config"
+else
+	: > "$LOGDIR/config"
+fi
+{
+	printf 'TEST_DEVS=('
+	if ((${#TEST_DEVS[@]})); then
+		printf '%q ' "${TEST_DEVS[@]}"
+	fi
+	printf ')\n'
+} >> "$LOGDIR/config"
+
+./check -c "$LOGDIR/config" -o "$LOGDIR" "$@"
+status=$?
+echo "Run logs: ${LOGDIR}"
+exit "$status"
diff --git a/contrib/run-vng b/contrib/run-vng
new file mode 100755
index 0000000..d4e5c67
--- /dev/null
+++ b/contrib/run-vng
@@ -0,0 +1,103 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Western Digital Corporation or its affiliates.
+#
+# The helper script to run blktests run on virtme-ng with the specified kernel.
+
+declare DIR dev mountpoints qemu_opts blktests_opts exec_cmd status
+declare -i i=0 invalid=0
+declare -a BLKTESTS_OPTS SERIALS VNG_OPTS
+
+usage() {
+	cat << EOF
+Usage: KDIR=<kernel dir> [TEST_DEVS="<dev>..."] $0 <check options and tests>
+
+Run blktests on the kernel built in KDIR using virtme-ng. The arguments are
+passed to blktests' check script in the guest.
+
+Environment variables:
+  KDIR       path to the built kernel source tree (required)
+  TEST_DEVS  space-separated block devices to pass to the guest as TEST_DEVS;
+             the run stops if any of them is mounted or not accessible
+
+Examples:
+  KDIR=~/linux $0 block loop
+  KDIR=~/linux TEST_DEVS=/dev/sdb $0 block/001
+EOF
+}
+
+if ((!$#)); then
+	usage
+	exit 1
+fi
+
+: "${KDIR:?KDIR must point to a built kernel tree}"
+
+DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
+
+BLKTESTS_OPTS=("$@")
+
+for dev in ${TEST_DEVS:-}; do
+	if [[ ! -b $dev ]]; then
+		echo "$dev: not a block device" >&2
+		invalid=1
+		continue
+	fi
+	if ! mountpoints=$(lsblk -nro MOUNTPOINTS "$dev"); then
+		echo "$dev: failed to check mount or swap use" >&2
+		invalid=1
+		continue
+	fi
+	if [[ $mountpoints =~ [^[:space:]] ]]; then
+		echo "$dev: mounted or in use as swap" >&2
+		invalid=1
+		continue
+	fi
+	if [[ ! -r $dev || ! -w $dev ]]; then
+		echo "$dev: no read/write permission for $(id -un)" >&2
+		invalid=1
+		continue
+	fi
+
+	if [[ -n $qemu_opts ]]; then
+		qemu_opts+=" "
+	fi
+	qemu_opts+="-drive if=none,id=td${i},file=${dev},format=raw,cache=none,aio=native,discard=unmap "
+	qemu_opts+="-device virtio-blk-pci,drive=td${i},serial=blktests${i}"
+	SERIALS+=("blktests${i}")
+	((i += 1))
+done
+
+if ((invalid)); then
+	echo "Invalid TEST_DEVS. Stop." >&2
+	exit 1
+fi
+
+printf -v blktests_opts '%q ' "${BLKTESTS_OPTS[@]}"
+exec_cmd="$DIR/run-blktests $blktests_opts"
+if ((${#SERIALS[@]})); then
+	exec_cmd="BLKTESTS_SERIALS='${SERIALS[*]}' $exec_cmd"
+fi
+
+VNG_OPTS=(
+	--user=root
+	--verbose
+	--name vng-blktests-runner
+	--cpus=4
+	--memory=4G
+	--append loglevel=3
+	--run "$KDIR"
+	--ssh
+	--rwdir=/tmp
+	--exec "$exec_cmd"
+)
+if ((${#SERIALS[@]})); then
+	VNG_OPTS+=(
+		--disable-microvm
+		--qemu-opts="$qemu_opts"
+	)
+fi
+
+vng "${VNG_OPTS[@]}"
+status=$?
+exit "$status"
-- 
2.56.0

