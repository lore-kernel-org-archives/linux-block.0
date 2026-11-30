Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039557;
	b=IlikpwmKuwdFT0oNp5xoJrlXIGSAWdUu0/hc/vMPMlYCpQ/bwUOgYomYTILydSWOCMlL
	 gV38nOhTlkAoy8rwWU4dkaXBHEcomL0Z29UJtK8IcZXR2cuhsKEiIVXKEomk0ii2yuwx+
	 ZeyLPraj9aT7QuJX+U3qSHvCn7zkcJXDl3v05C59h+qQ8T/Tt6Il5zoXUZN98D/bCAG6F
	 2tbrIYyrPMYpVYMe84vRlMSDCliRSUa0g5xrr8A/Yd/P3gbyMSaRIXSSXQLlkIkJ9klmI
	 ONzjeCG4v+1/Re47KLaU7G5Fy+YX3HRt6Qcucj9CMXjbwPXhkQK/Qlp+GSr+7DHWAWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
	b=cdHztqZnQnMdxooI5AQu+GdgpU6K1gnh0cbfLgNNcWkLdzP4LLKkIaMZm62BH8p2A72G
	 +maHkltOpWnW7npsfl7/bmVT1LtwK7azZmqaxPxaEsltIy1zppH0VbCs4dnXqIz6ikx8C
	 K40qEwFRusMaaKhYK/Ki7lcqfdEA6N8qQU3UwXuFMsUva27D0NWUU4JE3wD1Uq+IJPjSs
	 MBV0cL6A2KSAyj2FftyZ1CbVSPUdtJJv/0b/+Zp1ox7l0Cl/XIvbvimG3WhLAltm1FhzM
	 wSiAxo/pfH3hlEInFE9EtROcO6iQjQRTwrTl0ZufdsE5s1GL68t4H330tuNqBkhMV9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2bMKYz9;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673FF606A6A2
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 11:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673FF606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2bMKYz9
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdec1c95fa2so459112a12.3
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 03:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039557; x=1796644357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=A2bMKYz9ns5o+LXXJSZ53VknRWjSG7tYagEkKEjGrGRHB+t1CC0Lo1QtJ72FUHp/L0
         XoQPfGOSP9BTxyy/i/YsnW3anZXwuy33RapMDF6o5BSADyysJsVMfYYu9o3ShPKiAPU1
         FuOSdKvpYa6POSb6GvRK/Z+laCVuICciuxoLW4bo2EQRznyAOBI4gx6eVLxnfz2y9LIb
         jqhzpYj24ZGdiReWRfUMd1WXz0+8RPPZ15xL0dkE85Fbze97OZzgXQTEoDhS0XhZO/DZ
         a/Cmtb1lpeLCNyaI2iBc2qIKChEzSFID1EXIcG6CHVIN5gQFOUDi2DuCncqbmmohluBx
         Wwog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039557; x=1796644357;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=todIBpFyOS3OoAmzi6bFOhy9k0vI6WZIfcjXT/8rt50=;
        b=BuTR1IdzkWzA8TAbecJKe9IHy4v6X2uXJNFdb8dZ2qZtIRByPL/vpxN2Sfs2jFb/Ds
         w1kDHjzEU0pCm5TmEu72Lc4s3MXoq/cCcSjgsyJISnDKGM+xsI8vvsiJfZmvIlZp7dVR
         7km2O0WHoo0DVZ4+jKaXsaHFMm7k3/shPY9bK0Bsi6CO2OMi8/BQZS2l6gX88cvlmIqv
         e0iSQ2H2GajCZVtbBodmKy/6dSM2FGr/AQ+4xSN6Vg41Sz6Hnr+fxEjCbAVk1ow7jeBK
         A7lV57ctRMfvexrtv+icluAsG06ozzaFJKcsaqj0R3i3jh/T57tyzChDbyWz3LSTLSMA
         toXQ==
X-Gm-Message-State: APuU4Z8cwg3Z4hoNKKONPQREQ4dHxKmzbZ3jg6PnkzlLSgNr/FY0l9VD
	CLXmPn75V6USHNhI/GCHfHWs6gggRESWz6PBYgn8hpkqp/F2jDfMIQiU
X-Gm-Gg: AZFdTZd1G8wcDfRqQWHgRwkI+19tt17cjfnMrZ1FuoVWzvzrBNPHlFtt6P0jaxcHmXH
	eleT60FA3Wgh0orlLNS39/KfVB9Aemm0v2vZKn022EC9MR55aK5fiUci4x5utL/txSQ1Y4ILdYm
	9mwDcm0Mv7vRGHkCDxWiP6NjCARYXGBc4Mfu0rVeGFCelVwjBOwgXLwYoZ/KG7N1at5I4/fhtrj
	BbhMs6t9QVHnCUyhzR3OGZ5YQhnnB8IQz6XY++o6sfY43sTxXLVb9vD4+jrgj3bpfyrFSYCQIAQ
	m4mbzqircJH/U49x5/82N3llF8aCQDi54BCqyD4P4cY3tKOPVDf/3w8JfRcs7zBEN+oeq7x5vuV
	PAlX8iIlmaqVSoJqSc0eAPj9UydIR8fskespFEHVQNNsaJywebdxXme3qPVaiV/SyRgGrUbfvg/
	W7MjEeFhkyJ91ZQ80mT47C5k1ERB+VzKn2ueEkW6RrsKSu7MrDO6VHujGJFSsfASbIo90JfyoYu
	CHO2cal/2ECPpMwNwijIOqHOw2t+3grasAA9YYhJovPnh/+/nUAr7th3MTaHaf2XlQQTYl01VxL
	6Y1J0mTdx9fFtQsHH3RTM+8ow+I1pRcjoJ/vPu0CqWxcpP774IhpgISwmbE8qDmzzhuA16w=
X-Received: by 2002:a05:6a21:6e4a:b0:3f6:5137:c3ee with SMTP id adf61e73a8af0-40145f24282mr51990451637.0.1796039556682;
        Mon, 30 Nov 2026 03:52:36 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm18102619b3a.4.2026.11.30.03.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:52:36 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Mon, 30 Nov 2026 11:52:22 +0000
Message-ID: <20261130115222.174-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I am reporting a NULL-pointer dereference in blk_update_request() on a
successful REQ_INTEGRITY read. The request flag is set by dm-crypt
"integrity:<bytes>:none" and the request completes on a loop queue that
never registered an integrity profile.

Summary
=======

On 6.6, blk_update_request() does:

  if (blk_integrity_rq(req) && req_op(req) == REQ_OP_READ &&
      error == BLK_STS_OK)
          req->q->integrity.profile->complete_fn(req, nr_bytes);

blk_integrity_rq() tests only rq->cmd_flags & REQ_INTEGRITY. The same
unguarded call is in blk_complete_request().

dm-crypt "integrity:16:none" sets on_disk_tag_size. crypt_integrity_ctr(),
which requires an underlying DM-DIF-EXT-TAG profile, runs only for AEAD
or an integrity IV, so "none" loads on a plain loop device. On a read,
kcryptd_io_read() clones the bio onto that loop device and
dm_crypt_integrity_io_alloc() calls bio_integrity_alloc(), which sets
REQ_INTEGRITY. Loop never calls blk_integrity_register(), so
q->integrity.profile is NULL and the completion faults at offset 0x18.

Affected
========

Same PoC (loop + dm-crypt integrity:16:none + read), KASAN, 2026-11-30:

- Crashes: 6.6.163, 6.1.193, 5.15.226, 5.10.275
  (RIP in blk_update_request, KASAN range [0x18-0x1f], profile pointer 0)
- Does not crash: 7.4-rc5, 6.18.65, 6.12.119
  (crypt table loads, 32 reads return, no oops)
- First seen on 6.6.144 (campaign crash 7b701911f170e96193541cff13ccd4729c7fc5b6)
- v6.11 removed struct blk_integrity_profile
  (e9f5f44ad372 "block: remove the blk_integrity_profile structure").
  On 6.12 and later, integrity:N:none also leaves tuple_size at 0, so
  the read is not tagged REQ_INTEGRITY.
- Files: block/blk-mq.c, drivers/md/dm-crypt.c
- Config: CONFIG_BLK_DEV_INTEGRITY=y, CONFIG_DM_CRYPT=y, CONFIG_BLK_DEV_LOOP=y
- Needs CAP_SYS_ADMIN

Crash excerpt (packaged PoC, Linux 6.6.163 #1, ksoftirqd)
==========================================================

KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
CPU: 1 PID: 21 Comm: ksoftirqd/1 Not tainted 6.6.163 #1
RIP: 0010:blk_update_request+0xa5d/0x1190
Call Trace:
 <TASK>
  blk_mq_end_request
  blk_complete_reqs
  handle_softirqs
  run_ksoftirqd
 </TASK>

A self-contained reproducer creates a loop device, loads one dm-crypt
table ("aes-cbc-plain … integrity:16:none") over it, and preads the
mapped device. I can send the Docker/QEMU package or test a patch.

Thanks,
Yu Junzhe
FuzzAnything <fuzzanything@gmail.com>
