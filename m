Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318415;
	b=iYtbJik02BupyIn5+VjuDZxUTHWWj8GK5Lv1CAXgZGwDrvEn7U2GL6Z/xig6ijAqSXFw
	 yysz49bPMbk+Dl9kI6BVmuzV9WE/aGNaEDI0BSjtIDaOkYAd6oq2SkSU0vN+Gge/zxI1o
	 VyvEl3QohCLNwjDBmPybzkrdvWTemhOQ5mbU1QSVkyq67K/rYCeMOK1NaZ5hFVEa4xbhi
	 fJhM/WVjb5IF2Dy3T62s0x5+KSWDDlWQDOmgLt/8WgEx10p0SKZ5vy8qjNArpdu1Opodj
	 e5NEXruLU3nGOqTxCjNwkSSYqeGQm56vPCRunjK640sQRLHOQQmtqCnGeEHCLkxmiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=KYHsKPG6vJ2bjVNV52TNg6EBtNwvgRDLJp/UNl9Bo4Q=;
	b=3hTeCvuEn3UKKCo+/mcR16V8cY0XlpVG2GbDa8hu1hu568o2qWUrpSwHMTohjv2Mn84y
	 d3ftLnqXO6k9XIV3HkTPasz/Hw47/H5cC55cNxp4nhcDJr96CM/arbCipgFxbxMB+21M6
	 0YNWh0dcQ6b8aPAf187qLwEgADxTLg1qI8L4nEuMWEHE+m3juyuhH0uHf6hXsmEyw+RXE
	 u1TxLbwyWCSVwtKyQ5oE7Qt+1xl3Gm5kKljpH/N7p8ivTwf/RbVbpCkilv1KvYGm4O3nk
	 LeE0rRfgZs6k16Knj1O4kMkvWI4G1wQkbWTve9bfiBpYiYxWoX+OLIJ8IjCW+AAPLEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=LR4c6o4M;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40F5606A331;
	Tue, 15 Dec 2026 07:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40F5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=LR4c6o4M
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jpSlW3PMWz5HKfy;
	Tue, 15 Dec 2026 15:06:47 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797318407;
	bh=AAVXt3ugCBSeBKaXG5QMk3w/YxpwLqZZolSYmON8r2A=;
	h=Date:From:To:Cc:Subject;
	b=LR4c6o4MT2bligOOY6efpVx2+k4abgX1HMaUckdCG0DAouIGYOyrX7ZN/+WYmoKQe
	 l7BRbfeRR449qkHHgB3P3q3Rs13+MedKc6KLgvxGbqnYryWO4Xoo/6uUApPIRuZ+J7
	 /GsAtI75cgk6FfrSbgLcHYW9rvwwRkHNkaV2DNrJgXCsPsrJbuAWQ42RZlV+r1NNdd
	 Td3Df8wWXXbipl8cO5Mx9KoNULd2G8LKOfbJAqPf1i7BdN2NW/jepsgoCdzjv3WvZs
	 idzjzSQkKpW5NffTjesG7Lcy8l2cUyZqVosDKB6OwCmWu7dV07K7ZbbgDRkxgcfye7
	 aNWvryLwOZTfg==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6BF76YcY045055;
	Tue, 15 Dec 2026 15:06:34 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 15 Dec 2026 15:06:36 +0800 (CST)
X-Zmail-TransId: 2afb6b20e6fc2eb-3cfed
X-Mailer: Zmail v1.0
Message-ID: <202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn>
Date: Tue, 15 Dec 2026 15:06:36 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDAvMl0gdWJsazogY2FuY2VsIGNvbW1hbmRzIGxlZnQgcGVuZGluZyBkdXJpbmcgcmVjb3Zlcnk=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BF76YcY045055
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Tue, 15 Dec 2026 15:06:47 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B20E707.000/4jpSlW3PMWz5HKfy

b79225a8965f ("ublk: cancel commits arriving after the quiesce scan")
fixed the COMMIT_AND_FETCH_REQ that arrives after the cancellation scan
has passed its slot.  Two more paths can leave the server waiting for a
completion and keep the device from reaching QUIESCED.

A NEED_GET_DATA command can requeue its request after the buffer
mapping fails.  The command stays active, but cancellation prevents
dispatch from handing it another request.  Separately, COMMIT can
publish the next FETCH before a scan starts while a registered buffer
keeps the old request started, so the scan skips the new FETCH because
it sees the old request's started state.

Patch 1 marks a COMMIT ready for cancellation once its handler no
longer uses the command, clears that flag before queuing task work for
a new request in both non-batch dispatch paths, and runs the cancel
check after COMMIT and after a NEED_GET_DATA mapping failure.  The
started-request check is kept for other commands, and paired full
barriers ensure the scan and the handler cannot both miss each other's
state.

Patch 2 adds a regression test for three arrival patterns: a delayed
COMMIT, a late NEED_GET_DATA whose buffer cannot be mapped, and a
COMMIT that still holds a registered request buffer when quiesce starts.

The driver change applies independently; the test can be applied
separately to observe the failure on the unpatched kernel.  Both
kernels were built from 29beb21 (next-20261204), which contains
b79225a8965f, and run in a 4-vCPU QEMU/TCG guest with the same
initramfs and no kernel hook, twice per kernel.  On the unpatched
kernel the delayed COMMIT passes but the two command scenarios abort
3/4 commands and recover_05 fails; with the driver change all three
scenarios pass, both stop/restart modes read 8/8, and recover_05
passes.  Concurrent buffer registration and unregistration, other
buffer modes, weak-memory architectures, and the quiesce error path
were not exercised.

Shao Mingyin (2):
  ublk: cancel commands left pending during recovery
  selftests: ublk: exercise cancellation during recovery

 drivers/block/ublk_drv.c                         |  49 +++++--
 tools/testing/selftests/ublk/Makefile            |   1 +
 tools/testing/selftests/ublk/test_recover_05.sh  |  71 +++++++++
 tools/testing/selftests/ublk/ublk_cancel_ready.c | 176 ++++++++++++++++++++++-
 4 files changed, 284 insertions(+), 13 deletions(-)

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
