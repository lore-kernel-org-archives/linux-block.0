Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510441;
	b=2rYE7s79rUBlDTQNhwqkl4gMAREypq6Pn4DGk5QTZ97gOVKkdqueAKxG+DYN3+xGoKzX
	 21WjN8uk948W4afAX9NE27yToUvESIjv2rDm2O+ndZDAvnsXbeiBzlc0v1pELcUxVwwnG
	 +V1xtKDMjBIXw/GxzSlQY0mOZku7TjH33CcAYgRG7HuH3BwH6VY3zgu8vkIksqdxkTmV6
	 24TtSp1HD9Ms3Nfiux2a7JT5BLSsNFdRlVqBbuxTAUyJH9fbNBCgTZibkDPHeMblYpTkR
	 CS52w6aH6lq4wwzIxCiuHtM9xqUViR9bVCPMnl07oRS6P+Y3CKrpct/O/ZFuV9dMMOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RHd5n8CIqZvWAFbllAmykR5YCKw9OOpRwmsMp2lOLow=;
	b=1ffHOmNKFyy4K6Q5DevvBZgPor8L3VUas8d5CWV1dWUJmwuUuGKPUPz9IGXwdp3F5YPS
	 +5A7vajZ3W6L5nTEj6q2bRCWzknhNh6nco3FNexJETS9NwdF6q+xEX+b/t1/x0SbQffBr
	 v6aMqDFHQZJU1bWBCfbZ44tqG7kRsgQnwKTquuiqgrVXhCT4OB4TDIdnaKoU8XznTnV3n
	 vLXxq8pSn5mE+Rx4brZA10AkDx53PjCFULCRIvuTLmw31rwY1W1OyVPHo9ncuF7PsjG7U
	 U0O98O3fCOR2jzeArbWpNtOTRDz2x01vSQP8saG9jrRn/NlOTVuFP9gW/vMNukHrhcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e87kf28w;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC785606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 02:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC785606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e87kf28w
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866c0001811so2015798a34.3
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 18:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510440; x=1799115240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RHd5n8CIqZvWAFbllAmykR5YCKw9OOpRwmsMp2lOLow=;
        b=e87kf28wlO73irPh3yprDKSaxWmAGGHgrcKcCVZHo6Qsyogq9JN7yeliG8VEk1/IvW
         1m0NOhmmcGNF3edovSst4hHGQ4bSaXeEBAubNZdkrhsceNwixL7RzPohwTLlJx0b2s1v
         yrFQ6V6NlX8xuDDAnjjET99rBauQmWaMrF/i9c0BYXlMIujAH6zfnxBJrN71eGl5KjbR
         Fqsw//QsQ7mUquI0lMRkrSx/NyrkBCfs3HuEF2wcRJi7pWBjdsDgwFJfF8xiXmrQz8Cz
         AcgDvSc8R13uHSbAqOvhUMs0tvSUCSCqGbraSdvM7B+GCNwHRBmmWvmLLaPIoQEI5egE
         Af5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510440; x=1799115240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHd5n8CIqZvWAFbllAmykR5YCKw9OOpRwmsMp2lOLow=;
        b=MgthUAGMlNpcrIEtkV6X4F3b3OALc5WkOZifItBoiOzLkgW6VmSty6V6Zqjc5bnHgw
         lK2rfZwySISzCY2ZVyLONc6uUa5tF+NPPXK4XA4mIxdWNmnR39nduShcPfR63EItapDz
         eAA+/FDoUK4Y/d5/HPqn2v61gS8VOQWzh31vcmsNFLlbIrrjC0C84rd72FJOiKTUFrwo
         QJ5zTzX728rpPOv90WJUfCQNh1BUwPSFa/Bj1KtDYTMQDVM95u9q+f8ibnSluxqR1hmY
         srNUNmFa3mTZx8Xlq17DjRL2S5JHYWYV7jUZ516cNP2EQYYEHasX7P7AGfpZEk31NoQQ
         WE1w==
X-Forwarded-Encrypted: i=1; AL+hErEx0fVPkbRYRQgjvCoczg51rIxfR0EHejy+GiuCNJwDNAZGWABoCOb2BIjIE6RZWBSa92ymu0ft2hxZgw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZSK98H1u+zCCH0uxao9p34Yr3EOupMXwj5OvhM3iWRahDGKOR
	QaMhpNXVmZ6Jn4s/zSNPgopTtxt8Fopefq0ZPQso7bAnWgeCUHMc54Q0R/roKV0fMcpWHQ==
X-Gm-Gg: AZFdTZfi3V3BuPWr0uNT8qCOvlA6Qngni+vYNIgv9skr2/njHTIJlKO4UVtOc8TcvW8
	gz/gK25vBYvEr64NO2EzvpeM+w5Skqc/KXoTnnUksjRfZq4WQi5fIs2tP0vtxLYHgCU80LzCNX3
	GoUJu/8nxAoOOvoWscvb2u6CSQZ4E1eV2U1sNAzHFj5kVGnM/34SvASitv1CQsQiaOaheGc7rG2
	Hckr5CwwD30rk1bEw23pw0PkggkSEanmjars2IaLNgtQwfkCG17xCV2vr/AmrcQ0nzxpI1wysqf
	cgnKZgrYxpZI1ykp1HtlxCV5VCRLnxN0BLq8HkIMKuPQoXLM7UTwBUF+v3qXQz7rtMbh71qXBVI
	5FPSNG0Y3P3iKIY1feM6KRkwG1NJpM+CZaCe+ZZabdKd/TW4cQL3D8duBf42Rf9000pk0tKFpda
	GcW9QE5Dev+hY1z7pOSV89kD3rrPoShNeLInRf8i3FE0WCXLJNuNaAW7JM4tnXwgw6KKoy0el9V
	W1uZG5F0huqJYRue3HVb5qEY3/9wn1PQrLaVID6DHv7EhRbKiZi1x4wq/25yHnMYk+Qy6ieXnFW
	a7B6ozHM73Y9FenY9FHr4k/KfoDfmk5heujVTBF+Vno972FodetppiGngS9/w0jje7+LlI0TxV7
	1VreOJvIDvfobEU8A+QVUT0At80yhifuQjm0vnoeC2ZpCAKy3joa8HDF3PExQagdFaV4iFMZRAH
	GkcGX8T4D0vIfCOJ7dMt2yNG5BHlMLklsPUTbm7iY=
X-Received: by 2002:a05:6808:5088:b0:587:ee90:1984 with SMTP id 5614622812f47-589a2727fbbmr19527160b6e.21.1798510439721;
        Mon, 28 Dec 2026 18:13:59 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm15945986b6e.10.2026.12.28.18.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:13:59 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Subject: [7.4.y, 7.3.y] Please pick three ublk fixes
Date: Tue, 29 Dec 2026 10:13:43 +0800
Message-ID: <20261229021343.391232-1-tom.leiming@gmail.com>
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

Hi Greg and Sasha,

Please pick these mainline commits, in the order given.

For 7.4.y:

  6e20d7392e86ea14c6a3e20a83cce9c2220106ec
  ("ublk: don't wait for a completed flush data request in STOP_DEV")

  a302f0c1a03d626d07a5058f6493350ad47f563e
  ("ublk: don't skip a completed flush data request in ublk_cancel_cmd()")

For 7.3.y:

  7bf71ecab1c225d4f7d0717ec482638a03527be2
  ("ublk: refuse to go live after an io command was canceled")

  6e20d7392e86ea14c6a3e20a83cce9c2220106ec
  ("ublk: don't wait for a completed flush data request in STOP_DEV")

  a302f0c1a03d626d07a5058f6493350ad47f563e
  ("ublk: don't skip a completed flush data request in ublk_cancel_cmd()")

Why they are needed:

- Without 6e20d7392e86, stopping a recoverable ublk device during FUA
  writes can hang forever, if the device has a volatile cache but no FUA.

- Without a302f0c1a03d, killing the ublk server during such writes can
  hang forever too.

- Without 7bf71ecab1c2, a device can go live after its io commands were
  canceled, and then all of its I/O fails.

They all apply cleanly. On 7.3.11 I reproduced the STOP_DEV hang and the
I/O failure with the ublk selftests test_recover_06 and test_generic_18.
Both tests pass with the three commits applied.

If there is no further 7.3.y release, please just take the two for
7.4.y. I will send the 6.18.y backports after that.

Thanks,
Ming
