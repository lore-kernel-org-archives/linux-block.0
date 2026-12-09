Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818934;
	b=Gl39GMShUDYxPO2sB2WNS5sFtRtgy0ugoe3z5fODEgYp6Ha3t+4X9sW1vFExrtm3kCKn
	 a+j+nFE7wzM4yhWW6RfFSFpSzP0djrS7qKdXewHTzg2SGhaVwrNwtjzxud1970Yb8Ylxm
	 w9PtppvzzHfZDj9WNtSPUyXa231GWWSK2yJk0rmkkLdwIVyo0C1Yvd03+IfHBw2Loey4P
	 9ms6jmNXbe5YgRfWX53nPv5Zws5wupujbp+5D6KpqJpDP9+kar563lBZAzQUO1QWlc6wv
	 JtHPXLWLuQRLcRpIepEXHlPYNNoZ6yGOtU23NP5Mo87xfTnsaNxGtQZpwkpEiyUurBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xLbfLKmP4/kLqxYKA5SINb89SYRhbuNg4Q4QEoIOBk8=;
	b=fcgVRHMQILLl9PKxaLRIFIAYCMQfhr0ECzJSTYRpDlGiqCAbTKYSb1tpb/8hDQFquVNB
	 jRd94zNU+cSGPklsXSbeskYzO+He84QciF7HUurQFIBuVnI0Yth1AbaqCUp0EKlJGrw/9
	 Y4HIJgCZAuVwYmVKq8lGP1Iu0ensYzTlePVi8Cm3CrOriqUoNQIRppKJJ8LdzHO7civvM
	 NRfHetPEEFYLrFweatybeGpnOflVmIuv3L9twnAoMatmhXOz7dsQr8HcYHxpT5JjZ7c2z
	 i6UQ1FchkEqz75lVO6yvbfc70StJICVtz7iHV+HRWxYE5wD0otUDVsRyjTm2z04fjYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQK1pXWt;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A40606A32D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 12:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A40606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQK1pXWt
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1aefd1bf74aso617056c88.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 04:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818933; x=1797423733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xLbfLKmP4/kLqxYKA5SINb89SYRhbuNg4Q4QEoIOBk8=;
        b=eQK1pXWtwFatQ/Kj6XHFp0VsdqCUSNgTCNNVVFmhDoGBWugSX309+wQTB7Wtp0UzBT
         Ir6Znq/HOdjO+Bjicg0gwSVQ4qahxZYrK8F2bs+nHoSaMhdPMSjpoqPmO6j7MsmFGv/w
         WzBEwiks+5bwSMzUXOw/yrTzw4+qtuSrRp/6cL4mkWpvxoYV0hm3MqTCW6AZPtu32phs
         EJhP++K6+4ard7Y6xl4PX/qT45MsdqKG7EFLXtTh411f8bnv3PeS2foUuM/omuHmEukK
         DCGXBwFiqcPrHdUftGdFYhb2ITm37oL+WYMIIRELkDQ2kyDXLN48AHch7hxITYuxkF9h
         elRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818933; x=1797423733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLbfLKmP4/kLqxYKA5SINb89SYRhbuNg4Q4QEoIOBk8=;
        b=CnkHLCuXb6IDYuJZNwotjsQBzsJiuhqkLhieXKZv050gQxf1VlGHh89WYN44fI0/Co
         EJ2icxsISF8AY846LupcLIHz7J+gNtRoQeuY8k1D0AXTnKDBbM46Eiq6HCX1/cNc7ba3
         TIerfvTM/ubCCwudu30tR287rAMtqfDiP3bC9LwUpV6MDkt/jcIzb2boEAC0iGmHY9cx
         4Q3gKI7jVPeZ5yHHJ/Z5LrTewPa2y5wG82lO2QOxD9bvXddfStEUdUDNoOyyLhnkeLAr
         spI5uuiLnmha84muajA4HYsKQMA4Z1ly90rzCgyvU2a85+G/CFaO+XRNU8x53oVhoFEE
         EGSw==
X-Gm-Message-State: APuU4Z8azz9fs3YOmshXclTdyZACXw3L7vVowNIJ7Xq85nW6EqcN1cNN
	sEx2uQeosiRcHJ6dHiLW1MvEaeM+vBsaT/Hldt0DWx17B6fHs4r9rmxG
X-Gm-Gg: AZFdTZd2nRFFhS/RTaM9r3B/GoV+LA2RsA19xTrLjtJjN6eLIOG/hvN+47zkDS5qvxV
	ifh86swqiJEWvJqW08+aTfifGy+/8F6BZLKPRM2UVOBgnAX/hDXk08NssCBiy2LESAXMRd5OPrN
	kJvwBoStCiGkfdWapBxsM7r6i/RRYlRYvGsSkF0EZXCbI84TkV5hd9wDRnfVKfcoCmuD2BCDDWU
	x3KOd2h9jGJeUjIwogJMMwGkOGvQ6z9hQLDmR1JhNMpy20aVVbQrCtsAOQLXHS0SSHn3BG6/v41
	4iuMcKTKD8UfwWHOX89ssTVilE3RESRpLTqUxSK9XlLI4T1DmY9npEG7CwfqVTA+y3FCv0Pk1y4
	oVhhyQzr6APF9zvKJ91nqSWqmu3wvQvfxh0/apMVJLirXtASxgv6RNOAiM546hk8s9WJhdZhj4E
	wlZVOF/u5+BnnpyrqtRJLTaw7QSdAjU8qJIzVhG1N8AE4tT7OMb7TJtCSB9Tn77L0nIZrPfJzpE
	OB+s9oUhyoRbGlYo62rtGAscBO3JYYSOMki6gDsyNlPWuy6PAuxPfQToN9OlgBQ4NcYus2M4+K5
	VIHgNV1KYdRA+OrVrWZUAwaSWj/6F91DNhtbGvk/6fU=
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1816206c88.1.1796818932856;
        Wed, 09 Dec 2026 04:22:12 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac5:45ba:1e1e::300:5c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm7167104c88.13.2026.12.09.04.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:22:12 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org (open list:BLOCK LAYER DEVICE DRIVER API [RUST]),
	rust-for-linux@vger.kernel.org (open list:BLOCK LAYER DEVICE DRIVER API [RUST]),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH] rnull: Add license header to Makefile
Date: Wed,  9 Dec 2026 21:21:50 +0900
Message-ID: <20261209122150.62736-1-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Commit edd8650691c3 ("rnull: move driver to separate directory") split
the rnull driver into its own directory, but the license header in the
Makefile was forgotten, leaving an empty first line.

Add the GPL-2.0 license header inherited from drivers/block/Makefile.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/block/rnull/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/rnull/Makefile b/drivers/block/rnull/Makefile
index 11cfa5e615dc..cc2b2dc0d40a 100644
--- a/drivers/block/rnull/Makefile
+++ b/drivers/block/rnull/Makefile
@@ -1,3 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0
 
 obj-$(CONFIG_BLK_DEV_RUST_NULL) += rnull_mod.o
 rnull_mod-y := rnull.o
-- 
2.56.1

