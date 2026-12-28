Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466028;
	b=v6RKY8QOlgQ6ZMYYpQgsO1SwjhUP2gpeHmDUbqs6Pwp23KF7nFLEqNscfm28X0HhmsUh
	 s7pG2NYza9DdXpPPANqDx5HgijV0TbeSXzyKLo2QHxTyMNFspYpUFF5sBX9Cqki4VNO0n
	 pB82kFQEJpPer4kx5h4MFsO0XRortLkXbWtnP7axHt7JwME3upzOP3bZJa5JC4wwOjrSt
	 niH7Xryq/lKuvi1AjWXotKZ0IKJ21c7/7Tky0GEGVzn28GgETcVxlxIX0GA60PN9h2Vtn
	 luxHfwZYehGidSTLfnd2WqAAHhgOoC/9PKZHKq778WuyqgUiCJ2SjyTzgHsQFWclqIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NyeguCOPfBkFjVz6VdnbevWsRkR/VfmlCu3M4cbgPCg=;
	b=xG/ANbB7LhYuwHsm8sytKXtXEYw/gbaMHx1iUmJT8c4wqEJbKt8KnKul7yPtqhlerYFH
	 EDojEZw0A+E02BByRWbCqIoZlc9QmafuZQRKu3z4PJvhKWOWQbnIgkK9vKEYaIiSoEb1b
	 6ld4h0fzVfXgpDdvPJV2jZE0Ehho/SX5TdlvqGGSLaHBlyHSLyP6slXXHJ9oLXlvi+BC8
	 eJxwGshzDUnY3611Vgg42DS5HN2ax2GPwefBdLLAQhdcdQtsysAgmihnkrzrsHB1YqV+N
	 YgBClTyEPy/1/l1wd7ELNP6SpSdgabMLHy7Y4kACSKgeBP+/+MAxNHSj8HRJlvAFelg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPymTxUB;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306AB606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306AB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPymTxUB
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-58e8424db08so669040b6e.3
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466027; x=1799070827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyeguCOPfBkFjVz6VdnbevWsRkR/VfmlCu3M4cbgPCg=;
        b=TPymTxUBuf8N6tQf06SQ4ElovHLDjJaqjhJjZ5NcoxFrF5cODek8hTQPS2H37ttPnI
         TOfuNq5xG7Twd4JNlp7qng00SWfZCRtk7HHn4fZlsYXWMM22e1RwT4UJ2qsEbGo1J42U
         LT3KBrmdSkOa7d52pVhHfDbD923Hz/MM8l/c2/AkQ4tKNLonycB0rV0HWZY7TGRv93gv
         lvAX8KGmuvS9ZdYZWwUFTLlzy3DqNpQGcpBkhQAONxtz1vcRFmldIAdI06SIgcBFwZpd
         biA+BO/70rmq2XfRJ9IuMIoUofkI1UD2YuqR0JlM0Razu/cVqCPJ5pPoB5FbtF816cP9
         +yUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466027; x=1799070827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NyeguCOPfBkFjVz6VdnbevWsRkR/VfmlCu3M4cbgPCg=;
        b=deWmMDNLOxPTXzf67BDvHn5GuVsjs/CIGpJ3nopyyG9Pe53Z612eShQFFf0l9hXwjr
         IbTlIydxqkCp7pR/SqKWp+8tJ55rD7/Gk7kiF+X7ZT9Xm6boGulN8YHtxE5w4rbENkaR
         oDvekw7Jul1RU9Tou0vOcn325vYwNiC9jAhDRiCFdHozE3yRFHAMGua/3BgyTVvfqQiG
         FdZL4uZ90+vojoQk/35Zto9X9H9JCbGR1Hhn8bCr4rcI320/Tiyt4kI1NFKL0OVqQ/zr
         H8HXjT1FCUum4ZieSTiNkOuILotyPKwVUH80fnXjy01U7pG1/lG1a4NnprRYLmjfKNqD
         mkOg==
X-Forwarded-Encrypted: i=1; AL+hErGYEyCeRM6hJDhhddYUZA1n6AIyp+gSCqKZJy+3KfCt/fQTgGUUW/RPlNZD2xEONvN4TwZAkUxR8Gt1+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvkeyFbUTp7cFV7vyd1TTAz45guPJMfRoVIqNM13o4QJ/amTOR
	50HpYSi8iWoJk9reGTvfRjjDZIaHuRViCxp2voj+KnPZiYh+cpsBt9s1
X-Gm-Gg: AZFdTZfI3i6T1rM2wD3q0OII9hI4yrzwXnxEkR6zecxar0MDD0VdEFcAyutw/aBopZv
	fqfdS7zw2HFg9Cgc9ykLGnbREr0i+HsU+UPi7RBP8hquioA7mlijkFlGA6beagVfzqLQHevJsub
	qaWWyq/qz0WjY2IJB8gvQMfRWck87uM+o895fkOM+7Eh8COhs9VanLnQHBaY/EDiLVaRU6VqBkR
	YVeLrBoHbLl1+6GJB7lQtNe8vokmZBMQ6jVY4UAy+LLQbXm/A5+WecuylkXTuVZ5sL3InDxcECw
	GCd64QAn5qHp8IiwBp5DIqVJ2boUDGFyqTTUp9xWx7vKNsJWbCrd95e0DIiy48mJfDd8HQwz9sc
	nghh6p6AHA+jHlxjKnLu8RH1+FA54YaAhXAnPUewgqpMvS8F4UJ267DB2/wuztisjeqgOhGB1i0
	jJjmOFGgNl62QB9py3JSL/gba7pW7ryolTBQE1z1/VZjuEL1kV0ZB9MBfdeT7w8TOKx6oMBjBhZ
	zDuYNdEx8dTEdLcwm8w+GbgnKEGZbmy7fY+hnPzH2nEJmepmbJYQwU7Tozwy+BxyUHJnOh+fwLw
	bigkb/3785sBfZXCkEOenDrcoulpSb30PL2IWAT8KZohPCEVURkR6Mvu8nnmrkkn5AN/uj84DqT
	RPz7ka/3B7uz2EkYqzEGIqBGpiNB7zD/A8rgdLO6uyyFIlHlNtX36rquJ15Gt4NGvmFlDKwMzeN
	98GOZy0EVrsfOvjO6JQkmP1VkEUpSPFj9iBF13Z67BmthqyKTx2fsAfRnXcIVG
X-Received: by 2002:a05:6808:2381:b0:571:a186:d6b9 with SMTP id 5614622812f47-5899d8ae631mr16804419b6e.13.1798466027004;
        Mon, 28 Dec 2026 05:53:47 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:53:46 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 02/15] ublk: remove WARN_ON_ONCE() in ublk_unmap_io()
Date: Mon, 28 Dec 2026 21:53:10 +0800
Message-ID: <20261228135323.3014430-3-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Caleb Sander Mateos <csander@purestorage.com>

[ Upstream commit 15c1339ef44054cc79c49b40b24a26aa80a2253e ]

io->res is set from struct ublksrv_io_cmd's result field, which is
controlled by the ublk server process, without any validation. It's thus
possible for userspace to trigger the io->res > rq_bytes warning.
ublk_copy_user_pages() already limits the copy length to the request
data length, so drop the warning.

[ Ming: resolved a context conflict: 6.12.y has io->addr instead of
  io->buf.addr. ]

Signed-off-by: Caleb Sander Mateos <csander@purestorage.com>
Link: https://patch.msgid.link/20260729171041.45061-4-csander@purestorage.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 822f266705c5..1deaf88260bc 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -951,8 +951,6 @@ static int ublk_unmap_io(const struct ublk_queue *ubq,
 		struct iov_iter iter;
 		const int dir = ITER_SOURCE;
 
-		WARN_ON_ONCE(io->res > rq_bytes);
-
 		if (import_ubuf(dir, u64_to_user_ptr(io->addr), io->res,
 				&iter) < 0)
 			return 0;
-- 
2.56.1

