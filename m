Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181437;
	b=O3KCw/fkHiz2HsPCStOEoTfYyWGg1T5LcvPXashf1V68cO1u+BHwz0c0XIpJO2Q1ZvvO
	 K00PxbNX8rsT1YvHrxaNaz0Zno1sFb1PbOHgcQu64PiZbR8mP5pAgDbI69A26Z7ndc4hE
	 W3WY0bbzBNou7wN5hy432BVsDLYRwJpyegh+Ia6WQ2hF7NfADM+8USEPebPfi5YkjOMGH
	 YFD9WeaNgWUQZqrPHVW4OMLw8zkUA2QG7e2Fe+nECyuDmVzuhxtOERDhRK4TxYUP4Opua
	 51pPMVNUjBp5KiT+WKIqlPnp2lszH1P05lyxbM3HfCkVAfkTqaN2XhijfL0/DwZOGMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uRKVFexIHbeOvAJX+/xV62ZC0/ShH6eFI+m0GfOc2zY=;
	b=CN+L36hDTCm9yuADuE9eUhNRPCbNkRrwv4C2P4xVBaudviy58NjEtvBMoZaBafJFtMJt
	 +Xi8AR8KGtTC4vhMQk1YixkmjuOQCVeBSchNaiYv6Xhn/1zmwI4VQuuPQ34qTYLGubFlP
	 XeJelgbTJ7CNKKcu9nODaDn2B1xkUYVz5J7AmfWsCbmbW2fZM7oUEc6wTQT0MaDHbiEJw
	 hRNAldQA/p4YF3U5qmHu66XyEylDxCjIAkgoNV8BYI6FCEDpU/S/ha+Rl1md6g/n2KH0h
	 Kh7uBagXq55Y2l8L00Jx6uRHlC2xrOfZkc5pV7EA5G2bMUfPZaeHHpwHfWWDAwgciDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwBq6RQF;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE28606A33C
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 03:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE28606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwBq6RQF
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7060133f8f.3
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 19:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181435; x=1796786235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uRKVFexIHbeOvAJX+/xV62ZC0/ShH6eFI+m0GfOc2zY=;
        b=mwBq6RQFWRhaGLu8evhSt6VKT4Wi+240EqJfDm13ApRFepdzM0zSPLsX/NSSe1BAFK
         mxvtrsYnk8kVFU2HUviWlml44CBScWg5CAtFF+pdeYEYdB8BmvpN3laNBgAZk0CtIPst
         AVtKvsT5wwu3+sHGkcp+MgE2ds967U1FgGtbcPbIz4mu4UI8rN6UIrXe4bZ8kKMT/iWq
         H4T+Lgh/5Jr0fwaW/IUfcHXI6P5lbfXC9KR41B7nDs7yqNQMLGZCKK4x+5Y6ClVmVDnl
         9wI9T9RQnrDcsvRinNU24tqsZqHPmPHihAt1QwjwWGBj4YnG6hDKHr32zTS8/2sN6Z8I
         8fZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181435; x=1796786235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uRKVFexIHbeOvAJX+/xV62ZC0/ShH6eFI+m0GfOc2zY=;
        b=K1JbpZ7DzCuGyUBm8toq5hh/zmKIgqteNTdNTG23cB4ki/gVxQPN5NowHHhQPkmvvO
         Jp1q0cx3arzFqXFIVQs24YSKHQvQ/J0OMfJa8ExzGGc9fCFyX5uQ10zIpuUA9R+3xep+
         hku2+K6IyOdS0xTw2tB9hTpHKpVNWOu9cMrBro02ajshAZALcZalkalBrhrfvEDTkBF5
         RXyGNdxywSR3bNmmr/Oq85Q+2/qZM4MZjbh4Yamj7cEPU1coGL4wQO9wRd8evmdFLgM+
         5XquWNSGRJW3hBsEUhxA9tbw1Rdl1/6k3E/LFSqKqzFgBmRzmpWYuhgQIeRs0tFGScRM
         GsVQ==
X-Forwarded-Encrypted: i=1; AL+hErGXsOGjDXmSv0vlPLmU7MI5cc8o0Mjz5EP6sSNCyate6k2wL95SjbvBerYLh9LO/CM6xc4t7aUoA41tYg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ESJLzj+9wkX+9NLxA53qjhGCBBgBLoqZdZgeGk3DPKkr7uhWq
	ntlBxIqy00Yae0KQpYlijnUqK1dEPJMsdhbszzzwBtDIv7f0Fvw2tGuj
X-Gm-Gg: AZFdTZe/4n7mLWm4MasrQAtjcSmAvN7bPHG1uTQFT3cm8ihcnkiz1PwdwGxRZzzPPoI
	c8AM1KemthcUkSELm9Fo32L+zpAXWnydwgespAHYE4l4VwMku0agMCqrKVdS5DIWJZguoUJjiKp
	Pk982NGT4CycjXRx5XD8/O52wwRto7vgN9OeSD7jUXzLSCQs/lSPqck8wrzvHun4jEY0QD1U+Kq
	WsiEY2ZQU+y3ovam67Yo0RMuA84zlBESfsm+e6Oq1BbOlRh1FOBXKyLEYImJT/r4QxP+I6teY9e
	ucqBjlZpk+t2VCSsU2/+1vGRvPull+BKXX41bIyGAgWEyfAxZpCCKs3WrEYHwMZ3GeK2LLyWyuk
	Cn74SRKNRHeNe7GjTzjulxoxMJEM3r6Uff7JyrTCGhHlhICjc0xgjWSmT0yWtEPOiNf2YfF5JQP
	Rsi+lzDmT6NrvSaxpyxlvT/Q/fmwcErFKUNl0Aq559P7R1Rtz8N08f71RhmSBjXaVc6OSzeQHIi
	MY1E3/rZv3un10eJsmNnuweeoqej5YAn8nUql1aHhN0rRP+qYypUI8EDcokdGM+jXN43Arjiosc
	YxzsDxpR2xWdwNc+H2iJ2ispuj46Vnfz+2/F2g==
X-Received: by 2002:a05:6000:4205:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4c0c6c33d55mr30451760f8f.55.1796181435212;
        Tue, 01 Dec 2026 19:17:15 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:14 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Jens Axboe <axboe@kernel.dk>,
	drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org
Subject: [RFC PATCH v2 08/13] drbd: Use PAGE_SHIFT_MIN in preprocessor checks
Date: Wed,  2 Dec 2026 03:16:29 +0000
Message-ID: <20261202031647.1690622-9-ericcurtin17@gmail.com>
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

With arm64 boot-time page size selection PAGE_SHIFT is not a
compile-time constant and cannot be evaluated by the preprocessor.

Check the AL extent/bitmap block relationship in drbd_actlog.c and the
DRBD_MAX_BIO_SIZE limit in drbd_int.h against PAGE_SHIFT_MIN, so that
the build fails if the assumption could be violated by any supported
page size.

Drop the "ambiguous BITS_PER_PAGE" #error from drbd_bitmap.c. It
compared a macro against an expression of PAGE_SHIFT in #if, which can
no longer be evaluated, and it only guarded against a conflicting
definition of BITS_PER_PAGE in other headers.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/block/drbd/drbd_actlog.c | 2 +-
 drivers/block/drbd/drbd_bitmap.c | 4 ----
 drivers/block/drbd/drbd_int.h    | 2 +-
 3 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/block/drbd/drbd_actlog.c b/drivers/block/drbd/drbd_actlog.c
index b3dbf6c76e98..086b8efce9ae 100644
--- a/drivers/block/drbd/drbd_actlog.c
+++ b/drivers/block/drbd/drbd_actlog.c
@@ -277,7 +277,7 @@ bool drbd_al_begin_io_prepare(struct drbd_device *device, struct drbd_interval *
 	return need_transaction;
 }
 
-#if (PAGE_SHIFT + 3) < (AL_EXTENT_SHIFT - BM_BLOCK_SHIFT)
+#if (PAGE_SHIFT_MIN + 3) < (AL_EXTENT_SHIFT - BM_BLOCK_SHIFT)
 /* Currently BM_BLOCK_SHIFT, BM_EXT_SHIFT and AL_EXTENT_SHIFT
  * are still coupled, or assume too much about their relation.
  * Code below will not work if this is violated.
diff --git a/drivers/block/drbd/drbd_bitmap.c b/drivers/block/drbd/drbd_bitmap.c
index 65ea6ec66bfd..7d715dcaf982 100644
--- a/drivers/block/drbd/drbd_bitmap.c
+++ b/drivers/block/drbd/drbd_bitmap.c
@@ -473,10 +473,6 @@ void drbd_bm_cleanup(struct drbd_device *device)
 #ifndef BITS_PER_PAGE
 #define BITS_PER_PAGE		(1UL << (PAGE_SHIFT + 3))
 #define BITS_PER_PAGE_MASK	(BITS_PER_PAGE - 1)
-#else
-# if BITS_PER_PAGE != (1UL << (PAGE_SHIFT + 3))
-#  error "ambiguous BITS_PER_PAGE"
-# endif
 #endif
 #define BITS_PER_LONG_MASK	(BITS_PER_LONG - 1)
 static int bm_clear_surplus(struct drbd_bitmap *b)
diff --git a/drivers/block/drbd/drbd_int.h b/drivers/block/drbd/drbd_int.h
index 48b45c3142f7..2db7f596a68d 100644
--- a/drivers/block/drbd/drbd_int.h
+++ b/drivers/block/drbd/drbd_int.h
@@ -1261,7 +1261,7 @@ struct bm_extent {
  * A followup commit may allow even bigger BIO sizes,
  * once we thought that through. */
 #define DRBD_MAX_BIO_SIZE (1U << 20)
-#if DRBD_MAX_BIO_SIZE > (BIO_MAX_VECS << PAGE_SHIFT)
+#if DRBD_MAX_BIO_SIZE > (BIO_MAX_VECS << PAGE_SHIFT_MIN)
 #error Architecture not supported: DRBD_MAX_BIO_SIZE > BIO_MAX_SIZE
 #endif
 #define DRBD_MAX_BIO_SIZE_SAFE (1U << 12)       /* Works always = 4k */
