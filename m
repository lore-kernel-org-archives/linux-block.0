Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181434;
	b=JXTZoc+r/aD1NjllMJrbyNQ66EA0igH48gvozTbF9oI1SAjqVTJPYFAHIWAta6yGsAJV
	 qRJc8m3wUT+XBEz+i3LvvLSj14pWcRkqDQYMoTDaxUjG0E88qEre7D1M7xeQe+aNKFWVk
	 pWiYf+8R1KLtqiKKydQ5sc+eD4NHw5VCyGcEuaKaThcvKo2Ss1BNutgTWArVfeTCDLa5+
	 7SG55i6LSVsHmmBt2qwbkWJAbt+AtPnHNjFestgdOukg9dFswL21pYKMaisvlMb7Ephbw
	 KjQkCNsIkU/mm2nIck2P78LpYooXlqQM5jdRlm/znzB3lqFv6Q4DF117y3PY265zUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d3Z0FrHHOfPPHi9SPPnwSiWMOVN6lfhCJMleU6JNQ8g=;
	b=JOufyDFjsTLMzcIKSst0jgZJPMv+psXQFySz4OWpU2OaRtp1FJu55mIUCVQjhIRcKxlk
	 vsL0d6UkWyqHQI0Hlx/u+6xg7EFuGVKltGbt2HKDhkuocQbvCC+74hA7napky9W/k1Oel
	 PB+7ieIXTVJzcd6EiGF48O0GGMwDS5LTV7EVTA3N9uZVI6iEy10HpBYH/0PqMdfNccHNn
	 vNl9Zw+rO9AGbtmI4lJNtwTjqXsKU+FO+4ac3AzMZIJZ5BJs3oYqR+26LB8ZV3ken9yb/
	 qeouAIWGRiME1tYfdrDL8n5Z3Fsw32Ao5feSzug8SkolDI+CEOkpCg2/JHTFEz89/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXEWo5gu;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B4D606A6AC
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 03:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B4D606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXEWo5gu
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492690dd5daso9682046f8f.1
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 19:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181432; x=1796786232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3Z0FrHHOfPPHi9SPPnwSiWMOVN6lfhCJMleU6JNQ8g=;
        b=TXEWo5gunYqwFJT0ha0KPRglo97Cn36C6INkLBT9VowxGZRKutlDNdE2hUV3svjgff
         NGTU++QC/4nsaTP3ubvqjl2imr3cxYq5PfDpiKsQ8Ei//QTuJjf/tyW05E1fX4TJhuJ1
         kdyKPJX/3oLKe6C2SRFLqPJkVzBPizLuzbkY0/rTzh7gkYpzK9/1DfpO3ButbtLFeEVq
         JtupZVa2YMisJUPhmFLpAkMN2axENZgrBfzDgYjlLYmSIw/SpLmv/qOGjq7l7Y17bcuq
         Qj3GPUF7RlLvx+EPm/td1CJIs04ulnx2iJ4S7bEyeVXqxgyPvUOks2WrGP3NwyG5x7Tv
         mFjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181432; x=1796786232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3Z0FrHHOfPPHi9SPPnwSiWMOVN6lfhCJMleU6JNQ8g=;
        b=dfH0800bUsQw83am4qIc1eIm/hCSYHEZ2O6+kj/iSHLpJiytTFu5tFFzmjuPuTUOxB
         1vQgOSLFd9KZX42lA9uA3+q7CSTjhXEQT7um178Pbp4bvK86Uscu3BHL2bIEvMPJs2c2
         Pq66WV4cFaF94iBdpkj8KS2QCP+Zc79vfOMEA8IH7B8reUi6lgrFDIQjoJChC8yx7iyj
         3njEtBKMo0TwCxD9XCa1hG6Bu3BSU9GQ8x/hdsV+904OVfUcLSx2hvMbQTYZ+xL+P4nv
         5cmcCbB+MJWC6kDEFf2S5BKEYGWn2s+PZ03qOLuzGJAwEcEd2o9lKZRLcl63uwtTq0ha
         bHxw==
X-Forwarded-Encrypted: i=1; AL+hErGNDOuCHZtoYzBqyB8G9Losuno2YJoXu/4Zn+oMN8IxALfz/yRrEFgU83TUsTFYulxmZpLQLCYEbIwpIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+MCoRZ8gCirnmDXMLM524PfRm37AHm+oYOhOaTCJUCzPlY7H6g
	P7n0MCyJClUTgclX9bdQ++2vCJUVtNCi7f8gbKxM9JvDiSgKbRSTYRs2
X-Gm-Gg: AZFdTZdNDbJQDhYRNDg8BH34vs+S/um7S1WT2d2lDnEyFrlrNJ3Vy7q/IgC7tvreA9Q
	k/20MsnViH0D2u40WxBUtK63s4D0SevjfaEur+BLv2WHw0Th5P+cCvIrFkNJSaco1FSgDf2mr8V
	e6r5dnOohB2Ip0+5pj6Ylm0Msuw0g0NtLewAtj0bPxf5ZoHwkVcnvw18+NrperKsVBJbRIwr7Qu
	HFU6T/IUWRjV3vvhGT54rG2roe/+GUDoZJiWwHopATxoeBmAeWj1wBcOVusLw8u/SN6CQn5T7dR
	PnVqP1GsyBqkf2OtKLdSUiS9+Q98ibVLMpvthwD1rqXrGVTE8yjLdncwiH1iE6mGc0pvTNCb9s+
	UP6UpKDvgNfeaOaHSeBFpM2fQ/8goT4/UDWmPfWvBc+94ikOz09B0A8VpDL7XsNCkCdG6g4quRu
	EyiBolA3xF+Hx3Zk2KbZ9LrY14qvyXQsBB5nbSuXzuAxi+LaPLZBk8xxrneK0O2MH70qr8rZbRe
	FYKThEInl80l0v3f8cSDUxMpi/02wgylI+JQTUp0avC1HI/POE7OlT07PUq2/l3qLxm03XPOOeP
	QunEA/6AWQmYH6vB6t7SeOSgFto4QraN6E+z7Q==
X-Received: by 2002:a05:6000:3101:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4abb36785admr76976681f8f.31.1796181432340;
        Tue, 01 Dec 2026 19:17:12 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:11 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 07/13] null_blk: Size the nullb_page bitmap for PAGE_SIZE_MAX
Date: Wed,  2 Dec 2026 03:16:28 +0000
Message-ID: <20261202031647.1690622-8-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant, but struct nullb_page embeds a bitmap with one
bit per sector of a page plus two flag bits.

Add MAP_SZ_MAX, based on PAGE_SIZE_MAX, and use it to declare the
bitmap. The runtime logic (NULLB_PAGE_LOCK and NULLB_PAGE_FREE) keeps
using MAP_SZ, derived from the actual page size, so the extra bitmap
space is simply unused on smaller pages.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/null_blk/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..f5a02a861daf 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -46,6 +46,7 @@ enum nullb_device_flags {
 };
 
 #define MAP_SZ		((PAGE_SIZE >> SECTOR_SHIFT) + 2)
+#define MAP_SZ_MAX	((PAGE_SIZE_MAX >> SECTOR_SHIFT) + 2)
 /*
  * nullb_page is a page in memory for nullb devices.
  *
@@ -60,7 +61,7 @@ enum nullb_device_flags {
  */
 struct nullb_page {
 	struct page *page;
-	DECLARE_BITMAP(bitmap, MAP_SZ);
+	DECLARE_BITMAP(bitmap, MAP_SZ_MAX);
 };
 #define NULLB_PAGE_LOCK (MAP_SZ - 1)
 #define NULLB_PAGE_FREE (MAP_SZ - 2)
