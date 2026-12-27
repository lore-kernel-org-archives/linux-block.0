Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370626;
	b=LISLkSA94FeiS8XnUDOpylqDg+BsTgTRW6nV4GNiKylNllcZRfZC/vE4uQchs8UtN92r
	 L4MJjHmZg2Fm2yw3vyxz4oxGCS3a66C4rrdlW9znEJLH4wmN+CnO++HloHni8VCYJTpID
	 gf9T+GOtDLKDqe8mCdNScEpvITE0iTD7vhWc1s6dVXufIrKz+nZF+vBqnZN28GcN3Ewng
	 8bljIJIgHmE4V/MMDYgMwPdVMCrzwaz0AgZE0xwOiPDHjiNDOz8PpNu+rW12xHL7NYVv0
	 5LsSillah34pfkBEqDHiKVBV2o4goIUhJHvHvn2TfHAvQPiJaC88wJQ9JYurxzWz/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370626;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:WDCIronportException:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5rbnE+krz43OFnk9bRZJmVPNYswIQl3u2DSYvNWvaeU=;
	b=06KffkoBFXcnG9rm4ispzFGmIr6xZEVIEFlgMD8Rgruo3fwe0KOb8Z9Fdaq3Mwek1JAo
	 LzBHJ4e0MQ1/ystGIg8P9KgN7i8GGT5sHoE34WhR20IExFqjFLal6oMyxp1WFL25iNCAA
	 58ACUlVvcWwNYaWznGQ23MQVCzeVu/zox90vTrgGq/VzVw/dC4liyZ+OpIF4ogXbFYGzg
	 KgD16+YRWx9ZAwNsO4ou5wxp2TB9oUhAWZtNWbMkIidDL2dj/xxQaCs48hSPVSZnjS8OF
	 /Gypy5NEvh3vlgGzoDylAVUtPAkhB2zCcRAkrs+tJMDFJjF8RCET3pm+9K8DPIHV5Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=esPz1SBl;
	arc=none smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8B1606A31A
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 11:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=esPz1SBl
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1798370626; x=1829906626;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=7YwOjJJz5607qOhqCcJ6goMpb9CXbjYWMDwmNHo5j88=;
  b=esPz1SBlLB3eOH62Hyptevz34brUaAdcp7GUYdAqeGZomK0nMoOgj+Nc
   87hP4yDTT6AERxObxZYJefSyW3ANwFkMQbPf4LiCmfusOU8k8XIFRKc5Z
   Tlbm+JfWLvxQdlIKSWQpYEXxYmqvxhF5xc2eY32hbdpKA+ml4mSqtHJPv
   Er6eO9mQUq7sakmkqHlDc6qm6k2tX25tUdxK4vu7LYMGDcIZAL5OdDFfH
   bSjhQOcZ8Rj8xWknicyTI2+ombKzlgiwUnWVkdxzJpr72GCOa+tbL44/W
   fQAuybh1azQFU+o/6UBxG6pMxqw64edN6Fb672clFBkkJCFngrgnsZQ3P
   w==;
X-CSE-ConnectionGUID: 25ev41Y8RIWcwUa81P01yQ==
X-CSE-MsgGUID: rCqxObLYQGCt+HUny8YgbQ==
X-IronPort-AV: E=Sophos;i="6.29,129,1794844800"; 
   d="scan'208";a="164331586"
Received: from uls-op-cesaip02.wdc.com (HELO uls-op-esad2-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 27 Dec 2026 19:23:39 +0800
X-CSE-ConnectionGUID: Pf5RzSiiTo2+oiTu5zh8oQ==
X-CSE-MsgGUID: uALoxVcZT6uSHdKHUonvJQ==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad2-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 27 Dec 2026 03:23:38 -0800
X-CSE-ConnectionGUID: E4o7ggsDS5Ki70XoEuJP1g==
X-CSE-MsgGUID: mp/e3e9MRKiQmNyFktYAQA==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 27 Dec 2026 03:23:38 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-block@vger.kernel.org
Cc: Ted Ts'o <tytso@mit.edu>,
	dennis.maisenbacher@wdc.com,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH blktests v2 0/2] add JSON format reporting
Date: Sun, 27 Dec 2026 20:23:35 +0900
Message-ID: <20261227112337.36849-1-shinichiro.kawasaki@wdc.com>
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

During discussions at LSFMMBPF 2026, I learned that there is interest in
machine-readable result reporting for blktests. This series adds this
feature to blktests. There are two possible reporting formats: JUnit XML
(used by fstests) and JSON. JSON appears to be more widely used, so this
series implements reporting in JSON format.

The first patch adds the --json option for JSON format reporting. The
report includes the results of each test case. The second patch adds
summary statistics to the report: counts of passed, failed, and not run
test cases, and the total runtime. It also adds the --stats option to
print the summary statistics to stdout.

An example command line to use this feature is shown below [2]. The
--json option specifies the JSON file for output. Results for each test
case are reported with the "status" field.

Comments and feedback are welcome as always.

* Changes from RFC v1:
  1st patch:
   - Escaped strings in JSON output (double quotes, backslashes, tabs, CRs
     and newlines)
   - Replaced the "runtime" string field (e.g. "0.820s") with the numeric
     "runtime_in_seconds" field (e.g. 0.820), and omitted it for test cases
     that did not run
   - Added the "condition" field for test cases run with conditions, e.g.
     "tr=loop", so that the results of the conditions can be distinguished
   - Changed the "skip_reasons" field from a ';' separated string to an
     array of strings, since some skip reasons contain ';'
   - Reported test groups skipped by group_requires() or
     group_device_requires() as "<group>/***" entries
   - Created the temporary files in $TMPDIR instead of the current directory
   - Checked that the JSON output file is writable before running test cases
   - Documented the --json option and the JSON_OUTPUT variable
  2nd patch:
   - Replaced the "time" string field with the numeric "time_in_seconds"
     field
   - Counted the skipped test cases and groups in the summary so that
     "total" matches the number of entries in the "results" array
   - Fixed the precision loss of the total time
   - Fixed the indentation of the "summary" object
   - Fixed the leak of the temporary stats file when --json is specified
     without --stats
   - Documented the --stats option and the STATS variable

 Link to RFC v1: https://lore.kernel.org/linux-block/20260522074345.227515-1-shinichiro.kawasaki@wdc.com/

   [2] command line example

   # nvme_trtype=rdma ./check --json /tmp/nvme.json --stats nvme
   ...
   total: 89
   passed: 78
   failed: 0
   not run: 11
   time: 831.502s
   # head -28 /tmp/nvme.json
   {
     "results": [
       {
         "name": "nvme/002",
         "condition": "tr=rdma",
         "status": "not run",
         "description": "create many subsystems and test discovery",
         "skip_reasons": [
           "nvme_trtype=rdma is not supported in this test"
         ]
       },
       {
         "name": "nvme/003",
         "condition": "tr=rdma",
         "status": "pass",
         "description": "test if we're sending keep-alives to a discovery controller",
         "runtime_in_seconds": 11.025,
         "exit_status": 0
       },
       {
         "name": "nvme/004",
         "condition": "tr=rdma",
         "status": "pass",
         "description": "test nvme and nvmet UUID NS descriptors",
         "runtime_in_seconds": 1.488,
         "exit_status": 0
       },
   # tail -9 /tmp/nvme.json
     ],
     "summary": {
       "total": 89,
       "passed": 78,
       "failed": 0,
       "not run": 11,
       "time_in_seconds": 831.502
     }
   }


Shin'ichiro Kawasaki (2):
  check: add JSON format output option for test results
  check: add summary statistics to JSON report and --stats option

 Documentation/running-tests.md |  40 +++++
 check                          | 314 ++++++++++++++++++++++++++++++++-
 2 files changed, 353 insertions(+), 1 deletion(-)

-- 
2.56.0

