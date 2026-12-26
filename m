Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292937;
	b=T/Mahsqm//wU5NnP0yHzwb8ic6k1c/qnFk/jk/QAyepZpTqXolLytz1qPljQ7N62wzbW
	 dIyuSVzJza4HzgsI2cOBPZ9L/FDlb6obQlStmaf/5mJpCsteNSsXM/U4GnhKnzy7EFNcD
	 BPYfbO/QGZbDS8wf+MYvsNohDQSu8GrFFLAE/LycyKdcM6O+FMdTD2vSLBZOFDWwnxyCI
	 1xJc3rx89wcOgaXsCn5MUOkXfuBJdp7AOCZNyq2XA50lv/cVjirAtDKY5dId7kt22eQAw
	 qzgZQxk0xZgFKleOU6zBvG95mpBZ6+QWx8PEE68Q9WzbV4O8RejmJhuOdT5ObLeCzZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PbKz5hHyrrqHJaKrIM7vAIvS/dvxcxcFVCtKZqlL860=;
	b=tCW8nsgwzM8q0a9hsC7DDoZ4zDPrf51idZpWo1v95eS3FqtkhkQQf43fdJTZmiyVvGVv
	 P/EQAqxpUgRABlQ7/cr4ws05GFe0Q+gQaZzmua/HJ+vYpyTXxQx+kmwCbqEmhUQ01OD20
	 JNgywfaSFZqeyFinM69sLleyWOgJupXCM7Gv50WUiC+yx89GVluzhq4QKbgwD+W8Qo17B
	 c5PjP5R/bWWRr3BLO2IT20tGE+XajKYQqbMHJYrIVFyHdXch+Y3++aVZo0uAUx5l93ekW
	 SzzRmzk5pzQpNczOvRFQ/cRy+PJjkz8R0YzR2Tfq/54oO7B832GWQR4oqZAwEFZHZ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x41uptav;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294F1606A31A
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 13:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x41uptav
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so6303380eec.1
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 05:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798292936; x=1798897736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbKz5hHyrrqHJaKrIM7vAIvS/dvxcxcFVCtKZqlL860=;
        b=x41uptavIsOeN/PTv5HK7NW/QJiNmrSwXOIlD7a1qmu0z+qMUl00r/RgkX807K6oex
         hKD4n3vD0k2HPv2Tu4GB818T3ygYbiyjG2uZ5aznE7IGFFHX9lD4jYAkJaU64NvCCMzS
         R4sdIHXBDNrfqbJvTj2sFNr8H0xbbk6H4yvmqkuE/wYQLxsm/JCPlQT8yFElNbwsS+xW
         xENkWui1NFjNBOg7suddl3zBIprvloPSCmwT4m7k1sf4Z/MxM28dPysuKgyXwh7C1KyO
         gXN3i1FRMmW9xwbHg+t4LmsAF1ji7dzB95fwPMtlS3HuCKbdUrh+R/nZivOAdj0+lxrc
         2cTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292936; x=1798897736;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbKz5hHyrrqHJaKrIM7vAIvS/dvxcxcFVCtKZqlL860=;
        b=Df5IJaihXgxVCV65IOS2Ex0nJ1EvLg2nTwKlhiv38W+qIPF1qY+BBxhXElQhxHV1U4
         N2sIzEpfvw2+GJETaa7aTEF0i9r992Ak3ccyPKG/yFLhH6bB217+P85gIDLaLKJSlh9h
         JN9QPlYmponE2Yv7zwTADQC3kw8074ymhxrS7wZ1wrxMrkOmcQLFBHfT+9mzGus4LV5s
         wjd5ShQn6vYyFzqPLK9SO7wUGpJhrgB0cTj/yHLWQDzOPrVeKmLD922LbLuLgtqpnelJ
         3JlnNEajKqGeVMzDNRjqjlQwtD/3eawBr78Fqm/mgGtvPqig83z94MiwRC0SLPl7nwHa
         XaGg==
X-Forwarded-Encrypted: i=1; AL+hErF2sWirQwg/SQx1CHkgIPMREn/M3+sCh2dgUqExyI7qk67IYCrEdRx1OrBzc6KbTKjwJVaG7FcRdT4Gdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhjOXuYo4DAyQR1O+Rx7zh8m+XBITrMTVXGUFqTDQE0NowObQU
	hxU/ju6nSHf7IUW3UpFH+vA/SXwOTe0EnkfU+bbuEh2jManLz4jjrYa6
X-Gm-Gg: AZFdTZcscHQ2IeYXJvpfjcJr+DqKYRgcOy/xfNjJBa7hpaoBw6rCbOkrMWvw9VAIaPy
	b1DJURBxKoKzXpi0Ajs/TsGg9UFSEEDYbhjZuSI8/zzpALSlzBuklEfFNY9l7ZM/tUV4KsODhZB
	29Dht4e02i6YKF7A1ucYPHSZ0A9glA1HUijWrnxqZJw/TBR0UQT+43BNyJouuALbGopPRX0Gr9D
	nW2SQW/xCy+1Mtq//5GBRiMBsdfaMXVap78G+tCzAOBn4Yyu9cFXYKNdGOx/4FQ6DWvGsRiQMBf
	u9pyCxgjNbKK+QmhS3GwU2qn7l7cKBxblzKVnm8QiT9jDvMPMfZAAPCaLYQM1wTWGWH1VfPykO0
	HSQf/78PNsc1bdvM+9NPE02g/a8V8b1g/fX7HU0B7KjBlVHMOzuRFPEjkfdCVztSmCTM9EnVOQB
	fF7sPymwJpMJUG20BWYztfoT1Jc1uYyvzhIuViUgu6qfuENinwpE6w5KXiWA72RBWuyHsSDzZDG
	HwII1XuG+0uLSTuJav2Z/o4QFPRShYw3OZsj4RffRlZQB9EvCjZ/MBLDPf5gHgKX+FPd/ozNMXL
	txbI45NWHICPcudmcWV+vWOWl+EnDza4AVbvW1+Jb/Xing==
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id 5a478bee46e88-38b27a88b26mr21199061eec.23.1798292936049;
        Sat, 26 Dec 2026 05:48:56 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm36922618eec.29.2026.12.26.05.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:48:55 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yu Kuai <yukuai3@huawei.com>,
	Coly Li <colyli@kernel.org>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] badblocks: assign rounded sector bounds in set, clear, and check
Date: Sat, 26 Dec 2026 20:48:50 +0700
Message-Id: <20261226134850.905415-1-congnt264@gmail.com>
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

_badblocks_set(), _badblocks_clear(), and badblocks_check() call
rounddown() and roundup() as standalone statements without assigning
their return values, so sector alignment when bb->shift > 0 is a no-op.

Assign the rounded start and end bounds back using round_down() and
round_up() with 1ULL << bb->shift (avoiding 64-bit division and 32-bit
signed shift UB). In _badblocks_clear(), return true when target <= s
after rounding to avoid unsigned underflow in target - s when the range
does not cover a full aligned block.

Fixes: 1726c7746783 ("badblocks: improve badblocks_set() for multiple ranges handling")
Fixes: db448eb68629 ("badblocks: improve badblocks_clear() for multiple ranges handling")
Fixes: 3ea3354cb9f0 ("badblocks: improve badblocks_check() for multiple ranges handling")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 block/badblocks.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/block/badblocks.c b/block/badblocks.c
index 1d7f14c1d747..58d3d6579c08 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -857,8 +857,8 @@ static bool _badblocks_set(struct badblocks *bb, sector_t s, sector_t sectors,
 		/* round the start down, and the end up */
 		sector_t next = s + sectors;
 
-		rounddown(s, 1 << bb->shift);
-		roundup(next, 1 << bb->shift);
+		s = round_down(s, 1ULL << bb->shift);
+		next = round_up(next, 1ULL << bb->shift);
 		sectors = next - s;
 	}
 
@@ -1072,8 +1072,10 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
 		 * isn't than to think a block is not bad when it is.
 		 */
 		target = s + sectors;
-		roundup(s, 1 << bb->shift);
-		rounddown(target, 1 << bb->shift);
+		s = round_up(s, 1ULL << bb->shift);
+		target = round_down(target, 1ULL << bb->shift);
+		if (target <= s)
+			return true;
 		sectors = target - s;
 	}
 
@@ -1309,8 +1311,8 @@ int badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
 		/* round the start down, and the end up */
 		sector_t target = s + sectors;
 
-		rounddown(s, 1 << bb->shift);
-		roundup(target, 1 << bb->shift);
+		s = round_down(s, 1ULL << bb->shift);
+		target = round_up(target, 1ULL << bb->shift);
 		sectors = target - s;
 	}
 
-- 
2.25.1

