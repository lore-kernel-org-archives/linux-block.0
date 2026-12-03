Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307423;
	b=avcKbR8xF/NmcNZmVTukJDWX63FA86364pYe83WcJpIAqxJMdUz/qbqn4uENy3mNxnPN
	 kF1Bg1FJVNgxI/j7AzCbSjEEXmRxAl5sOQwV9ozl/PhQPmUAh9IcwXBCKyx4XQPJvvJMO
	 0UdPfZWfmvCeh7FFwPQxQekcLLyQQXFpGRo9EWCauJ2BIwCGahXjRzIbAfkeOAvcDu6M7
	 ZB3QMZhXzsjzuZ7luCquobcL23BV+gTRfgz/An0vJ/Cy9+q1vwInBH+GkKKToD8xUa0r8
	 KMPDI5oDyAzJLqJuw1FqWWslsOY/3OAohxInBQcJ6rk7Q6AKeRq+tneHjv7JRQDkISg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=UQrse9KwnJkZgUZm8iyG9KZTStQRSAYsa3RrdKVDbQk=;
	b=foxViA9cLqFpTpZ7w++wpdME3jUS5sjey3DD8Q7JtDwkaEYYKUITOAkBxVtrOzQcDA8m
	 DXEzUE149rbb0c4N7VzzV4OWcSRq/D7K+mRudbGb9yUEBr/ykr/qMF4U5YaxrTXJFX5aj
	 PZTRj/rRryB8KZ87JeiVDkik1ib6rFDt9MkWTnhmL7XEaOgMg5fIblZXn1fOozkIAm8/0
	 CdvBsItlOQ1kzx0QjT+BTjU2pg9yRG5Xfkm5WSL2LV+UOMGH06kUEI03fNqLURoPXOFim
	 thDkBNr54P0ZTfi+U7f/4fKRzxmUB+AdvxN5A2mCKsfOuxwODwXtp1lAwWmV2VUl9gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=whIvcLVt;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE03E606A322;
	Thu,  3 Dec 2026 14:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE03E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=whIvcLVt
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgGsR42Sbz530jC;
	Thu, 03 Dec 2026 22:16:59 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796307419;
	bh=dEhxU4SnD0/9ZHOlvN9qNk6zhFydXWSO6TpNc04FwaI=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=whIvcLVtMqNMfnwiI8BpkGpz9AQ3SfYFnHezIHO/pTr3GytuQEVYOc7u3A7Z7LJcN
	 wbxJiDoLzcef6IksRjT6wdJu+PO+qu8klZaVQqh15RCuSZIubUwYWNFseyx0jY9yCX
	 9RyWNs7Br4VYPsIPwCntj7lvfuQ4uN/wqKcQynJr5csoeYhklfhcRbcH6ljPbcrMXj
	 9HvktrKcD4tOeUlXEFPh+278NJtdIG4K/BQkt64O2lO8GP7McSipSbVEe/rvdGkdaA
	 754U32LageENO6LG/ChLozeH0oUt5ZuTXigxVl3QMG2iEe41cGLpvA1OTboNo8iD58
	 TNJKGO8AspB9Q==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6B3EGqZR031348;
	Thu, 3 Dec 2026 22:16:52 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 22:16:55 +0800 (CST)
X-Zmail-TransId: 2af96b1179d7e52-d39ce
X-Mailer: Zmail v1.0
Message-ID: <20261203221655324fEB-dZhlG11TNrYVQ1ClG@zte.com.cn>
In-Reply-To: <20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn>
References: 20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn
Date: Thu, 3 Dec 2026 22:16:55 +0800 (CST)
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
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDEvNV0gYmxvY2s6IHBhcnRpdGlvbnM6IHVsdHJpeDogcmVqZWN0IG5lZ2F0aXZlIHBhcnRpdGlvbiBzaXplcw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B3EGqZR031348
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 22:16:59 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1179DB.000/4jgGsR42Sbz530jC

From: Shao Mingyin <shao.mingyin@zte.com.cn>

The Ultrix disklabel parser treats the signed 32-bit pi_nblocks field
as a boolean, so a negative value is accepted and passed to
put_partition() as a sector_t.  It is sign-extended to
0xffffffffffffffff, the partition is created with i_size == -512, and
/sys/block/<disk>/<disk>pN/size reports 18446744073709551615 instead of
the entry being ignored.

Skip entries whose size is not positive before the existing check.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a 1 MiB
loop-backed disk carrying an Ultrix disklabel whose first partition
entry has pi_nblocks = 0xffffffff and pi_blkoff = 1.

The entry was accepted and the partition was created with a negative
size:

  unpatched                            patched
  loop0p1 size 18446744073709551615    no loop0p1

A second image with pi_nblocks = 8 still creates loop0p1 with start 1
and size 8 in both kernels.

 block/partitions/ultrix.c | 5 +++--
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/block/partitions/ultrix.c b/block/partitions/ultrix.c
index b4b9ddc57a5d..2465b8ee47ab 100644
--- a/block/partitions/ultrix.c
+++ b/block/partitions/ultrix.c
@@ -35,3 +35,5 @@ int ultrix_partition(struct parsed_partitions *state)
 	if (label->pt_magic == PT_MAGIC && label->pt_valid == PT_VALID) {
-		for (i=0; i<8; i++)
+		for (i = 0; i < 8; i++) {
+			if (label->pt_part[i].pi_nblocks <= 0)
+				continue;
 			if (label->pt_part[i].pi_nblocks)
@@ -40,2 +42,3 @@ int ultrix_partition(struct parsed_partitions *state)
 					      label->pt_part[i].pi_nblocks);
+		}
 		put_dev_sector(sect);
-- 
2.34.1
