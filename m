Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307429;
	b=Ne9CmY6yDarlrtZjLktACRv1cKjT8ToFRlURN41gj3cemFRdGkgURn2TTdMi4irbKcGY
	 /m9m06OtgCwvKkcsjKUyrVXk3nPzEpzeYpGEDeMHMkL1jhRkX/qpo1Tp8mp8t7xmOTWgz
	 9DaV+Qzm7m/u1mQO3unqrIgY8R92uzlwxO9aptMrX6mR8Bk+tgJ6X6Oiz0IgqUJ+G8A22
	 ciMdgonkATPfwRCI+9srh0h/8YBetIsjM9VTElhk8fcHlSXPuiKIay8ggDQluLLsNredU
	 +sxy1kvKjeBbqq77NccW3E/1vB36yszxGQMm9qKXEUpLfgovLRmqXbOkMiIA+PZFDoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=NWqjKu4kxW+72/ixJ65E+kbC2AxPsaRg/ZLaQ8WA4YM=;
	b=ydm9vHAdomt6Db+b+YNXCGmgRst+3XH4OwO6w54y2ViV+3A15Tdqr3TCH1evTY0O0FHe
	 ANO2pNmkCeg7ZwZtl2jnah9mGibKNtpYQzxHj4XWfcD3w12P9CCpksavKfY8fogb1Lfw1
	 8P8vbn3j8S6xUOjqLtr3eNkWCKqzTZVFFcF4Cua+YX3phVgzrXvLNFIgT81ImQogp5G0u
	 tWknpmKuz0B4QvQ3JQohbmLXUXTmQmzbQ28wdAm+n6Q7yEb53MNRgvJ9cdtcr5/NYtIrs
	 qSuRGSybKJnLAbo1c5ALlDnPjEkxMOZrxD+nNJQ6oweQmUL9Xj174ytXzDOr5f5zz1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="hGF/ObjB";
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BBA606A332;
	Thu,  3 Dec 2026 14:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BBA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=hGF/ObjB
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgGsb6vfHz530jC;
	Thu, 03 Dec 2026 22:17:07 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796307428;
	bh=sshcUzygvmuQGXA38elZvNoIHuSMdEm3UUSOSqoJkrg=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=hGF/ObjBRt5seZewehQ1sYUqnJK3u3/DtEwyRRTIifAhA9xptMxvwvYjEjo0M3W5E
	 0aLPYyCnvjVrB+o/mZisgJoZBXIen/jSFnVqQbZBj4sWGy1iQ8qWXdiJE7I/UVtXXd
	 XgJmhJmG/FqC47HkTFM7ypStKiVWIEakTs43r0vWkv9rQitbGG4Zwp5th67lfxNM0e
	 Q97l0WLb/uFY+m56eH65bKFXWSp6rw22GApr4veU1woBnXu8UOiwYVmIEQGS8p6FqX
	 Dl5cEkWypNR6/hoowYktXqr88ur3E7RVAkdYXiXtyR8sQqO3KU0ONVGLHUMr1+98Iw
	 INREfP0qbfPPA==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6B3EGuCw031385;
	Thu, 3 Dec 2026 22:16:56 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 22:16:59 +0800 (CST)
X-Zmail-TransId: 2afb6b1179db2cb-d5e44
X-Mailer: Zmail v1.0
Message-ID: <20261203221659447yzd2YGoY3OJ6lYT9g7hJQ@zte.com.cn>
In-Reply-To: <20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn>
References: 20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn
Date: Thu, 3 Dec 2026 22:16:59 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDMvNV0gYmxvY2s6IGJsay1zeXNmczogcmVqZWN0IG91dC1vZi1yYW5nZSBub21lcmdlcyB2YWx1ZXM=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B3EGuCw031385
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 22:17:08 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1179E3.001/4jgGsb6vfHz530jC

From: Shao Mingyin <shao.mingyin@zte.com.cn>

queue_nomerges_store() accepts any value: 0 and 1 clear or set
QUEUE_FLAG_NOXMERGES, 2 sets QUEUE_FLAG_NOMERGES, and every other value
is treated like 1.  The attribute documents only 0, 1 and 2, so a typo
such as 3 silently changes the merge policy and reads back as 1.

Reject values above 2.

Fixes: 488991e28e55 ("block: Added in stricter no merge semantics for block I/O")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a null_blk
device created through configfs.

Writing 3 was accepted and enabled the "no merges except ..." mode:

  unpatched                            patched
  write of 3 accepted, reads back 1    write of 3 rejected (-EINVAL),
                                       value stays 0

 block/blk-sysfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 520972676ab4..a66e572a489b 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -459,6 +459,9 @@ static ssize_t queue_nomerges_store(struct gendisk *disk, const char *page,
 	if (ret < 0)
 		return ret;
 
+	if (nm > 2)
+		return -EINVAL;
+
 	blk_queue_flag_clear(QUEUE_FLAG_NOMERGES, q);
 	blk_queue_flag_clear(QUEUE_FLAG_NOXMERGES, q);
 	if (nm == 2)
-- 
2.34.1
