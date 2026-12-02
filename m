Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.154.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199883;
	b=OPvGeeIS4lMpWDrf6TQEgqBD8XkUWPOpgw+MjuXFrclU+3X8Awy6wt7J/jMcI3ctvieR
	 HTdL1Jodfei+XF8EplSHX0Jo5AsKpU+DFqchg/EsYovnb/52bjI3PUgJQy1WVUhSvJWJ9
	 AP/arscr3hMDtP53ce1+NBLMsjIqVBxx5jR2Qf8KWi1G/8/ssdOhQJrCt4ZktdXS9ecPf
	 qhYjmKfOI5V07CqbSNnV+xOrEjWMmirF6AUuF3/6QDm8ly+amlWAvDarwvxgog4C97W/q
	 twoY8ABdcB3ofCgooyD9PHWBeWAfuErz45n0Dky14rqXO/aIMFY3TQ1SaUuS5vuEggQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199883;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 IronPort-SDR:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 WDCIronportException:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=c9EhxjKXzKlXLfFo2igMpa/Q/flczDDl3xrAeiK5uCY=;
	b=JUZba2pOL61wJ04LF2DcPizCTcgSZw3b1aMHQDoePrpGiRqtNWF0K2wHCqTm6RonsMzV
	 REGgGgZK4E8/Wp+Wc1bE7cE2U7M32tfrF3X6T7yfw4mU5I+P4i195JEfb3eWn5G/Qi6Td
	 l9GBojeEd1uyBDxWV/EWNIc1n8yRjw3rbc/hLY3Ff+3u+tdtq8yZ1FjRy3PhyphPUDycy
	 kstC8FIoCP3Cvp7XlRRkQ9C3Spg8KLWjWUBX10Y9yVzcxBlBjKyi0d67RhGlrmHsAsvFy
	 L3MuK6aoFT7K/o340kCa5aMjq62VysJ+DyP3lZDyRat+cqyzjauLusWdqqv4tWIfb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dz4kkhhR;
	arc=none smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35C7606A32A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 08:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35C7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dz4kkhhR
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796199882; x=1827735882;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=aC/VDhDZ1pYnkOuckgY8mKKE8cPd//wcyAW0h+e3jb4=;
  b=dz4kkhhRUIqvkeJ8qmvFuDngh1GRUdrZxI28PgXQ5rNSsfFtML4OQ57l
   9wkCE0d5DDEslFBPpnEMzoRT/SxVdi2XKzSQS6cbxwEjqi3zcdcnlRZJQ
   ulm/kdWK274PZ8JzI6Mf1hfSwK98vTOJMeGAthn49hxeFuZ/3t7Zk/Qv/
   uNz3dYTquLZds5KfY6MLO5nVEuu1X2YUXac3IZuEdGBiphgG7bDtwoHPW
   Oumpf/8i6KjShQq0nx/FIiUFC2NmbknJVY05CiBjLOU6wcUy772OL12tu
   ZqmxGs9TPU4wtA7n4hBe+BOnlI4xKdd8H/mby5YltEkUFjS0cjtswnLh1
   A==;
X-CSE-ConnectionGUID: oZnLZ8pnSIaod1uRaYPVdA==
X-CSE-MsgGUID: SFDpzYQuQT+vSuRSRYWqeQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; 
   d="scan'208";a="160663989"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 02 Dec 2026 16:24:35 +0800
X-CSE-ConnectionGUID: TwKq3l/+S3KoNczWUaAbjA==
X-CSE-MsgGUID: 0bCwlO5uRPGuH5HmDCsT0A==
IronPort-SDR: 6b0fd5c3_qwCs0VkVYJkvCWJrphM3fp6/lQ5GEkYMClnxZjrq6r2lZ1o
 c/kpIFYucjM5obW0O9WbcZZfrSCkg/0+BMy3M1A==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 00:24:35 -0800
X-CSE-ConnectionGUID: P3TqyV9mSVS80lN0snfwZw==
X-CSE-MsgGUID: c8HMOUglRC6gxlhnx+tlSQ==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 02 Dec 2026 00:24:35 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-block@vger.kernel.org
Cc: Bart Van Assche <bvanassche@acm.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH blktests] zbd/014: do not leave cat process reading trace_pipe
Date: Wed,  2 Dec 2026 17:24:34 +0900
Message-ID: <20261202082434.2967409-1-shinichiro.kawasaki@wdc.com>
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

When the test case zbd/014 completes, it leaves a 'cat' command process.
The test case runs trace_block_io() in the background, and records its
PID to kill it later. However, the function runs 'cat trace_pipe' in a
nested subshell, so killing only the outer subshell leaves the cat
process running. The leftover cat process keeps trace_pipe open, which
makes later writes to current_tracer fail with EBUSY. This causes other
test cases such as blktrace/002 to fail.

Run the function body without the nested subshell and exec cat, so
that the recorded PID is that of cat itself.

Fixes: 2f543de209e3 ("zbd/014: Test recursive bio splitting")
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 tests/zbd/014 | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/tests/zbd/014 b/tests/zbd/014
index 18e6fd9..9dad3a7 100755
--- a/tests/zbd/014
+++ b/tests/zbd/014
@@ -34,10 +34,12 @@ requires() {
 	fi
 }
 
-# Start block I/O tracing with filter "$1".
+# Start block I/O tracing with filter "$1". This function must be run in the
+# background, since it replaces the calling process with cat. The caller can
+# keep the PID of the cat process so that it can kill it.
 trace_block_io() {
 	if [ -e /sys/kernel/tracing/tracing_on ]; then
-		(
+		{
 			set -e
 			cd /sys/kernel/tracing
 			lsof -t trace_pipe | xargs -r kill
@@ -59,8 +61,8 @@ trace_block_io() {
 			done
 			echo 1 > tracing_on
 			echo "Tracing has been enabled" >>"$FULL"
-			cat trace_pipe > "${FULL%.full}-block-trace.txt"
-		)
+			exec cat trace_pipe > "${FULL%.full}-block-trace.txt"
+		}
 	fi
 }
 
-- 
2.56.0

