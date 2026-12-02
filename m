Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184922;
	b=hOybbz6tEVuasRQfLmaUe/4kA0JfRH4TRiRnVK2ATYpw1o4dsgFebSR7sSRr/8qe3Af2
	 XVJfbVOJi7mtKCMwNTex2L78kaSK9qTWruBU/dmZKfe4Zhxfkt76cyWLN/IIq1AA1Bb3K
	 ew8r9+oIL+3DbpFvJgUwpuaaxhJMXlMQ0gYoqEZvMROooQ/Q7juzr21rYugvl2xwO7CsF
	 zTYIp86NNnb+7zYTeqAN7U2QNPDV7GMezajRS2p+y0duJn+9mA43EXEq/EjARLSvsGY0a
	 o9TzRXMdTsk89NyFy7yl/lM4VB3ilLmJHMPm2sgFhZ7t0HrR1IJFSivpxEFooh0/elA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
	b=lsGiwBwe9rvKg7B9z2LH8iBCepHJEti+XGsDhi5CbwGS/tCxoe/Rfz7D16zGW1/cjmLp
	 Yn4wwCuUxg1WTRdT5/NG9LRju7k6SrzW9CncPvbZ4nM4eZBLBNFKZ5ZEXSJq9qroUgl2K
	 00w5WAS0xfCYaL/qMFWv4oIIQ4T8Sprf6BUjh87Afm+4I3GcpbFw11kqiWI7MwL92aHBF
	 G7c+5JQt3jR7v/3/i4q3y54qmXq9/H3hGaJmIpomQcQfCEDnZKB3Bjbt9CgF9dX15kRo2
	 12LmLWzkKNp1I7q9virrN6axyYjOzI0g3BEP+GStoVyw7bSykin7tiPTG9hgs6zkpgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS6K4w6l;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF0B606A32F
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF0B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS6K4w6l
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5786e099cso12990884c88.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 20:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184921; x=1796789721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
        b=uS6K4w6loct/565pk3GqST2ZEzHfgKPAMFIz/fNglPfbhNbUO3ChPVv7xg3OaRrjNi
         OSgH0WaHkKJpmytER9ufpwBRALn4c1FP/ujAHtiewVxMKqj2Y8DGksQ5nHSVdzqeu85q
         vGChjTPjkTngSb1xTE2Kumc1ewQ03eyH2wELr1PV4oaDdovKnbWB7rx1G//ePO7t9O7R
         GIZ1q3MqsDio+Ye25cYbTVcjJY2VnNl6s6eh6ylsPazwWsyU1DyPQaQRHTopyQfGtDjJ
         iulF265nyiRV3rXeLh08SqL1RuCzr56bZ6TjcWYHI3k7tfEhi4JcA6vJShGqO4Fp5N9A
         ZoVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184921; x=1796789721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
        b=NlnnOMlVAdw2Mt2oJ0ENKxjNT6jnPZ7YOUcMeihFo3fXa+SVGYAiVxfaT8ZUxxT2mQ
         qQxFv7UnrFa2prRlUbSPAqHB6SDnZ0zgsd4ZSn3Iz70V/EP2cqrjJ2cAfSbQ2jtvwdFU
         39yggPWhTHSKcsVbu47BupNqlNojz0IaiQI29l5scIm5iwY9k4cl+wb3eS1JY+dA1wKa
         lT0ZYJAVGHGjhXEMgo1KTwGgZOeCuIFRs1TAK/tN935NgE/w8XMIqXBcxcIpoPfXHXU8
         VUFIjdGZoodRpNwaiB8SnvW0xb1R5a+B5xe7sQTG8Elt4S0pn9kRM/CnWQZpfaETiJlP
         4LEQ==
X-Forwarded-Encrypted: i=1; AL+hErH3bHJjq+HN0x4wVDw2pHsbx7QLy2fYFoHLKRHEQp62J1BkipdZU4tQmZY+2GNflSOXJeP0hK1+3KE/+g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+UJh5h9icpjfD/ltfLbgeT1Ivw4IxzI2CRiCyrxAMMOVXUKbn6
	xxOQCaVqoi0Ya4kZ7u1SI7FXLdrOE1ckdQ+MttVnTlRXAZBUvp78gKcA
X-Gm-Gg: AZFdTZcRzIaQkvKrIlMT5uD8oP6Ns/fbI22e6baoEH9Zl/AkmUGZ1rbsz9H9yEg8wZz
	Wu+xo3/rvfAH6ygis24PKa++1frSVhYzs9OKPPuO9ixHAzzEJJV5sBnyp/edj3wOb78ot8KSdzW
	28FuBUR55tG8pV3GW8w2GsqjxDnpHCJtB7b7ysuUF3v+ZnwMfZeqw3cxz2inlw1JYoouf8SGuKs
	vPtlu7OnXZsL02LNqetWXdNPDxjlsKJINx5bXXds4Hux5QXn0dHb+28WK4rDRFgOuv3RUiFrFUD
	k9+8SZ2iMC6Hue9fN9l3tA0YgJHpucQ6t3Rd2AKTlJuVWt0W8UHkT+fR7+lvwVbTbz0wvlrnilI
	q7lROXL3RF8zSa7MPQiV2SzJSo6g1pqTJJnyo74+oUJo8a348Hs7BC9HwkuaU5Ueqv6Z+XUggVi
	q85ND+l1FbrO7iAkt5w2GkQwnK8zqfEVXsgAyR/CQtovJ88E4TK88RdCpYIvM4WUJ9tY3jMgZTf
	cvonip+vZX4L8kGMjFaxi5FsgdQ7iHOtWdJ4611ZWfOeKdJiAp0lFFcafQrRnLEtmj0yHaHYDuu
	OLS4bZdEwpxrwWEgVxyLymd/00uzq+5VSQWyDA8nzx8kP6uaxWGwafgTyoVVEa9abY+cQaPzr8O
	u9F8z
X-Received: by 2002:a05:701b:4583:10b0:185:33ab:4d55 with SMTP id a92af1059eb24-1b5569101fdmr35904709c88.29.1796184921015;
        Tue, 01 Dec 2026 20:15:21 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:4424:fefe:cb76:64c2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm35392111c88.7.2026.12.01.20.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:15:20 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <ming.lei@redhat.com>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Subject: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
Date: Tue,  1 Dec 2026 23:15:07 -0500
Message-ID: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

In sbitmap_init_node(), if init_alloc_hint() succeeds and the subsequent
kvzalloc_node() for sb->map fails, the error path calls
free_percpu(sb->alloc_hint) without resetting sb->alloc_hint to NULL.

When a caller tears down the enclosing object on failure (for example,
scsi_alloc_sdev() failing in scsi_realloc_sdev_budget_map() and calling
__scsi_remove_device() -> scsi_device_dev_release() -> sbitmap_free()),
the dangling sb->alloc_hint pointer is passed to free_percpu() a second
time, triggering WARN_ON_ONCE(1) in free_percpu().

Reset sb->alloc_hint to NULL after free_percpu() in both
sbitmap_init_node() and sbitmap_free() (consistent with sb->map = NULL),
and also initialize sb->alloc_hint to NULL in the depth == 0 early return
path of sbitmap_init_node().

Fixes: c548e62bcf6a ("scsi: sbitmap: Move allocation hint into sbitmap")
Reported-by: syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4138704b4276d9a57251
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
 include/linux/sbitmap.h | 1 +
 lib/sbitmap.c           | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index cc7ad189c..620480e33 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
 static inline void sbitmap_free(struct sbitmap *sb)
 {
 	free_percpu(sb->alloc_hint);
+	sb->alloc_hint = NULL;
 	kvfree(sb->map);
 	sb->map = NULL;
 }
diff --git a/lib/sbitmap.c b/lib/sbitmap.c
index 4d188d05d..59879e27d 100644
--- a/lib/sbitmap.c
+++ b/lib/sbitmap.c
@@ -119,6 +119,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 
 	if (depth == 0) {
 		sb->map = NULL;
+		sb->alloc_hint = NULL;
 		return 0;
 	}
 
@@ -132,6 +133,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 	sb->map = kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node);
 	if (!sb->map) {
 		free_percpu(sb->alloc_hint);
+		sb->alloc_hint = NULL;
 		return -ENOMEM;
 	}
 
-- 
2.56.1

