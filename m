Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600418;
	b=v+yAaPWI0P+O1MV0X+UOFP+tAbhFYaFkBT1FtAOVkv9FBnjR4ypEX3BcWHJXM8WQ0JGc
	 baROtyAMOJgstwEiZypwQQQ2ouIQRDSUPXUC9jA9w2eiMq5tbevdClbqM9hvggwK6hpYi
	 r8Dw3ML8Fe0oZPyDVVLdiEpkxeY8lYFEGWQy330UKsvMBzt2WPyFtFtK8QQM5f+LvBqe5
	 iE2wgF7KL8IF4se4IQhnHIrSdWpYjliUX6Ozom4jvVohtt4Zx2dEJHxmr7VWWTSnZw1ks
	 AxCY6ZYhut5NR/Yq9puZ0/8xIRQxrQbshcGfabN9EbJzTz9ulKYeP55l+HQOjiWKb+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IxagD3y7xFSy9zNoAOdRYpTNlVRlgZ+PjV/9mWTjVoo=;
	b=Yc36em7rhym4+59iSlKnmBBWW0uq91qUe8RPffubJLMCDpYsGkIKfMmmpMHM9ocFTp7j
	 mmBm2SGMlk1tclURCPiLYSAL1sLofUMcIg/Wker2qjcvhC+9amCmD7XRcYxMPha0YiQFt
	 0LZbVg689S0pDWPyyfROPoK9DBdju+lcMblGHbjo49fFe1B8wLPY0arWI8HmfqjRsIArT
	 LWfFf4SzVYSOU0YGjd1kVVNSReeFDIH0hxSEDAkl5BCasqSfI3ERe8aJJ7LNHwOMqNg3b
	 0KvDiXztpHTTa5X9Tt0HjRUnvoN9Pgq38iOzXicnvVq66gM8g9FXGLKj8KGuxw+hAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b="eoY/DNm6";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A49606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 03:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=eoY/DNm6
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so4199274c88.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 19:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1798600417; x=1799205217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxagD3y7xFSy9zNoAOdRYpTNlVRlgZ+PjV/9mWTjVoo=;
        b=eoY/DNm6bHLrortfn2cyy3AbY5MjH+5idinBtKXoWzfFV/OhXzrL0yGCyPDDMg4+qN
         NkV7sDmxbhuDuiJmHTWKtz5OZ7p+dNeBld7OaobireSwLxlxpe5PL8Sjyc4QnpPSdRD0
         4sHGe2GWorKsKqIoiOE0fCGG1sAkpTnRt42A9p0zArbt37mAzxgfqmuQQMMsL28eAfOE
         5EUForxAqR3almovKhcsciamylu6l+Ur6uAM2rf66fm1oreaLRFQE4AZqWZL+qEsXnFH
         7SVj+HVB64PcjyIFalNw2trlZeyYSy4QxdX8o9o2dWA+BYaTKEVb7tOWH24BahhwVKqM
         Ekog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600417; x=1799205217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxagD3y7xFSy9zNoAOdRYpTNlVRlgZ+PjV/9mWTjVoo=;
        b=Ex2qSGlWjbqsbN837WW0nYFKNd5OoeePZIAiaagNqC73VlL3HaF4TdwPcU58Cmxts2
         IQ9+oRBWEXyk/KvPCyHtbyokC2bSwJdnvC4SA9XFEU1MmrNtpCXimg13/eVQ2VdmTWne
         1h4MsEJ59ykKSZpyrTiZMFx4zqgzlLRbe6RBUvNrkJhQA/Yl9ULSfuodAEL6RlYcY/Y5
         Hogd4cPdl52zSAhIeTmNW10zLebtbyo9z3AbroMjqXoD1l535BTjWKu6zjxarAEmeMva
         XPAeruZFzy5rpCFGL5agFleqDQ6QsIZtWayKZ6miSKeRLdOppWFu97SWsfh/jHhlBMGI
         igxg==
X-Gm-Message-State: AB4q+uHpXgd5L9pA08t8I1l2EaCFpGV1xE93CxgHpn1RPgLd6qJRyKtt
	1mEtF7gAiC4iJ19o7lvE022KkCO7jn6Rxd9JXXLjUHVVe6MZwvht4TUKnnrgekiMaSHrNVYsX4f
	HCnR1m/I=
X-Gm-Gg: AZFdTZdCP2suiuCsm8uJyEjwjaKCNFm9mxi8AxmMf5vPZqKahzfuRBCp6NPuxjHeecY
	pb9qTPVA3Pzl50dXnInFzADlVqktMDPq9nnSsX7JE9uiX2ybjFKX5f/u+WcJzVquHvoA6243zTS
	pVrXWSuBXPNQ1gk0DMXnGFLso4fnOuIp5vpE7R16UuctSiDuwlC291+h8760Elb3WfzGOpGP3aJ
	BzOIUXHQHf2fNmn9CrWAS2b74NE5r1KfL16wjzuOL0XCG9moSylfEpiOCadYYzL6USTu2gKJeXa
	nfFIb39ktJDdneFCgqXnzah24fDvQ1iBWoY+RJqVsDE1UnqjoJwIztpMEZTT7pc8SsigpRcxRDG
	TPZqBAmV2QDSyitBOFbz+djSF+D8mH95VH0G58y2DN41RQETwvdD7GQYyS8+P9DzME/5U8xef1Y
	QAjshp+Q/RTMVS3GObGG3PfsuweLpRHAzJv2lk6k6wS8RFQKmY38kzbeLMp4Z0U5onxLZm11BMW
	6KzgXHww4Xk2S1hansz7bTJzcdHOuPbQjg0ilOteK4zDstv73GFVgWtyVqrFbyVaZDRphtnGri/
	0eSTHknDdUX/TYAbAv/8odE8uVkouTqvx8F/PD/YttfnYbZ7VJCbKF7MefXXbkr1izx62Z2HnEz
	YEw4vepJNY1+2mm0Ik2Mw
X-Received: by 2002:a05:701a:cbde:20b0:15b:7f7a:730d with SMTP id a92af1059eb24-1c9ba3536f1mr22114831c88.28.1798600416796;
        Tue, 29 Dec 2026 19:13:36 -0800 (PST)
Received: from MBP-Saravanan-D.civet-hops.ts.net ([67.208.231.220])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm92367947c88.3.2026.12.29.19.13.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:13:36 -0800 (PST)
From: Saravanan D <saravanand@crusoe.ai>
To: linux-block@vger.kernel.org
Cc: shinichiro.kawasaki@wdc.com,
	nilay@linux.ibm.com,
	linux-nvme@lists.infradead.org,
	dwagner@suse.de,
	hare@suse.de,
	sagi@grimberg.me,
	kbusch@kernel.org,
	iyamahata@crusoe.ai,
	kiyer@crusoe.ai,
	ganbalagane@crusoe.ai,
	sjpark@crusoe.ai,
	bchen@crusoe.ai
Subject: [PATCH blktests v3] nvme/086: test the per-queue io_cpu sysfs attribute
Date: Tue, 29 Dec 2026 19:13:29 -0800
Message-ID: <20261230031329.7870-1-saravanand@crusoe.ai>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <avglC5DZBx6_P0M5@shinmob>
References: <cover.1794015622.git.saravanand@crusoe.ai> <20261107095350.98072-1-saravanand@crusoe.ai> <7a2bcf1c-990f-46fa-badd-dc1b14dfa96f@linux.ibm.com> <20261110115005.47367-1-saravanand@crusoe.ai> <avglC5DZBx6_P0M5@shinmob>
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

nvme-tcp exposes /sys/class/nvme/nvmeX/queues/<qid>/io_cpu and managed,
so a control plane can choose the CPU that runs each I/O queue's socket
work [1]. Test that

  - io_cpu reads back a written CPU and rejects invalid values
  - managed is read only and turns 0 once io_cpu is written
  - an assignment and the queue directories survive a controller reset
  - the queue directories follow the queue count as attr_qid_max
    shrinks and grows it
  - removing the controller while io_cpu is written completes

The test skips when the kernel does not have the queues/ directory or
the io_cpu attribute.

[1] https://lore.kernel.org/linux-nvme/cover.1794015622.git.saravanand@crusoe.ai/

Assisted-by: Claude:claude-opus-5-5 [Claude Code]
Signed-off-by: Saravanan D <saravanand@crusoe.ai>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
---
Changes since v2 [2]:
- Rebase on master (bf3b597fb2a5) and renumber from nvme/081 to
  nvme/086. The test itself is unchanged.
- Add Nilay's Reviewed-by.

[2] https://lore.kernel.org/all/20261110115005.47367-1-saravanand@crusoe.ai/

 tests/nvme/086     | 208 +++++++++++++++++++++++++++++++++++++++++++++
 tests/nvme/086.out |   2 +
 2 files changed, 210 insertions(+)
 create mode 100755 tests/nvme/086
 create mode 100644 tests/nvme/086.out

diff --git a/tests/nvme/086 b/tests/nvme/086
new file mode 100755
index 0000000..0bda988
--- /dev/null
+++ b/tests/nvme/086
@@ -0,0 +1,208 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-3.0+
+# Copyright (C) 2026 Saravanan D <saravanand@crusoe.ai>
+#
+# Test the per-queue io_cpu sysfs attribute of nvme-tcp
+
+. tests/nvme/rc
+
+DESCRIPTION="test the per-queue io_cpu sysfs attribute"
+
+requires() {
+	_nvme_requires
+	_have_loop
+	_require_nvme_trtype tcp
+	_require_min_cpus 2
+}
+
+set_conditions() {
+	_set_nvme_trtype "$@"
+}
+
+# last CPU in the online list, and the first CPU id past the possible ones
+last_online_cpu() {
+	awk -F'[-,]' '{ print $NF }' /sys/devices/system/cpu/online
+}
+
+first_impossible_cpu() {
+	echo $(( $(awk -F'[-,]' '{ print $NF }' /sys/devices/system/cpu/possible) + 1 ))
+}
+
+nr_queue_dirs() {
+	local nvmedev="$1"
+
+	find "/sys/class/nvme/${nvmedev}/queues" -mindepth 1 -maxdepth 1 \
+		-type d 2>/dev/null | wc -l
+}
+
+# queue_count includes the admin queue
+queue_count() {
+	cat "/sys/class/nvme-fabrics/ctl/$1/queue_count"
+}
+
+expect_queue_dirs() {
+	local nvmedev="$1"
+	local expected="$2"
+	local nr
+
+	nr=$(nr_queue_dirs "${nvmedev}")
+	if [[ "${nr}" -ne "${expected}" ]]; then
+		echo "${nr} queue directories, expected ${expected}"
+		return 1
+	fi
+	return 0
+}
+
+expect_attr() {
+	local file="$1"
+	local expected="$2"
+	local value
+
+	value=$(cat "${file}")
+	if [[ "${value}" != "${expected}" ]]; then
+		echo "${file}: read ${value}, expected ${expected}"
+		return 1
+	fi
+	return 0
+}
+
+test_read_write() {
+	local qdir="$1"
+	local cpu="$2"
+	local bad
+
+	expect_attr "${qdir}/1/managed" 1
+
+	echo "${cpu}" > "${qdir}/1/io_cpu"
+	expect_attr "${qdir}/1/io_cpu" "${cpu}"
+	expect_attr "${qdir}/1/managed" 0
+
+	for bad in "$(first_impossible_cpu)" -2 abc 0x1; do
+		if { echo "${bad}" > "${qdir}/1/io_cpu"; } 2>/dev/null; then
+			echo "io_cpu accepted ${bad}"
+		fi
+	done
+	expect_attr "${qdir}/1/io_cpu" "${cpu}"
+
+	if { echo 1 > "${qdir}/1/managed"; } 2>/dev/null; then
+		echo "managed is writable"
+	fi
+
+	echo unbound > "${qdir}/2/io_cpu"
+	expect_attr "${qdir}/2/io_cpu" -1
+	echo -1 > "${qdir}/2/io_cpu"
+	expect_attr "${qdir}/2/io_cpu" -1
+	expect_attr "${qdir}/2/managed" 0
+}
+
+test_reset() {
+	local nvmedev="$1"
+	local qdir="$2"
+	local cpu="$3"
+	local count
+
+	count=$(queue_count "${nvmedev}")
+	echo 1 > "/sys/class/nvme/${nvmedev}/reset_controller"
+	_nvmf_wait_for_state "${def_subsysnqn}" "live" || return 1
+
+	if [[ "$(queue_count "${nvmedev}")" -ne "${count}" ]]; then
+		echo "queue count $(queue_count "${nvmedev}") after reset," \
+			"expected ${count}"
+	fi
+	expect_queue_dirs "${nvmedev}" $((count - 1))
+	expect_attr "${qdir}/1/io_cpu" "${cpu}"
+	expect_attr "${qdir}/1/managed" 0
+	expect_attr "${qdir}/2/io_cpu" -1
+	expect_attr "${qdir}/2/managed" 0
+}
+
+set_qid_max() {
+	local nvmedev="$1"
+	local qid_max="$2"
+	local retries=10
+
+	echo "${qid_max}" > \
+		"${NVMET_CFS}/subsystems/${def_subsysnqn}/attr_qid_max"
+	while [[ "$(queue_count "${nvmedev}")" -ne $((qid_max + 1)) ]]; do
+		if (( retries-- == 0 )); then
+			echo "queue count did not change to $((qid_max + 1))"
+			return 1
+		fi
+		sleep 1
+	done
+	_nvmf_wait_for_state "${def_subsysnqn}" "live" || return 1
+
+	expect_queue_dirs "${nvmedev}" "${qid_max}"
+}
+
+io_cpu_writer() {
+	local qdir="$1"
+	local cpu="$2"
+	local file
+
+	while true; do
+		for file in "${qdir}"/*/io_cpu; do
+			{ echo "${cpu}" > "${file}"; } 2>/dev/null
+			{ echo unbound > "${file}"; } 2>/dev/null
+		done
+	done
+}
+
+test() {
+	echo "Running ${TEST_NAME}"
+
+	_setup_nvmet
+
+	local cfs_path="${NVMET_CFS}/subsystems/${def_subsysnqn}"
+	local skipped=false
+	local nvmedev qdir cpu writer
+
+	_nvmet_target_setup --blkdev file
+
+	# fabrics caps nr_io_queues at the online CPU count, hence the
+	# _require_min_cpus 2
+	_nvme_connect_subsys --keep-alive-tmo 1 --reconnect-delay 2 \
+		--nr-io-queues 2
+	_nvmf_wait_for_state "${def_subsysnqn}" "live"
+	nvmedev=$(_find_nvme_dev "${def_subsysnqn}")
+	qdir="/sys/class/nvme/${nvmedev}/queues"
+	cpu=$(last_online_cpu)
+
+	if [[ ! -d "${qdir}" ]]; then
+		SKIP_REASONS+=("missing per-queue sysfs directories")
+		skipped=true
+	elif [[ ! -f "${qdir}/1/io_cpu" ]]; then
+		SKIP_REASONS+=("missing per-queue io_cpu attribute")
+		skipped=true
+	else
+		expect_queue_dirs "${nvmedev}" 2
+		test_read_write "${qdir}" "${cpu}"
+		test_reset "${nvmedev}" "${qdir}" "${cpu}"
+
+		if [[ -f "${cfs_path}/attr_qid_max" ]]; then
+			set_qid_max "${nvmedev}" 1
+			expect_attr "${qdir}/1/io_cpu" "${cpu}"
+			set_qid_max "${nvmedev}" 2
+		fi
+
+		# remove the controller while its queue directories are written
+		io_cpu_writer "${qdir}" "${cpu}" &
+		writer=$!
+		sleep 1
+	fi
+
+	_nvme_disconnect_subsys
+
+	if [[ -n "${writer}" ]]; then
+		kill "${writer}"
+		wait "${writer}" 2>/dev/null
+	fi
+
+	_nvmet_target_cleanup
+
+	if [[ "${skipped}" = true ]] ; then
+		return 1
+	fi
+
+	echo "Test complete"
+}
diff --git a/tests/nvme/086.out b/tests/nvme/086.out
new file mode 100644
index 0000000..eb28d6f
--- /dev/null
+++ b/tests/nvme/086.out
@@ -0,0 +1,2 @@
+Running nvme/086
+Test complete
-- 
2.98.0

