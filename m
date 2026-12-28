Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466089;
	b=Pd+GLc1waXgs6cHEBL7tEw5P7ZQvPZGP/pJKUi5MkQgijZ4hp4NrCdE3nfl34H0Swerm
	 XCqZAryaKD6bG2Fjky4oovT73xc72xWA/UU3g13hjDk5Qpk/VIIxDdF1CpjGSWxgBosQn
	 eWtjdQ+zBPnrEFos2/bQYI5DD2gTCDpWvXyh39fJtmeH1TVKG9Xc1EfL8kxRc7hF5s9Hm
	 QeJXlFuZGi+ttf+Pk88uiMSjeWxdQN+GdzP/vaELJ54Z2rgrA0nV9TBXevTaxWrsoAjxD
	 OBYgLmJa03X2ZKmq0k6UYHnfTNRENlLi8t+VPrIkvivuRs0hoSkAK+lpSXmkMuVpDIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MaQX+1oCk31xL56wR1RiV/US+ZwNTUJxv7oHBld49+I=;
	b=VzZMXhpqsginPSpTdJ8v37wIHlw86c7OjjqhzUn4hCdQEt81iHbVsGjdl3oOgikWNRuw
	 R9IlAfh0eHIFp2BNHlkmP8+CSqSvTGYkZvIudMGBQWSrewx9vJ7JgUjFXRuEzRskOLfYH
	 bVqJWnsPsDoIfhZBRoIxkRMEB3vLrKEdHE6HUiC7IeSFPE2CHfptL/URc0AS7UjbmdQQ7
	 5GqGwiK2XRGsewwnRoN2YxoAhHu+1SE8G95h4nAJwi4MLAkLDMYK31hqc+Vthgme2jeZt
	 hCHzDlwCFynCCBcAvgBUJinkRFEB1e15oERnfCdpXzC3AN0W0Ao5KpvaIS3m9ELpmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J0VT/kXi";
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA514606A683
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA514606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0VT/kXi
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48e94879f02so1972458fac.0
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466088; x=1799070888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MaQX+1oCk31xL56wR1RiV/US+ZwNTUJxv7oHBld49+I=;
        b=J0VT/kXiWI9oj+qxvJ7bGMuZv7r0g7cC4ZrvCl6clkb7DzLTYKuW5HTPDXLnbjElpS
         1gHxxhpO5vI5Ta0LcCfBgMJR5oIxf3ccClzyVfL7Q5K79ds2bZ3ZjtzHZnU8hvNTqKQh
         yt7zgJAxg2aSXTNcRVeweqgKNJ1n6umL22w3958cr+/AE2QBBl/grPRUQJJyM8+HTylD
         sxUs069XP0GMr/wyR+fIUzOkdNS8pQchzhnauMLFErBwMOMfkZhXbVkNI8OydSzTQRcR
         MIw00513DibKv6t7VWqhQbm+W23EP8CHrs/eHQJd4ku/a5JvdzeujWvKoOVGVnvPm1wI
         RlMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466088; x=1799070888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MaQX+1oCk31xL56wR1RiV/US+ZwNTUJxv7oHBld49+I=;
        b=ycc0LRyx/d6lWRoYup8g+BFm4FrEUBd4SgRLtxv3Ss4Vv6zZ/2Zc1qCg/yaKN+wcDb
         gELksUbWmHGH+GR4TStAilfzDOwBUALkzSZlR9ofOsI4J+O2zWb91z8Y/so/fyVBO5jR
         HmZ6H2RZDF1DzrzITIEvvL+hZRzwZtpIFQaq3OFkk42q1obWWU4kAMFupZ1lYIqexSK/
         QJvemAih5zrLI5QOI5ZgdLzBdpmZAdxXMZJPeGQPW0RPYukuWlCw8Dvv+gUDAszNgw1N
         kqZ1nGMWD+JvZxva6Vh+K4cdcQUr8nbEnl53fVw1QfvPMfhNx9u+ReFulnN13kxdMl3c
         H/fQ==
X-Forwarded-Encrypted: i=1; AL+hErEgeczW17pxGeDl0VNMdVgj5fyPbhbQufwyGQbYXuPXwgGctCRXMRokPBGGr7vCo+0cDcIUVmJmIZqplw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFyySkwSvq0esgi+rBIeO7fy0iUhuaBOlwxdIIFuGUhzFxtYWVU
	UjIkCEinHURcUdmL6JYUwts+pzh9jJklZ+InJb4/UfMBPMzMhlDzTn9w
X-Gm-Gg: AZFdTZePJHnes0tc68HlsPsoDeGmOtE6BnIauuEr2fy+X/zTHCo/tV2fkoL12FzOS62
	yxwFBjVdaeF+mnj8mlTleNzY3jyGzzTxYtjvgrt+Lk0kOxO773KGrIgHsR/YB/2OjFx58pthZNT
	xG/JRqUKX3I6QMap+YVaMKAqjmaOYnrf+MEfpUK1XCwnqf6mNb61nAP+lN1/+wiq88ckdnUIGtq
	STJi7gYcV/o28vOJ2ksuY158H8cFJYfwsT0+JvCDPrThcNZjtmdV+6O/CIpPyLSJ4AS6Nm0mh9H
	CA0Slai2GU4G2CHGoUpeRevTGK0xqeWQGDh9pkDruRp+89YvBsN8slyxkCGj6NNeeu8RUXdNOXn
	iEwkzop2r8+fOyOGWn9IJb3D8Pxa9N3fdzSs5Cobdf12Fv+2cMKha9LOsmfJD+WTneOAjizUyaG
	0zActhenCdes86RqrtuMCrBPfKWeyhX67BlmqAgvFpNuLlniUzkh+UflliNKaFhA6vEHc9m6iUO
	IlyWq7kc/WtZ+Ai9CxGpdfL4P/W+OXwUk5fAWxKPWLbj8ILCHp9IY9Ru9GYTn3ib3HIFojI/YPg
	AcONt1Ry7eDkhg/KyWmrmhEDHKIFx3C/oTy1uBfcWKL9lw6hH/KSEE+aD03ytEyLKmcXadqZ7Ir
	VfKbFlZwfBGCPAM86Bna517iPPuLrnHaDMwYmjaAYZ4hf67q+M+pqt1OyCHaGvMjRFzPWJ53+/2
	Dlt9Kk7yobPwLMZuIxRjwHigiUjMJIxZQ79sdbMFk=
X-Received: by 2002:a05:6808:2e4f:b0:4b9:e5fa:8a17 with SMTP id 5614622812f47-5899d9d13afmr17344356b6e.28.1798466087890;
        Mon, 28 Dec 2026 05:54:47 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:47 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Yang Xiuwei <yangxiuwei@kylinos.cn>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 15/15] ublk: clear force_abort in ublk_queue_reset_io_flags()
Date: Mon, 28 Dec 2026 21:53:23 +0800
Message-ID: <20261228135323.3014430-16-tom.leiming@gmail.com>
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

From: Yang Xiuwei <yangxiuwei@kylinos.cn>

[ Upstream commit 8a14be55bdc6d5a25cd7b0ac5d4d884fcc727b49 ]

Quiesce sets ubq->force_abort for batch I/O. Recovery never clears
it, so batch fetch keeps failing with -ENODEV and the device stays
QUIESCED.

[ Ming: 6.12.y has no batch I/O, but STOP_DEV sets force_abort on a
  recoverable device there too, and nothing clears it. If a new server
  starts the device again, all I/O fails. There is no
  ublk_queue_reset_io_flags(), so clear the flag in ublk_mark_io_ready()
  when the queue gets ready. ]

Fixes: a4d883755399 ("ublk: add UBLK_U_IO_FETCH_IO_CMDS for batch I/O processing")
Signed-off-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20260821103047.369522-2-yangxiuwei@kylinos.cn
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index c5f598b9ec0e..8e46fc94787f 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1882,6 +1882,7 @@ static void ublk_mark_io_ready(struct ublk_device *ub, struct ublk_queue *ubq)
 		ubq->ubq_daemon = current;
 		get_task_struct(ubq->ubq_daemon);
 		ub->nr_queues_ready++;
+		ubq->force_abort = false;
 
 		if (capable(CAP_SYS_ADMIN))
 			ub->nr_privileged_daemon++;
-- 
2.56.1

