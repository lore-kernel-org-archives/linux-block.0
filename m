Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323754;
	b=2abYCqDp1NiZD7OyixVgMzwZtOlNTp0JIrmsqQERZI6kPxYTC8pY5XDV1Kf9GxgPGWb+
	 ffBdiOBAamO1XCQlHioeU1yH15opHJsSEXSrzBzqZxDXf51NPvmunbo7uiLibwF1343Y1
	 KbvAYf9UW9NH4NJuQ8mO2w04qZUN0TXUHhuppdly/lJj708mZb24RFFdMqCeO9OaYQI0X
	 jFQWv3BZSspvyLVSsrwm+Xt4PbhYlNIledAkY/tnQDHtnAlo0OpGeFsF+buERWXAXSglU
	 E6ov+UBxBIrLGBs10XtpyGI4Ifhpytb8XjJ90+t9IY53NoDxXZv2+vEFOvJNXZu0l1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PC4gJSoNeXi3l1jdr5sXXGg8eFb30VfHU2BAtJK6lB8=;
	b=cvKUuijIb5FROFTajSsvjhuecUkAGT5mDYFF7lKfcubIXBxeHRP0zGNE+XAeVOSM4/uU
	 YHpUo0fYQiszUbycIMr2OOdgY9wYcze3D/ENkNawsNB2zarRKug1/Tubu2QweT+3aH912
	 tTictoYbMCQ5lHVRZ5Khw+O+1to6ZSyAOwbLYEhq7klk0nT/0WhPshS11MEUVvyt/7/N4
	 4dFc6hBi/6OXvrffqjcUsH76xeO2LiAJMqiTvSmyYmW8fs/z8mJM9km68Gc810AzPXm3+
	 +1tyw7escd3LInCO080EWv1bWb021zRyJXCiCm+h1YR8/JY9uenKhmUtytb4Dda8WKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgV206QK;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD9B606A68A
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 22:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD9B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgV206QK
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4f4095a7aso35498197b3.0
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 14:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323753; x=1798928553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PC4gJSoNeXi3l1jdr5sXXGg8eFb30VfHU2BAtJK6lB8=;
        b=SgV206QKoxflqqlrut2MsERFkO5dX0aptvt1m0wzNoboXssIfuh0C8A+GQ3VT1PJbj
         lLlYQuMEnEi8dAOllhzyCjNh7vTE56aZeL05OV4//kWMD+IptSbLJ2fgTEbvAy3kutkB
         nJfps9ufcpJBXGUS5HjzAaMTN95jvwys6KSJmJu7RNjhWlR/xNOTTmA8YhxjCgYMERAl
         2IjeCeLT52u7pfBrbFOwb4aiY52EOI/vi5wC6GxanM6A4LvtgX6lRz9GtmUkgYrNWkSY
         xbjmM6pKklzXpW2i/bn9K0u2hkVqAdDRC6YdHYYxg0Xg6SKo7ONmRrz3cyfKy5T1jzEs
         X1eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323753; x=1798928553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PC4gJSoNeXi3l1jdr5sXXGg8eFb30VfHU2BAtJK6lB8=;
        b=0RjXEG7N1v/8IOGhrCe+dyJUSzhl3vSm3wXp1oOPkiwQo8sv1ntdVPzt5n0IBwIox8
         V8iXovcosgwjotSOD/QQpmGR6Ir0HrZbXSwsRvVz7KIVY8T52V/ygZP4ep71JEq6Q0k5
         uyAbhcDesXEHBcZ80/96XuWcQV2hyuZNLoB7OpJ71ApMtZ5ZnrnU+dIbpZhA2T4jCcfd
         35LadM5STHzqoVdHQ5hCoQv7MTbpMhowuM6f9KenZMUm53fMP4VSTNvDrDJqcD6GZKuc
         6F/jZOAXzZO8n3rYyQCmD20J1fKn+7Hr9qWgTwSkK3xKFWEQkdRLfsl1QjTAy2lt+ANV
         1uFA==
X-Gm-Message-State: AB4q+uHkQNXvgdGJ2WtIfB3L/MfImuLg2EImsUSCay4PO+JLPbweu28H
	GBBEWAi6WrATK0KK6Uvz7VZv064ZpkdpEDE0Qho1Mj5dpjWJLe5y57MxYULwJQCmYmxe0g==
X-Gm-Gg: AZFdTZfEUpr7hWmImc/YktQ3m0ETf0O2VwveWka2bZdXtNVXmHdSVWyQFyudsMaK/m4
	myCjbC0mzC1wHKzGBWnmEAnrKM+qTXMX1OHB1U55hxHQl7nmdPLcNLAuaSygBLwurEusGWb9mF3
	UOIFjbYm65cla/xL3clWlrd/hC1+WFYORPSpEJ2bkKFQBr8DnKG1yuvNYCc/yJW63YjOEQN/iKS
	RfBbx/fK8bQCqzKaa1x4JE0F/ttMLcEjQuG1Pl9Q6piKGQhtRuiQz5OyUVvRxN4JjHLyl6WVlzj
	wI9us0JvTg/8Y0mhrTw2VVHt6KigjNT8JZDg7sAuyaFxDZwdJQAhywNyQFEVYumAFe143xrt980
	acN5yJTm9twzYYmXzm2prHOA6U+4fZAf1UcrtbNpPhz+nQmER/1EK+fIZ6DNmIseT77W/ZWvsqf
	CwSArjq7ltFIKUQ/yPl4oG0MujJreqXLGwP639lQPfdcIWx+O1j0uZXM/00IT+1AgqRPFDxcQlW
	/B6iMU1Tlxuz1C0qWdVmyc089LxCPMEyixcVA9UXZCqUXCPywOsB+mXF+ZyGw8OdA6edzsqsK8G
	S035EMWWdb27cG6wOZmSxEwRfc6gIFF0OdA6obs8C0M=
X-Received: by 2002:a05:690c:a65c:b0:8b9:4ad:6336 with SMTP id 00721157ae682-8b919218316mr48812367b3.13.1798323753073;
        Sat, 26 Dec 2026 14:22:33 -0800 (PST)
Received: from beelink ([187.13.210.239])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef411csm105043337b3.35.2026.12.26.14.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:22:32 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] aoe: limit write frames to MAX_SKB_FRAGS bio segments
Date: Sat, 26 Dec 2026 19:22:23 -0300
Message-ID: <20261226222223.1613814-3-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226222223.1613814-1-qwe.aldo@gmail.com>
References: <20261226222223.1613814-1-qwe.aldo@gmail.com>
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

skb_fillup() adds one page fragment for every segment of the bio range
that a write frame covers, without checking the number of fragments.

The frame size comes from the sector count in the config query response
and from the interface MTU. With an MTU of 9252 bytes or more a frame
can carry 18 or more sectors. A direct write made of 512-byte iovecs,
each in its own page, then needs more than MAX_SKB_FRAGS fragments and
skb_fill_page_desc() writes past the end of skb_shared_info:

  BUG: KASAN: slab-out-of-bounds in ata_rw_frameinit+0x108e/0x1620
  Write of size 8 at addr ffff888007fbcc80 by task kworker/0:0H/11

When a write frame is set up, end it after MAX_SKB_FRAGS segments of
the bio. The queue has the default DMA alignment of 511, so every
segment is a multiple of 512 bytes and the frame still covers whole
sectors. Read frames, and write frames whose segments are large enough,
keep the size negotiated with the target.

Fixes: 3d5b06051cd5 ("aoe: for performance support larger packet payloads")
Cc: stable@vger.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
---
v2: bound only the write frames, by counting bio segments when the
frame is set up, instead of capping d->maxbcnt for the whole device.
v1 also shrank read frames and page-aligned write frames with an MTU
above 9251 (pointed out by the Sashiko review of v1).

Testing (QEMU, base a79543c10b20 plus patch 1, KASAN; veth pair and a
user space AoE target that advertises 255 sectors and records the size
of every frame):
 - without this patch, MTU 65535: one O_DIRECT pwritev() of 18 iovecs
   of 512 bytes, each in its own page, gives the KASAN report above.
 - with this patch, MTU 65535: writes of 16, 17, 18, 32, 64 and 127
   such iovecs go out in frames of at most 17 sectors; a read of 127
   sectors and a 64 MiB page-aligned direct write and read use frames
   of 127 sectors (65024 bytes of data). The data read back matches in
   every case and there is no report.
 - with this patch, MTU 9000 and 1500: the same 127-iovec write, the
   read and the 64 MiB write and read, data matches, no report.
 - W=1 build of drivers/block/aoe: no new warning.
Not tested: real hardware or a real AoE target.


 drivers/block/aoe/aoecmd.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/block/aoe/aoecmd.c b/drivers/block/aoe/aoecmd.c
index c7f7621..521b017 100644
--- a/drivers/block/aoe/aoecmd.c
+++ b/drivers/block/aoe/aoecmd.c
@@ -303,6 +303,28 @@ skb_fillup(struct sk_buff *skb, struct bio *bio, struct bvec_iter iter)
 				   bv.bv_offset, bv.bv_len);
 }
 
+/*
+ * The number of bytes at @iter that skb_fillup() can attach to one skb.
+ * The segments of a bio are multiples of 512 bytes, because the queue
+ * keeps the default dma_alignment, so this is not zero unless @iter is
+ * empty, and it never exceeds iter.bi_size.
+ */
+static unsigned int
+skb_fillup_room(struct bio *bio, struct bvec_iter iter)
+{
+	struct bio_vec bv;
+	unsigned int bytes = 0;
+	int frag = 0;
+
+	__bio_for_each_segment(bv, bio, iter, iter) {
+		if (frag++ == MAX_SKB_FRAGS)
+			break;
+		bytes += bv.bv_len;
+	}
+
+	return round_down(bytes, 512);
+}
+
 static void
 fhash(struct frame *f)
 {
@@ -386,6 +408,8 @@ aoecmd_ata_rw(struct aoedev *d)
 	f->iter.bi_size = min_t(unsigned long,
 				d->maxbcnt ?: DEFAULTBCNT,
 				f->iter.bi_size);
+	if (bio_data_dir(buf->bio) == WRITE)
+		f->iter.bi_size = skb_fillup_room(buf->bio, f->iter);
 	bio_advance_iter(buf->bio, &buf->iter, f->iter.bi_size);
 
 	if (!buf->iter.bi_size)
-- 
2.53.0

