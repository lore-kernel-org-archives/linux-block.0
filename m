Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472928;
	b=xtNKpAN+LoXVIU0LFNZGgFB+I1ZqTPyXvUZGColRu+CNRh8ncQ4fEImxkJYR4nyKx06A
	 JTEARJswTbXuMAJ39ySlzq9F219k7m/VrFnJ7qQxPI6K/Li5/68MdRrMKz5wNWJwyw/ch
	 3hnGKqShZFiY5H6XFkPcNmVplmM5NH6nbQ4lHyAB8rrYjYmsbIthGiVjkJ2Qw3nFWMe46
	 ojIvKR04J+Pv5UClrWwP203sHF1+MCfYx/+gYiv+jR0cKeoeyu37AvfoFGXuiw31p2PId
	 8DwKj+K+fR/dKRVFNSOSjKNLoJBqvpA4vTwyjDdTYQ5f1ccRbISAnWI2Y1jmfJVTk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472928;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ipOAf89uXCt6X87Ko/vwk8w9ZDM/mMqBukHEVbkPOI=;
	b=jJsscihnuzp09G8ejMsdt37j8UotlOX3yUHTqV+ZQCxko2Bxx3CFsFjjmuXvv0SgNbhi
	 YeHxh2x9SE4edFq6OuOP3LeINN3sQ+tRFKgw3ttY/MJoE3EMkLeF1VaZaRUi+8JqZ+AMV
	 ZGbbfvViCcCMPZpW6AhNOhdHBOvzddxyMuaMLF2Vgne+AQOByJEOKKor3dr6Vfwe5q8Ed
	 8ioMlLioHn5R1t0hKXLQ8zC3Bs9dmBgX26FYdAAq6ukGLSYvqjs3FITWhYs4+Yja3PQqY
	 FLVMX+wXLalDg3HpXA3/qzp2iv1FkHHNu206S1SXp9WXYnrzH3xJhpdWbQSYzpVybpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b="eh/8xvHV";
	arc=none smtp.remote-ip=51.250.60.165
Received: from forward105d.mail.yandex.net (forward105d.mail.yandex.net [51.250.60.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B76606A31F;
	Mon, 28 Dec 2026 15:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=eh/8xvHV
Received: from mail-nwsmtp-smtp-production-main-98 (mail-nwsmtp-smtp-production-main-98.yp-c.yandex.net)
	by forward105d.mail.yandex.net (postfix) with ESMTPS id 17DBF100260;
	Mon, 28 Dec 2026 18:48:36 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-98 with ESMTPSA id XmnAWVeXk4Y0-DTHnyVWO;
	Mon, 28 Dec 2026 18:48:35 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1798472915; bh=+ipOAf89uXCt6X87Ko/vwk8w9ZDM/mMqBukHEVbkPOI=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=eh/8xvHVefX7Na46WfcU4BSRhq8Z4rsvT+NOU2Zi9iofWuajrHry7K6opS8NVCTKC
	 MZ2up2BWaQNtI2oVZSL7N2GJWTKYT7UytUALQh5x2h04GMPvSBy7BMHsWwZF/HSA6T
	 ez4ds/1ckoFJU+lajex2OKDt+v58NYovAb7+3Qgw=
Authentication-Results: mail-nwsmtp-smtp-production-main-98; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Jens Axboe <axboe@kernel.dk>
Cc: Kees Cook <kees@kernel.org>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	linux-block@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] block: ia-ranges: annotate flexible array member with __counted_by()
Date: Mon, 28 Dec 2026 18:48:23 +0300
Message-ID: <20261228154823.912265-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.98.0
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

Annotate flexible array member of 'struct blk_independent_access_ranges'
with '__counted_by()' attribute to improve array bounds checking when
CONFIG_UBSAN_BOUNDS is enabled.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 include/linux/blkdev.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 888da05da931..9e51045a357a 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -490,7 +490,7 @@ struct blk_independent_access_ranges {
 	struct kobject				kobj;
 	bool					sysfs_registered;
 	unsigned int				nr_ia_ranges;
-	struct blk_independent_access_range	ia_range[];
+	struct blk_independent_access_range	ia_range[] __counted_by(nr_ia_ranges);
 };
 
 struct request_queue {
-- 
2.98.0

