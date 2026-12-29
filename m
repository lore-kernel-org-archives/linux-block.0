Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555379;
	b=pNC8BbFMGA/uQFPQAmQXLAELUJzdOmLJuGd7Rj6H/RSIf4ZNy/dtYluxMt6Sb/gNqA/+
	 iE1jJm29UNc9Xbobg4il10uZkmLJD+TwQubN1GahXKs7ovMcmzNCIAdLEneR/fgya4RS2
	 dSrYStUekSpLKig06ur4VbS/3yy6eQydVCYU4Ryl59rGgQcS0frr6ka7AdF6Oo1XZXUCm
	 PaVQ1BDnYm5lGXLJ5BR9fKH+eqxQRzbfJMBgqnFkri7aNFsSPGeReiSXoaAgQdD+cD7gk
	 WMpStaYSArCR3pJ6O/cGTdqNOwjOXDsSsW8VA84o152IR1io7p/X7NJINhuDvZwdjsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x5W1CpH4kFlP8w8Cp7HpZ2xPL0Sadpmv1AeeCqCd2mg=;
	b=4WI4awpVi/+cjVku8ikmMTIhW28FYmEj2A0HI2d58Yh23z4D0ngB5DzJRNm+daA0PV2H
	 gnhJn9nC3m5MRP3iEvZT9JmOwhd+cPLkPBsvUmdXQkPfdCB1PXSv9kdDbTgRnBGIq+WPG
	 x3rpU8IrgHQldlUA+Eu5xlVD+CUH0PHtneBCVjVbkL3y530ck0R3+A4F7WQG0yMXk1QlP
	 RMrgReAEohJO5yz+2Dy6YU1WX2cFkSch53So958RR+os+FF03o2MzhUURQjN8SLrUjA2R
	 gC3o0MYZ0XPaccJmgd5CncYZDySfY4YO9ntTMGnz0mthJBTcOEm2IwQ3COtvASXDgow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESpBQJ+W;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232DE606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 14:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESpBQJ+W
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bc1dff4e12so878026a91.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 06:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798555378; x=1799160178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5W1CpH4kFlP8w8Cp7HpZ2xPL0Sadpmv1AeeCqCd2mg=;
        b=ESpBQJ+WH6R6ylQ0Zdk5JfuKTBwrH2ctedWSWXoGj7tuCq3sSZ9RG1C2Pv1xGyZMOK
         hBaWX1cafLFmanh8ZU0TIR3SxDHN7UdDdvhhJx7dHNGsJ9+cMgtatG46NW9Dwgho/9Jz
         0UP3uVPNRnGWrVZXt/t3WMKrWSRcZLfY28SUYtbeJLCKpVXWEefA011IUJdO5vJIgXls
         6AtRPPbeFfnT+9wMRgdGyDU4rhE38Vm1yD7h5P0AYVhoqXkOmccdtBDzqLWAYUEyq6qW
         yQnTyLq12V6N64WXdQK7gUVem2PwWJXfgrs/F4me7FqHSZIaKhoCyjrll/ibIZtG8RTi
         MN4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555378; x=1799160178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5W1CpH4kFlP8w8Cp7HpZ2xPL0Sadpmv1AeeCqCd2mg=;
        b=ebS/zp35OHL7YAcJDEQA4XYmc49HufDCDV7S9Vugd4Fij/PzW0C+ZPjFvp1djEEKGP
         DW+RnaRefnsifCmLJNBpjWJ6ZyFHNyhA4KmCj7hCuE70ZBiQRia8or7Nyj8fKmNxYykk
         QeLykmnxcgdFT/Vhm8P2vr4jIdPVGnHbftmwuvxfQtxJh2fI9FK1CbnJoyH2pmQFcKUI
         JvdXglK2RxZqWAxhTsWrDKYZyQLso5kOunGhBxEEvLEnl3YunF1v+5UZKyuCC08eZd3r
         /RymxA1nqECNB0Rahrl+9zRJeOvtR8LORPaLWTpfDgCxyD7Umwg7cqtX+vURwkWLHE9w
         dJSA==
X-Forwarded-Encrypted: i=1; AL+hErGZ8uyaCPL+dbhAVx4DM4OBVPHjCN5leGjf9OztOCpmaWIjGBgLQcKfzPMI4tl90OLqhpXy5IvMan5TWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF49ubVWvacpmhM+CkTwOj1LS3ywlmOcRw5GWkAvS/PuSuv/mBO
	pVdwFFKGefePQdYzhL3oxcJhvHA1dytAsvtoOqO0FCJhhZyKZNSGBNAC
X-Gm-Gg: AZFdTZfjDFEh6J61AZQF1RkDGZM8hlEXv1pwk1EAmOvfQNf/lshocpIGh1+mQ6g8I/c
	r1Tw6G+i8JBHG8s5i22U0AIk4NJR4Y3QY8CnKm/zgtBZhlWqnZv7p37Zm5dL5joeevXsjOcIOa1
	wplFX2XoqaWYLuzKnYPljpC2l39A7uRMB79kseB3qIgCMlresZuM2dUjjzBQk51ZEoGfY7qifBu
	K+k2+pJJqT+3Bw3R/OcfCu0JI3Imb8o29hRD4vR8q3qGbgd9qFMQiUWNweFp8gOo22ver/1KGB9
	SoC9fnUO4c/MM7B4Cdx21VxL01SsAJL5rnA5ydxlAvAlLKU0UXjPRnfVRx1zs20GNSJjXUjZsOs
	s64+Vksu/MEFlKUsqL32ybSTo3xTbcyW1ej0uOzUAa2WX4dE9ELLJzMAO5nAdoRq2fMXe8yXaI7
	1SbCu9BWRD/IniywqOdaEVBrTAnQhaYVNFV7AN3vnsqrt708MCuNicCN64Y1JGvyQ14hKaW0jo6
	iKRmW1zi3MdnjifIOvs2Xx4kx9Lzbg/6mywB91Iff9iPs9zXcxHkDL8m34k9VQ19Q1ACqMWWpmU
	4st66/gG9okx4LaKW1mmZH1J+uKtvYoO8BqHTwx+ciVYKuer50hET5qZwdGhhX5vVVbg267jGY2
	J/MNj3moVfuqnk5ltz3BlRDvFxagHFoWs7EG5s0uwQ+cH3JBNo/5bJTpDp9m/al4WgfiG7H3lBU
	trgVwObe2stoA=
X-Received: by 2002:a17:90b:5844:b0:3bc:33f:648a with SMTP id 98e67ed59e1d1-3bc033f6891mr23497570a91.1.1798555378370;
        Tue, 29 Dec 2026 06:42:58 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:c5c1:c411:7913:c997])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm27478331a91.3.2026.12.29.06.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:42:58 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: dlemoal@kernel.org
Cc: hch@lst.de,
	axboe@kernel.dk,
	bvanassche@acm.org,
	linux-block@vger.kernel.org
Subject: [PATCH v2 4/4] zloop: keep the zone error flag if the zone file size is invalid
Date: Tue, 29 Dec 2026 20:12:28 +0530
Message-ID: <20261229144228.43177-5-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
In-Reply-To: <20261229144228.43177-1-namsingh419@gmail.com>
References: <20261229144228.43177-1-namsingh419@gmail.com>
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

After a failed write, ZLOOP_ZONE_SEQ_ERROR is set so that the next
operation on the zone updates the write pointer from the zone file size.
The callers of zloop_update_seq_zone() clear the flag before the call. If
the file is too large, or its size is not aligned to the block size, the
function returns an error without setting the flag again. The next
operations then use the stale write pointer.

This was found by code inspection. It needs a zone file with an invalid
size, which was set by hand for the test: after a write that failed because
the file system was full, the zone file was truncated to 5000 bytes. Then
only the first zone report failed:

  # blkzone report -c 1 /dev/zloop0
  blkzone: /dev/zloop0: BLKREPORTZONE ioctl failed: Invalid argument
  # blkzone report -c 1 /dev/zloop0
    start: 0x000000000, len 0x002000, cap 0x002000, wptr 0x000c00 ...

Set the flag again in these cases, as is already done if getting the file
size fails. Until the zone is reset or finished, or the file is repaired,
operations on the zone now fail, and so do zone reports that include it.

zloop_rw() still clears the flag before it takes the zone lock, so a
request that runs at the same time as the update can use the old write
pointer. This patch does not change that.

Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
Changes in v2:
- None.

 drivers/block/zloop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 21abcfb..49ee2db 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -411,12 +411,14 @@ static int zloop_update_seq_zone(struct zloop_device *zlo, unsigned int zone_no)
 	if (file_sectors > zlo->zone_capacity) {
 		pr_err("zloop%u: Zone %u file too large (%llu sectors > %llu)\n",
 		       zlo->id, zone_no, file_sectors, zlo->zone_capacity);
+		set_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags);
 		return -EINVAL;
 	}
 
 	if (!IS_ALIGNED(stat.size, zlo->block_size)) {
 		pr_err("zloop%u: Zone %u file size (%llu) not aligned to block size %u\n",
 		       zlo->id, zone_no, stat.size, zlo->block_size);
+		set_bit(ZLOOP_ZONE_SEQ_ERROR, &zone->flags);
 		return -EINVAL;
 	}
 
